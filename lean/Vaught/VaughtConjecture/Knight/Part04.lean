/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Finset.Max
public import Mathlib.Order.Interval.Finset.Nat
public import VaughtConjecture.Core.All
public import VaughtConjecture.Knight.Part01
public import VaughtConjecture.Knight.Part02
public import VaughtConjecture.Knight.Part03

/-!
# `VaughtConjecture.Knight.Part04`

Consolidated from 23 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.FiniteOffset
section _Consolidated_001

/-! # The finite-offset kernel: `mapCell` calculus and the row invariant (#51 (2/3))

The **unconditional kernel** of the master-spine experiment (#51; guide §5.1–5.3), split out
of `Knight/Spine.lean` so that the finished mathematics is exported from the root while the
not-yet-inhabited spine skeleton stays outside the import cone.  Everything here is a
theorem about *given* stage types under exact restriction — no spine, no scheduler, no
model-existence input.

## Contents

* **Transport of `TransformsTo` across a bijection of cells** (`TransformsTo.of_equiv`):
  Def. 2.3.9 mentions its cells only through the grade function and the two labellings, so
  the relation transports along any bijection commuting with the three.
* **The `mapCell` functor calculus**: identity and composition laws (`mapCell_refl`,
  `mapCell_trans`), injectivity, the scope equation, the lower-set bijection below an
  old-face cell (`belowCellEquiv`) and the row-reading equation (`rows_E_mapCell`) — the
  laws of `Knight/Terminal.lean`'s `mapCell` needed by any coherence bookkeeping over the
  labelled-cover order.
* **The finite offset assignment** (`FiniteOffset`, guide §5.1): a *partial* map `η` on the
  source-`⊤` cells of a stage type, sending an assigned occurrence class to the target
  value `α + (i+1)` and keeping an unassigned class **genuinely `⊤`** (`offsetLabel`,
  `offsetLabel_eq_top_iff`); the target labelling is strictly bounded at the next block
  `α + ω` (`offsetLabel_lt_or_top`), while the source type keeps its structural source-stage
  bound.  Coherent restriction (`comap`, functorial by the `mapCell` laws) and extension
  (`extend`, `extendFresh` — newly seen classes unassigned, the selected controller
  assigned) with their `comap`/`extend` compatibility laws.
* **The finite-offset row invariant** (`RowLaw`): the locality clause of Def. 2.5.4 at the
  target labelling, demanded at every source-`⊤` controller.  Proper controllers are free
  (`RowObligation.of_ne_top`); **case 1 of the three source-row cases** (old-face
  inheritance) is an *equivalence* (`rowObligation_comap_iff`); `RowLaw.of_extension`
  reduces any install to its newborn obligations.
* **The band condition and the exact residue** (`Banded`, `offsetLabel_orderly`,
  `RowLaw.rowObligation_all`): with the row law and the band condition the target labelling
  satisfies orderliness and locality — `RespectsSemantics` **minus availability**
  (Def. 2.5.4(2)), which is therefore the single missing property for `offsetLabel` to be a
  genuine stage-`(α + ω)` labelling; that availability residue is the provisional-band /
  companion mathematics of #51's remaining boundaries.  No `SelectiveRowSupply` or
  unrestricted-semantics premise appears anywhere: the source rows are fields of
  `SemScheme`, consumed through `p.respects` alone.

The consumer experiment — spine states, the two install constructors, the preservation
lemmas along the idle/install trace, and the open producer obligations — is
`Knight/Spine.lean` (not root-exported; see its docstring for the honest status).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd
open CellScheme.restrictFace (toCell belowMap toCell_strictMono toCell_injective
  exists_toCell_eq scope_toCell_subset image_scope_restrictFace gradedLe_restrictFace_iff
  toCell_cast_eq_of_emb)

universe w

/-! ### Transport of `TransformsTo` across a bijection of cells

The transformation relation of Def. 2.3.9 mentions its family of cells only through the grade
function and the two labellings, so it transports across any bijection commuting with the
three.  This is the reindexing engine of the row-invariant transports below (the `reindex` of
`Knight/Transform.lean` is the one-sided pullback special case). -/

namespace Transform

theorem TransformsTo.of_equiv {D D' : Type*} {grade : D → ℕ} {grade' : D' → ℕ}
    {p q : D → ExtOrd} {p' q' : D' → ExtOrd} (e : D' ≃ D)
    (hg : ∀ d, grade (e d) = grade' d) (hp : ∀ d, p (e d) = p' d)
    (hq : ∀ d, q (e d) = q' d) (h : TransformsTo grade' p' q') : TransformsTo grade p q := by
  obtain ⟨g, σ, h1, h2, h3, h4, h5, h6⟩ := h
  refine ⟨g, σ, h1, h2, h3, h4, h5, fun d => ?_⟩
  have h6' := h6 (e.symm d)
  rw [← hq (e.symm d), ← hp (e.symm d), ← hg (e.symm d), e.apply_symm_apply] at h6'
  exact h6'

end Transform

/-! ### The `mapCell` calculus

`Knight/Terminal.lean` introduces `mapCell h : Cell p → Cell q` for an exact restriction
`h : typeMap f q = some p` (with `label_mapCell`, `grade_mapCell`).  The spine's coherence
bookkeeping needs its functor laws (`mapCell_refl`, `mapCell_trans`), its injectivity, its
scope equation, and the induced bijection of the lower sets below a cell together with the
row-reading equation — all proved by the substitution pattern of `label_mapCell` (replace `p`
by the literal face restriction; `mapCell` is then definitionally `toCell`). -/

namespace StageType

variable {α : Ordinal.{0}} {k m n : ℕ}

/-- `mapCell` is injective (`toCell` is an order embedding and the cell transport is a
`Fin.cast`). -/
theorem mapCell_injective {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) : Function.Injective (mapCell h) := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some h, restrictFace_eq_of_typeMap_eq_some h⟩
  intro a b hab
  have := toCell_injective q.scheme.scheme f (visible_of_typeMap_eq_some h) hab
  exact Fin.ext (congrArg Fin.val this)

/-- The scope of the underlying cell is the `f`-image of the scope of the restricted cell. -/
theorem scope_mapCell {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (d : Cell p.scheme.scheme) :
    q.scheme.scheme.scope (mapCell h d) = (p.scheme.scheme.scope d).image f := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some h, restrictFace_eq_of_typeMap_eq_some h⟩
  exact (image_scope_restrictFace q.scheme.scheme f hr d).symm

/-- The graded preorder below the image of the face is that of the face: `mapCell` preserves
and reflects `GradedLe` of cell contents. -/
theorem gradedLe_mapCell_iff {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) {a b : Cell p.scheme.scheme} :
    GradedLe (q.scheme.scheme.cell (mapCell h a)) (q.scheme.scheme.cell (mapCell h b)) ↔
      GradedLe (p.scheme.scheme.cell a) (p.scheme.scheme.cell b) := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some h, restrictFace_eq_of_typeMap_eq_some h⟩
  exact (gradedLe_restrictFace_iff q.scheme.scheme f hr).symm

/-- **Identity law**: the cell map of the identity restriction is the identity. -/
theorem mapCell_refl {p : S α n}
    (h : typeMap (Function.Embedding.refl (Fin n)) p = some p) (d : Cell p.scheme.scheme) :
    mapCell h d = d := by
  have hvis := visible_of_typeMap_eq_some h
  have hcard : (p.scheme.scheme.restrictFace (Function.Embedding.refl (Fin n)) hvis).card
      = p.scheme.scheme.card :=
    congrArg (fun w : S α n => w.scheme.scheme.card) (restrictFace_eq_of_typeMap_eq_some h)
  have hvis_e : ∀ c : Fin p.scheme.scheme.card, p.scheme.scheme.scope (id c) ⊆
      Finset.univ.image (Function.Embedding.refl (Fin n)) := by
    intro c
    have : Finset.univ.image (Function.Embedding.refl (Fin n)) =
        (Finset.univ : Finset (Fin n)) := by
      simp [Function.Embedding.coe_refl]
    rw [this]
    exact Finset.subset_univ _
  have key := toCell_cast_eq_of_emb p.scheme.scheme (Function.Embedding.refl (Fin n)) hvis
    strictMono_id hvis_e hcard d
  calc mapCell h d
      = toCell p.scheme.scheme (Function.Embedding.refl (Fin n)) hvis
          (Fin.cast hcard.symm d) := by
        unfold mapCell
        congr 1
    _ = d := key

/-- **Composition law**: the cell map of a composite restriction is the composite of the cell
maps (the two strictly monotone enumerations of the `f.trans g`-visible cells agree). -/
theorem mapCell_trans {z : S α n} {y : S α m} {x : S α k} {g : Fin m ↪ Fin n}
    {f : Fin k ↪ Fin m} (hzy : typeMap g z = some y) (hyx : typeMap f y = some x)
    (hzx : typeMap (f.trans g) z = some x) (d : Cell x.scheme.scheme) :
    mapCell hzx d = mapCell hzy (mapCell hyx d) := by
  obtain ⟨hg, rfl⟩ : ∃ hr, z.restrictFace g hr = y :=
    ⟨visible_of_typeMap_eq_some hzy, restrictFace_eq_of_typeMap_eq_some hzy⟩
  obtain ⟨hf, rfl⟩ : ∃ hr, (z.restrictFace g hg).restrictFace f hr = x :=
    ⟨visible_of_typeMap_eq_some hyx, restrictFace_eq_of_typeMap_eq_some hyx⟩
  set D := z.scheme.scheme with hD
  have hvis : Finset.univ.image (f.trans g) ∈ D.plan := visible_of_typeMap_eq_some hzx
  set e : Fin ((D.restrictFace g hg).restrictFace f hf).card → Cell D :=
    fun c => toCell D g hg (toCell (D.restrictFace g hg) f hf c) with he_def
  have he : StrictMono e :=
    (toCell_strictMono D g hg).comp (toCell_strictMono (D.restrictFace g hg) f hf)
  have hvis_e : ∀ c, D.scope (e c) ⊆ Finset.univ.image (f.trans g) := by
    intro c
    have h1 : ((D.restrictFace g hg).scope (toCell (D.restrictFace g hg) f hf c)).image g
        = D.scope (e c) :=
      image_scope_restrictFace D g hg _
    rw [← h1]
    have h2 : (D.restrictFace g hg).scope (toCell (D.restrictFace g hg) f hf c) ⊆
        Finset.univ.image f :=
      scope_toCell_subset (D.restrictFace g hg) f hf _
    calc ((D.restrictFace g hg).scope (toCell (D.restrictFace g hg) f hf c)).image g
        ⊆ (Finset.univ.image f).image g := Finset.image_subset_image h2
      _ = Finset.univ.image (f.trans g) := by
          rw [Finset.image_image]; rfl
  have hcard : (D.restrictFace (f.trans g) hvis).card
      = ((D.restrictFace g hg).restrictFace f hf).card :=
    congrArg (fun w : S α k => w.scheme.scheme.card) (restrictFace_eq_of_typeMap_eq_some hzx)
  have key := toCell_cast_eq_of_emb D (f.trans g) hvis he hvis_e hcard d
  calc mapCell hzx d
      = toCell D (f.trans g) hvis (Fin.cast hcard.symm d) := by
        unfold mapCell
        congr 1
    _ = e d := key
    _ = mapCell hzy (mapCell hyx d) := rfl

/-- The transport of the lower set below a face cell `Ξ` into the lower set below its
underlying cell `mapCell h Ξ` (the `mapCell` form of `belowMap`). -/
noncomputable def belowMapCell {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Xi : Cell p.scheme.scheme)
    (x : p.scheme.scheme.below (p.scheme.scheme.cell Xi)) :
    q.scheme.scheme.below (q.scheme.scheme.cell (mapCell h Xi)) :=
  ⟨mapCell h x.1, (gradedLe_mapCell_iff h).mpr x.2⟩

@[simp] theorem belowMapCell_val {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Xi : Cell p.scheme.scheme)
    (x : p.scheme.scheme.below (p.scheme.scheme.cell Xi)) :
    (belowMapCell h Xi x).1 = mapCell h x.1 := rfl

/-- `belowMapCell` is a bijection: the cells of `q` below an old-face cell all lie inside the
face (their scopes are contained in the image of `f`), so they are themselves old-face cells,
below the restricted cell.  This is what makes case 1 of the three source-row cases (old-face
inheritance) an equivalence rather than a one-sided transport. -/
theorem belowMapCell_bijective {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Xi : Cell p.scheme.scheme) :
    Function.Bijective (belowMapCell h Xi) := by
  constructor
  · intro a b hab
    have hval := congrArg Subtype.val hab
    rw [belowMapCell_val, belowMapCell_val] at hval
    exact Subtype.ext (mapCell_injective h hval)
  · obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
      ⟨visible_of_typeMap_eq_some h, restrictFace_eq_of_typeMap_eq_some h⟩
    rintro ⟨d, hd⟩
    have hdvis : q.scheme.scheme.scope d ⊆ Finset.univ.image f :=
      hd.1.trans (scope_toCell_subset q.scheme.scheme f hr Xi)
    obtain ⟨i, rfl⟩ := exists_toCell_eq q.scheme.scheme f hr hdvis
    have hle : GradedLe ((q.scheme.scheme.restrictFace f hr).cell i)
        ((q.scheme.scheme.restrictFace f hr).cell Xi) :=
      (gradedLe_restrictFace_iff q.scheme.scheme f hr).mpr hd
    exact ⟨⟨i, hle⟩, rfl⟩

/-- The lower-set bijection below an old-face cell. -/
noncomputable def belowCellEquiv {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Xi : Cell p.scheme.scheme) :
    p.scheme.scheme.below (p.scheme.scheme.cell Xi) ≃
      q.scheme.scheme.below (q.scheme.scheme.cell (mapCell h Xi)) :=
  Equiv.ofBijective _ (belowMapCell_bijective h Xi)

@[simp] theorem belowCellEquiv_apply {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Xi : Cell p.scheme.scheme)
    (x : p.scheme.scheme.below (p.scheme.scheme.cell Xi)) :
    belowCellEquiv h Xi x = belowMapCell h Xi x := rfl

/-- **The rows of an exact restriction are read at the underlying cells**: the semantic row of
an old-face cell, transported below, is the row of the restricted cell (Def. 3.1.5, the
`mapCell` form of `restrictFace_rows_E`). -/
theorem rows_E_mapCell {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (Xi : Cell p.scheme.scheme)
    (x : p.scheme.scheme.below (p.scheme.scheme.cell Xi)) :
    q.scheme.rows.E (mapCell h Xi) (belowMapCell h Xi x) = p.scheme.rows.E Xi x := by
  obtain ⟨hr, rfl⟩ : ∃ hr, q.restrictFace f hr = p :=
    ⟨visible_of_typeMap_eq_some h, restrictFace_eq_of_typeMap_eq_some h⟩
  rfl

/-- No old-face cell is full-scope in the extension when the face misses a coordinate
(the case `f = ι_{n,n+1}`): the two newborn controllers of a fresh install are automatically
outside the old face. -/
theorem mapCell_ne_of_scope_univ {q : S α (n + 1)} {p : S α n}
    (h : typeMap (Fin.castSuccEmb : Fin n ↪ Fin (n + 1)) q = some p)
    {Xi : Cell q.scheme.scheme} (hXi : q.scheme.scheme.scope Xi = Finset.univ)
    (d : Cell p.scheme.scheme) : mapCell h d ≠ Xi := by
  intro he
  have hscope := scope_mapCell h d
  rw [he, hXi] at hscope
  have hlast : Fin.last n ∈ (p.scheme.scheme.scope d).image Fin.castSuccEmb := by
    rw [← hscope]; exact Finset.mem_univ _
  obtain ⟨i, -, hi⟩ := Finset.mem_image.mp hlast
  exact absurd hi (Fin.ne_last_of_lt (Fin.castSucc_lt_last i))

end StageType

/-! ### The finite offset assignment `η` (guide §5.1)

One block step over a source type `p ∈ S^α_n` retains a **partial** offset assignment on the
source-`⊤` cells: `η(c) = i` means the occurrence class of `c` is to receive the proper value
`α + (i+1)` at the next block, while an **undefined** `η(c)` means the class remains genuinely
`⊤` — the distinction between "undefined" and "offset `0`" is essential (`α + 1` versus `⊤`).
Proper source values are never touched.  The induced **target labelling** is `offsetLabel`;
its stage bound at `α + ω` is `offsetLabel_lt_or_top`.

The assignment is spine-private data: the public projections read only the induced labelling
and the row facts, never `η` itself. -/

open StageType

variable {α : Ordinal.{0}} {k m n : ℕ}

/-- A **finite offset assignment** on a source type `p : S α n`: a partial assignment of
finite offsets to cells, defined only on source-`⊤` cells (`top_of_assigned`).  `η c = none`
means the occurrence class of `c` keeps its source value (in particular a `⊤` cell remains
genuinely `⊤`). -/
structure FiniteOffset (p : S α n) : Type where
  /-- The partial offset: `some i` sends a source-`⊤` cell to `α + (i+1)`; `none` keeps the
  source value. -/
  η : Cell p.scheme.scheme → Option ℕ
  /-- Offsets are assigned only to source-`⊤` cells. -/
  top_of_assigned : ∀ c i, η c = some i → p.label c = ⊤

namespace FiniteOffset

variable {p : S α n}

theorem ext {ν₁ ν₂ : FiniteOffset p} (h : ∀ c, ν₁.η c = ν₂.η c) : ν₁ = ν₂ := by
  obtain ⟨η₁, h₁⟩ := ν₁
  obtain ⟨η₂, h₂⟩ := ν₂
  have : η₁ = η₂ := funext h
  subst this
  rfl

/-- The empty assignment: every class keeps its source value. -/
def empty (p : S α n) : FiniteOffset p where
  η _ := none
  top_of_assigned _ _ h := nomatch h

@[simp] theorem empty_η (c : Cell p.scheme.scheme) : (empty p).η c = none := rfl

/-- The **target labelling** induced by an offset assignment: proper source values are kept,
an assigned `⊤` class receives `α + (i+1)`, an unassigned class keeps its source value — in
particular an unassigned `⊤` class remains genuinely `⊤`. -/
def offsetLabel (ν : FiniteOffset p) (c : Cell p.scheme.scheme) : ExtOrd :=
  (ν.η c).elim (p.label c) fun i => ofOrd (α + (i + 1 : ℕ))

theorem offsetLabel_of_unassigned {ν : FiniteOffset p} {c : Cell p.scheme.scheme}
    (h : ν.η c = none) : ν.offsetLabel c = p.label c := by
  unfold offsetLabel
  rw [h, Option.elim_none]

theorem offsetLabel_of_assigned {ν : FiniteOffset p} {c : Cell p.scheme.scheme} {i : ℕ}
    (h : ν.η c = some i) : ν.offsetLabel c = ofOrd (α + (i + 1 : ℕ)) := by
  unfold offsetLabel
  rw [h, Option.elim_some]

/-- A cell that is not source-`⊤` is unassigned. -/
theorem η_eq_none_of_ne_top {ν : FiniteOffset p} {c : Cell p.scheme.scheme}
    (hc : p.label c ≠ ⊤) : ν.η c = none := by
  cases hη : ν.η c with
  | none => rfl
  | some i => exact absurd (ν.top_of_assigned c i hη) hc

/-- Proper source values are kept by the target labelling. -/
theorem offsetLabel_of_ne_top {ν : FiniteOffset p} {c : Cell p.scheme.scheme}
    (hc : p.label c ≠ ⊤) : ν.offsetLabel c = p.label c :=
  offsetLabel_of_unassigned (η_eq_none_of_ne_top hc)

/-- **Undefined = genuinely `⊤`**: the target labelling is `⊤` exactly on the unassigned
source-`⊤` classes. -/
theorem offsetLabel_eq_top_iff {ν : FiniteOffset p} {c : Cell p.scheme.scheme} :
    ν.offsetLabel c = ⊤ ↔ p.label c = ⊤ ∧ ν.η c = none := by
  cases hη : ν.η c with
  | none => simp [offsetLabel_of_unassigned hη]
  | some i =>
    simp only [offsetLabel_of_assigned hη]
    exact iff_of_false (ofOrd_ne_top _) (by simp)

/-- **The stage bound at the next block**: the target labelling is strictly bounded at
`α + ω` (or `⊤`) — a stage-`(α+ω)` labelling, never a weakened source-stage one.  (The
above-source values `α + (i+1)` live only here, at the target stage; the source type `p`
itself keeps its strict source-stage bound.) -/
theorem offsetLabel_lt_or_top (ν : FiniteOffset p) (c : Cell p.scheme.scheme) :
    ν.offsetLabel c < ofOrd (α + Ordinal.omega0) ∨ ν.offsetLabel c = ⊤ := by
  cases hη : ν.η c with
  | none =>
    rw [offsetLabel_of_unassigned hη]
    rcases p.label_bound c with hlt | htop
    · exact Or.inl (lt_of_lt_of_le hlt
        (ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right (zero_le : (0 : Ordinal.{0}) ≤ _))))
    · exact Or.inr htop
  | some i =>
    rw [offsetLabel_of_assigned hη]
    refine Or.inl (ofOrd_lt_ofOrd.mpr ?_)
    rw [add_lt_add_iff_left]
    exact Ordinal.natCast_lt_omega0 _

/-! ### Coherent restriction and extension of offset assignments

Along an exact restriction `typeMap f q = some p` the offsets transport by reading `η` at the
underlying cells (`comap`); the laws `comap_refl`/`comap_comap` make the transport functorial
(the `mapCell` calculus above).  In the other direction, `extend` prolongs an assignment to a
larger type with every **newly seen class unassigned** — "a class introduced without a finite
offset is thereafter kept unassigned" — and `comap_extend` says the old classes keep their
offsets: this is the *genuinely coherent types* discipline of the spine order. -/

/-- Restriction of an offset assignment to an exact face: read `η` at the underlying cells. -/
noncomputable def comap {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (ν : FiniteOffset q) : FiniteOffset p where
  η d := ν.η (mapCell h d)
  top_of_assigned d i hi := by
    have htop := ν.top_of_assigned _ i hi
    rwa [label_mapCell h d] at htop

@[simp] theorem comap_η {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (ν : FiniteOffset q) (d : Cell p.scheme.scheme) :
    (ν.comap h).η d = ν.η (mapCell h d) := rfl

/-- The target labelling commutes with coherent restriction. -/
theorem offsetLabel_comap {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (ν : FiniteOffset q) (d : Cell p.scheme.scheme) :
    (ν.comap h).offsetLabel d = ν.offsetLabel (mapCell h d) := by
  cases hη : ν.η (mapCell h d) with
  | none =>
    have hc : (ν.comap h).η d = none := hη
    rw [offsetLabel_of_unassigned hc, offsetLabel_of_unassigned hη, label_mapCell h d]
  | some i =>
    have hc : (ν.comap h).η d = some i := hη
    rw [offsetLabel_of_assigned hc, offsetLabel_of_assigned hη]

theorem comap_refl {ν : FiniteOffset p}
    (h : typeMap (Function.Embedding.refl (Fin n)) p = some p) : ν.comap h = ν :=
  ext fun d => by rw [comap_η, mapCell_refl h d]

theorem comap_comap {z : S α n} {y : S α m} {x : S α k} {g : Fin m ↪ Fin n} {f : Fin k ↪ Fin m}
    (hzy : typeMap g z = some y) (hyx : typeMap f y = some x)
    (hzx : typeMap (f.trans g) z = some x) (ν : FiniteOffset z) :
    (ν.comap hzy).comap hyx = ν.comap hzx :=
  ext fun d => by rw [comap_η, comap_η, comap_η, mapCell_trans hzy hyx hzx d]

open Classical in
/-- Extension of an offset assignment along an exact extension: old classes keep their
offsets, **newly seen classes are unassigned**. -/
noncomputable def extend {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (ν : FiniteOffset p) : FiniteOffset q where
  η Xi := if hd : ∃ d, mapCell h d = Xi then ν.η hd.choose else none
  top_of_assigned Xi i hi := by
    by_cases hd : ∃ d, mapCell h d = Xi
    · rw [dite_eq_left hd] at hi
      have htop := ν.top_of_assigned _ i hi
      rw [← hd.choose_spec, label_mapCell]
      exact htop
    · rw [dite_eq_right hd] at hi
      simp at hi

theorem extend_η_of_eq {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (ν : FiniteOffset p) {Xi : Cell q.scheme.scheme}
    {d : Cell p.scheme.scheme} (hd : mapCell h d = Xi) : (ν.extend h).η Xi = ν.η d := by
  have hex : ∃ d', mapCell h d' = Xi := ⟨d, hd⟩
  change (if hd' : ∃ d', mapCell h d' = Xi then ν.η hd'.choose else none) = ν.η d
  rw [dite_eq_left hex]
  exact congrArg ν.η (mapCell_injective h (hex.choose_spec.trans hd.symm))

theorem extend_η_of_notMem {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (ν : FiniteOffset p) {Xi : Cell q.scheme.scheme}
    (hd : ¬ ∃ d, mapCell h d = Xi) : (ν.extend h).η Xi = none := by
  change (if hd' : ∃ d', mapCell h d' = Xi then ν.η hd'.choose else none) = none
  rw [dite_eq_right hd]

/-- Old classes keep their offsets across an extension. -/
theorem comap_extend {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (ν : FiniteOffset p) : (ν.extend h).comap h = ν :=
  ext fun d => by rw [comap_η, extend_η_of_eq h ν rfl]

theorem extend_empty {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) : (empty p).extend h = empty q :=
  ext fun Xi => by
    by_cases hd : ∃ d, mapCell h d = Xi
    · obtain ⟨d, hd⟩ := hd
      rw [extend_η_of_eq h _ hd, empty_η, empty_η]
    · rw [extend_η_of_notMem h _ hd, empty_η]

/-- The fresh-install extension of an offset assignment across a coface (`f = ι_{n,n+1}`):
old classes keep their offsets, the **selected controller** `σ` receives the requested offset
`k`, and every other new class — the **companion** included — is unassigned. -/
noncomputable def extendFresh {q : S α (n + 1)} {p : S α n}
    (h : typeMap (Fin.castSuccEmb : Fin n ↪ Fin (n + 1)) q = some p) (ν : FiniteOffset p)
    (σ : Cell q.scheme.scheme) (hσ : q.label σ = ⊤) (k : ℕ) : FiniteOffset q where
  η Xi := if Xi = σ then some k else (ν.extend h).η Xi
  top_of_assigned Xi i hi := by
    by_cases hXi : Xi = σ
    · rw [hXi]; exact hσ
    · rw [ite_eq_right hXi] at hi
      exact (ν.extend h).top_of_assigned Xi i hi

theorem extendFresh_η_selected {q : S α (n + 1)} {p : S α n}
    (h : typeMap (Fin.castSuccEmb : Fin n ↪ Fin (n + 1)) q = some p) (ν : FiniteOffset p)
    (σ : Cell q.scheme.scheme) (hσ : q.label σ = ⊤) (k : ℕ) :
    (ν.extendFresh h σ hσ k).η σ = some k := ite_eq_left rfl

theorem extendFresh_η_of_ne {q : S α (n + 1)} {p : S α n}
    (h : typeMap (Fin.castSuccEmb : Fin n ↪ Fin (n + 1)) q = some p) (ν : FiniteOffset p)
    (σ : Cell q.scheme.scheme) (hσ : q.label σ = ⊤) (k : ℕ) {Xi : Cell q.scheme.scheme}
    (hXi : Xi ≠ σ) : (ν.extendFresh h σ hσ k).η Xi = (ν.extend h).η Xi := ite_eq_right hXi

/-- Old classes keep their offsets across a fresh install: the selected controller is
full-support, hence never an old-face cell. -/
theorem comap_extendFresh {q : S α (n + 1)} {p : S α n}
    (h : typeMap (Fin.castSuccEmb : Fin n ↪ Fin (n + 1)) q = some p) (ν : FiniteOffset p)
    {σ : Cell q.scheme.scheme} (hσfull : q.scheme.scheme.scope σ = Finset.univ)
    (hσ : q.label σ = ⊤) (k : ℕ) : (ν.extendFresh h σ hσ k).comap h = ν :=
  ext fun d => by
    rw [comap_η, extendFresh_η_of_ne h ν σ hσ k (mapCell_ne_of_scope_univ h hσfull d),
      extend_η_of_eq h ν rfl]

end FiniteOffset

/-! ### The finite-offset row invariant (guide §5.2–5.3; the spine's private invariant)

The **row obligation** at a controlling cell `Ξ` is the locality clause of Def. 2.5.4 read at
the *target* labelling: the source semantic row of `Ξ` transforms (Def. 2.3.9) to the target
labelling of the cells below `Ξ`, capped at the target value of `Ξ`.  The **row law** demands
it at every source-`⊤` controller.  Proper-valued controllers are easier and are discharged
unconditionally (`RowObligation.of_ne_top`): a proper cap does not see the new band, so their
source locality witnesses are inherited verbatim — hence the row law at source-`⊤`
controllers is exactly the locality clause of "`offsetLabel` respects the source rows".

Three transports drive the bounded row induction:

* `RowObligation.of_ne_top` — proper controllers, free;
* `rowObligation_comap_iff` — **case 1 of the three source-row cases** (old-face
  inheritance): below an old-face cell the extension and the face have the *same* cells,
  rows, and target values (`belowCellEquiv`, `rows_E_mapCell`, `offsetLabel_comap`), so the
  obligation transports both ways;
* `RowLaw.of_extension` — the install-step engine: to extend the row law across an exact
  extension only the **newborn** obligations are owed; old-face controllers inherit theirs.

What is **not** proved here — deliberately: the newborn obligations themselves.  For a fresh
install they are the selected/companion witnesses (cases 2 and 3 of the three source-row
cases), consumed as data of the install; for a source-cover install they are the
Lemma-5.3.7-shaped facts about provisional values on larger covers (#51's remaining
boundaries).  `RowObligation.of_unassigned` discharges them in the offset-free situation
(newly absorbed source regions with no assigned class in sight), which is also the base of
the induction (`rowLaw_empty`) and the post-limit restart. -/

namespace FiniteOffset

variable {p : S α n}

/-- The **row obligation** at a controlling cell `Ξ`: the source semantic row of `Ξ`
transforms (Def. 2.3.9) to the target labelling below `Ξ`, capped at the target value of `Ξ`
(the locality clause of Def. 2.5.4 at the target labelling). -/
def RowObligation (ν : FiniteOffset p) (Xi : Cell p.scheme.scheme) : Prop :=
  Transform.TransformsTo
    (fun d : p.scheme.scheme.below (p.scheme.scheme.cell Xi) => p.scheme.scheme.grade d.1)
    (p.scheme.rows.E Xi)
    (fun d => min (ν.offsetLabel d.1) (ν.offsetLabel Xi))

/-- The **finite-offset row invariant**: the row obligation at every source-`⊤` controller
(the row law of guide §5.2; proper controllers are free, `RowObligation.of_ne_top`). -/
def RowLaw (ν : FiniteOffset p) : Prop :=
  ∀ Xi : Cell p.scheme.scheme, p.label Xi = ⊤ → ν.RowObligation Xi

/-- An obligation whose target agrees pointwise with the source target is the source locality
clause. -/
theorem RowObligation.of_target_eq {ν : FiniteOffset p} {Xi : Cell p.scheme.scheme}
    (hmin : ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell Xi),
      min (ν.offsetLabel d.1) (ν.offsetLabel Xi) = min (p.label d.1) (p.label Xi)) :
    ν.RowObligation Xi :=
  Transform.TransformsTo.of_equiv (Equiv.refl _) (fun _ => rfl) (fun _ => rfl) hmin
    (p.respects.locality Xi)

/-- **Proper controllers are free**: at a controller with a proper source value, the target
cap does not see the new band (assigned cells sit at or above `α`, strictly above every
proper cap), so the source locality witness discharges the obligation unconditionally. -/
theorem RowObligation.of_ne_top {ν : FiniteOffset p} {Xi : Cell p.scheme.scheme}
    (hXi : p.label Xi ≠ ⊤) : ν.RowObligation Xi := by
  refine of_target_eq fun d => ?_
  rw [offsetLabel_of_ne_top hXi]
  cases hd : ν.η d.1 with
  | none => rw [offsetLabel_of_unassigned hd]
  | some i =>
    have hdtop : p.label d.1 = ⊤ := ν.top_of_assigned _ i hd
    rw [offsetLabel_of_assigned hd, hdtop]
    have h1 : p.label Xi ≤ ofOrd (α + (i + 1 : ℕ)) := by
      rcases p.label_bound Xi with hlt | htop
      · exact le_of_lt (lt_of_lt_of_le hlt
          (ofOrd_le_ofOrd.mpr (le_add_of_nonneg_right (zero_le : (0 : Ordinal.{0}) ≤ _))))
      · exact absurd htop hXi
    rw [min_eq_right h1, min_eq_right le_top]

/-- An obligation is free when the controller and every cell below it are unassigned: the
target labelling agrees with the source there, and source locality applies. -/
theorem RowObligation.of_unassigned {ν : FiniteOffset p} {Xi : Cell p.scheme.scheme}
    (hXi : ν.η Xi = none)
    (hb : ∀ d : p.scheme.scheme.below (p.scheme.scheme.cell Xi), ν.η d.1 = none) :
    ν.RowObligation Xi :=
  of_target_eq fun d => by
    rw [offsetLabel_of_unassigned hXi, offsetLabel_of_unassigned (hb d)]

/-- The row law of a wholly unassigned assignment (the base of the bounded row induction, and
the post-limit restart: at a new block base the invariant re-initializes from the model data
alone). -/
theorem RowLaw.of_forall_none {ν : FiniteOffset p} (h : ∀ c, ν.η c = none) : ν.RowLaw :=
  fun Xi _ => RowObligation.of_unassigned (h Xi) fun d => h d.1

/-- The empty assignment satisfies the row law. -/
theorem rowLaw_empty : (empty p).RowLaw :=
  RowLaw.of_forall_none fun _ => rfl

/-! #### Case 1: old-face inheritance across an exact restriction -/

/-- **Case 1 of the three source-row cases, as an equivalence**: below an old-face cell the
extension and the face carry the same cells, the same semantic rows, and — under coherent
offsets — the same target values, so the row obligation holds in the extension at
`mapCell h d` iff it holds on the face at `d`. -/
theorem rowObligation_comap_iff {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) (ν : FiniteOffset q) (d : Cell p.scheme.scheme) :
    (ν.comap h).RowObligation d ↔ ν.RowObligation (mapCell h d) := by
  constructor
  · intro hob
    refine Transform.TransformsTo.of_equiv (belowCellEquiv h d) ?_ ?_ ?_ hob
    · intro x
      exact grade_mapCell h x.1
    · intro x
      exact rows_E_mapCell h d x
    · intro x
      rw [offsetLabel_comap h ν x.1, offsetLabel_comap h ν d]
      rfl
  · intro hob
    refine Transform.TransformsTo.of_equiv (belowCellEquiv h d).symm ?_ ?_ ?_ hob
    all_goals intro y
    all_goals
      have h1 : (belowMapCell h d ((belowCellEquiv h d).symm y)).1 = y.1 :=
        congrArg Subtype.val ((belowCellEquiv h d).apply_symm_apply y)
    · rw [belowMapCell_val] at h1
      rw [← h1, grade_mapCell]
    · have h2 := rows_E_mapCell h d ((belowCellEquiv h d).symm y)
      rw [show belowMapCell h d ((belowCellEquiv h d).symm y) = y from
        (belowCellEquiv h d).apply_symm_apply y] at h2
      exact h2.symm
    · rw [belowMapCell_val] at h1
      rw [offsetLabel_comap h ν ((belowCellEquiv h d).symm y).1, offsetLabel_comap h ν d, h1]

/-- The row law restricts to every exact face under coherent offsets (the "visible
restriction preserves it" clause of the bounded row induction). -/
theorem RowLaw.comap {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) {ν : FiniteOffset q} (hlaw : ν.RowLaw) :
    (ν.comap h).RowLaw := fun d hd =>
  (rowObligation_comap_iff h ν d).mpr
    (hlaw (mapCell h d) (by rw [label_mapCell h d]; exact hd))

/-- **The install-step engine of the bounded row induction**: to extend the row law across an
exact extension, only the newborn obligations are owed — every old-face controller inherits
its obligation from the face (case 1). -/
theorem RowLaw.of_extension {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) {ν : FiniteOffset q} (hface : (ν.comap h).RowLaw)
    (hnew : ∀ Xi : Cell q.scheme.scheme, q.label Xi = ⊤ → (¬ ∃ d, mapCell h d = Xi) →
      ν.RowObligation Xi) :
    ν.RowLaw := by
  intro Xi hXi
  by_cases hd : ∃ d, mapCell h d = Xi
  · obtain ⟨d, rfl⟩ := hd
    have hpd : p.label d = ⊤ := by rw [← label_mapCell h d]; exact hXi
    exact (rowObligation_comap_iff h ν d).mp (hface d hpd)
  · exact hnew Xi hXi hd

/-! #### The band condition and the exact residue

Orderliness (Def. 2.3.4) of the target labelling is not free: an assigned cell of grade `K`
receives `α + (i+1)`, whose finite part is `i+1`, and self-visibility at `K` demands
`K ≤ i+1`.  This is the **band condition** `Banded` — the finite offsets are tied to the
grades, which is why the paper's newborn controllers are *grade-one* (any offset serves
grade `1`).  Both transports preserve it.

With the row law and the band condition in hand, the target labelling satisfies
**orderliness** (`offsetLabel_orderly`) and **locality at every controller**
(`RowLaw.rowObligation_all` — proper controllers free, source-`⊤` controllers by the law).
These are two of the three clauses of `RespectsSemantics`: the single missing property for
`offsetLabel` to be a genuine stage-`(α+ω)` labelling is **availability** (Def. 2.5.4(2)) —
an unassigned `⊤` cell must be dominated at every larger scope of its grade, which the
assignment can break by lowering the dominating cell to a band value.  That availability
residue is exactly the provisional-band/companion mathematics of the remaining #51
boundaries (the companion controller exists to supply the dominating literal top cell), and
no analogue of an "unrestricted source semantics" premise appears anywhere: the source rows
are fields of `SemScheme`, consumed through `p.respects` alone. -/

/-- The **band condition**: an assigned cell's grade is at most its offset plus one — the
grade/offset compatibility that makes the target labelling orderly (`offsetLabel_orderly`).
Grade-one controllers satisfy it for every offset. -/
def Banded (ν : FiniteOffset p) : Prop :=
  ∀ c i, ν.η c = some i → p.scheme.scheme.grade c ≤ i + 1

theorem banded_empty : (empty p).Banded := fun _ _ h => nomatch h

theorem Banded.comap {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) {ν : FiniteOffset q} (hb : ν.Banded) : (ν.comap h).Banded := by
  intro d i hi
  have := hb (mapCell h d) i hi
  rwa [grade_mapCell h d] at this

theorem Banded.extend {q : S α n} {p : S α m} {f : Fin m ↪ Fin n}
    (h : typeMap f q = some p) {ν : FiniteOffset p} (hb : ν.Banded) : (ν.extend h).Banded := by
  intro Xi i hi
  by_cases hd : ∃ d, mapCell h d = Xi
  · obtain ⟨d, rfl⟩ := hd
    rw [extend_η_of_eq h ν rfl] at hi
    rw [grade_mapCell h d]
    exact hb d i hi
  · rw [extend_η_of_notMem h ν hd] at hi
    simp at hi

theorem Banded.extendFresh {q : S α (n + 1)} {p : S α n}
    (h : typeMap (Fin.castSuccEmb : Fin n ↪ Fin (n + 1)) q = some p) {ν : FiniteOffset p}
    (hb : ν.Banded) {σ : Cell q.scheme.scheme} (hσ : q.label σ = ⊤) (k : ℕ)
    (hσg : q.scheme.scheme.grade σ ≤ k + 1) : (ν.extendFresh h σ hσ k).Banded := by
  intro Xi i hi
  by_cases hXi : Xi = σ
  · rw [hXi, extendFresh_η_selected h ν σ hσ k] at hi
    obtain rfl : k = i := Option.some_inj.mp hi
    rw [hXi]
    exact hσg
  · rw [extendFresh_η_of_ne h ν σ hσ k hXi] at hi
    exact Banded.extend h hb Xi i hi

/-- **Orderliness of the target labelling** (Def. 2.3.4), from the band condition: unassigned
cells inherit the source's orderliness; an assigned cell's value `α + (i+1)` has finite part
`i+1 ≥` its grade, so self-visibility does not trigger. -/
theorem offsetLabel_orderly (hα : Order.IsSuccLimit α) {ν : FiniteOffset p}
    (hb : ν.Banded) : Transform.IsOrderly p.scheme.scheme.grade ν.offsetLabel := by
  intro c
  cases hη : ν.η c with
  | none =>
    rw [offsetLabel_of_unassigned hη]
    exact p.respects.orderly c
  | some i =>
    rw [offsetLabel_of_assigned hη]
    have hl : limitPart α = α :=
      le_antisymm (limitPart_le α) (succLimit_le_limitPart hα le_rfl)
    have hfp : finitePart (α + (i + 1 : ℕ)) = i + 1 := by
      conv_lhs => rw [← hl]
      exact finitePart_limitPart_add_nat α (i + 1)
    refine ((extVisibilityReplace_self_iff _ _).mpr
      (Or.inr (Or.inr ⟨α + (i + 1 : ℕ), rfl, ?_⟩))).symm
    rw [hfp]
    exact hb c i hη

/-- **Locality at every controller** from the row law: proper controllers are free
(`RowObligation.of_ne_top`), source-`⊤` controllers are the law.  Together with
`offsetLabel_orderly` this is `RespectsSemantics` minus availability — the isolated exact
residue of the construction (see the section docstring). -/
theorem RowLaw.rowObligation_all {ν : FiniteOffset p} (h : ν.RowLaw)
    (Xi : Cell p.scheme.scheme) : ν.RowObligation Xi := by
  by_cases hXi : p.label Xi = ⊤
  · exact h Xi hXi
  · exact RowObligation.of_ne_top hXi

end FiniteOffset

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.GrowthProlongationInterface
section _Consolidated_002

/-! # The growth continuation obligation, without characteristic compatibility

This interface states only the implication consumed by terminal counting. Its equivalence
with the characteristic-phrased boundary remains in `GrowthProlongationBoundary`, downstream
of the interface. Neither a continuation producer nor expansion uniqueness is assumed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

/-- Lemma 5.5.1 in the paper's operational vocabulary: an infinity anchor
(non-hollowness) plus unbounded top grade produces the next-block expansion. -/
def GrowthAnchorProlongationAt {M : Type w} {rho : Ordinal.{0}}
    (W : KnightRealization (blockStage rho) M) : Prop :=
  (¬ W.IsHollow ∧ W.HasTopGradeGrowth) →
    W.ProlongsToIn IsModelClass (blockStage_le_succ rho)

end VaughtConjecture.Knight

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.PairedTrace
section _Consolidated_003

/-! # The paired provenance trace (#57/#47 terminal boundary — vocabulary)

The pairing vocabulary of the based-Karp extension experiment, graduated to main: the
construction-private relation between two code-matched stopped witnesses whose members are
concrete per-node data — never `HasCommonChart` certificates.  This implements the #178
correction: *provenance constructs the relation; `HasCommonChart` is only a projection*
(`PairedCover.hasCommonChart_sources`).

Provenance: re-homed verbatim (minus the quarantined `HighCandidate` context) from
`VaughtConjecture/Knight/BasedKarp.lean` on `origin/e7/based-karp` (PR #195); the
`exactParent_typeMap` spelling is re-proved from mainline material (it was a one-line
unfolding in `PartialDensity.lean` on `origin/e7/high-candidate`, PR #194).  The supplies
and the compiled equivalence over this vocabulary are `Knight/TraceBoundary.lean`.

## The pairing objects

* `PairedCover` — one node: a common finite arity, one labelled cover of each witness
  (`W₁.LabelledExt` / `W₂.LabelledExt` data, unbundled to share the arity), and the single
  cross-model field `red_eq`: the two labels have EQUAL source reductions (a carrier-free
  stage type at `blockStage 0`).  Target-stage labels are NOT compared — only their
  reductions enter the chart projection, and the witnesses may sit at different stages.
* `PairedStep` — one trace letter: ONE shared embedding under which both covers restrict to
  the previous node, tuples and labels.  The label restrictions are DERIVED data:
  `PairedStep.ofEmb` shows exact parent consistency of the two witnesses reconstructs them
  from the tuple restrictions alone, so the genuine step datum is the shared embedding.
* `PairedTrace` — the construction-private provenance word: the reflexive-transitive
  data-carrying closure of `PairedStep` from a seed node.  `PairedTrace.seed_le` projects the
  composite shared embedding (every traced node carries the seed as a matched face);
  `PairedTrace.swap` mirrors a trace (back = symmetry, as the producer-word design demands).
* Seeding (`exists_pairedSeed_of_code_matched`): two stopped receipts with EQUAL COMPLETE
  codes (`StopCode`: run level, cutoff, both source labels, `⊤`-witness) seed the relation —
  the receipt face pair and copy pair, matched by code equality through the literal
  `reduct_base` links, with the shared embedding `Fin.castSuccEmb` between them.  Membership
  is by construction only; no `HasCommonChart` premise anywhere.

## The unconditional transfer content

`red_agree_on_base`: for ANY evaluated right cover extending a node's right occurrence along
the shared embedding, its source reduction agrees with the left cover's on EVERY base-face
cell — exact parent consistency of both witnesses plus the node's `red_eq`.  Whatever
residual transfer question is asked of a paired trace (`Knight/TraceBoundary.lean`) is
therefore confined to the label cells meeting the FRESH coordinates.

**Mainline placement**: this module is deliberately NOT root-exported (the
`TopProduction`/`StoppedReceipt` precedent): it is construction-facing vocabulary, imported
by `Knight/TraceBoundary.lean`.  It imports only mainline modules.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

/-- Exact parent consistency, `typeMap`-spelled (the tower's `pull` is `typeMap`,
definitionally).  Re-proved from the mainline definition; the original one-liner is
`PartialDensity.lean` on `origin/e7/high-candidate` (PR #194). -/
theorem exactParent_typeMap {γ : LimitStage} {M : Type w} {B : KnightRealization γ M}
    (hB : B.IsExactParentConsistent) {n k : ℕ} (t : Fin n ↪ M) (q : S γ.1 n)
    (f : Fin k ↪ Fin n) (hq : B.eval t = some q) : B.eval (f.trans t) = typeMap f q :=
  hB t q f hq

/-! ### The paired node: two labelled covers with equal source reductions -/

/-- **One node of the paired provenance trace**: a labelled cover of each witness at one
common finite arity, whose labels have EQUAL source reductions — the single cross-model
field, a carrier-free stage type at the base stage.  Target-stage labels are never compared
(the witnesses may even sit at different stages); everything the chart projection consumes
is the shared reduction.  Membership in the pairing relation is by construction
(`PairedTrace`), never by `HasCommonChart` — the chart certificate is the PROJECTION
`hasCommonChart_sources`. -/
structure PairedCover {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
    (hβ₁ : blockStage 0 ≤ β₁) (hβ₂ : blockStage 0 ≤ β₂)
    (W₁ : KnightRealization β₁ M₁) (W₂ : KnightRealization β₂ M₂) where
  /-- The common finite arity of the two covers. -/
  arity : ℕ
  /-- The left occurrence. -/
  tuple₁ : Fin arity ↪ M₁
  /-- The right occurrence. -/
  tuple₂ : Fin arity ↪ M₂
  /-- The left target-stage label. -/
  type₁ : S β₁.1 arity
  /-- The right target-stage label. -/
  type₂ : S β₂.1 arity
  /-- The left cover is actually evaluated in the left witness. -/
  eval₁ : W₁.eval tuple₁ = some type₁
  /-- The right cover is actually evaluated in the right witness. -/
  eval₂ : W₂.eval tuple₂ = some type₂
  /-- **The matching field**: the two labels have equal source reductions. -/
  red_eq : reduceType (blockStage 0).2 hβ₁ type₁ = reduceType (blockStage 0).2 hβ₂ type₂

namespace PairedCover

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}

/-- The left cover, as a labelled cover of the left witness. -/
def left (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : W₁.LabelledExt :=
  ⟨nd.arity, nd.tuple₁, nd.type₁, nd.eval₁⟩

/-- The right cover, as a labelled cover of the right witness. -/
def right (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : W₂.LabelledExt :=
  ⟨nd.arity, nd.tuple₂, nd.type₂, nd.eval₂⟩

/-- The shared source label of the node — the common reduction. -/
noncomputable def sourceType (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : S (blockStage 0).1 nd.arity :=
  reduceType (blockStage 0).2 hβ₁ nd.type₁

/-- The shared source label read from the right side. -/
theorem sourceType_eq_right (nd : PairedCover hβ₁ hβ₂ W₁ W₂) :
    nd.sourceType = reduceType (blockStage 0).2 hβ₂ nd.type₂ :=
  nd.red_eq

/-- The left source realizes the shared source label over the left occurrence — read
through the literal reduct link. -/
theorem source_eval₁ (nd : PairedCover hβ₁ hβ₂ W₁ W₂) (hred₁ : W₁.reduct hβ₁ = R₁) :
    R₁.eval nd.tuple₁ = some nd.sourceType := by
  rw [← hred₁, Realization.reduct_eval, nd.eval₁]; rfl

/-- The right source realizes the SAME shared source label over the right occurrence. -/
theorem source_eval₂ (nd : PairedCover hβ₁ hβ₂ W₁ W₂) (hred₂ : W₂.reduct hβ₂ = R₂) :
    R₂.eval nd.tuple₂ = some nd.sourceType := by
  rw [← hred₂, Realization.reduct_eval, nd.eval₂, sourceType_eq_right]; rfl

/-- **The chart projection** — a theorem about paired nodes, never a premise: the two
source occurrences carry one common full chart, the shared source label. -/
theorem hasCommonChart_sources (nd : PairedCover hβ₁ hβ₂ W₁ W₂)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂) :
    HasCommonChart R₁ R₂ nd.tuple₁ nd.tuple₂ :=
  hasCommonChart_of_eval_eq_some (nd.source_eval₁ hred₁) (nd.source_eval₂ hred₂)

/-- The mirrored node: back is symmetry. -/
def swap (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : PairedCover hβ₂ hβ₁ W₂ W₁ :=
  ⟨nd.arity, nd.tuple₂, nd.tuple₁, nd.type₂, nd.type₁, nd.eval₂, nd.eval₁, nd.red_eq.symm⟩

@[simp] theorem swap_swap (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : nd.swap.swap = nd := rfl

@[simp] theorem swap_arity (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : nd.swap.arity = nd.arity := rfl

@[simp] theorem swap_tuple₁ (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : nd.swap.tuple₁ = nd.tuple₂ :=
  rfl

@[simp] theorem swap_tuple₂ (nd : PairedCover hβ₁ hβ₂ W₁ W₂) : nd.swap.tuple₂ = nd.tuple₁ :=
  rfl

end PairedCover

/-! ### The paired step and the provenance trace -/

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}

/-- **One trace letter**: both covers of the new node restrict to the old node under ONE
shared embedding — tuples and labels.  The genuine datum is the shared embedding: the label
restrictions are reconstructed from the tuple restrictions by exact parent consistency
(`ofEmb`), and each side separately is the labelled-cover order of its witness (`left_le` /
`right_le`). -/
structure PairedStep (nd nd' : PairedCover hβ₁ hβ₂ W₁ W₂) where
  /-- The shared embedding of the old node into the new. -/
  emb : Fin nd.arity ↪ Fin nd'.arity
  /-- The left tuples restrict. -/
  trans₁ : emb.trans nd'.tuple₁ = nd.tuple₁
  /-- The left labels restrict. -/
  map₁ : typeMap emb nd'.type₁ = some nd.type₁
  /-- The right tuples restrict — along the SAME embedding. -/
  trans₂ : emb.trans nd'.tuple₂ = nd.tuple₂
  /-- The right labels restrict — along the SAME embedding. -/
  map₂ : typeMap emb nd'.type₂ = some nd.type₂

namespace PairedStep

variable {nd nd' : PairedCover hβ₁ hβ₂ W₁ W₂}

/-- The left projection of a step is the labelled-cover order of the left witness. -/
theorem left_le (st : PairedStep nd nd') : nd.left ≤ nd'.left :=
  ⟨st.emb, st.trans₁, st.map₁⟩

/-- The right projection of a step is the labelled-cover order of the right witness. -/
theorem right_le (st : PairedStep nd nd') : nd.right ≤ nd'.right :=
  ⟨st.emb, st.trans₂, st.map₂⟩

/-- **The label restrictions are derived data**: exact parent consistency of the two
witnesses reconstructs `map₁`/`map₂` from the tuple restrictions alone — the genuine step
datum is the shared embedding.  (In particular target-stage label MATCHING is never a step
obligation.) -/
def ofEmb (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    (emb : Fin nd.arity ↪ Fin nd'.arity) (h₁ : emb.trans nd'.tuple₁ = nd.tuple₁)
    (h₂ : emb.trans nd'.tuple₂ = nd.tuple₂) : PairedStep nd nd' where
  emb := emb
  trans₁ := h₁
  map₁ := by
    have h := exactParent_typeMap hW₁c nd'.tuple₁ nd'.type₁ emb nd'.eval₁
    rw [h₁, nd.eval₁] at h
    exact h.symm
  trans₂ := h₂
  map₂ := by
    have h := exactParent_typeMap hW₂c nd'.tuple₂ nd'.type₂ emb nd'.eval₂
    rw [h₂, nd.eval₂] at h
    exact h.symm

/-- The mirrored step. -/
def swap (st : PairedStep nd nd') : PairedStep nd.swap nd'.swap :=
  ⟨st.emb, st.trans₂, st.map₂, st.trans₁, st.map₁⟩

end PairedStep

/-- **The provenance trace** — the construction-private pairing relation, data-carrying:
the reflexive-transitive closure of `PairedStep` from a seed node.  Each letter records the
appended node and its shared embedding; nothing existential is stored, so the trace survives
elimination and is exactly the State a producer-word/`ExtensionPresentation` packaging
consumes.  Membership is by construction only. -/
inductive PairedTrace (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    PairedCover hβ₁ hβ₂ W₁ W₂ → Type (max 1 w) where
  /-- The seed is traced. -/
  | refl : PairedTrace s s
  /-- Append one paired step. -/
  | step {a b : PairedCover hβ₁ hβ₂ W₁ W₂} :
      PairedTrace s a → PairedStep a b → PairedTrace s b

namespace PairedTrace

variable {s : PairedCover hβ₁ hβ₂ W₁ W₂}

/-- The mirrored trace: back is symmetry of the construction. -/
def swap : ∀ {nd : PairedCover hβ₁ hβ₂ W₁ W₂},
    PairedTrace s nd → PairedTrace s.swap nd.swap
  | _, .refl => .refl
  | _, .step tr st => .step tr.swap st.swap

/-- **Provenance projection**: every traced node carries the seed as a matched face under
ONE composite shared embedding — tuples and labels, both sides. -/
theorem seed_le {nd : PairedCover hβ₁ hβ₂ W₁ W₂} (tr : PairedTrace s nd) :
    ∃ f : Fin s.arity ↪ Fin nd.arity,
      f.trans nd.tuple₁ = s.tuple₁ ∧ f.trans nd.tuple₂ = s.tuple₂ ∧
      typeMap f nd.type₁ = some s.type₁ ∧ typeMap f nd.type₂ = some s.type₂ := by
  induction tr with
  | refl =>
    exact ⟨Function.Embedding.refl _, Function.Embedding.refl_trans _,
      Function.Embedding.refl_trans _, typeMap_refl _, typeMap_refl _⟩
  | step tr st ih =>
    obtain ⟨f, hf₁, hf₂, hm₁, hm₂⟩ := ih
    refine ⟨f.trans st.emb, ?_, ?_, ?_, ?_⟩
    · rw [Function.Embedding.trans_assoc, st.trans₁]; exact hf₁
    · rw [Function.Embedding.trans_assoc, st.trans₂]; exact hf₂
    · rw [← typeMap_trans f st.emb _ _ st.map₁]; exact hm₁
    · rw [← typeMap_trans f st.emb _ _ st.map₂]; exact hm₂

end PairedTrace

/-! ### Base-face pinning: the unconditional half of any transfer -/

/-- **Base-face pinning, unconditional**: for ANY evaluated right cover extending the
node's right occurrence along the shared embedding, its source reduction agrees with the
left cover's on EVERY base-face cell (`typeMap` along the shared embedding) — exact parent
consistency of both witnesses plus the node's `red_eq`.  Any residual transfer question over
a paired trace (`Knight/TraceBoundary.lean`) is therefore confined to the cells meeting the
fresh coordinates. -/
theorem red_agree_on_base (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) (nd : PairedCover hβ₁ hβ₂ W₁ W₂) {k : ℕ}
    {f : Fin nd.arity ↪ Fin k} {t : Fin k ↪ M₁} {T : S β₁.1 k}
    (h₁ : f.trans t = nd.tuple₁) (hT : W₁.eval t = some T)
    {t' : Fin k ↪ M₂} {T' : S β₂.1 k}
    (h₂ : f.trans t' = nd.tuple₂) (hT' : W₂.eval t' = some T') :
    typeMap f (reduceType (blockStage 0).2 hβ₂ T')
      = typeMap f (reduceType (blockStage 0).2 hβ₁ T) := by
  have hm₁ : typeMap f T = some nd.type₁ := by
    have h := exactParent_typeMap hW₁c t T f hT
    rw [h₁, nd.eval₁] at h
    exact h.symm
  have hm₂ : typeMap f T' = some nd.type₂ := by
    have h := exactParent_typeMap hW₂c t' T' f hT'
    rw [h₂, nd.eval₂] at h
    exact h.symm
  calc typeMap f (reduceType (blockStage 0).2 hβ₂ T')
      = (typeMap f T').map (reduceType (blockStage 0).2 hβ₂) :=
        typeMap_reduceType_comm (blockStage 0).2 hβ₂ f T'
    _ = some (reduceType (blockStage 0).2 hβ₂ nd.type₂) := by rw [hm₂]; rfl
    _ = some (reduceType (blockStage 0).2 hβ₁ nd.type₁) := congrArg some nd.red_eq.symm
    _ = (typeMap f T).map (reduceType (blockStage 0).2 hβ₁) := by rw [hm₁]; rfl
    _ = typeMap f (reduceType (blockStage 0).2 hβ₁ T) :=
        (typeMap_reduceType_comm (blockStage 0).2 hβ₁ f T).symm

end KnightRealization
end VaughtConjecture.Knight

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.ProvisionalUniqueness
section _Consolidated_004

/-! # Lemma 5.3.2: band-index independence, and functionality of `p⁺`

Knight's Lemma 5.3.2: clause 2.(b) of
Def. 5.3.1 is well defined — the band index `i` with `E(Θ)(Ξ) = E(Θ)(Ξ) ⊔⁺_{K^p} i` does not
depend on the witnessing full-scope `∞`-cell `Θ` of grade `K^p`.

**The argument in the faithful relation.**  Let `Θ, Θ'` be two witnesses, `a := E(Θ)(Ξ)`,
`a' := E(Θ')(Ξ)`, `K := K^p`.  Consistency of the rows (Def. 2.5.12) makes `E(Θ')` respect the
semantics on its lower set, so locality at `Θ` gives `E(Θ) ⇒ min(E(Θ') ∘ incl, E(Θ')(Θ))` with
witnesses `g, σ`.  Reading it at `Θ` shows `x := E(Θ')(Θ) ≤ g K`; reading it at `Ξ` gives
`min(a', x) = min(σ a, g (grade Ξ))`.  Failure of clause 2.(a) at `Σ := Θ'`, with `E(Θ)(Θ')`
self-visible at `K` by orderliness, gives `a < E(Θ)(Θ')`; symmetrically `a' < x`.  Hence
`a' = min(σ a, g (grade Ξ))`, and since `a' < x ≤ g K ≤ g (grade Ξ)` (`g` antitone), `a' = σ a`
with `σ a ≤ g K`.  Clause 5 of `⇒` then transports the band replacement at `K`:
`a' = σ a = σ (a ⊔⁺_K i) = σ a ⊔⁺_K i = a' ⊔⁺_K i`, so `i` is the finite part of `a'`, which is
also `i'`.

* `ProvisionalBand.unique` — Lemma 5.3.2.
* `IsProvisionalValue.unique` — Def. 5.3.1 is single-valued.
* `isProvisionalValue_iff` — `someProvisionalValue` computes THE provisional value.

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

namespace StageType

variable {α : Ordinal.{0}} {n : ℕ}

/-- A band witness reads the band index off the finite part of an ordinal row value below the
threshold (extracted from `ProvisionalBand.lt_topGrade`). -/
theorem ProvisionalBand.exists_ordinal {p : S α n} {Xi : Cell p.scheme.scheme} {i : ℕ}
    (htop : p.label Xi = ⊤) (hcap : ¬ p.ProvisionalCap Xi)
    {Θ : Cell p.scheme.scheme} (hXiΘ : GradedLe (p.scheme.scheme.cell Xi) (p.scheme.scheme.cell Θ))
    (hsc : p.scheme.scheme.scope Θ = Finset.univ) (hgr : p.scheme.scheme.grade Θ = p.topGrade)
    (hΘtop : p.label Θ = ⊤)
    (heq : p.scheme.rows.E Θ ⟨Xi, hXiΘ⟩ =
      extVisibilityReplace (p.scheme.rows.E Θ ⟨Xi, hXiΘ⟩) p.topGrade i) :
    ∃ β : Ordinal.{0}, p.scheme.rows.E Θ ⟨Xi, hXiΘ⟩ = ofOrd β ∧
      finitePart β < p.topGrade ∧ i = finitePart β := by
  have hnotself :
      extVisibilityReplace (p.scheme.rows.E Θ ⟨Xi, hXiΘ⟩) p.topGrade p.topGrade ≠
        p.scheme.rows.E Θ ⟨Xi, hXiΘ⟩ := fun hself =>
    hcap ⟨Θ, hXiΘ, ⟨Xi, hXiΘ⟩, hsc, hgr, hΘtop, htop, le_of_eq hself⟩
  rcases ExtOrd.cases (p.scheme.rows.E Θ ⟨Xi, hXiΘ⟩) with hbot | htop' | ⟨β, hβ⟩
  · rw [hbot] at hnotself
    exact absurd rfl hnotself
  · rw [htop'] at hnotself
    exact absurd rfl hnotself
  · rw [hβ, extVisibilityReplace_ofOrd] at hnotself heq
    have hfp : finitePart β < p.topGrade := by
      by_contra hge
      exact hnotself (congrArg ofOrd ((visibilityReplace_self_iff β _).mpr (not_lt.mp hge)))
    have hβeq : β = limitPart β + (i : Ordinal) := by
      have h0 := ofOrd_inj.mp heq
      unfold visibilityReplace ordinalReplace at h0
      rwa [ite_eq_left hfp] at h0
    have hcast : (i : Ordinal.{0}) = (finitePart β : Ordinal.{0}) :=
      add_left_cancel (hβeq.symm.trans (decomposition β).symm)
    exact ⟨β, hβ, hfp, by exact_mod_cast hcast⟩

/-- Under `¬` clause 2.(a), the row of a witness `Θ` at `Ξ` lies strictly below its value at
any other witness `Θ'` (orderliness makes `E(Θ)(Θ')` self-visible at `K^p`). -/
theorem row_lt_of_not_cap {p : S α n} {Xi : Cell p.scheme.scheme}
    (hcap : ¬ p.ProvisionalCap Xi)
    {Θ Θ' : Cell p.scheme.scheme}
    (hXiΘ : GradedLe (p.scheme.scheme.cell Xi) (p.scheme.scheme.cell Θ))
    (hΘ'Θ : GradedLe (p.scheme.scheme.cell Θ') (p.scheme.scheme.cell Θ))
    (hsc : p.scheme.scheme.scope Θ = Finset.univ) (hgr : p.scheme.scheme.grade Θ = p.topGrade)
    (hΘtop : p.label Θ = ⊤) (hgr' : p.scheme.scheme.grade Θ' = p.topGrade)
    (hΘ'top : p.label Θ' = ⊤) :
    p.scheme.rows.E Θ ⟨Xi, hXiΘ⟩ < p.scheme.rows.E Θ ⟨Θ', hΘ'Θ⟩ := by
  by_contra hle
  have hle' : p.scheme.rows.E Θ ⟨Θ', hΘ'Θ⟩ ≤ p.scheme.rows.E Θ ⟨Xi, hXiΘ⟩ := not_lt.mp hle
  have hself := p.scheme.rows.orderly Θ ⟨Θ', hΘ'Θ⟩
  change p.scheme.rows.E Θ ⟨Θ', hΘ'Θ⟩ =
    extVisibilityReplace (p.scheme.rows.E Θ ⟨Θ', hΘ'Θ⟩)
      (p.scheme.scheme.grade Θ') (p.scheme.scheme.grade Θ') at hself
  rw [hgr'] at hself
  exact hcap ⟨Θ, hXiΘ, ⟨Θ', hΘ'Θ⟩, hsc, hgr, hΘtop, hΘ'top, hself ▸ hle'⟩

/-- **Lemma 5.3.2**: the band index of clause 2.(b) does not depend on the witness. -/
theorem ProvisionalBand.unique {p : S α n} {Xi : Cell p.scheme.scheme}
    (htop : p.label Xi = ⊤) (hcap : ¬ p.ProvisionalCap Xi) {i i' : ℕ}
    (h : p.ProvisionalBand Xi i) (h' : p.ProvisionalBand Xi i') : i = i' := by
  obtain ⟨Θ, hXiΘ, hsc, hgr, hΘtop, heq⟩ := h
  obtain ⟨Θ', hXiΘ', hsc', hgr', hΘ'top, heq'⟩ := h'
  -- the two witnesses lie below each other (same graded index)
  have hΘ'Θ : GradedLe (p.scheme.scheme.cell Θ') (p.scheme.scheme.cell Θ) := by
    refine ⟨?_, ?_⟩
    · change p.scheme.scheme.scope Θ' ⊆ p.scheme.scheme.scope Θ
      rw [hsc]
      exact Finset.subset_univ _
    · change p.scheme.scheme.grade Θ' ≤ p.scheme.scheme.grade Θ
      rw [hgr, hgr']
  have hΘΘ' : GradedLe (p.scheme.scheme.cell Θ) (p.scheme.scheme.cell Θ') := by
    refine ⟨?_, ?_⟩
    · change p.scheme.scheme.scope Θ ⊆ p.scheme.scheme.scope Θ'
      rw [hsc']
      exact Finset.subset_univ _
    · change p.scheme.scheme.grade Θ ≤ p.scheme.scheme.grade Θ'
      rw [hgr, hgr']
  set K := p.topGrade with hK
  set a := p.scheme.rows.E Θ ⟨Xi, hXiΘ⟩ with ha
  set a' := p.scheme.rows.E Θ' ⟨Xi, hXiΘ'⟩ with ha'
  set x := p.scheme.rows.E Θ' ⟨Θ, hΘΘ'⟩ with hx
  -- strict comparisons from ¬ clause 2.(a)
  have ha'x : a' < x := row_lt_of_not_cap hcap hXiΘ' hΘΘ' hsc' hgr' hΘ'top hgr hΘtop
  -- locality of the row E(Θ') at Θ
  obtain ⟨g, σ, hganti, -, -, -, hσ5, hloc⟩ :=
    (p.scheme.consistent Θ').locality ⟨Θ, hΘΘ'⟩
  have hlocΘ := hloc ⟨Θ, GradedLe.refl _⟩
  have hlocΞ := hloc ⟨Xi, hXiΘ⟩
  change min (p.scheme.rows.E Θ' ⟨Θ, _⟩) x = min (σ (p.scheme.rows.E Θ ⟨Θ, _⟩))
    (g (p.scheme.scheme.grade Θ)) at hlocΘ
  change min (p.scheme.rows.E Θ' ⟨Xi, _⟩) x = min (σ a) (g (p.scheme.scheme.grade Xi)) at hlocΞ
  have hxle : x ≤ g K := by
    have : min x x = min (σ (p.scheme.rows.E Θ ⟨Θ, GradedLe.refl _⟩)) (g K) := by
      rw [← hgr]
      exact hlocΘ
    rw [min_self] at this
    rw [this]
    exact min_le_right _ _
  have hgradeXi : p.scheme.scheme.grade Xi ≤ K := by
    have h2 : p.scheme.scheme.grade Xi ≤ p.scheme.scheme.grade Θ := hXiΘ.2
    rw [hgr] at h2
    exact h2
  have hgle : g K ≤ g (p.scheme.scheme.grade Xi) := by
    rcases hgradeXi.lt_or_eq with hlt | heqg
    · exact hganti _ _ hlt
    · rw [heqg]
  have hmin : min a' x = a' := min_eq_left ha'x.le
  rw [hmin] at hlocΞ
  -- a' < g (grade Ξ), so the right-hand minimum is σ a
  have ha'g : a' < g (p.scheme.scheme.grade Xi) := lt_of_lt_of_le ha'x (hxle.trans hgle)
  have ha'σ : a' = σ a := by
    rcases le_total (σ a) (g (p.scheme.scheme.grade Xi)) with hle | hle
    · rw [min_eq_left hle] at hlocΞ
      exact hlocΞ
    · rw [min_eq_right hle] at hlocΞ
      exact absurd hlocΞ ha'g.ne
  have hσaK : σ a ≤ g K := ha'σ ▸ (ha'x.le.trans hxle)
  -- clause 5 transports the band replacement at K
  obtain ⟨β, hβ, hfp, hi⟩ := ProvisionalBand.exists_ordinal htop hcap hXiΘ hsc hgr hΘtop heq
  obtain ⟨β', hβ', hfp', hi'⟩ :=
    ProvisionalBand.exists_ordinal htop hcap hXiΘ' hsc' hgr' hΘ'top heq'
  have hiK : i ≤ K := (hi ▸ hfp).le
  have h5 := hσ5 a K hσaK i hiK
  rw [← heq] at h5
  -- h5 : σ a = extVisibilityReplace (σ a) K i
  have hβ'' : a' = ofOrd β' := hβ'
  rw [← ha'σ, hβ'', extVisibilityReplace_ofOrd] at h5
  have hβ'eq : β' = limitPart β' + (i : Ordinal) := by
    have h0 := ofOrd_inj.mp h5
    unfold visibilityReplace ordinalReplace at h0
    rwa [ite_eq_left hfp'] at h0
  have hcast : (i : Ordinal.{0}) = (finitePart β' : Ordinal.{0}) :=
    add_left_cancel (hβ'eq.symm.trans (decomposition β').symm)
  have : i = finitePart β' := by exact_mod_cast hcast
  omega

/-- **Def. 5.3.1 is single-valued**: any two provisional values of a cell agree. -/
theorem IsProvisionalValue.unique {p : S α n} {Xi : Cell p.scheme.scheme} {v v' : ExtOrd}
    (h : p.IsProvisionalValue Xi v) (h' : p.IsProvisionalValue Xi v') : v = v' := by
  rcases h with ⟨hne, rfl⟩ | ⟨htop, hcap, rfl⟩ | ⟨htop, hcap, i, hband, rfl⟩ <;>
    rcases h' with ⟨hne', rfl⟩ | ⟨htop', hcap', rfl⟩ | ⟨htop', hcap', i', hband', rfl⟩
  · rfl
  · exact absurd htop' hne
  · exact absurd htop' hne
  · exact absurd htop hne'
  · rfl
  · exact absurd hcap hcap'
  · exact absurd htop hne'
  · exact absurd hcap' hcap
  · rw [ProvisionalBand.unique htop hcap hband hband']

/-- **The chooser computes the provisional value.** -/
theorem isProvisionalValue_iff {p : S α n} {Xi : Cell p.scheme.scheme} {v : ExtOrd} :
    p.IsProvisionalValue Xi v ↔ v = p.someProvisionalValue Xi :=
  ⟨fun h => h.unique (isProvisionalValue_someProvisionalValue p Xi),
    fun h => h ▸ isProvisionalValue_someProvisionalValue p Xi⟩

end StageType

end VaughtConjecture.Knight

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.TerminalBase
section _Consolidated_005

/-! # Terminal models: the low-level definitions

`TerminalModel`, the terminal setoid and classes, the block-zero lift, and the reduct map to
the counted classes — extracted from `TerminalClassBound.lean` so that the rank spine can
speak about terminal models without the receipt/Zorn cone.  The surjection onto the counted
classes (linked terminal totality) and the spectrum bounds stay behind in
`TerminalClassBound.lean`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization Cardinal

/-- The terminal models at block `ρ` on `ℕ`. -/
abbrev TerminalModel (ρ : Ordinal.{0}) : Type 1 :=
  {W : KnightRealization (blockStage ρ) ℕ //
    W.IsModel ∧ W.NoProlongationToIn IsModelClass (blockStage_le_succ ρ)}

/-- Terminal models up to isomorphism. -/
noncomputable def terminalSetoid (ρ : Ordinal.{0}) : Setoid (TerminalModel ρ) :=
  (Realization.isoSetoid knightTower (blockStage ρ) ℕ).comap Subtype.val

/-- **The terminal classes at block `ρ`.** -/
abbrev TerminalClass (ρ : Ordinal.{0}) : Type 1 := Quotient (terminalSetoid ρ)

theorem omegaStage_le_blockStage_zero : omegaStage ≤ blockStage 0 :=
  le_of_eq blockStage_zero.symm

/-- Lift a block-`0` realization back to the counted stage (the stages are equal; the
reduct along the equality changes no label). -/
noncomputable def liftBlockZero (W₀ : KnightRealization (blockStage 0) ℕ) :
    KnightRealization omegaStage ℕ :=
  W₀.reduct omegaStage_le_blockStage_zero

theorem liftBlockZero_reduct (R : KnightRealization omegaStage ℕ) :
    liftBlockZero (R.reduct blockStage_zero_le_omegaStage) = R := by
  unfold liftBlockZero
  rw [Realization.reduct_reduct]
  exact Realization.reduct_refl R

/-- The counted model underlying a terminal model: reduct to block `0`, lifted. -/
noncomputable def TerminalModel.toNatModel {ρ : Ordinal.{0}} (W : TerminalModel ρ) :
    KnightNatModel :=
  ⟨liftBlockZero (W.1.reduct (blockStage_zero_le ρ)),
    (W.2.1.reduct (blockStage_zero_le ρ)).reduct omegaStage_le_blockStage_zero⟩

/-- Isomorphic terminal models have isomorphic underlying counted models. -/
theorem TerminalModel.toNatModel_iso {ρ : Ordinal.{0}} {W W' : TerminalModel ρ}
    (h : (terminalSetoid ρ).r W W') : knightModelSetoid.r W.toNatModel W'.toNatModel := by
  obtain ⟨i⟩ := h
  exact ⟨(i.reduct (blockStage_zero_le ρ)).reduct omegaStage_le_blockStage_zero⟩

/-- **Reduct on classes**: the terminal classes at block `ρ` map to the counted classes. -/
noncomputable def terminalToClass (ρ : Ordinal.{0}) :
    TerminalClass ρ → Quotient knightModelSetoid :=
  Quotient.lift (fun W => Quotient.mk knightModelSetoid W.toNatModel)
    (fun _ _ h => Quotient.sound (TerminalModel.toNatModel_iso h))

/-- Stage types are countable at every countable block. -/
theorem countable_S_blockStage {ρ : Ordinal.{0}} (hρ : ρ < (Cardinal.aleph 1).ord) (n : ℕ) :
    Countable (S (blockStage ρ).1 n) :=
  StageType.countable_S
    (Cardinal.lt_aleph_one_iff.mp (Cardinal.lt_ord.mp (blockLevel_lt_ord_aleph_one hρ))) n

/-- Countable models occur at an unbounded set of countable block indices. -/
def CofinalHighStageModels : Prop :=
  ∀ δ : Ordinal.{0}, δ < (Cardinal.aleph 1).ord →
    ∃ β : Ordinal.{0}, δ < β ∧ β < (Cardinal.aleph 1).ord ∧
      ∃ W : KnightRealization (blockStage β) ℕ, W.IsModel

end VaughtConjecture.Knight

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CountableTerminalFibres
section _Consolidated_006

/-! # The neutral terminal-fibre countability interface

The upper-bound target, independent of any particular counting producer or
cardinal/perfect-set application. The original `FinalHandoff` import reexports it.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight
open Cardinal

/-- **Neutral per-rank fibre countability** — the actual upper-bound output.  Both the
quotient-local chain route and any alternative route (e.g. a failure-rooted receiver) land
here. -/
def CountableTerminalFibres : Prop :=
  ∀ ρ : Ordinal.{0}, ρ < (Cardinal.aleph 1).ord → #(TerminalClass ρ) ≤ Cardinal.aleph0

end VaughtConjecture.Knight

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.TopGradeDichotomy
section _Consolidated_007

/-! # Top-grade growth or eventual constancy

The order-theoretic half of the top-grade split used in Cor. 5.3.8: on the directed
labelled-cover poset the monotone top grade either grows cofinally (`HasTopGradeGrowth`) or is
constant on a coinitial tail (`hasTopGradeGrowth_or_coinitial_constant`).  Uses only
directedness and monotonicity of `topGrade`.  The semantic bridge — growth excludes finite
characteristic arity; a coinitial constant top grade `K` gives characteristic arity `K` — is
the next lane.

Construction-private (not root-exported).  Reviewer probe (2026-09-03), graduated.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

variable {alpha : LimitStage} {M : Type w} {R : KnightRealization alpha M}

/-- The monotone natural-valued top grade on the directed labelled-cover poset either grows
cofinally or is constant on a coinitial tail.  This is the order-theoretic half of the
top-grade split used in Cor. 5.3.8. -/
theorem KnightRealization.hasTopGradeGrowth_or_coinitial_constant
    (hcons : R.IsExactParentConsistent) (hcov : R.IsInitialSegmentCovering) :
    R.HasTopGradeGrowth ∨
      ∃ K : ℕ, IsCoinitial {x : R.LabelledExt | x.type.topGrade = K} := by
  let := KnightRealization.nonempty_labelledExt hcov
  let := labelledExt_isDirectedOrder hcons hcov
  rcases DirectedNat.eventually_constant_or_tendsto
      (f := fun x : R.LabelledExt => x.type.topGrade)
      (fun _ _ h => LabelledExt.topGrade_mono h) with ⟨K, hK⟩ | hg
  · exact Or.inr ⟨K, (isCoinitial_iff_eventually hcons hcov _).mpr hK⟩
  · left
    intro K x
    obtain ⟨y, hy⟩ := Filter.tendsto_atTop_atTop.mp hg (K + 1)
    obtain ⟨z, hxz, hyz⟩ := exists_ge_ge x y
    exact ⟨z, hy z hyz, hxz⟩

/-- Model-facing compatibility wrapper. -/
theorem KnightRealization.IsModel.hasTopGradeGrowth_or_coinitial_constant
    (hR : R.IsModel) :
    R.HasTopGradeGrowth ∨ ∃ K : ℕ, IsCoinitial {x : R.LabelledExt | x.type.topGrade = K} :=
  KnightRealization.hasTopGradeGrowth_or_coinitial_constant hR.consistent hR.covering

end VaughtConjecture.Knight

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.TopWitness
section _Consolidated_008

/-! # The source `⊤`-flag and its production from certified prolongability (#47)

The forward half of the progress-or-stop branch of #47, lowered out of the rank layer so the
producer (`Knight/SelfCopyProducer.lean`, #42) can consume it without reaching `Knight/Rank`:

* `KnightRealization.SourceTopProduction` — the supplied `⊤`-flag obligation of the
  finite-block step (#42/#151), as a predicate on the source: over every labelled source
  tuple, a one-point extension carrying an `∞` cell of full grade is realized.

* `KnightRealization.sourceTopProduction_of_prolongsToIn` — certified prolongability
  produces the flag, by the three-move route: same-carrier normalization
  (`prolongsToIn_isModelClass_iff_on`), high-grade dominance of the normalized target at
  `γ = A₀` (clause (4)(c) of Def. 3.2.1), and the forcing certificate
  (`truncExt_eq_top_of_ge`) under reduction.

The contrapositive (`noProlongationToIn_of_not_sourceTopProduction`) and the stopping-rank
corollaries (`HasFailure`, `stopRank = 0`) remain in `Knight/TopProduction.lean`, which
legitimately imports the rank layer they are about.  This module imports only the
normalization layer and the reduct-of-a-model layer (the same boundary as
`Knight/EndogenousExtension.lean`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower Value ExtOrd

universe w

namespace KnightRealization

variable {A₀ : LimitStage} {M : Type w}

/-- **The `⊤`-flag production** (the FIRST unresolved producer obligation of the #146
verdict, isolated as supplied data): over every labelled source tuple, the source realizes
a one-point extension carrying an `∞` cell of full grade.  No compiled clause of
`IsModel` produces this (clauses (4)(b)/(c) bound their witnesses only from below by
ordinals `< α`, and a witness may always be proper); by the forcing certificate it cannot
be replaced by row construction on the target side.  It is exactly the block-level form of
the flag `step_highGradeDominance_topFlagged` consumes pointwise. -/
def SourceTopProduction (Rs : KnightRealization A₀ M) : Prop :=
  ∀ {k : ℕ} (e : Fin k ↪ M) (s : S A₀.1 k), Rs.eval e = some s →
    ∃ (z : M) (hz : z ∉ Set.range e) (s' : S A₀.1 (k + 1)),
      Rs.eval (snoc e z hz) = some s' ∧
      ∃ Sig : Cell s'.scheme.scheme, s'.scheme.scheme.grade Sig = k + 1 ∧
        s'.label Sig = ⊤

variable {Rs : KnightRealization A₀ M}

/-- **Certified prolongability produces the `⊤`-flag** (#47, progress branch): if `Rs`
prolongs through actual models to a strictly higher limit stage `B`, then over every
labelled source tuple the source realizes a one-point extension carrying an `∞` cell of
full grade.  Same-carrier normalization + high-grade dominance at `γ = A₀` + the forcing
certificate `truncExt_eq_top_of_ge`. -/
theorem sourceTopProduction_of_prolongsToIn {B : LimitStage} (hlt : A₀ < B)
    (hp : Rs.ProlongsToIn IsModelClass hlt.le) : Rs.SourceTopProduction := by
  -- 1. Normalize to a literal fixed-carrier reduct: an actual model on `M` itself.
  obtain ⟨R', hR', hred⟩ := (prolongsToIn_isModelClass_iff_on Rs hlt.le).mp hp
  intro k e s hs
  -- Lift the source label to a target label.
  have hs' : (R'.reduct hlt.le).eval e = some s := by rw [hred]; exact hs
  obtain ⟨p, hpe, -⟩ := eval_reduct_eq_some hlt.le hs'
  -- 2. High-grade dominance at `γ = A₀ < B` over the lifted tuple.
  obtain ⟨y, hy, q, ⟨Sig, hgrade, hlab⟩, -, hq⟩ :=
    hR'.highGradeDominance e p hpe A₀.1 hlt
  -- 3. Reduce the witness: the proper target-high label truncates to `⊤`.
  refine ⟨y, hy, reduceType A₀.2 hlt.le q, ?_, Sig, hgrade, truncExt_eq_top_of_ge hlab.le⟩
  have : (R'.reduct hlt.le).eval (snoc e y hy) = some (reduceType A₀.2 hlt.le q) := by
    rw [Realization.reduct_eval, hq]; rfl
  rwa [hred] at this

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.TopFreeTerminal
section _Consolidated_009

/-! # Elementary terminality of top-free realizations

High-grade dominance in a higher model produces a label above the old stage;
reduction turns that label into top. This is the existing elementary top-witness
argument, not the stable-continuation criterion. One defined tuple suffices.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.KnightRealization
open TypeTower
universe w
variable {α : LimitStage} {M : Type w} {R : KnightRealization α M}

theorem noProlongation_of_topFree {β : LimitStage} (hαβ : α < β)
    (htop : ∀ {n} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ d, p.label d ≠ ⊤)
    {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (hp : R.eval t = some p) :
    R.NoProlongationToIn IsModelClass hαβ.le := by
  intro hprol
  obtain ⟨y, hy, q, hq, d, _, hd⟩ := sourceTopProduction_of_prolongsToIn hαβ hprol t p hp
  exact htop _ q hq d hd

theorem IsModel.noProlongation_of_topFree (hR : R.IsModel) {β : LimitStage} (hαβ : α < β)
    (htop : ∀ {n} (t : Fin n ↪ M) (p : S α.1 n), R.eval t = some p →
      ∀ d, p.label d ≠ ⊤) : R.NoProlongationToIn IsModelClass hαβ.le := by
  obtain ⟨k, t, _, ht⟩ := hR.covering (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
  obtain ⟨p, hp⟩ := Option.isSome_iff_exists.mp ht
  exact KnightRealization.noProlongation_of_topFree hαβ htop t p hp

end VaughtConjecture.Knight.KnightRealization

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.TraceBoundary
section _Consolidated_010

/-! # The terminal trace/menu boundary (#57 — terminal ruling)

**THE TERMINAL BOUNDARY of the provenance/Karp classification route** (#57, 2026-08-26
strategic ruling; scope amended 2026-08-29): `MenuIntersectionSupply` is the FINAL theorem
of the UNIVERSAL trace-family route — the exact residual when isomorphism is fed through
the full `traceFamily` with forth/back at every traced node.  It is no longer the weakest
known classification hypothesis: `Knight/FairPairedChain.lean` compiles a single-chain
consumer (`nonempty_iso_of_fairPairedChain`) whose hypothesis — one fair paired chain from
the seed — is formally weaker (lower quantifier surface; the two-sided joint supply
constructs such a chain, `fairPairedChain_of_jointTraceSupply`).  The open producer
theorem on that route is: same-code receipt sources admit one producer-selected fair
paired chain.  The RANK-ZERO branch keeps its separate interface (#200,
`Knight/EmptySeedBoundary.lean`): two countable block-zero models admit the EMPTY paired
seed with no receipt data, and every seed-generic consumer — menu intersection there, the
fair chain in `Knight/FairPairedChain.lean` — applies to it unchanged.  This module
graduates to main the minimal failure-arm boundary of the experimental stack — the terminal
supply statements and the compiled equivalences that reduce isomorphism of code-matched
sources to menu intersection, and nothing else.

Provenance: re-homed from `VaughtConjecture/Knight/BasedKarp.lean` on `origin/e7/based-karp`
(PR #195: `TraceExtensionSupply`, its exactness, the trace family) and
`VaughtConjecture/Knight/JointChoice.lean` on `origin/e7/joint-choice` (PR #196:
`JointTraceSupply`, `MenuIntersectionSupply`, the equivalences, the seed composite).  The
diagnostic scaffolding of PRs #194–#196 — the `HighCandidate` collapse/spine layer, the
menu probes (`exists_top_coface_both`, `exists_genSat_coface_both`), and the
independent-supply pipeline duplicates — stays behind on those branches.

## The boundary record

Equal complete receipt codes (`StopCode`: run level, cutoff, both source labels,
`⊤`-witness) leave menu intersection as the ONLY missing hypothesis for isomorphism:

* `TraceExtensionSupply` — the independent-choice residual (PR #195's verdict (b)): the
  right witness must actually evaluate, over the node's right occurrence along the shared
  embedding, a cover whose source reduction EQUALS the left-selected cover's.  Exact:
  `traceExtensionSupply_iff` (equivalent to the paired-append lemma, neither an over- nor
  an under-ask).  Refuted as automatically available — the left witness's internal clause
  chooses its fresh-cell labels freely (`HomogeneityFalsify`, `origin/e7/homogeneity-falsify`).
* `JointTraceSupply` — the pre-authorized weakening (PR #196): the paired events chosen
  JOINTLY — some left cover through the scheduled point whose source reduction is
  right-realizable.  Strictly weaker (`jointTraceSupply_of_traceExtensionSupply`); exact
  (`jointTraceSupply_iff_absorb`, equivalent to the absorption lemma).
* `MenuIntersectionSupply` — **the final compiled residual, verbatim**: for every paired
  construction trace and prescribed fresh point on either side (the mirrored form is the
  same Prop at `s.swap`), the two SOURCE-realized menus (`sourceMenuAt` / `sourceMenu`)
  contain a common reduced labelled extension.  `menuIntersection_iff_jointSupply`: the
  lift through the literal reduct links loses nothing — the residual is a SOURCE-to-SOURCE
  question with existential freedom on both sides.
* `exists_seed_iso_of_menuIntersection` — the boundary record, a CONDITIONAL theorem:
  equal complete codes yield a paired seed for which two-sided menu intersection is the
  ONLY hypothesis missing for `Nonempty (R₁.Iso R₂)`.  What is proved outright is the
  complete conditional bridge (seed, chart projections, forth/back bookkeeping, the
  countable Karp theorem); `MenuIntersectionSupply` itself is NOT proved anywhere — it is
  the open residual, and this module does not solve the classification.  The bridge's
  compiled cone is exactly the trace-generated chart family (`traceFamily`, forth/back
  under the joint supply) fed to the mainline Karp bridge
  (`nonempty_iso_of_commonCharts`); nothing quarantined is consumed.

Packaging note (tested 2026-08-26): repackaging `traceFamily` as IL v2.1.0's
`ExtensionPresentation` (State n = traced node + length-`n` projection) compiles but is
NOT smaller — `ExtensionPresentation` has no `symm`, so back duplicates the forth
bookkeeping (here derived from forth via `traceFamily_swap_mem`), and the
`stageLang`/`SameAtomicType` instance plumbing that `nonempty_iso_of_commonCharts`
encapsulates would move into this module.  Since PR #193 that mainline bridge already
routes through `PotentialIso.ofExtensionFamily`/`countable_toEquiv`, so the v2.1.0 API is
in the compiled path either way; the set-based family is kept.

## The terminal ruling (do NOT reopen from inside the construction)

Do NOT launch another proof of `MenuIntersectionSupply` from STP, genSat, failure
certificates, or code equality: the compiled audit (PRs #194–#196) shows those provably
leave the fresh-coordinate labels free —

* STP populates both menus but synchronizes nothing: its extension point, scheme, and every
  non-top fresh cell are its witness's own (one `⊤`-cell constrained, nothing aimed at a
  scheduled point);
* genSat pins the extension SCHEME jointly, and only the scheme (`GenSatFamily D` fixes no
  fresh-cell label value);
* bottomPattern pins the `⊥`/non-`⊥` PATTERN at grades `≤ n` jointly, never the ordinal
  values, and says nothing at grade `n + 1`;
* uniformity / highGradeDominance window a single cell each; neither pins a value;
* equal complete codes are blind beyond the finite seed payload.

With the base face pinned unconditionally (`red_agree_on_base`) the exact unpinned freedom
is the label VALUE at every cell meeting a fresh coordinate.  Proving menu intersection
requires GENUINELY NEW model theory, not construction rearrangement.  This does not declare
the theorem false — the architecture reduced it as far as its hypotheses permit.

**Reopen conditions** (only on genuinely new input):
1. a producer-built subclass representing every source isomorphism class with common menus;
2. a Knight-VC selected-extension theorem determining the reduced coface from shared finite
   provenance;
3. a descriptive-set-theoretic boundedness theorem bypassing fixed-rank classification.

**Morleyization guard**: Morleyization, atomicity, or Scott coding alone only RENAME menu
intersection (a common complete theory with uniform isolation already contains the
empty-chart and one-point transfer obligations); progress requires a concrete extension
selector or a boundedness theorem.

**Mainline placement**: NOT root-exported (the `TopProduction`/`StoppedReceipt` precedent) —
the statements are construction-facing (stopped witnesses, receipts), not clean model-level
theorems; but the module is mainline and fully compiled, imports only mainline modules
(`Knight/PairedTrace.lean`, `Knight/ChartKarp.lean`), and is covered by the build and the
axiom audit.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

/-! ### The source-realized extension menus -/

section Menus

variable {M : Type w} {n k : ℕ}

/-- **The scheduled-point menu** of a source over a base tuple `t₀` along the embedding
`f`: the stage-`ω` labels the source actually evaluates over some extension of `t₀` along
`f` CONTAINING the scheduled point `x`.  The left freedom of the joint choice: which
carrier tuple through `x` — the label over each tuple is the source's own (`eval` is a
function). -/
def sourceMenuAt (R : KnightRealization (blockStage 0) M) (t₀ : Fin n ↪ M) (x : M)
    (f : Fin n ↪ Fin k) : Set (S (blockStage 0).1 k) :=
  {σ | ∃ t : Fin k ↪ M, f.trans t = t₀ ∧ (∃ i : Fin k, t i = x) ∧ R.eval t = some σ}

/-- **The free menu** of a source over a base tuple along an embedding: the stage-`ω`
labels evaluated over SOME extension — the right freedom (no constraint beyond the
base). -/
def sourceMenu (R : KnightRealization (blockStage 0) M) (t₀ : Fin n ↪ M)
    (f : Fin n ↪ Fin k) : Set (S (blockStage 0).1 k) :=
  {σ | ∃ t : Fin k ↪ M, f.trans t = t₀ ∧ R.eval t = some σ}

end Menus

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}

/-! ### The independent-choice residual and its exactness -/

/-- **The independent-choice residual** (PR #195's verdict (b); NOT proved anywhere —
provably EXACTLY the missing datum, `traceExtensionSupply_iff`): whenever a traced node's
left cover extends to an actually evaluated left cover along an embedding, the right
witness actually evaluates a matching cover — same arity, same shared embedding over the
node's right occurrence, and source reduction EQUAL to the left cover's.  The base-face
cells of that demanded reduction are pinned unconditionally (`red_agree_on_base`); what
this Prop genuinely adds is the label at the cells meeting the FRESH coordinates — the
cells the left witness's internal clause chose freely.  This is RightRealizationSupply
localized to based traces. -/
def TraceExtensionSupply (s : PairedCover hβ₁ hβ₂ W₁ W₂) : Prop :=
  ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) →
    ∀ ⦃k : ℕ⦄ (f : Fin nd.arity ↪ Fin k) (t : Fin k ↪ M₁) (T : S β₁.1 k),
      f.trans t = nd.tuple₁ → W₁.eval t = some T →
      ∃ (t' : Fin k ↪ M₂) (T' : S β₂.1 k),
        f.trans t' = nd.tuple₂ ∧ W₂.eval t' = some T' ∧
        reduceType (blockStage 0).2 hβ₂ T' = reduceType (blockStage 0).2 hβ₁ T

/-- **The decisive lemma, conditional direction**: under the supply, a traced node plus one
actually evaluated left cover extension appends to a paired trace node with THAT left cover —
the appended step's data is the shared embedding (`PairedStep.ofEmb`). -/
theorem pairedTrace_append_of_supply (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) {s : PairedCover hβ₁ hβ₂ W₁ W₂}
    (hs : TraceExtensionSupply s) {nd : PairedCover hβ₁ hβ₂ W₁ W₂}
    (tr : PairedTrace s nd) {k : ℕ} (f : Fin nd.arity ↪ Fin k) (t : Fin k ↪ M₁)
    (T : S β₁.1 k) (h₁ : f.trans t = nd.tuple₁) (hT : W₁.eval t = some T) :
    ∃ (t' : Fin k ↪ M₂) (T' : S β₂.1 k) (hT' : W₂.eval t' = some T')
      (hred : reduceType (blockStage 0).2 hβ₁ T = reduceType (blockStage 0).2 hβ₂ T'),
      f.trans t' = nd.tuple₂ ∧
      Nonempty (PairedTrace s ⟨k, t, t', T, T', hT, hT', hred⟩) := by
  obtain ⟨t', T', h₂, hT', hred⟩ := hs nd ⟨tr⟩ f t T h₁ hT
  exact ⟨t', T', hT', hred.symm, h₂,
    ⟨tr.step (PairedStep.ofEmb hW₁c hW₂c f h₁ h₂)⟩⟩

/-- **Exactness of the residual**: the supply holds IFF every traced node and every left
cover extension admits a paired appended trace node with that exact left cover — the
compiled statement is neither an over-ask nor an under-ask. -/
theorem traceExtensionSupply_iff (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    TraceExtensionSupply s ↔
      ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) →
        ∀ ⦃k : ℕ⦄ (f : Fin nd.arity ↪ Fin k) (t : Fin k ↪ M₁) (T : S β₁.1 k)
          (hT : W₁.eval t = some T), f.trans t = nd.tuple₁ →
          ∃ (t' : Fin k ↪ M₂) (T' : S β₂.1 k) (hT' : W₂.eval t' = some T')
            (hred : reduceType (blockStage 0).2 hβ₁ T
              = reduceType (blockStage 0).2 hβ₂ T'),
            f.trans t' = nd.tuple₂ ∧
            Nonempty (PairedTrace s ⟨k, t, t', T, T', hT, hT', hred⟩) := by
  constructor
  · intro hs nd htr k f t T hT h₁
    obtain ⟨tr⟩ := htr
    exact pairedTrace_append_of_supply hW₁c hW₂c hs tr f t T h₁ hT
  · intro h nd htr k f t T h₁ hT
    obtain ⟨t', T', hT', hred, h₂, -⟩ := h nd htr f t T hT h₁
    exact ⟨t', T', h₂, hT', hred.symm⟩

/-! ### The joint-choice supply and its exactness -/

/-- **The joint-choice residual** (the weakening of `TraceExtensionSupply` the decision
matrix pre-authorizes): for every traced node and every scheduled fresh LEFT point, SOME
jointly chosen evaluated pair — a left cover of `W₁` CONTAINING the scheduled point and a
right cover of `W₂`, extending the node's two occurrences under ONE shared embedding, with
EQUAL COMPLETE source reductions.  The left cover is existential (the joint freedom), not
universal (the refuted independent form). -/
def JointTraceSupply (s : PairedCover hβ₁ hβ₂ W₁ W₂) : Prop :=
  ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) → ∀ x : M₁,
    ∃ (k : ℕ) (f : Fin nd.arity ↪ Fin k) (t : Fin k ↪ M₁) (T : S β₁.1 k)
      (t' : Fin k ↪ M₂) (T' : S β₂.1 k),
      f.trans t = nd.tuple₁ ∧ W₁.eval t = some T ∧ (∃ i : Fin k, t i = x) ∧
      f.trans t' = nd.tuple₂ ∧ W₂.eval t' = some T' ∧
      reduceType (blockStage 0).2 hβ₁ T = reduceType (blockStage 0).2 hβ₂ T'

/-- The independent supply implies the joint supply (choose the left cover by `W₁`'s own
directedness through the scheduled point, then transfer): the joint form is a genuine
weakening. -/
theorem jointTraceSupply_of_traceExtensionSupply (hW₁ : W₁.IsModel)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (hs : TraceExtensionSupply s) :
    JointTraceSupply s := by
  intro nd htr x
  obtain ⟨y, ⟨f, hft, hfp⟩, g, hg⟩ := hW₁.exists_labelledExt_le nd.left
    ⟨fun _ : Fin 1 => x, fun i j _ => Subsingleton.elim i j⟩
  obtain ⟨t', T', h₂, hT', hred⟩ := hs nd htr f y.tuple y.type hft y.eval_eq
  exact ⟨y.arity, f, y.tuple, y.type, t', T', hft, y.eval_eq,
    ⟨g 0, congrArg (fun e : Fin 1 ↪ M₁ => e 0) hg⟩, h₂, hT', hred.symm⟩

/-- **The decisive lemma under the joint supply**: a traced node plus one scheduled fresh
left point admits a paired appended producer event containing the point.  Consistency of
the two witnesses alone suffices — the supply carries its own left event (the independent
form needed `W₁.IsModel` to manufacture one). -/
theorem pairedTrace_absorb_of_jointSupply (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) {s : PairedCover hβ₁ hβ₂ W₁ W₂}
    (hs : JointTraceSupply s) {nd : PairedCover hβ₁ hβ₂ W₁ W₂}
    (tr : PairedTrace s nd) (x : M₁) :
    ∃ (nd' : PairedCover hβ₁ hβ₂ W₁ W₂) (_ : PairedStep nd nd'),
      (∃ i : Fin nd'.arity, nd'.tuple₁ i = x) ∧ Nonempty (PairedTrace s nd') := by
  obtain ⟨k, f, t, T, t', T', h₁, hT, hx, h₂, hT', hred⟩ := hs nd ⟨tr⟩ x
  exact ⟨⟨k, t, t', T, T', hT, hT', hred⟩, PairedStep.ofEmb hW₁c hW₂c f h₁ h₂, hx,
    ⟨tr.step (PairedStep.ofEmb hW₁c hW₂c f h₁ h₂)⟩⟩

/-- **Exactness of the weakening**: the joint supply holds IFF every traced node and every
scheduled fresh left point admits a paired appended trace node containing the point — the
joint-choice residual is EQUIVALENT to the absorption lemma, neither an over-ask nor an
under-ask. -/
theorem jointTraceSupply_iff_absorb (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent) (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    JointTraceSupply s ↔
      ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) → ∀ x : M₁,
        ∃ (nd' : PairedCover hβ₁ hβ₂ W₁ W₂) (_ : PairedStep nd nd'),
          (∃ i : Fin nd'.arity, nd'.tuple₁ i = x) ∧ Nonempty (PairedTrace s nd') := by
  constructor
  · intro hs nd htr x
    obtain ⟨tr⟩ := htr
    exact pairedTrace_absorb_of_jointSupply hW₁c hW₂c hs tr x
  · intro h nd htr x
    obtain ⟨nd', st, hx, -⟩ := h nd htr x
    exact ⟨nd'.arity, st.emb, nd'.tuple₁, nd'.type₁, nd'.tuple₂, nd'.type₂,
      st.trans₁, nd'.eval₁, hx, st.trans₂, nd'.eval₂, nd'.red_eq⟩

/-! ### The menu-intersection form: the residual is source-to-source -/

/-- **THE FINAL COMPILED RESIDUAL** (the terminal theorem of the provenance/Karp
classification route — see the module docstring): for every paired construction trace and
prescribed fresh point on either side — the mirrored side is this Prop at `s.swap` — the
two source-realized menus contain a common reduced labelled extension.  Equal to the joint
supply (`menuIntersection_iff_jointSupply`) through the literal reduct links, so the
residual is a source-to-source common-labelled-extension question with existential freedom
on BOTH sides — the irreducible cross-model content of the classification. -/
def MenuIntersectionSupply (R₁ : KnightRealization (blockStage 0) M₁)
    (R₂ : KnightRealization (blockStage 0) M₂) (s : PairedCover hβ₁ hβ₂ W₁ W₂) : Prop :=
  ∀ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) → ∀ x : M₁,
    ∃ (k : ℕ) (f : Fin nd.arity ↪ Fin k),
      (sourceMenuAt R₁ nd.tuple₁ x f ∩ sourceMenu R₂ nd.tuple₂ f).Nonempty

/-- **The lift loses nothing**: the menu-intersection property of the SOURCES is exactly
the joint supply of the WITNESSES — up through `eval_reduct_eq_some` (both lifted labels
reduce to the common menu element), down through `reduct_eval`. -/
theorem menuIntersection_iff_jointSupply (hred₁ : W₁.reduct hβ₁ = R₁)
    (hred₂ : W₂.reduct hβ₂ = R₂) (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    MenuIntersectionSupply R₁ R₂ s ↔ JointTraceSupply s := by
  constructor
  · intro hs nd htr x
    obtain ⟨k, f, σ, ⟨t, h₁, hx, ht⟩, t', h₂, ht'⟩ := hs nd htr x
    have ht₁ : (W₁.reduct hβ₁).eval t = some σ := by rw [hred₁]; exact ht
    obtain ⟨T, hT, hTred⟩ := eval_reduct_eq_some hβ₁ ht₁
    have ht₂ : (W₂.reduct hβ₂).eval t' = some σ := by rw [hred₂]; exact ht'
    obtain ⟨T', hT', hT'red⟩ := eval_reduct_eq_some hβ₂ ht₂
    exact ⟨k, f, t, T, t', T', h₁, hT, hx, h₂, hT', hTred.trans hT'red.symm⟩
  · intro hs nd htr x
    obtain ⟨k, f, t, T, t', T', h₁, hT, hx, h₂, hT', hred⟩ := hs nd htr x
    refine ⟨k, f, reduceType (blockStage 0).2 hβ₁ T, ⟨t, h₁, hx, ?_⟩, t', h₂, ?_⟩
    · rw [← hred₁, Realization.reduct_eval, hT]; rfl
    · rw [hred, ← hred₂, Realization.reduct_eval, hT']; rfl

/-! ### The trace-generated chart family and the conditional pipeline

The minimal compiled cone of the boundary record: the σ-projections of traced nodes form
exactly the family the mainline Karp bridge consumes, with forth/back one appended producer
transition under the joint supply.  Only the JOINT versions are re-homed — the
independent-supply duplicates stay on `origin/e7/based-karp` (they follow from these via
`jointTraceSupply_of_traceExtensionSupply`). -/

/-- **The trace-generated chart family** — the σ-projections of traced nodes: exactly the
membership shape `HasCommonChart` and the Karp bridge consume.  State = the paired
construction provenance (the traced node with its projection). -/
def traceFamily (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    Set (Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) :=
  {x | ∃ nd : PairedCover hβ₁ hβ₂ W₁ W₂, Nonempty (PairedTrace s nd) ∧
    ∃ σ : Fin x.1 → Fin nd.arity, nd.tuple₁ ∘ σ = x.2.1 ∧ nd.tuple₂ ∘ σ = x.2.2}

/-- The empty pair is a projection of the seed. -/
theorem traceFamily_empty_mem (s : PairedCover hβ₁ hβ₂ W₁ W₂) :
    (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ traceFamily s :=
  ⟨s, ⟨.refl⟩, fun i => i.elim0, funext fun i => i.elim0, funext fun i => i.elim0⟩

/-- Every family member carries a common projected chart of the SOURCES — the shared
source label of its traced node, through the literal reduct links. -/
theorem traceFamily_commonChart (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} :
    ∀ x ∈ traceFamily s, HasCommonChart R₁ R₂ x.2.1 x.2.2 := by
  rintro x ⟨nd, -, σ, hσ₁, hσ₂⟩
  exact ⟨nd.arity, nd.tuple₁, nd.tuple₂, σ, nd.sourceType,
    nd.source_eval₁ hred₁, nd.source_eval₂ hred₂, hσ₁, hσ₂⟩

/-- Mirroring the family: back is symmetry. -/
theorem traceFamily_swap_mem {s : PairedCover hβ₁ hβ₂ W₁ W₂}
    {x : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)} (hx : x ∈ traceFamily s) :
    (⟨x.1, x.2.2, x.2.1⟩ : Σ n : ℕ, (Fin n → M₂) × (Fin n → M₁)) ∈ traceFamily s.swap := by
  obtain ⟨nd, ⟨tr⟩, σ, hσ₁, hσ₂⟩ := hx
  exact ⟨nd.swap, ⟨tr.swap⟩, σ, hσ₂, hσ₁⟩

/-- Forth under the joint supply: one appended jointly chosen producer event extends any
family member by the scheduled fresh left point and its produced right partner. -/
theorem traceFamily_forth_of_jointSupply (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (hs : JointTraceSupply s) :
    ∀ x ∈ traceFamily s, ∀ m : M₁, ∃ n' : M₂,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ traceFamily s := by
  rintro ⟨k, a, b⟩ ⟨nd, ⟨tr⟩, σ, hσ₁, hσ₂⟩ m
  obtain ⟨nd', st, ⟨i, hi⟩, ⟨tr'⟩⟩ := pairedTrace_absorb_of_jointSupply hW₁c hW₂c hs tr m
  refine ⟨nd'.tuple₂ i, nd', ⟨tr'⟩, Fin.snoc (fun j => st.emb (σ j)) i,
    funext fun j => ?_, funext fun j => ?_⟩
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
      exact hi
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (DFunLike.congr_fun st.trans₁ (σ j)).trans (congrFun hσ₁ j)
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (DFunLike.congr_fun st.trans₂ (σ j)).trans (congrFun hσ₂ j)

/-- Back under the mirrored joint supply: symmetry of the construction. -/
theorem traceFamily_back_of_jointSupply (hW₁c : W₁.IsExactParentConsistent)
    (hW₂c : W₂.IsExactParentConsistent)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (hs : JointTraceSupply s.swap) :
    ∀ x ∈ traceFamily s, ∀ n' : M₂, ∃ m : M₁,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ traceFamily s := by
  intro x hx n'
  obtain ⟨m, hm⟩ :=
    traceFamily_forth_of_jointSupply hW₂c hW₁c hs _ (traceFamily_swap_mem hx) n'
  exact ⟨m, traceFamily_swap_mem hm⟩

/-- **The conditional headline under the joint supply**: code-matched stopped witnesses
with a paired seed and the TWO-SIDED joint supply yield an isomorphism of the sources —
the trace family fed to the mainline Karp bridge (`nonempty_iso_of_commonCharts`; the
alternating enumeration and formula induction live in `InfinitaryLogic`).  Conditional:
the two supply hypotheses are the open residual, not proved anywhere. -/
theorem nonempty_iso_of_jointTraceSupply [Countable M₁] [Countable M₂]
    (hW₁ : W₁.IsModel) (hW₂ : W₂.IsModel)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂)
    (s : PairedCover hβ₁ hβ₂ W₁ W₂)
    (hforth : JointTraceSupply s) (hback : JointTraceSupply s.swap) :
    Nonempty (R₁.Iso R₂) := by
  have hR₁c : R₁.IsExactParentConsistent := hred₁ ▸ hW₁.consistent.reduct hβ₁
  have hR₂c : R₂.IsExactParentConsistent := hred₂ ▸ hW₂.consistent.reduct hβ₂
  exact nonempty_iso_of_commonCharts hR₁c hR₂c (traceFamily s)
    (traceFamily_empty_mem s) (traceFamily_commonChart hred₁ hred₂)
    (traceFamily_forth_of_jointSupply hW₁.consistent hW₂.consistent hforth)
    (traceFamily_back_of_jointSupply hW₁.consistent hW₂.consistent hback)

end KnightRealization
end VaughtConjecture.Knight

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.EmptySeedBoundary
section _Consolidated_011

/-! # The empty-seed boundary (#57 — the rank-zero branch of the terminal boundary)

Companion to `Knight/TraceBoundary.lean` (kept stable as merged by PR #198): the RANK-ZERO
branch of the terminal trace/menu boundary.

## Scope correction (2026-08-26)

PR #199 supplies, for every countable block-zero source model, the disjunction
`RankZeroStoppedReceipt R ∨ Nonempty (StoppedReceipt R)` — but `TraceBoundary`'s
`exists_seed_iso_of_menuIntersection` consumes two POSITIVE `StoppedReceipt`s, so its
"menu intersection is the only missing hypothesis" record covers the positive branch only.
This module closes the gap: on the rank-zero branch NO receipt data are needed to seed the
pairing —

* `exists_eval_empty`: every block-zero model evaluates the empty tuple (`hR.covering`
  pulled back along the empty embedding);
* `exists_empty_pairedSeed`: any TWO countable block-zero source models admit the EMPTY
  `PairedCover` seed — the empty common chart.  `S α 0` is a subsingleton
  (`subsingleton_zero`), so the two empty labels agree and the `red_eq` matching field is
  definitional; no run level, no cutoff, no `RankZeroCode` payload enters;
* `exists_empty_seed_iso_of_menuIntersection` — **the rank-zero boundary record**: from the
  empty seed, two-sided `MenuIntersectionSupply` is the ONLY hypothesis missing for
  `Nonempty (R₁.Iso R₂)`.  The proof consumes the SAME conditional bridge as the positive
  record (`menuIntersection_iff_jointSupply` + `nonempty_iso_of_jointTraceSupply`, with the
  sources as their own witnesses through `Realization.reduct_refl`): no new Karp machinery,
  no separate back-and-forth, no rank-zero classifier.

## The completed boundary story

Together, `TraceBoundary.exists_seed_iso_of_menuIntersection` (positive receipts, the
code-matched seed) and this module's `exists_empty_seed_iso_of_menuIntersection` (the empty
seed, receipt-free) cover BOTH branches of #199's disjunction: for ANY two countable
block-zero source models there is a paired seed for which two-sided menu intersection is
the only missing hypothesis for isomorphism.  This module therefore covers the RANK-ZERO
CONDITIONAL KARP INTERFACE — it does not complete rank-zero classification.  The empty
seed is ONE sufficient receipt-free rank-zero route: the eventual producer/selector
theorem for `MenuIntersectionSupply` — the open residual, whatever genuinely new input
reopens it (see the terminal ruling in `Knight/TraceBoundary.lean`) — may supply the
two-sided intersection from this empty seed or from another construction-selected seed
covering the rank-zero branch; rank zero adds no other obligation.

Staleness note (#179): the pre-#181 `RankZeroWitness` (¬STP-based, `origin/e7/rankzero-class`)
is a stale witness basis — post-#181 a certified block-zero stop may have `SourceTopProduction`
(`RankZeroStoppedReceipt.ofNoProlongation` vs the demoted `ofNotSourceTopProduction`) — and
cannot be treated as the completed rank-zero branch; this module is its replacement.

**Mainline placement**: like `Knight/PairedTrace.lean` and `Knight/TraceBoundary.lean`,
deliberately NOT root-exported (construction-facing); mainline, fully compiled, covered by
the build and the axiom audit.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {M M₁ M₂ : Type w}

/-- **Every block-zero model evaluates the empty tuple**: covering at the empty embedding
produces some evaluated extension, and exact consistency pulls its label back along the
empty face — no receipt data are involved. -/
theorem exists_eval_empty {R : KnightRealization (blockStage 0) M} (hR : R.IsModel) :
    ∃ p₀ : S (blockStage 0).1 0,
      R.eval (Function.Embedding.ofIsEmpty : Fin 0 ↪ M) = some p₀ := by
  obtain ⟨k, s, -, hsome⟩ := hR.covering (Function.Embedding.ofIsEmpty : Fin 0 ↪ M)
  obtain ⟨Q, hQ⟩ := Option.isSome_iff_exists.mp hsome
  let f : Fin 0 ↪ Fin (0 + k) := Function.Embedding.ofIsEmpty
  have hcons := hR.consistent s Q f hQ
  have hsome' : (knightTower.pull f Q).isSome := by
    change (typeMap f Q).isSome
    apply (typeMap_isSome_iff f Q).mpr
    have h0 : Finset.univ.image f = (∅ : Finset (Fin (0 + k))) := by
      simp [Finset.univ_eq_empty]
    rw [h0]
    exact Q.scheme.scheme.isPlan.empty_mem
  obtain ⟨p₀, hp₀⟩ := Option.isSome_iff_exists.mp hsome'
  have hft : f.trans s = (Function.Embedding.ofIsEmpty : Fin 0 ↪ M) :=
    Function.Embedding.ext fun i => i.elim0
  exact ⟨p₀, by rw [← hft, hcons, hp₀]; rfl⟩

/-- **The empty paired seed**: any two block-zero source models — as their own witnesses,
at the identity stage links — admit the empty `PairedCover`.  The two empty labels agree
because `S α 0` is a subsingleton, so the `red_eq` matching field is definitional; no
receipt, code, or `RankZeroCode` payload enters. -/
theorem exists_empty_pairedSeed {R₁ : KnightRealization (blockStage 0) M₁}
    {R₂ : KnightRealization (blockStage 0) M₂} (hR₁ : R₁.IsModel) (hR₂ : R₂.IsModel) :
    ∃ s : PairedCover (le_refl (blockStage 0)) (le_refl (blockStage 0)) R₁ R₂,
      s.arity = 0 := by
  obtain ⟨p₁, hp₁⟩ := exists_eval_empty hR₁
  obtain ⟨p₂, hp₂⟩ := exists_eval_empty hR₂
  have hp : p₁ = p₂ := Subsingleton.elim _ _
  subst p₂
  exact ⟨⟨0, Function.Embedding.ofIsEmpty, Function.Embedding.ofIsEmpty,
    p₁, p₁, hp₁, hp₂, rfl⟩, rfl⟩

/-- **THE RANK-ZERO BOUNDARY RECORD** (the empty-seed analogue of
`exists_seed_iso_of_menuIntersection`), a CONDITIONAL theorem: any two countable
block-zero source models admit the EMPTY paired seed, for which the two-sided
menu-intersection property is the ONLY hypothesis missing for isomorphism of the sources.
Together with the positive-receipt record this covers BOTH branches of #199's
`RankZeroStoppedReceipt ∨ Nonempty StoppedReceipt` disjunction — see the module
docstring.  Same conditional bridge, no new machinery; `MenuIntersectionSupply` itself
remains the open residual. -/
theorem exists_empty_seed_iso_of_menuIntersection [Countable M₁] [Countable M₂]
    {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}
    (hR₁ : R₁.IsModel) (hR₂ : R₂.IsModel) :
    ∃ s : PairedCover (le_refl (blockStage 0)) (le_refl (blockStage 0)) R₁ R₂,
      s.arity = 0 ∧
      (MenuIntersectionSupply R₁ R₂ s → MenuIntersectionSupply R₂ R₁ s.swap →
        Nonempty (R₁.Iso R₂)) := by
  obtain ⟨s, hs⟩ := exists_empty_pairedSeed hR₁ hR₂
  refine ⟨s, hs, fun hf hb => ?_⟩
  exact nonempty_iso_of_jointTraceSupply hR₁ hR₂
    (Realization.reduct_refl R₁) (Realization.reduct_refl R₂) s
    ((menuIntersection_iff_jointSupply (Realization.reduct_refl R₁)
      (Realization.reduct_refl R₂) s).mp hf)
    ((menuIntersection_iff_jointSupply (Realization.reduct_refl R₂)
      (Realization.reduct_refl R₁) s.swap).mp hb)

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.FairPairedChain
section _Consolidated_012

/-! # The fair paired chain: the single-chain classification consumer

**The consumer kernel of the fair-chain reduction** (review-directed graduation,
2026-08-29): the universal joint supply (`JointTraceSupply`: every traced node and every
scheduled point extends) is replaced, on the consumer side, by ONE monotone chain of
actual paired whole occurrences covering both carriers — and such a chain already yields
the isomorphism of the sources.

* `FairPairedChain` — one ω-sequence of paired covers from the seed, consecutive paired
  steps, eventually covering both carriers; `FairPairedChain.emb` is the composite step
  embedding with tuple-stability (`emb_tuple₁`/`emb_tuple₂`).
* `nonempty_iso_of_fairPairedChain` — the chain yields the source isomorphism from exact
  parent consistency of the two witnesses and the reduct links alone: no modelhood, no
  supply, no menu intersection.  Forth/back are pure bookkeeping — the prescribed point
  is covered by some chain node, and the composite embedding projects any family member
  into a common later node; back is forth of the mirrored chain.
* `fairPairedChain_of_jointTraceSupply` — the adapter preserving the old route: the
  two-sided joint supply constructs a fair paired chain (alternating absorption along one
  surjective enumeration of `M₁ ⊕ M₂`).  Hence the chain hypothesis is FORMALLY WEAKER
  (lower quantifier surface) than the universal boundary: every consumer of
  `nonempty_iso_of_jointTraceSupply` is served through the chain.  (Reverse
  non-implication is NOT proved; "strictly weaker" is deliberately not claimed.)
* `exists_seed_iso_of_fairPairedChain` — the revised equal-code boundary: equal complete
  receipt codes provide a paired seed for which ONE fair paired chain is the sole open
  hypothesis for isomorphism of the sources.  (The RANK-ZERO branch needs no receipt
  data: `exists_empty_pairedSeed` in `Knight/EmptySeedBoundary.lean` (#200) supplies the
  empty paired seed, and `nonempty_iso_of_fairPairedChain` is seed-generic, so the chain
  consumer covers that branch unchanged.)

The open producer theorem on this route: **same-code receipt sources admit one
producer-selected fair paired chain** — a single ω-sequence of jointly chosen paired
events, not universal extension from every abstract paired node (the latter is equivalent
to `MenuIntersectionSupply`, `menuIntersection_iff_jointSupply`).  The terminal ruling in
`Knight/TraceBoundary.lean` is amended accordingly: menu intersection stays the exact
residual of the universal trace-family route, and is no longer the weakest known
classification hypothesis.

No producer machinery graduates with this module (the #57/producer stacks are untouched);
like the trace vocabulary it consumes, this module is deliberately not root-exported.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁} {R₂ : KnightRealization (blockStage 0) M₂}

/-- **The fair paired chain**: one ω-sequence of paired covers, consecutive paired steps,
starting at the seed and eventually covering BOTH carriers.  Formally weaker than
`JointTraceSupply` (lower quantifier surface): nothing is demanded of unreached nodes or
unscheduled extensions. -/
structure FairPairedChain (s : PairedCover hβ₁ hβ₂ W₁ W₂) where
  /-- The chain of paired covers. -/
  node : ℕ → PairedCover hβ₁ hβ₂ W₁ W₂
  /-- The chain starts at the seed. -/
  node_zero : node 0 = s
  /-- Consecutive nodes are joined by paired steps (shared embeddings). -/
  step : ∀ k, PairedStep (node k) (node (k + 1))
  /-- Every left carrier point is eventually covered. -/
  covers_left : ∀ x : M₁, ∃ (k : ℕ) (i : Fin (node k).arity), (node k).tuple₁ i = x
  /-- Every right carrier point is eventually covered. -/
  covers_right : ∀ y : M₂, ∃ (k : ℕ) (i : Fin (node k).arity), (node k).tuple₂ i = y

namespace FairPairedChain

variable {s : PairedCover hβ₁ hβ₂ W₁ W₂}

/-- The composite step embedding of the chain. -/
noncomputable def emb (c : FairPairedChain s) {j k : ℕ} (h : j ≤ k) :
    Fin (c.node j).arity ↪ Fin (c.node k).arity :=
  Nat.leRecOn h (fun {i} e => e.trans (c.step i).emb) (Function.Embedding.refl _)

theorem emb_self (c : FairPairedChain s) {j : ℕ} (h : j ≤ j) :
    c.emb h = Function.Embedding.refl _ :=
  Nat.leRecOn_self _

theorem emb_succ (c : FairPairedChain s) {j k : ℕ} (h1 : j ≤ k) (h2 : j ≤ k + 1) :
    c.emb h2 = (c.emb h1).trans (c.step k).emb :=
  Nat.leRecOn_succ h1 _

/-- Left tuples are stable along the composite embedding. -/
theorem emb_tuple₁ (c : FairPairedChain s) {j : ℕ} :
    ∀ {k : ℕ} (h : j ≤ k) (i : Fin (c.node j).arity),
      (c.node k).tuple₁ (c.emb h i) = (c.node j).tuple₁ i := by
  intro k h
  induction k, h using Nat.le_induction with
  | base => intro i; rw [emb_self]; rfl
  | succ k hk ih =>
    intro i
    rw [c.emb_succ hk, Function.Embedding.trans_apply]
    exact (DFunLike.congr_fun (c.step k).trans₁ (c.emb hk i)).trans (ih i)

/-- Right tuples are stable along the composite embedding. -/
theorem emb_tuple₂ (c : FairPairedChain s) {j : ℕ} :
    ∀ {k : ℕ} (h : j ≤ k) (i : Fin (c.node j).arity),
      (c.node k).tuple₂ (c.emb h i) = (c.node j).tuple₂ i := by
  intro k h
  induction k, h using Nat.le_induction with
  | base => intro i; rw [emb_self]; rfl
  | succ k hk ih =>
    intro i
    rw [c.emb_succ hk, Function.Embedding.trans_apply]
    exact (DFunLike.congr_fun (c.step k).trans₂ (c.emb hk i)).trans (ih i)

/-- The mirrored chain: back is symmetry. -/
def swap (c : FairPairedChain s) : FairPairedChain s.swap where
  node k := (c.node k).swap
  node_zero := by rw [c.node_zero]
  step k := (c.step k).swap
  covers_left := c.covers_right
  covers_right := c.covers_left

/-- **The chain-generated chart family** — the σ-projections of chain nodes: the
membership shape the Karp bridge consumes. -/
def family (c : FairPairedChain s) : Set (Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) :=
  {x | ∃ (k : ℕ) (σ : Fin x.1 → Fin (c.node k).arity),
    (c.node k).tuple₁ ∘ σ = x.2.1 ∧ (c.node k).tuple₂ ∘ σ = x.2.2}

theorem family_empty_mem (c : FairPairedChain s) :
    (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family :=
  ⟨0, fun i => i.elim0, funext fun i => i.elim0, funext fun i => i.elim0⟩

/-- Every family member carries a common projected chart of the sources. -/
theorem family_commonChart (c : FairPairedChain s)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂) :
    ∀ x ∈ c.family, HasCommonChart R₁ R₂ x.2.1 x.2.2 := by
  rintro x ⟨k, σ, hσ₁, hσ₂⟩
  exact ⟨(c.node k).arity, (c.node k).tuple₁, (c.node k).tuple₂, σ, (c.node k).sourceType,
    (c.node k).source_eval₁ hred₁, (c.node k).source_eval₂ hred₂, hσ₁, hσ₂⟩

theorem family_swap_mem {c : FairPairedChain s}
    {x : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)} (hx : x ∈ c.family) :
    (⟨x.1, x.2.2, x.2.1⟩ : Σ n : ℕ, (Fin n → M₂) × (Fin n → M₁)) ∈ c.swap.family := by
  obtain ⟨k, σ, hσ₁, hσ₂⟩ := hx
  exact ⟨k, σ, hσ₂, hσ₁⟩

/-- **Forth is pure bookkeeping** — no supply, no modelhood: the prescribed left point is
covered by some chain node; the composite embedding carries the current projection and
the covering index into a common later node. -/
theorem family_forth (c : FairPairedChain s) :
    ∀ x ∈ c.family, ∀ m : M₁, ∃ n' : M₂,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family := by
  rintro ⟨a0, a, b⟩ ⟨k, σ, hσ₁, hσ₂⟩ m
  obtain ⟨k', i, hi⟩ := c.covers_left m
  refine ⟨(c.node (max k k')).tuple₂ (c.emb (le_max_right k k') i), max k k',
    Fin.snoc (fun j => c.emb (le_max_left k k') (σ j)) (c.emb (le_max_right k k') i),
    funext fun j => ?_, funext fun j => ?_⟩
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
      exact (c.emb_tuple₁ (le_max_right k k') i).trans hi
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.emb_tuple₁ (le_max_left k k') (σ j)).trans (congrFun hσ₁ j)
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.emb_tuple₂ (le_max_left k k') (σ j)).trans (congrFun hσ₂ j)

/-- Back is forth of the mirrored chain. -/
theorem family_back (c : FairPairedChain s) :
    ∀ x ∈ c.family, ∀ n' : M₂, ∃ m : M₁,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family := by
  intro x hx n'
  obtain ⟨m, hm⟩ := c.swap.family_forth _ (family_swap_mem hx) n'
  exact ⟨m, family_swap_mem hm⟩

end FairPairedChain

/-- **The single-chain consumer**: one fair paired chain from the seed yields the
isomorphism of the sources — no supply, no modelhood, no menu intersection; exact parent
consistency of the witnesses and the reduct links suffice. -/
theorem nonempty_iso_of_fairPairedChain [Countable M₁] [Countable M₂]
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (c : FairPairedChain s) :
    Nonempty (R₁.Iso R₂) := by
  have hR₁c : R₁.IsExactParentConsistent := hred₁ ▸ hW₁c.reduct hβ₁
  have hR₂c : R₂.IsExactParentConsistent := hred₂ ▸ hW₂c.reduct hβ₂
  exact nonempty_iso_of_commonCharts hR₁c hR₂c c.family (c.family_empty_mem)
    (c.family_commonChart hred₁ hred₂) c.family_forth c.family_back

/-! ### Certification: the chain hypothesis strictly weakens the current boundary -/

open Classical in
/-- **The adapter from the universal boundary**: the two-sided joint supply constructs a
fair paired chain — alternate absorption along one surjective enumeration of `M₁ ⊕ M₂`,
rebuilding the trace step by step.  Hence the chain hypothesis is formally weaker (lower
quantifier surface): every consumer of the universal boundary is served through the
chain, and the open producer theorem shrinks to: same-code sources admit ONE
producer-selected fair paired chain. -/
theorem fairPairedChain_of_jointTraceSupply [Countable M₁] [Countable M₂]
    [Nonempty M₁] [Nonempty M₂]
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂}
    (hf : JointTraceSupply s) (hb : JointTraceSupply s.swap) :
    Nonempty (FairPairedChain s) := by
  obtain ⟨e, he⟩ := exists_surjective_nat (M₁ ⊕ M₂)
  -- one absorption step, left or right, rebuilding the trace
  have absorb : ∀ (nd : PairedCover hβ₁ hβ₂ W₁ W₂), PairedTrace s nd → ∀ z : M₁ ⊕ M₂,
      ∃ (nd' : PairedCover hβ₁ hβ₂ W₁ W₂) (_ : PairedStep nd nd'),
        Nonempty (PairedTrace s nd') ∧
        (∀ x : M₁, z = Sum.inl x → ∃ i, nd'.tuple₁ i = x) ∧
        (∀ y : M₂, z = Sum.inr y → ∃ i, nd'.tuple₂ i = y) := by
    intro nd tr z
    match z with
    | Sum.inl x =>
      obtain ⟨nd', st, hi, -⟩ := pairedTrace_absorb_of_jointSupply hW₁c hW₂c hf tr x
      refine ⟨nd', st, ⟨tr.step st⟩, ?_, ?_⟩
      · intro x' hx'
        obtain rfl : x = x' := Sum.inl.inj hx'
        exact hi
      · intro y hy
        exact absurd hy Sum.inl_ne_inr
    | Sum.inr y =>
      obtain ⟨nd'', st'', hi, -⟩ :=
        pairedTrace_absorb_of_jointSupply hW₂c hW₁c hb tr.swap y
      refine ⟨nd''.swap, st''.swap, ⟨tr.step st''.swap⟩, ?_, ?_⟩
      · intro x hx
        exact absurd hx.symm Sum.inl_ne_inr
      · intro y' hy'
        obtain rfl : y = y' := Sum.inr.inj hy'
        exact hi
  -- the chain state: node with its trace
  let state : ℕ → Σ' (nd : PairedCover hβ₁ hβ₂ W₁ W₂), Nonempty (PairedTrace s nd) :=
    Nat.rec ⟨s, ⟨.refl⟩⟩ (fun k prev =>
      ⟨(absorb prev.1 prev.2.some (e k)).choose,
        (absorb prev.1 prev.2.some (e k)).choose_spec.choose_spec.1⟩)
  have hstep : ∀ k, ∃ (_ : PairedStep (state k).1 (state (k + 1)).1),
      (∀ x : M₁, e k = Sum.inl x → ∃ i, (state (k + 1)).1.tuple₁ i = x) ∧
      (∀ y : M₂, e k = Sum.inr y → ∃ i, (state (k + 1)).1.tuple₂ i = y) := by
    intro k
    have h := (absorb (state k).1 (state k).2.some (e k)).choose_spec
    exact ⟨h.choose, h.choose_spec.2.1, h.choose_spec.2.2⟩
  refine ⟨{
    node := fun k => (state k).1
    node_zero := rfl
    step := fun k => (hstep k).choose
    covers_left := fun x => ?_
    covers_right := fun y => ?_ }⟩
  · obtain ⟨k, hk⟩ := he (Sum.inl x)
    obtain ⟨i, hi⟩ := (hstep k).choose_spec.1 x hk
    exact ⟨k + 1, i, hi⟩
  · obtain ⟨k, hk⟩ := he (Sum.inr y)
    obtain ⟨i, hi⟩ := (hstep k).choose_spec.2 y hk
    exact ⟨k + 1, i, hi⟩

end KnightRealization
end VaughtConjecture.Knight

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.CommonChartChain
section _Consolidated_013

/-! # The source-level common-chart chain: the lowest classification consumer

**Review-directed graduation, queue item 3** (2026-08-31; scratch-compiled by the
reviewer across two rounds, adapted with credit; graduation review verified the
acceptance test: THE ISOMORPHISM PROOF CONSUMES NO CONSECUTIVE LABEL-MAP
COMPATIBILITY — `FairCommonChartChain` carries only tuple-restriction laws, each family
member's chart certificate uses only its own node's shared source type, and forth/back
are coordinate bookkeeping).

* `CommonChartNode` / `FairCommonChartChain` — one common full source chart per node (no
  higher-stage witness attached); a monotone exhaustive chain with unrelated consecutive
  labels; `nonempty_iso_of_fairCommonChartChain` gives the source isomorphism.
* `CommonChartStepSupply` / `RestrictedCommonChartStepSupply Good` — forcing-lite local
  density (Rasiowa–Sikorski without set-theoretic machinery), and its
  construction-selected restriction: `RestrictedCommonChartStepSupply Good` is THE
  LOWEST CLASSIFICATION PRODUCER; `nonempty_iso_of_commonChartStepSupply_of_isModel` is
  the final boundary with the empty seed from model covering.
* `HeightFlexibleCommonChartExtension` and its adapters — each scheduled step may
  independently choose convenient higher stages and fresh linked witnesses, prove one
  finite paired occurrence, and forget all high data after projecting the next common
  source chart: NO compatibility between successive high witnesses is consumed, so
  persistent high recurrence is off the classification route.
* The paired-occurrence/`ScheduledPairedRun` layer and
  `FairPairedChain.toFairCommonChartChain` — the merged high-witness chain FORGETS onto
  this quotient: its inter-node label maps are certification scaffolding, not consumed
  classification data.

`CommonChartNode` and the step-supply vocabulary live in `Knight/CommonChartSupply.lean`
(re-exported here, names unchanged). The `Nonempty` classification cashouts below go through the
direct selected-chart consumer (`Knight/SelectedCommonCharts.lean`) and build no chain; the chain
constructors remain for applications that want an actual chain.

Not root-exported, like the boundary vocabulary it serves.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open TypeTower
open Value

universe w

namespace KnightRealization

variable {β₁ β₂ : LimitStage} {M₁ M₂ : Type w}
variable {hβ₁ : blockStage 0 ≤ β₁} {hβ₂ : blockStage 0 ≤ β₂}
variable {W₁ : KnightRealization β₁ M₁} {W₂ : KnightRealization β₂ M₂}
variable {R₁ : KnightRealization (blockStage 0) M₁}
variable {R₂ : KnightRealization (blockStage 0) M₂}

/-- The occurrence data before the one genuinely cross-source equation is supplied.
This is the most literal interface a Knight-VC producer can return. -/
structure PairedOccurrences where
  arity : ℕ
  tuple₁ : Fin arity ↪ M₁
  tuple₂ : Fin arity ↪ M₂
  type₁ : S β₁.1 arity
  type₂ : S β₂.1 arity
  eval₁ : W₁.eval tuple₁ = some type₁
  eval₂ : W₂.eval tuple₂ = some type₂

namespace PairedOccurrences

/-- To match two high occurrences, one does not need their high labels to
agree.  The paired consumer asks only for the same owned row scheme and the
same labels after strict reduction to the source stage. -/
theorem reduced_eq_of_scheme_and_truncatedLabels
    (d : PairedOccurrences (W₁ := W₁) (W₂ := W₂))
    (hScheme : d.type₁.scheme = d.type₂.scheme)
    (hLabel : HEq
      (fun c : Cell d.type₁.scheme.scheme =>
        truncExt (blockStage 0).1 (d.type₁.label c))
      (fun c : Cell d.type₂.scheme.scheme =>
        truncExt (blockStage 0).1 (d.type₂.label c))) :
    reduceType (blockStage 0).2 hβ₁ d.type₁ =
      reduceType (blockStage 0).2 hβ₂ d.type₂ :=
  StageType.ext hScheme hLabel

/-- Equality of source reductions is the only cross-source field needed to turn
two evaluated occurrences into a paired cover. -/
def toPairedCover (d : PairedOccurrences (W₁ := W₁) (W₂ := W₂))
    (hred : reduceType (blockStage 0).2 hβ₁ d.type₁ =
      reduceType (blockStage 0).2 hβ₂ d.type₂) :
    PairedCover hβ₁ hβ₂ W₁ W₂ where
  arity := d.arity
  tuple₁ := d.tuple₁
  tuple₂ := d.tuple₂
  type₁ := d.type₁
  type₂ := d.type₂
  eval₁ := d.eval₁
  eval₂ := d.eval₂
  red_eq := hred

/-- The retained-face portion of the source-reduction equation is automatic.
It uses only the old paired cover, the shared embedding, and exact parent
consistency.  Thus a producer's new semantic work is confined to fresh cells. -/
theorem reductions_agree_on_retainedFace
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    (nd : PairedCover hβ₁ hβ₂ W₁ W₂)
    (d : PairedOccurrences (W₁ := W₁) (W₂ := W₂))
    (f : Fin nd.arity ↪ Fin d.arity)
    (h₁ : f.trans d.tuple₁ = nd.tuple₁) (h₂ : f.trans d.tuple₂ = nd.tuple₂) :
    typeMap f (reduceType (blockStage 0).2 hβ₂ d.type₂) =
      typeMap f (reduceType (blockStage 0).2 hβ₁ d.type₁) :=
  red_agree_on_base hW₁c hW₂c nd h₁ d.eval₁ h₂ d.eval₂

end PairedOccurrences

/-- The exact construction-facing datum for one successor of a paired node.
The target-label face equations are deliberately absent: exact parent consistency
reconstructs them from the two tuple equations. -/
structure PairedExtensionData
    (nd : PairedCover hβ₁ hβ₂ W₁ W₂) where
  next : PairedCover hβ₁ hβ₂ W₁ W₂
  emb : Fin nd.arity ↪ Fin next.arity
  trans₁ : emb.trans next.tuple₁ = nd.tuple₁
  trans₂ : emb.trans next.tuple₂ = nd.tuple₂

namespace PairedExtensionData

/-- Exact consistency supplies all label-restriction plumbing. -/
def toStep {nd : PairedCover hβ₁ hβ₂ W₁ W₂}
    (d : PairedExtensionData nd)
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent) :
    PairedStep nd d.next :=
  PairedStep.ofEmb hW₁c hW₂c d.emb d.trans₁ d.trans₂

end PairedExtensionData

/-- A synchronized run only records what a producer naturally proves at each
scheduled step.  Global coverage is not an input. -/
structure ScheduledPairedRun
    (s : PairedCover hβ₁ hβ₂ W₁ W₂)
    (e : ℕ → M₁ ⊕ M₂) where
  node : ℕ → PairedCover hβ₁ hβ₂ W₁ W₂
  node_zero : node 0 = s
  step : ∀ k, PairedStep (node k) (node (k + 1))
  serves_left : ∀ k x, e k = Sum.inl x →
    ∃ i : Fin (node (k + 1)).arity, (node (k + 1)).tuple₁ i = x
  serves_right : ∀ k y, e k = Sum.inr y →
    ∃ i : Fin (node (k + 1)).arity, (node (k + 1)).tuple₂ i = y

namespace ScheduledPairedRun

/-- Alternating fair scheduling is the entire remaining recursion cashout. -/
def toFair {s : PairedCover hβ₁ hβ₂ W₁ W₂} {e : ℕ → M₁ ⊕ M₂}
    (r : ScheduledPairedRun s e) (he : Function.Surjective e) :
    FairPairedChain s where
  node := r.node
  node_zero := r.node_zero
  step := r.step
  covers_left := by
    intro x
    obtain ⟨k, hk⟩ := he (Sum.inl x)
    obtain ⟨i, hi⟩ := r.serves_left k x hk
    exact ⟨k + 1, i, hi⟩
  covers_right := by
    intro y
    obtain ⟨k, hk⟩ := he (Sum.inr y)
    obtain ⟨i, hi⟩ := r.serves_right k y hk
    exact ⟨k + 1, i, hi⟩

end ScheduledPairedRun

/-- Backward cashout: the scheduled-run interface already reaches the merged
classification theorem; no WAP, menu, or transcript datum appears. -/
theorem nonempty_iso_of_scheduledPairedRun [Countable M₁] [Countable M₂]
    (hW₁c : W₁.IsExactParentConsistent) (hW₂c : W₂.IsExactParentConsistent)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂)
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} {e : ℕ → M₁ ⊕ M₂}
    (r : ScheduledPairedRun s e) (he : Function.Surjective e) :
    Nonempty (R₁.Iso R₂) :=
  nonempty_iso_of_fairPairedChain hW₁c hW₂c hred₁ hred₂ (r.toFair he)

/-! ## A still smaller, source-level consumer

The proof of `nonempty_iso_of_fairPairedChain` does not consume the label-map
fields of `PairedStep`.  It only consumes a monotone sequence of common source
charts.  The following direct formulation makes that quotient explicit; its nodes
are the `CommonChartNode`s of `Knight/CommonChartSupply.lean`. -/

variable {α : LimitStage}
variable {A₁ : KnightRealization α M₁} {A₂ : KnightRealization α M₂}

/-- A monotone exhaustive chain of common source charts.  Consecutive chart
labels need not be related: only their tuple coordinates are retained. -/
structure FairCommonChartChain where
  node : ℕ → CommonChartNode (A₁ := A₁) (A₂ := A₂)
  emb : ∀ k, Fin (node k).arity ↪ Fin (node (k + 1)).arity
  trans₁ : ∀ k, (emb k).trans (node (k + 1)).tuple₁ = (node k).tuple₁
  trans₂ : ∀ k, (emb k).trans (node (k + 1)).tuple₂ = (node k).tuple₂
  covers_left : ∀ x : M₁, ∃ (k : ℕ) (i : Fin (node k).arity), (node k).tuple₁ i = x
  covers_right : ∀ y : M₂, ∃ (k : ℕ) (i : Fin (node k).arity), (node k).tuple₂ i = y

/-! ## Height-flexible certification scaffolding

The source-level consumer never compares the higher witnesses used at two
successive construction steps.  A producer may therefore choose fresh stages
and fresh linked witnesses for each scheduled requirement, prove one paired
occurrence there, and immediately forget them after projecting its common
source chart.  This is strictly an adapter statement: it does not construct
the paired occurrence. -/

/-- A literal reduct link automatically supplies the source evaluation field
used below.  It is included in the structure only to avoid dependent transport
noise, not as additional producer mathematics. -/
theorem sourceEval_of_linked {A B : LimitStage} {N : Type w}
    {R : KnightRealization A N} {W : KnightRealization B N}
    (h : A ≤ B) (hred : W.reduct h = R) {n : ℕ} {t : Fin n ↪ N}
    {q : S B.1 n} (hq : W.eval t = some q) :
    R.eval t = some (reduceType A.2 h q) := by
  have hfun : (W.reduct h).eval t = R.eval t :=
    congrArg (fun X : KnightRealization A N => X.eval t) hred
  rw [← hfun, Realization.reduct_eval, hq]
  rfl

/-- One common-chart extension certified at arbitrary convenient higher
stages.  The stages and witnesses are existential scaffolding local to this
single step. -/
structure HeightFlexibleCommonChartExtension
    (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (z : M₁ ⊕ M₂) where
  β₁ : LimitStage
  β₂ : LimitStage
  hβ₁ : α ≤ β₁
  hβ₂ : α ≤ β₂
  W₁ : KnightRealization β₁ M₁
  W₂ : KnightRealization β₂ M₂
  reduct₁ : W₁.reduct hβ₁ = A₁
  reduct₂ : W₂.reduct hβ₂ = A₂
  arity : ℕ
  tuple₁ : Fin arity ↪ M₁
  tuple₂ : Fin arity ↪ M₂
  type₁ : S β₁.1 arity
  type₂ : S β₂.1 arity
  eval₁ : W₁.eval tuple₁ = some type₁
  eval₂ : W₂.eval tuple₂ = some type₂
  reduced_eq :
    reduceType α.2 hβ₁ type₁ = reduceType α.2 hβ₂ type₂
  source_eval₁ : A₁.eval tuple₁ = some (reduceType α.2 hβ₁ type₁)
  source_eval₂ : A₂.eval tuple₂ = some (reduceType α.2 hβ₂ type₂)
  emb : Fin nd.arity ↪ Fin arity
  trans₁ : emb.trans tuple₁ = nd.tuple₁
  trans₂ : emb.trans tuple₂ = nd.tuple₂
  serves_left : ∀ x, z = Sum.inl x → ∃ i, tuple₁ i = x
  serves_right : ∀ y, z = Sum.inr y → ∃ i, tuple₂ i = y

namespace HeightFlexibleCommonChartExtension

/-- **The smart constructor**: the source evaluations are DERIVED from the reduct links
(`sourceEval_of_linked`) — a producer supplies only the linked witnesses, the finite
occurrence, its reduced-label equality, the restriction, and the served point; the
`source_eval` fields are never independent obligations. -/
noncomputable def ofLinked {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)} {z : M₁ ⊕ M₂}
    (β₁ β₂ : LimitStage) (hβ₁ : α ≤ β₁) (hβ₂ : α ≤ β₂)
    (W₁ : KnightRealization β₁ M₁) (W₂ : KnightRealization β₂ M₂)
    (reduct₁ : W₁.reduct hβ₁ = A₁) (reduct₂ : W₂.reduct hβ₂ = A₂)
    (arity : ℕ) (tuple₁ : Fin arity ↪ M₁) (tuple₂ : Fin arity ↪ M₂)
    (type₁ : S β₁.1 arity) (type₂ : S β₂.1 arity)
    (eval₁ : W₁.eval tuple₁ = some type₁) (eval₂ : W₂.eval tuple₂ = some type₂)
    (reduced_eq : reduceType α.2 hβ₁ type₁ = reduceType α.2 hβ₂ type₂)
    (emb : Fin nd.arity ↪ Fin arity)
    (trans₁ : emb.trans tuple₁ = nd.tuple₁) (trans₂ : emb.trans tuple₂ = nd.tuple₂)
    (serves_left : ∀ x, z = Sum.inl x → ∃ i, tuple₁ i = x)
    (serves_right : ∀ y, z = Sum.inr y → ∃ i, tuple₂ i = y) :
    HeightFlexibleCommonChartExtension nd z :=
  { β₁ := β₁, β₂ := β₂, hβ₁ := hβ₁, hβ₂ := hβ₂, W₁ := W₁, W₂ := W₂
    reduct₁ := reduct₁, reduct₂ := reduct₂
    arity := arity, tuple₁ := tuple₁, tuple₂ := tuple₂
    type₁ := type₁, type₂ := type₂, eval₁ := eval₁, eval₂ := eval₂
    reduced_eq := reduced_eq
    source_eval₁ := sourceEval_of_linked hβ₁ reduct₁ eval₁
    source_eval₂ := sourceEval_of_linked hβ₂ reduct₂ eval₂
    emb := emb, trans₁ := trans₁, trans₂ := trans₂
    serves_left := serves_left, serves_right := serves_right }

/-- Forget the per-step higher stages and witnesses. -/
noncomputable def toCommonChartExtension
    {nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)} {z : M₁ ⊕ M₂}
    (d : HeightFlexibleCommonChartExtension nd z) : CommonChartExtension nd z := by
  exact {
    next := {
      arity := d.arity
      tuple₁ := d.tuple₁
      tuple₂ := d.tuple₂
      type := reduceType α.2 d.hβ₁ d.type₁
      eval₁ := d.source_eval₁
      eval₂ := by rw [d.reduced_eq]; exact d.source_eval₂ }
    emb := d.emb
    trans₁ := d.trans₁
    trans₂ := d.trans₂
    serves_left := d.serves_left
    serves_right := d.serves_right }

end HeightFlexibleCommonChartExtension

/-- A per-request high-occurrence theorem, allowed to rebuild its higher
certification scaffolding independently at every call. -/
def HeightFlexibleCommonChartStepSupply : Prop :=
  ∀ (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)) (z : M₁ ⊕ M₂),
    Nonempty (HeightFlexibleCommonChartExtension nd z)

/-- Height-flexible certification supplies the source-level density theorem;
no compatibility between the chosen stages or higher witnesses is consumed. -/
theorem commonChartStepSupply_of_heightFlexible
    (h : HeightFlexibleCommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    CommonChartStepSupply (A₁ := A₁) (A₂ := A₂) := by
  intro nd z
  exact ⟨(h nd z).some.toCommonChartExtension⟩

/-- Construction-relative version: the projected next source chart must
preserve the selected invariant, but the higher scaffolding remains local. -/
def RestrictedHeightFlexibleCommonChartStepSupply
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop) : Prop :=
  ∀ (nd : CommonChartNode (A₁ := A₁) (A₂ := A₂)), Good nd →
    ∀ z : M₁ ⊕ M₂,
      ∃ d : HeightFlexibleCommonChartExtension nd z,
        Good d.toCommonChartExtension.next

/-- Restricted height-flexible certification feeds the selected closed
subcategory consumer. -/
theorem restrictedCommonChartStepSupply_of_heightFlexible
    {Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop}
    (h : RestrictedHeightFlexibleCommonChartStepSupply
      (A₁ := A₁) (A₂ := A₂) Good) :
    RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good := by
  intro nd hnd z
  obtain ⟨d, hd⟩ := h nd hnd z
  exact ⟨⟨d.toCommonChartExtension, hd⟩⟩

namespace FairCommonChartChain

noncomputable def compositeEmb (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂))
    {j k : ℕ} (h : j ≤ k) : Fin (c.node j).arity ↪ Fin (c.node k).arity :=
  Nat.leRecOn h (fun {i} e => e.trans (c.emb i)) (Function.Embedding.refl _)

theorem compositeEmb_self (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂))
    {j : ℕ} (h : j ≤ j) : c.compositeEmb h = Function.Embedding.refl _ :=
  Nat.leRecOn_self _

theorem compositeEmb_succ (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂))
    {j k : ℕ} (h1 : j ≤ k) (h2 : j ≤ k + 1) :
    c.compositeEmb h2 = (c.compositeEmb h1).trans (c.emb k) :=
  Nat.leRecOn_succ h1 _

theorem compositeEmb_tuple₁ (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) {j : ℕ} :
    ∀ {k : ℕ} (h : j ≤ k) (i : Fin (c.node j).arity),
      (c.node k).tuple₁ (c.compositeEmb h i) = (c.node j).tuple₁ i := by
  intro k h
  induction k, h using Nat.le_induction with
  | base => intro i; rw [compositeEmb_self]; rfl
  | succ k hk ih =>
    intro i
    rw [c.compositeEmb_succ hk, Function.Embedding.trans_apply]
    exact (DFunLike.congr_fun (c.trans₁ k) (c.compositeEmb hk i)).trans (ih i)

theorem compositeEmb_tuple₂ (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) {j : ℕ} :
    ∀ {k : ℕ} (h : j ≤ k) (i : Fin (c.node j).arity),
      (c.node k).tuple₂ (c.compositeEmb h i) = (c.node j).tuple₂ i := by
  intro k h
  induction k, h using Nat.le_induction with
  | base => intro i; rw [compositeEmb_self]; rfl
  | succ k hk ih =>
    intro i
    rw [c.compositeEmb_succ hk, Function.Embedding.trans_apply]
    exact (DFunLike.congr_fun (c.trans₂ k) (c.compositeEmb hk i)).trans (ih i)

def family (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    Set (Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) :=
  {x | ∃ (k : ℕ) (σ : Fin x.1 → Fin (c.node k).arity),
    (c.node k).tuple₁ ∘ σ = x.2.1 ∧ (c.node k).tuple₂ ∘ σ = x.2.2}

theorem family_empty_mem (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    (⟨0, Fin.elim0, Fin.elim0⟩ : Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family :=
  ⟨0, fun i => i.elim0, funext fun i => i.elim0, funext fun i => i.elim0⟩

theorem family_commonChart (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    ∀ x ∈ c.family, HasCommonChart A₁ A₂ x.2.1 x.2.2 := by
  rintro x ⟨k, σ, hσ₁, hσ₂⟩
  exact ⟨(c.node k).arity, (c.node k).tuple₁, (c.node k).tuple₂, σ,
    (c.node k).type, (c.node k).eval₁, (c.node k).eval₂, hσ₁, hσ₂⟩

theorem family_forth (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    ∀ x ∈ c.family, ∀ m : M₁, ∃ n' : M₂,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family := by
  rintro ⟨a0, a, b⟩ ⟨k, σ, hσ₁, hσ₂⟩ m
  obtain ⟨k', i, hi⟩ := c.covers_left m
  refine ⟨(c.node (max k k')).tuple₂ (c.compositeEmb (le_max_right k k') i),
    max k k', Fin.snoc (fun j => c.compositeEmb (le_max_left k k') (σ j))
      (c.compositeEmb (le_max_right k k') i), funext fun j => ?_, funext fun j => ?_⟩
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
      exact (c.compositeEmb_tuple₁ (le_max_right k k') i).trans hi
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.compositeEmb_tuple₁ (le_max_left k k') (σ j)).trans (congrFun hσ₁ j)
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.compositeEmb_tuple₂ (le_max_left k k') (σ j)).trans (congrFun hσ₂ j)

theorem family_back (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :
    ∀ x ∈ c.family, ∀ n' : M₂, ∃ m : M₁,
      (⟨x.1 + 1, Fin.snoc x.2.1 m, Fin.snoc x.2.2 n'⟩ :
        Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family := by
  rintro ⟨a0, a, b⟩ ⟨k, σ, hσ₁, hσ₂⟩ n'
  obtain ⟨k', i, hi⟩ := c.covers_right n'
  refine ⟨(c.node (max k k')).tuple₁ (c.compositeEmb (le_max_right k k') i),
    max k k', Fin.snoc (fun j => c.compositeEmb (le_max_left k k') (σ j))
      (c.compositeEmb (le_max_right k k') i), funext fun j => ?_, funext fun j => ?_⟩
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.compositeEmb_tuple₁ (le_max_left k k') (σ j)).trans (congrFun hσ₁ j)
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp only [Function.comp_apply, Fin.snoc_last]
      exact (c.compositeEmb_tuple₂ (le_max_right k k') i).trans hi
    · simp only [Function.comp_apply, Fin.snoc_castSucc]
      exact (c.compositeEmb_tuple₂ (le_max_left k k') (σ j)).trans (congrFun hσ₂ j)

end FairCommonChartChain

open Classical in
/-- Rasiowa--Sikorski without set-theoretic machinery: one local density
theorem plus a surjective schedule produces the exhaustive chain, and the chain
starts at the seed. -/
theorem exists_fairCommonChartChain_of_stepSupply'
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    ∃ c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂), c.node 0 = seed := by
  obtain ⟨e, he⟩ := exists_surjective_nat (M₁ ⊕ M₂)
  let node : ℕ → CommonChartNode (A₁ := A₁) (A₂ := A₂) :=
    Nat.rec seed (fun k nd => (supply nd (e k)).some.next)
  let ext (k : ℕ) : CommonChartExtension (node k) (e k) :=
    (supply (node k) (e k)).some
  have node_succ (k : ℕ) : node (k + 1) = (ext k).next := rfl
  refine ⟨{
    node := node
    emb := fun k => (node_succ k) ▸ (ext k).emb
    trans₁ := fun k => ?_
    trans₂ := fun k => ?_
    covers_left := fun x => ?_
    covers_right := fun y => ?_ }, rfl⟩
  · simpa only [node_succ k] using (ext k).trans₁
  · simpa only [node_succ k] using (ext k).trans₂
  · obtain ⟨k, hk⟩ := he (Sum.inl x)
    obtain ⟨i, hi⟩ := (ext k).serves_left x hk
    exact ⟨k + 1, (node_succ k) ▸ i, by simpa only [node_succ k] using hi⟩
  · obtain ⟨k, hk⟩ := he (Sum.inr y)
    obtain ⟨i, hi⟩ := (ext k).serves_right y hk
    exact ⟨k + 1, (node_succ k) ▸ i, by simpa only [node_succ k] using hi⟩

/-- The exhaustive chain, in its original interface (the seed is forgotten). -/
theorem exists_fairCommonChartChain_of_stepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    Nonempty (FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :=
  let ⟨c, _⟩ := exists_fairCommonChartChain_of_stepSupply' seed supply
  ⟨c⟩

open Classical in
/-- Restricted Rasiowa--Sikorski cashout.  A good seed and density preserving
`Good` suffice; the ambient class of all common charts need not amalgamate.  The
chain starts at the seed. -/
theorem exists_fairCommonChartChain_of_restrictedStepSupply'
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∃ c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂), c.node 0 = seed := by
  obtain ⟨e, he⟩ := exists_surjective_nat (M₁ ⊕ M₂)
  let selected (nd : { nd : CommonChartNode (A₁ := A₁) (A₂ := A₂) // Good nd })
      (z : M₁ ⊕ M₂) : GoodCommonChartExtension Good nd.1 z :=
    (supply nd.1 nd.2 z).some
  let state : ℕ → { nd : CommonChartNode (A₁ := A₁) (A₂ := A₂) // Good nd } :=
    Nat.rec ⟨seed, seed_good⟩ fun k nd =>
      ⟨(selected nd (e k)).extension.next, (selected nd (e k)).good_next⟩
  let node (k : ℕ) : CommonChartNode (A₁ := A₁) (A₂ := A₂) := (state k).1
  let ext (k : ℕ) : CommonChartExtension (node k) (e k) :=
    (selected (state k) (e k)).extension
  have node_succ (k : ℕ) : node (k + 1) = (ext k).next := rfl
  refine ⟨{
    node := node
    emb := fun k => (node_succ k) ▸ (ext k).emb
    trans₁ := fun k => ?_
    trans₂ := fun k => ?_
    covers_left := fun x => ?_
    covers_right := fun y => ?_ }, rfl⟩
  · simpa only [node_succ k] using (ext k).trans₁
  · simpa only [node_succ k] using (ext k).trans₂
  · obtain ⟨k, hk⟩ := he (Sum.inl x)
    obtain ⟨i, hi⟩ := (ext k).serves_left x hk
    exact ⟨k + 1, (node_succ k) ▸ i, by simpa only [node_succ k] using hi⟩
  · obtain ⟨k, hk⟩ := he (Sum.inr y)
    obtain ⟨i, hi⟩ := (ext k).serves_right y hk
    exact ⟨k + 1, (node_succ k) ▸ i, by simpa only [node_succ k] using hi⟩

/-- The restricted chain, in its original interface (the seed is forgotten). -/
theorem exists_fairCommonChartChain_of_restrictedStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    Nonempty (FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) :=
  let ⟨c, _⟩ := exists_fairCommonChartChain_of_restrictedStepSupply' Good seed seed_good supply
  ⟨c⟩

/-- Every node's tuple pair belongs to the chain's extension family. -/
theorem FairCommonChartChain.node_mem_family
    (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) (k : ℕ) :
    (⟨(c.node k).arity, ⇑(c.node k).tuple₁, ⇑(c.node k).tuple₂⟩ :
      Σ n : ℕ, (Fin n → M₁) × (Fin n → M₂)) ∈ c.family :=
  ⟨k, id, rfl, rfl⟩

/-- Backward-minimal classification cashout: an exhaustive monotone sequence
of common source charts already gives the isomorphism. -/
theorem nonempty_iso_of_fairCommonChartChain [Countable M₁] [Countable M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) : Nonempty (A₁.Iso A₂) :=
  nonempty_iso_of_commonCharts hA₁ hA₂ c.family c.family_empty_mem
    c.family_commonChart c.family_forth c.family_back

/-- Complete one-step-density cashout: the local common-chart extension
theorem alone yields the source isomorphism.  Proved by the direct selected-chart
consumer with every chart good; the `Nonempty` instances are no longer used. -/
theorem nonempty_iso_of_commonChartStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    Nonempty (A₁.Iso A₂) :=
  let ⟨e, _⟩ := exists_iso_of_selectedCommonCharts hA₁ hA₂ (fun _ => True) seed trivial
    (restrictedCommonChartStepSupply_true supply)
  ⟨e⟩

/-- The same classification cashout on a construction-selected closed
subcategory.  This is the direct consumer for a weak-ready-arrow invariant; it is
proved by `exists_iso_of_selectedCommonCharts`, and the `Nonempty` instances are no
longer used. -/
theorem nonempty_iso_of_restrictedCommonChartStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    Nonempty (A₁.Iso A₂) :=
  let ⟨e, _⟩ := exists_iso_of_selectedCommonCharts hA₁ hA₂ Good seed seed_good supply
  ⟨e⟩

/-- Final forcing-lite boundary: for two countable models, local density of
common source charts is the only open hypothesis.  The seed is the empty
common chart supplied by model covering. -/
theorem nonempty_iso_of_commonChartStepSupply_of_isModel
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    {B₁ : KnightRealization (blockStage 0) M₁}
    {B₂ : KnightRealization (blockStage 0) M₂}
    (hB₁ : B₁.IsModel) (hB₂ : B₂.IsModel)
    (supply : CommonChartStepSupply (A₁ := B₁) (A₂ := B₂)) :
    Nonempty (B₁.Iso B₂) := by
  obtain ⟨p₁, hp₁⟩ := exists_eval_empty hB₁
  obtain ⟨p₂, hp₂⟩ := exists_eval_empty hB₂
  have hp : p₁ = p₂ := Subsingleton.elim _ _
  subst p₂
  let seed : CommonChartNode (A₁ := B₁) (A₂ := B₂) := {
    arity := 0
    tuple₁ := Function.Embedding.ofIsEmpty
    tuple₂ := Function.Embedding.ofIsEmpty
    type := p₁
    eval₁ := hp₁
    eval₂ := hp₂ }
  exact nonempty_iso_of_commonChartStepSupply hB₁.consistent hB₂.consistent seed supply

/-- The merged high-witness fair chain forgets to the source-level quotient.
In particular its inter-node label-map fields are certification scaffolding,
not data consumed by classification. -/
noncomputable def FairPairedChain.toFairCommonChartChain
    {s : PairedCover hβ₁ hβ₂ W₁ W₂} (c : FairPairedChain s)
    (hred₁ : W₁.reduct hβ₁ = R₁) (hred₂ : W₂.reduct hβ₂ = R₂) :
    FairCommonChartChain (A₁ := R₁) (A₂ := R₂) where
  node k := {
    arity := (c.node k).arity
    tuple₁ := (c.node k).tuple₁
    tuple₂ := (c.node k).tuple₂
    type := (c.node k).sourceType
    eval₁ := (c.node k).source_eval₁ hred₁
    eval₂ := (c.node k).source_eval₂ hred₂ }
  emb k := (c.step k).emb
  trans₁ k := (c.step k).trans₁
  trans₂ k := (c.step k).trans₂
  covers_left := c.covers_left
  covers_right := c.covers_right

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.RootedKarp
section _Consolidated_014

/-! # Root-preserving classification: chain adapters and compatibility signatures

This module is the historical import path for root-preserving classification. It re-exports

* `Knight/RootedPotentialIso.lean` — `rootedPotentialIso`, `exists_equiv_of_mem`,
  `exists_iso_of_potentialIso_mem`, `exists_iso_of_commonCharts_mem`: a potential isomorphism
  yields, on countable carriers, an isomorphism extending any member pair literally;
* `Knight/SelectedCommonCharts.lean` — the direct consumer
  `exists_iso_of_selectedCommonCharts`: one good seed and restricted one-step supply already
  give the root-preserving isomorphism, with no fair chart chain and no `Nonempty` carriers;
* `Knight/CommonChartChain.lean` — the historical fair-chain vocabulary.

It keeps the chain adapter `exists_iso_of_fairCommonChartChain`, for applications that have an
actual chain, and the compatibility signatures `exists_iso_of_commonChartStepSupply` and
`exists_iso_of_restrictedCommonChartStepSupply`, which are now proved by the direct consumer and
build no chain.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower

universe w

namespace KnightRealization

variable {M₁ M₂ : Type w} {α : LimitStage}
variable {A₁ : KnightRealization α M₁} {A₂ : KnightRealization α M₂}

/-- Root-preserving classification cashout: the isomorphism from an exhaustive chain extends
every node's tuple correspondence literally. -/
theorem exists_iso_of_fairCommonChartChain [Countable M₁] [Countable M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (c : FairCommonChartChain (A₁ := A₁) (A₂ := A₂)) (k : ℕ) :
    ∃ e : A₁.Iso A₂, ∀ i, e.1 ((c.node k).tuple₁ i) = (c.node k).tuple₂ i :=
  exists_iso_of_commonCharts_mem hA₁ hA₂ c.family c.family_empty_mem c.family_commonChart
    c.family_forth c.family_back (c.node_mem_family k)

/-- Root-preserving one-step-density cashout: the isomorphism extends the seed chart. This is
the direct consumer with every chart good; the `Nonempty` instances are no longer used. -/
theorem exists_iso_of_commonChartStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (supply : CommonChartStepSupply (A₁ := A₁) (A₂ := A₂)) :
    ∃ e : A₁.Iso A₂, ∀ i, e.1 (seed.tuple₁ i) = seed.tuple₂ i :=
  exists_iso_of_selectedCommonCharts hA₁ hA₂ (fun _ => True) seed trivial
    (restrictedCommonChartStepSupply_true supply)

/-- Root-preserving restricted cashout: the isomorphism extends the good seed chart. Kept as the
compatibility signature of `exists_iso_of_selectedCommonCharts`; the `Nonempty` instances are no
longer used. -/
theorem exists_iso_of_restrictedCommonChartStepSupply
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    (hA₁ : A₁.IsExactParentConsistent) (hA₂ : A₂.IsExactParentConsistent)
    (Good : CommonChartNode (A₁ := A₁) (A₂ := A₂) → Prop)
    (seed : CommonChartNode (A₁ := A₁) (A₂ := A₂))
    (seed_good : Good seed)
    (supply : RestrictedCommonChartStepSupply (A₁ := A₁) (A₂ := A₂) Good) :
    ∃ e : A₁.Iso A₂, ∀ i, e.1 (seed.tuple₁ i) = seed.tuple₂ i :=
  exists_iso_of_selectedCommonCharts hA₁ hA₂ Good seed seed_good supply

end KnightRealization

end VaughtConjecture.Knight

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.RootedExtension
section _Consolidated_015

/-! # The core-rooted extension property and its back-and-forth consumer

Knight's Prop. 7.3.3 is a ONE-model, core-rooted extension theorem: over tuples containing a
finite core, every coface satisfying the forced characteristic-arity/anchor restrictions is
realized.  Prop. 10.2.1 then says "apply Prop. 7.3.3 and perform a back-and-forth".  This
module compiles that back-and-forth, generically:

* `RootedAdmissibility α` — a predicate on rooted extensions (root embedding, base label,
  extension label);
* `RootedExtensionOver W core Adm` — over every evaluated tuple containing `core`, every
  admissible rooted extension of the realized label is realized in `W`;
* `RealizedAdmissible W Adm` — every realized rooted extension is admissible;
* `restrictedStepSupply_of_rootedExtension` — the extension property for ONE shared
  admissibility predicate, with every realized extension admissible, yields the selected
  transfer step below every common chart containing the cores;
* `nonempty_iso_of_rootedExtension` — hence two exactly-consistent covering realizations on
  countable carriers with cores of equal label are isomorphic.

This is a SUFFICIENT ADAPTER for the pair-local interface of `TerminalParameterCode`
(`PairLocalTerminalData`): the seed's actual consumer (Prop. 10.2.1) only alternates
Prop. 7.3.3 in a back-and-forth, i.e. needs one selected transfer step at each reached
common chart, not a global one-model extension theory.

The proof is the restricted common-chart step supply below core-containing nodes, seeded by
the cores (`nonempty_iso_of_restrictedCommonChartStepSupply`): a scheduled new point is
absorbed by covering into a realized rooted extension, which is admissible, hence realized
over the other side's chart by the extension property.  No universal menu intersection
between arbitrary source models is involved.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open TypeTower KnightRealization

universe w

/-- An admissibility predicate on rooted extensions: root embedding, base label, extension
label. -/
abbrev RootedAdmissibility (α : LimitStage) : Type 1 :=
  ∀ {n N : ℕ}, (Fin n ↪ Fin N) → S α.1 n → S α.1 N → Prop

variable {α : LimitStage} {M : Type w}

/-- **The core-rooted extension property** (Prop. 7.3.3 shape): over every evaluated tuple
containing the core, every admissible rooted extension of the realized label is realized. -/
def RootedExtensionOver (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M)
    (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n : ℕ} (t : Fin n ↪ M) (p : S α.1 n), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p →
    ∀ {N : ℕ} (f : Fin n ↪ Fin N) (P : S α.1 N), typeMap f P = some p → Adm f p P →
      ∃ u : Fin N ↪ M, f.trans u = t ∧ W.eval u = some P

/-- Every realized rooted extension **over a tuple containing the root** is admissible
(root-sensitive: the back-and-forth only consults admissibility at charts containing the
selected root, and it carries the root embedding). -/
def RealizedAdmissibleOver (W : KnightRealization α M) {c : ℕ} (core : Fin c ↪ M)
    (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n N : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (f : Fin n ↪ Fin N) (u : Fin N ↪ M)
    (P : S α.1 N), (∃ e : Fin c ↪ Fin n, e.trans t = core) →
    W.eval t = some p → f.trans u = t → W.eval u = some P → Adm f p P

/-- Every realized rooted extension is admissible (the root-free, stronger form). -/
def RealizedAdmissible (W : KnightRealization α M) (Adm : RootedAdmissibility α) : Prop :=
  ∀ {n N : ℕ} (t : Fin n ↪ M) (p : S α.1 n) (f : Fin n ↪ Fin N) (u : Fin N ↪ M)
    (P : S α.1 N), W.eval t = some p → f.trans u = t → W.eval u = some P → Adm f p P

theorem RealizedAdmissible.over {W : KnightRealization α M} {Adm : RootedAdmissibility α}
    (h : RealizedAdmissible W Adm) {c : ℕ} (core : Fin c ↪ M) :
    RealizedAdmissibleOver W core Adm :=
  fun t p f u P _ ht hf hu => h t p f u P ht hf hu

/-- The rooted embedding of a chart into a covering of its one-point extension. -/
theorem trans_snoc_cover {n k : ℕ} {t : Fin n ↪ M} {x : M} {hx : x ∉ Set.range t}
    {s : Fin (n + 1 + k) ↪ M} (hst : (Fin.castAddEmb k).trans s = snoc t x hx) :
    (Fin.castSuccEmb.trans (Fin.castAddEmb k)).trans s = t := by
  ext i
  have h := DFunLike.congr_fun hst (Fin.castSucc i)
  simp only [Function.Embedding.trans_apply, Fin.castAddEmb_apply] at h
  change s (Fin.castAdd k (Fin.castSucc i)) = t i
  rw [h]
  exact snoc_apply_castSucc t x hx i

theorem cover_mem_range {n k : ℕ} {t : Fin n ↪ M} {x : M} {hx : x ∉ Set.range t}
    {s : Fin (n + 1 + k) ↪ M} (hst : (Fin.castAddEmb k).trans s = snoc t x hx) :
    ∃ i, s i = x := by
  refine ⟨Fin.castAdd k (Fin.last n), ?_⟩
  have h := DFunLike.congr_fun hst (Fin.last n)
  simp only [Function.Embedding.trans_apply, Fin.castAddEmb_apply] at h
  rw [h]
  exact snoc_apply_last t x hx

/-- The common charts containing a given pair of cores. -/
def ContainsCores {M₁ M₂ : Type w} {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (nd : CommonChartNode (A₁ := W₁) (A₂ := W₂)) : Prop :=
  ∃ e : Fin c ↪ Fin nd.arity, e.trans nd.tuple₁ = core₁ ∧ e.trans nd.tuple₂ = core₂

/-- **The selected transfer step from the core-rooted extension property**: below every
common chart containing the cores, a scheduled point is absorbed — covering realizes a
rooted extension on its side, admissibility transfers it, and the other side's extension
property realizes it over the other chart. -/
theorem restrictedStepSupply_of_rootedExtension {M₁ M₂ : Type w}
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (h₁ : W₁.IsExactParentConsistent) (h₂ : W₂.IsExactParentConsistent)
    (hc₁ : W₁.IsInitialSegmentCovering) (hc₂ : W₂.IsInitialSegmentCovering)
    (Adm : RootedAdmissibility α) {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (hext₁ : RootedExtensionOver W₁ core₁ Adm) (hext₂ : RootedExtensionOver W₂ core₂ Adm)
    (hadm₁ : RealizedAdmissibleOver W₁ core₁ Adm) (hadm₂ : RealizedAdmissibleOver W₂ core₂ Adm) :
    RestrictedCommonChartStepSupply (A₁ := W₁) (A₂ := W₂) (ContainsCores core₁ core₂) := by
  classical
  rintro nd ⟨e, he₁, he₂⟩ z
  rcases z with x | y
  · by_cases hx : x ∈ Set.range nd.tuple₁
    · obtain ⟨i, hi⟩ := hx
      exact ⟨⟨⟨nd, Function.Embedding.refl _, rfl, rfl,
        fun x' hx' => ⟨i, hi.trans (Sum.inl.inj hx')⟩,
        fun y hy => absurd hy Sum.inl_ne_inr⟩, ⟨e, he₁, he₂⟩⟩⟩
    · obtain ⟨k, s₁, hst, hsome⟩ := hc₁ (snoc nd.tuple₁ x hx)
      obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
      let f : Fin nd.arity ↪ Fin (nd.arity + 1 + k) := Fin.castSuccEmb.trans (Fin.castAddEmb k)
      have hft : f.trans s₁ = nd.tuple₁ := trans_snoc_cover hst
      have hadm : Adm f nd.type P := hadm₁ nd.tuple₁ nd.type f s₁ P ⟨e, he₁⟩ nd.eval₁ hft hP
      have htm : typeMap f P = some nd.type := by
        rw [← exactParent_typeMap h₁ s₁ P f hP, hft]
        exact nd.eval₁
      obtain ⟨u, hut, huP⟩ := hext₂ nd.tuple₂ nd.type ⟨e, he₂⟩ nd.eval₂ f P htm hadm
      refine ⟨⟨⟨⟨nd.arity + 1 + k, s₁, u, P, hP, huP⟩, f, hft, hut, ?_, ?_⟩, ?_⟩⟩
      · intro x' hx'
        obtain ⟨i, hi⟩ := cover_mem_range hst
        exact ⟨i, hi.trans (Sum.inl.inj hx')⟩
      · exact fun y hy => absurd hy Sum.inl_ne_inr
      · refine ⟨e.trans f, ?_, ?_⟩
        · rw [Function.Embedding.trans_assoc, hft, he₁]
        · rw [Function.Embedding.trans_assoc, hut, he₂]
  · by_cases hy : y ∈ Set.range nd.tuple₂
    · obtain ⟨i, hi⟩ := hy
      exact ⟨⟨⟨nd, Function.Embedding.refl _, rfl, rfl,
        fun x hx => absurd hx.symm Sum.inl_ne_inr,
        fun y' hy' => ⟨i, hi.trans (Sum.inr.inj hy')⟩⟩, ⟨e, he₁, he₂⟩⟩⟩
    · obtain ⟨k, s₂, hst, hsome⟩ := hc₂ (snoc nd.tuple₂ y hy)
      obtain ⟨P, hP⟩ := Option.isSome_iff_exists.mp hsome
      let f : Fin nd.arity ↪ Fin (nd.arity + 1 + k) := Fin.castSuccEmb.trans (Fin.castAddEmb k)
      have hft : f.trans s₂ = nd.tuple₂ := trans_snoc_cover hst
      have hadm : Adm f nd.type P := hadm₂ nd.tuple₂ nd.type f s₂ P ⟨e, he₂⟩ nd.eval₂ hft hP
      have htm : typeMap f P = some nd.type := by
        rw [← exactParent_typeMap h₂ s₂ P f hP, hft]
        exact nd.eval₂
      obtain ⟨u, hut, huP⟩ := hext₁ nd.tuple₁ nd.type ⟨e, he₁⟩ nd.eval₁ f P htm hadm
      refine ⟨⟨⟨⟨nd.arity + 1 + k, u, s₂, P, huP, hP⟩, f, hut, hft, ?_, ?_⟩, ?_⟩⟩
      · exact fun x hx => absurd hx.symm Sum.inl_ne_inr
      · intro y' hy'
        obtain ⟨i, hi⟩ := cover_mem_range hst
        exact ⟨i, hi.trans (Sum.inr.inj hy')⟩
      · refine ⟨e.trans f, ?_, ?_⟩
        · rw [Function.Embedding.trans_assoc, hut, he₁]
        · rw [Function.Embedding.trans_assoc, hft, he₂]

/-- **The root-preserving back-and-forth consumer**: two exactly-consistent covering
realizations on countable carriers, with the core-rooted extension property for one shared
admissibility predicate, every realized rooted extension admissible, and cores of equal label,
are isomorphic by an isomorphism carrying one core onto the other coordinatewise. -/
theorem exists_iso_of_rootedExtension {M₁ M₂ : Type w}
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (h₁ : W₁.IsExactParentConsistent) (h₂ : W₂.IsExactParentConsistent)
    (hc₁ : W₁.IsInitialSegmentCovering) (hc₂ : W₂.IsInitialSegmentCovering)
    (Adm : RootedAdmissibility α) {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (s : S α.1 c) (hs₁ : W₁.eval core₁ = some s) (hs₂ : W₂.eval core₂ = some s)
    (hext₁ : RootedExtensionOver W₁ core₁ Adm) (hext₂ : RootedExtensionOver W₂ core₂ Adm)
    (hadm₁ : RealizedAdmissibleOver W₁ core₁ Adm) (hadm₂ : RealizedAdmissibleOver W₂ core₂ Adm) :
    ∃ e : W₁.Iso W₂, ∀ i, e.1 (core₁ i) = core₂ i :=
  exists_iso_of_restrictedCommonChartStepSupply h₁ h₂ (ContainsCores core₁ core₂)
    ⟨c, core₁, core₂, s, hs₁, hs₂⟩ ⟨Function.Embedding.refl _, rfl, rfl⟩
    (restrictedStepSupply_of_rootedExtension h₁ h₂ hc₁ hc₂ Adm core₁ core₂ hext₁ hext₂
      hadm₁ hadm₂)

/-- **The back-and-forth consumer**: two exactly-consistent covering realizations on
countable carriers, with the core-rooted extension property for one shared admissibility
predicate, every realized rooted extension admissible, and cores of equal label, are
isomorphic. -/
theorem nonempty_iso_of_rootedExtension {M₁ M₂ : Type w}
    [Countable M₁] [Countable M₂] [Nonempty M₁] [Nonempty M₂]
    {W₁ : KnightRealization α M₁} {W₂ : KnightRealization α M₂}
    (h₁ : W₁.IsExactParentConsistent) (h₂ : W₂.IsExactParentConsistent)
    (hc₁ : W₁.IsInitialSegmentCovering) (hc₂ : W₂.IsInitialSegmentCovering)
    (Adm : RootedAdmissibility α) {c : ℕ} (core₁ : Fin c ↪ M₁) (core₂ : Fin c ↪ M₂)
    (s : S α.1 c) (hs₁ : W₁.eval core₁ = some s) (hs₂ : W₂.eval core₂ = some s)
    (hext₁ : RootedExtensionOver W₁ core₁ Adm) (hext₂ : RootedExtensionOver W₂ core₂ Adm)
    (hadm₁ : RealizedAdmissibleOver W₁ core₁ Adm) (hadm₂ : RealizedAdmissibleOver W₂ core₂ Adm) :
    Nonempty (W₁.Iso W₂) :=
  let ⟨e, _⟩ := exists_iso_of_rootedExtension h₁ h₂ hc₁ hc₂ Adm core₁ core₂ s hs₁ hs₂ hext₁
    hext₂ hadm₁ hadm₂
  ⟨e⟩

end VaughtConjecture.Knight

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.VisibilityAlgebra
section _Consolidated_016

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

end _Consolidated_016

-- Source: VaughtConjecture.Knight.CappedLifting
section _Consolidated_017

/-! # The foundational original-cap lifting calculus

One literal lifting property, its identity and composition laws, old-face transport,
and generation by finite cover relations. These results do not depend on any concrete
carrier, code table, receiver or model. Historical public names remain in the
`CoatomBoundaryExtension` namespace for compatibility.

General lifting asserts existence for each ambient and cap. It does not assert a unique
extension or simultaneous cap preservation; those require injective restriction and are
supplied separately by `CappedLiftOfExtension`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CoatomBoundaryExtension

open Transform Value ExtOrd
open VaughtConjecture.AmalgamationPlan

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {I U J K : Finset ι × ℕ}

/-- A single literal old graded-pair lifting clause, also allowing equal
indices and empty source domains. No new whole-target lift is included. -/
def CappedLift (sem : Semantics D) (h : GradedLe I U) : Prop :=
  ∀ (p : D.below I → ExtOrd) (q : D.below U → ExtOrd) (γ : ExtOrd),
    RespectsSemanticsBelow sem I p → RespectsSemanticsBelow sem U q →
    SelfVis U.2 γ →
    (∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
    ∃ r : D.below U → ExtOrd, RespectsSemanticsBelow sem U r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ d, r (CellScheme.below.mono h d) = p d

/-- Equal indices require no appeal to strict-pair bountifulness. -/
theorem lift_refl : CappedLift sem (GradedLe.refl I) := by
  intro p q γ hp _ _ hag
  exact ⟨p, hp, fun d => (hag d).symm, fun _ => rfl⟩

/-- Empty overlap needs neither a positive grade nor a fictitious owner. -/
theorem lift_empty (h : GradedLe I U) [IsEmpty (D.below I)] : CappedLift sem h := by
  intro _ q _ _ hq _ _
  exact ⟨q, hq, fun _ => rfl, fun d => isEmptyElim d⟩

/-- The clause is supplied by the old scheme's actual bountifulness. -/
theorem lift_of_bountiful (hb : sem.IsBountiful)
    (hI : I ∈ Plan.gradedPlan D.plan) (hU : U ∈ Plan.gradedPlan D.plan)
    (h : GradedLe I U) : CappedLift sem h := by
  by_cases he : I = U
  · subst U
    exact lift_refl
  · intro p q γ hp hq hγ hag
    exact hb I U hI hU h he p q γ hp hq hγ hag

/-- Transport a lift along literal lower-domain equivalences. The restriction square must
commute, lawful sections must transport, and the old target grade must permit the new cap.
No global carrier equivalence or output bountifulness is assumed. -/
theorem CappedLift.of_equiv
    {ι' : Type*} [DecidableEq ι'] {A' : Finset ι'} {D' : CellScheme A'}
    {sem' : Semantics D'} {I' U' : Finset ι' × ℕ}
    {h : GradedLe I U} {h' : GradedLe I' U'}
    (eI : D'.below I' ≃ D.below I) (eU : D'.below U' ≃ D.below U)
    (hsquare : ∀ d, eU (CellScheme.below.mono h' d) = CellScheme.below.mono h (eI d))
    (hgrade : U'.2 ≤ U.2)
    (hsource : ∀ p, RespectsSemanticsBelow sem I p →
      RespectsSemanticsBelow sem' I' (p ∘ eI))
    (htarget : ∀ q, RespectsSemanticsBelow sem U q ↔
      RespectsSemanticsBelow sem' U' (q ∘ eU))
    (hl : CappedLift sem' h') : CappedLift sem h := by
  intro p q γ hp hq hγ hag
  obtain ⟨r, hr, hc, hf⟩ := hl (p ∘ eI) (q ∘ eU) γ (hsource p hp)
    ((htarget q).mp hq) (hγ.mono hgrade) (fun d => by
      simpa only [Function.comp_apply, hsquare] using hag (eI d))
  refine ⟨r ∘ eU.symm, (htarget _).mpr ?_, ?_, ?_⟩
  · simpa only [Function.comp_def, Equiv.symm_apply_apply] using hr
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hc (eU.symm d)
  · intro d
    have he : eU.symm (CellScheme.below.mono h d) = CellScheme.below.mono h' (eI.symm d) := by
      apply eU.injective
      rw [Equiv.apply_symm_apply, hsquare, Equiv.apply_symm_apply]
    rw [Function.comp_apply, he, hf, Function.comp_apply, Equiv.apply_symm_apply]

section FaceTransport

open CellScheme.restrictFace

variable {m n : ℕ} {D₀ : CellScheme (ι := Fin n) Finset.univ}
variable {s : Semantics D₀} {f : Fin m ↪ Fin n}
variable {hf : Finset.univ.image f ∈ D₀.plan}
variable {I' U' : Finset (Fin m) × ℕ}

/-- Only the old face is assumed bountiful. The surrounding semantics may
have arbitrary unfinished rows outside that face. -/
theorem lift_of_restrictFace
    (hb : (s.restrictFace f hf).IsBountiful)
    (hI : I' ∈ Plan.gradedPlan (D₀.restrictFace f hf).plan)
    (hU : U' ∈ Plan.gradedPlan (D₀.restrictFace f hf).plan)
    (h : GradedLe I' U') :
    CappedLift s ((gradedLe_pushGraded_iff f).mpr h) := by
  apply CappedLift.of_equiv (belowEquiv D₀ f hf rfl) (belowEquiv D₀ f hf rfl)
    (fun d => belowEquiv_mono D₀ f hf h d) le_rfl
    (fun _ hp => hp.restrictFace rfl) _ (lift_of_bountiful hb hI hU h)
  intro q
  exact ⟨fun hq => hq.restrictFace rfl, fun hq => by
    simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq.of_restrictFace rfl⟩

end FaceTransport

theorem CappedLift.comp {hIJ : GradedLe I J} {hJK : GradedLe J K}
    (hleft : CappedLift sem hIJ) (hright : CappedLift sem hJK) :
    CappedLift sem (hIJ.trans hJK) := by
  intro p q γ hp hq hγ hag
  obtain ⟨u, hu, hucap, huread⟩ := hleft p (q ∘ CellScheme.below.mono hJK) γ hp
    (hq.mono hJK) (hγ.mono hJK.2) hag
  obtain ⟨r, hr, hcap, hread⟩ := hright u q γ hu hq hγ (fun d => (hucap d).symm)
  exact ⟨r, hr, hcap, fun d => (hread (CellScheme.below.mono hIJ d)).trans (huread d)⟩

/-- Restrict a target after lawfully extending its actual ambient. The common target
grade keeps the permitted cap unchanged. Bottom supply comes from the second lift. -/
theorem CappedLift.restrict_target (hIJ : GradedLe I J) (hJU : GradedLe J U)
    (hgrade : J.2 = U.2) (hIU : CappedLift sem (hIJ.trans hJU))
    (hJU_lift : CappedLift sem hJU) : CappedLift sem hIJ := by
  intro p q γ hp hq hγ hag
  obtain ⟨qU, hqU, _, hqread⟩ := hJU_lift q (fun _ => ⊥) ⊥ hq
    (RespectsSemanticsBelow.bot sem U)
    (extVisibilityReplace_bot _ _) (fun _ => by simp only [min_bot_right])
  have hagU (d : D.below I) :
      min (qU (CellScheme.below.mono (hIJ.trans hJU) d)) γ = min (p d) γ := by
    change min (qU (CellScheme.below.mono hJU (CellScheme.below.mono hIJ d))) γ = _
    rw [hqread]
    exact hag d
  obtain ⟨r, hr, hcap, hread⟩ := hIU p qU γ hp hqU (hgrade ▸ hγ) hagU
  refine ⟨fun d => r (CellScheme.below.mono hJU d), hr.mono hJU, ?_, hread⟩
  intro d
  exact (hcap (CellScheme.below.mono hJU d)).trans
    (congrArg (fun x => min x γ) (hqread d))

/-- **Bountifulness from a decided cover table.**  The graded plan is enumerated by `gidx`,
its order decided by `gle`, a strictly ascending measure `gsize` given, and `covers` lists
pairs such that every strict pair `i < j` has a cover `(i, k)` with `k ≤ j`; a lift at every
listed pair gives bountifulness. -/
theorem CappedLift.isBountiful_of_covers {G : ℕ} (gidx : Fin G → Finset ι × ℕ)
    (gle : Fin G → Fin G → Bool) (gsize : Fin G → ℕ) (covers : List (Fin G × Fin G))
    (gradedLe_iff : ∀ i j, GradedLe (gidx i) (gidx j) ↔ gle i j = true)
    (gle_of_cov : ∀ i k, (i, k) ∈ covers → gle i k = true)
    (gsize_lt_of_cov : ∀ i k, (i, k) ∈ covers → gsize i < gsize k)
    (gsize_le_of_gle : ∀ i j, gle i j = true → gsize i ≤ gsize j)
    (exists_cov : ∀ i j, i ≠ j → gle i j = true → ∃ k, (i, k) ∈ covers ∧ gle k j = true)
    (exists_gidx : ∀ BJ ∈ Plan.gradedPlan D.plan, ∃ i, gidx i = BJ)
    (build : ∀ i k (h : (i, k) ∈ covers),
      CappedLift sem ((gradedLe_iff i k).mpr (gle_of_cov i k h))) :
    sem.IsBountiful := by
  have main : ∀ (m : ℕ) (i j : Fin G), gsize j - gsize i = m → i ≠ j →
      (h : GradedLe (gidx i) (gidx j)) → CappedLift sem h := by
    intro m
    induction m using Nat.strong_induction_on with
    | _ m ih =>
      intro i j hm hij h
      obtain ⟨k, hik, hkj⟩ := exists_cov i j hij ((gradedLe_iff i j).mp h)
      by_cases hk : k = j
      · subst hk
        exact build i k hik
      · have h2 : GradedLe (gidx k) (gidx j) := (gradedLe_iff k j).mpr hkj
        have hlt : gsize j - gsize k < m := by
          have := gsize_lt_of_cov i k hik
          have := gsize_le_of_gle k j hkj
          omega
        exact (build i k hik).comp (ih _ hlt k j rfl hk h2)
  intro CI BJ hCI hBJ h hne
  obtain ⟨i, rfl⟩ := exists_gidx CI hCI
  obtain ⟨j, rfl⟩ := exists_gidx BJ hBJ
  exact main _ i j rfl (fun e => hne (e ▸ rfl)) h

end VaughtConjecture.Knight.CoatomBoundaryExtension

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.CappedLiftingUnique
section _Consolidated_018

/-! # Capped lifting from lawful extension and injective restriction

The growth4 reorganization: instead of a separate arbitrary-ambient capped lift, prove for a graded
pair `I ≤ U`

* **existence** (`LawfulExtension`): every lawful section below `I` extends to a lawful section
  below `U`, literally on `I`;
* **uniqueness** (`RestrictionInjective`): two lawful sections below `U` agreeing on `I` agree on
  the entire lower domain below `U` — every auxiliary occurrence included, not merely field
  readouts.

Cap preservation then follows from the existing lawful-capping theorem
(`RespectsSemanticsBelow.cap`): the extension `r` of the prescription and the ambient `q`, both
capped at a permitted `γ`, are lawful and agree on `I` (the prescription agrees with the ambient
below `γ` there), hence agree everywhere.  This is `CoatomBoundaryExtension.CappedLift` for every
permitted cap, bottom and top included (`cappedLift_of_extension_injective`), and bountifulness
when both properties hold at every graded pair (`bountiful_of_extension_injective`).

Nothing here establishes extension or injectivity for any carrier; both are hypotheses.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ExtensionInjectivity

open Transform Value ExtOrd AmalgamationPlan

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} (sem : Semantics D)
  {I U : Finset ι × ℕ} (h : GradedLe I U)

/-- **Existence**: every lawful section below `I` extends lawfully to `U`, literally on `I`. -/
def LawfulExtension : Prop :=
  ∀ p : D.below I → ExtOrd, RespectsSemanticsBelow sem I p →
    ∃ r : D.below U → ExtOrd, RespectsSemanticsBelow sem U r ∧
      ∀ d, r (CellScheme.below.mono h d) = p d

/-- **Uniqueness**: lawful sections below `U` agreeing on `I` agree on every occurrence below
`U`. -/
def RestrictionInjective : Prop :=
  ∀ r r' : D.below U → ExtOrd, RespectsSemanticsBelow sem U r → RespectsSemanticsBelow sem U r' →
    (∀ d, r (CellScheme.below.mono h d) = r' (CellScheme.below.mono h d)) → ∀ d, r d = r' d

variable {sem h}

/-- A single lawful extension of each prescription preserves every compatible permitted cap,
even when a different lawful ambient is supplied for each cap. -/
def AllCapsExtension (sem : Semantics D) (h : GradedLe I U) : Prop :=
  ∀ p : D.below I → ExtOrd, RespectsSemanticsBelow sem I p →
    ∃ r : D.below U → ExtOrd, RespectsSemanticsBelow sem U r ∧
      (∀ d, r (CellScheme.below.mono h d) = p d) ∧
      ∀ (γ : ExtOrd) (q : D.below U → ExtOrd), SelfVis U.2 γ →
        RespectsSemanticsBelow sem U q →
        (∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
        ∀ d, min (r d) γ = min (q d) γ

/-- Instantiate commuting restriction on the actual lawful-section subtypes. Capping is
permitted at the target grade, hence also at the source grade. -/
theorem allCapsExtension_of_extension_injective (hext : LawfulExtension sem h)
    (hinj : RestrictionInjective sem h) : AllCapsExtension sem h := by
  let X := {r : D.below U → ExtOrd // RespectsSemanticsBelow sem U r}
  let Y := {p : D.below I → ExtOrd // RespectsSemanticsBelow sem I p}
  let Γ := {γ : ExtOrd // SelfVis U.2 γ}
  let restrict : X → Y := fun r => ⟨fun d => r.1 (CellScheme.below.mono h d), r.2.mono h⟩
  let capX : Γ → X → X := fun γ r => ⟨fun d => min (r.1 d) γ.1, r.2.cap γ.2⟩
  let capY : Γ → Y → Y := fun γ p =>
    ⟨fun d => min (p.1 d) γ.1, p.2.cap (extVisReplace_self_of_le γ.2 h.2)⟩
  have hr : Function.Bijective restrict := by
    constructor
    · intro r s hrs
      apply Subtype.ext
      exact funext (hinj r.1 s.1 r.2 s.2 (congrFun (congrArg Subtype.val hrs)))
    · intro p
      obtain ⟨r, hr, hres⟩ := hext p.1 p.2
      exact ⟨⟨r, hr⟩, Subtype.ext (funext hres)⟩
  intro p hp
  obtain ⟨r, hres, hcaps⟩ := CapCompatibleExtension.exists_extension restrict capX capY hr
    (fun _ _ => rfl) ⟨p, hp⟩
  refine ⟨r.1, r.2, congrFun (congrArg Subtype.val hres), ?_⟩
  intro γ q hγ hq hag
  exact congrFun (congrArg Subtype.val (hcaps ⟨γ, hγ⟩ ⟨q, hq⟩
    (Subtype.ext (funext (fun d => (hag d).symm)))))

/-- The traditional one-cap lifting interface is a specialization of simultaneous extension. -/
theorem AllCapsExtension.cappedLift (hall : AllCapsExtension sem h) :
    CoatomBoundaryExtension.CappedLift sem h := by
  intro p q γ hp hq hγ hag
  obtain ⟨r, hr, hres, hcaps⟩ := hall p hp
  exact ⟨r, hr, hcaps γ q hγ hq hag, hres⟩

/-- **Capped lifting from existence and uniqueness**, at every permitted cap: extend the
prescription, cap both the extension and the ambient, and compare the two lawful capped sections
on `I`. -/
theorem cappedLift_of_extension_injective (hext : LawfulExtension sem h)
    (hinj : RestrictionInjective sem h) : CoatomBoundaryExtension.CappedLift sem h :=
  (allCapsExtension_of_extension_injective hext hinj).cappedLift

/-- **Bountifulness** when existence and uniqueness hold at every graded pair of the plan. -/
theorem bountiful_of_extension_injective
    (hext : ∀ (I U : Finset ι × ℕ), I ∈ Plan.gradedPlan D.plan → U ∈ Plan.gradedPlan D.plan →
      (h : GradedLe I U) → I ≠ U → LawfulExtension sem h)
    (hinj : ∀ (I U : Finset ι × ℕ), I ∈ Plan.gradedPlan D.plan → U ∈ Plan.gradedPlan D.plan →
      (h : GradedLe I U) → I ≠ U → RestrictionInjective sem h) :
    sem.IsBountiful := by
  intro I U hI hU h hne p q γ hp hq hγ hag
  exact cappedLift_of_extension_injective (hext I U hI hU h hne) (hinj I U hI hU h hne) p q γ
    hp hq hγ hag

end VaughtConjecture.Knight.ExtensionInjectivity

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.LiftingCalculus
section _Consolidated_019

/-! # Original-cap lifting: common semantic interface

Import this module for identity, composition, lower-domain transport, finite-cover
generation, and the stronger all-caps conclusion under injective restriction.
The historical namespaces and public signatures are retained. No concrete carrier,
receiver, code table or model is imported.

General capped lifting chooses an output for each compatible ambient and cap.
Only a lawful extension with injective restriction gives one output preserving all
compatible caps simultaneously. Neither condition is asserted on original faces.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/
@[expose] public section

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.Repair
section _Consolidated_020

/-! # The repair algebra (#42): cutoff-flatten + band-cap on stage types

The kernel of the preferred construction (#42): the **homogeneous repair** of a stage
type at a limit cutoff `α` — cutoff-flatten the high tail, then install one
construction-chosen high value per grade — with every semantic obligation REPROVED, not
assumed:

* a **repair band** (`RepairBand`): the suppressor `g : ℕ → ExtOrd`, antitone,
  self-visible at each grade, high (`≥ α`), stage-bounded;
* the repair of one label (`repairLabel`): `p̂ d = min (truncExt α (p d)) (g (grade d))`
  — ordinary (below-cutoff) labels are untouched (`repairLabel_of_lt`), every high label
  receives exactly the band value of its grade (`repairLabel_of_ge`);
* the repaired stage type (`repairType`): a genuine `S β N` — orderliness, locality and
  availability are reproved by construction.  Locality composes the ambient row
  transform with the compiled strict-truncation closure (`TransformsTo.truncExt_target`)
  and absorbs the band caps into the suppressor (`min`-shuffling; the cap's
  self-visibility survives at every threshold because the band is antitone);
* **restriction commutes with the repair** (`typeMap_repairType`; the coface instance
  `isCoface_repairType` lives in `Knight/RepairConsumers.lean`): restriction preserves grades,
      so repairing then restricting is
  restricting then repairing — on the nose;
* **reduction is invariant under the repair** (`reduceType_repairType`): the repair
  happens strictly above the cutoff, so the source reduction of the repaired block IS
  that of the unrepaired one;
* **the repair is confined to the source-`⊤` cells** (`repairType_confined`, with its
  projection lemmas): at every cell where the source reduction shows a proper label the
  repaired and unrepaired blocks agree exactly; at the source-`⊤` cells both are high.
  The general two-block form (`residue_confined_to_source_top`: any two blocks
  cutoff-pinned to the same source witness agree at every source-proper cell) lives in
  `Knight/RepairConsumers.lean` — cell transport (`SemScheme.castCell`) enters the
  library at the model layer, while here the two blocks share their scheme
  definitionally.

## Provenance

Extracted from the #42 experiment stack (PRs #154/#157/#158; experimental stack
modules `SpliceFalsify.lean`, `BandSelection.lean`, `RepairedExtension.lean`):
the self-visibility helpers (`SelfVis`, `selfVis_min`, `selfVis_mono`) from #154, the
cutoff arithmetic from #157 (its general residue-confinement theorem sits in
`Knight/RepairConsumers.lean`), the repair algebra itself from #158.  The universal splice
(`SelectedBlockSplice`) was REFUTED in #154
(`selectedBlockSplice_false`) and is NOT landed; likewise the falsification
configurations and the dropped `BandCoherent` machinery stay on the experimental
branches.

## Boundary (what this module does NOT claim)

This is the homogeneous repair algebra only — and provably nothing more: the fixed-band
no-go is COMPILED (#160, `no_fixed_band` / `banded_master_impossible`): no `IsModel` at
`α + ω` is globally banded by ONE fixed `RepairBand`, so a fair recursion carrying a
single total band across all steps cannot exist.  **`RepairBand` is LOCAL repair
algebra — per-step, per-block — never fair-recursion state.**  The paired-shadow state
(`PairedShadow`) and the iterable successor step (`exists_repairedAmbientExtension`),
which fix one total band across steps, accordingly remain on the experimental branch
`e5/repaired-extension` and are ruled out as stated; no iterable construction step and
no global recursion invariant are claimed here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Value ExtOrd

variable {α β : Ordinal.{0}}

/-! ### Cutoff arithmetic (from #157) -/

/-- Truncation fixes the labels below the cutoff. -/
theorem truncExt_eq_self_of_lt {x : ExtOrd} (hx : x < ofOrd α) :
    truncExt α x = x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨ξ, rfl⟩
  · exact truncExt_bot α
  · exact absurd hx not_top_lt
  · exact truncExt_ofOrd_of_lt (ofOrd_lt_ofOrd.mp hx)

/-- A label whose truncation is proper IS its truncation. -/
theorem eq_of_truncExt_eq {x c : ExtOrd} (hc : c ≠ ⊤)
    (h : truncExt α x = c) : x = c := by
  by_cases hx : ofOrd α ≤ x
  · exact absurd (h.symm.trans (truncExt_eq_top_of_ge hx)) hc
  · rwa [truncExt_eq_self_of_lt (not_le.mp hx)] at h

/-- A label whose truncation is `∞` is high. -/
theorem le_of_truncExt_eq_top {x : ExtOrd}
    (h : truncExt α x = ⊤) : ofOrd α ≤ x := by
  by_contra hx
  rw [truncExt_eq_self_of_lt (not_le.mp hx)] at h
  exact absurd (h ▸ not_le.mp hx) not_top_lt

/-! ### The repair band -/

/-- A **repair band** from the cutoff `α` into stage `β`: the construction-chosen
suppressor prescribing ONE repaired high value per grade.  Antitone and self-visible are
the suppressor clauses of `TransformsTo`; `high` confines the repair to the high tail
(low labels are never touched, and repaired cells stay high); `bound` keeps the repaired
labels strictly bounded at stage `β`. -/
structure RepairBand (α β : Ordinal.{0}) where
  /-- The repaired high value at each grade. -/
  g : ℕ → ExtOrd
  /-- The band is antitone in the grade (suppressor clause 1, in `≤` form). -/
  antitone : ∀ {k m : ℕ}, k ≤ m → g m ≤ g k
  /-- Each band value is self-visible at its grade (suppressor clause 2). -/
  selfvis : ∀ k, extVisibilityReplace (g k) k k = g k
  /-- Band values are high: the repair never reaches below the cutoff. -/
  high : ∀ k, ofOrd α ≤ g k
  /-- Band values are strictly bounded at stage `β`. -/
  bound : ∀ k, g k < ofOrd β ∨ g k = ⊤

/-- The trivial band: every high cell is retuned to `⊤` (the lifted regime's repair). -/
noncomputable def RepairBand.top (α β : Ordinal.{0}) : RepairBand α β where
  g _ := ⊤
  antitone _ := le_rfl
  selfvis k := extVisibilityReplace_top k k
  high _ := le_top
  bound _ := Or.inr rfl

/-! ### The repair on one label -/

/-- **The concrete repair of one label**: cutoff-flatten, then band-cap — `min (truncExt α
x) (b.g k)`.  Fixes every label `< α` and sends every label `≥ α` to `b.g k`. -/
noncomputable def repairLabel (b : RepairBand α β) (k : ℕ) (x : ExtOrd) : ExtOrd :=
  min (truncExt α x) (b.g k)

/-- Ordinary (below-cutoff) labels are untouched. -/
theorem repairLabel_of_lt (b : RepairBand α β) {x : ExtOrd} (hx : x < ofOrd α) (k : ℕ) :
    repairLabel b k x = x := by
  rw [repairLabel, truncExt_eq_self_of_lt hx]
  exact min_eq_left (hx.le.trans (b.high k))

/-- High labels are retuned to the band value of their grade. -/
theorem repairLabel_of_ge (b : RepairBand α β) {x : ExtOrd} (hx : ofOrd α ≤ x) (k : ℕ) :
    repairLabel b k x = b.g k := by
  rw [repairLabel, truncExt_eq_top_of_ge hx]
  exact min_eq_right le_top

/-- The repair keeps high labels high. -/
theorem repairLabel_high (b : RepairBand α β) {x : ExtOrd} (hx : ofOrd α ≤ x) (k : ℕ) :
    ofOrd α ≤ repairLabel b k x := by
  rw [repairLabel_of_ge b hx k]; exact b.high k

/-- The repair does not move the cutoff truncation: reduction is invariant. -/
theorem truncExt_repairLabel (b : RepairBand α β) (k : ℕ) (x : ExtOrd) :
    truncExt α (repairLabel b k x) = truncExt α x := by
  rcases lt_or_ge x (ofOrd α) with hx | hx
  · rw [repairLabel_of_lt b hx k]
  · rw [repairLabel_of_ge b hx k, truncExt_eq_top_of_ge (b.high k),
      truncExt_eq_top_of_ge hx]

/-- The repaired label is strictly bounded at stage `β`. -/
theorem repairLabel_bound (b : RepairBand α β) (hαβ : α ≤ β) (k : ℕ) (x : ExtOrd) :
    repairLabel b k x < ofOrd β ∨ repairLabel b k x = ⊤ := by
  rcases le_total (truncExt α x) (b.g k) with hmin | hmin
  · rw [repairLabel, min_eq_left hmin]
    rcases truncExt_bound α x with hlt | htop
    · exact Or.inl (hlt.trans_le (ofOrd_le_ofOrd.mpr hαβ))
    · exact Or.inr htop
  · rw [repairLabel, min_eq_right hmin]; exact b.bound k

/-- The repair preserves self-visibility at the grade (orderliness transports). -/
theorem repairLabel_selfvis (b : RepairBand α β) {k : ℕ} {x : ExtOrd}
    (hx : extVisibilityReplace x k k = x) :
    extVisibilityReplace (repairLabel b k x) k k = repairLabel b k x := by
  rcases le_total (truncExt α x) (b.g k) with hmin | hmin
  · rw [repairLabel, min_eq_left hmin]
    exact truncExt_preserves_selfVis α x k hx
  · rw [repairLabel, min_eq_right hmin]; exact b.selfvis k

/-- The repair is monotone in the label (availability transports). -/
theorem repairLabel_mono (b : RepairBand α β) (k : ℕ) {x y : ExtOrd} (hxy : x ≤ y) :
    repairLabel b k x ≤ repairLabel b k y :=
  min_le_min (truncExt_mono α hxy) le_rfl

/-! ### The repaired stage type

The repair of a whole block, with `RespectsSemantics` REPROVED — the sufficiency
obligation discharged by construction: locality composes the ambient row transform with
the compiled strict-truncation closure (`TransformsTo.truncExt_target`) and absorbs the
band caps into the suppressor. -/

variable {N : ℕ}

/-- **The repaired block**: same domain with its associated semantics (the repair retunes
labels only), every label repaired at its own grade.  A genuine stage type: orderliness,
locality and availability are reproved, not assumed. -/
noncomputable def repairType (hα : Order.IsSuccLimit α) (hαβ : α ≤ β) (b : RepairBand α β)
    (Q : S β N) : S β N where
  scheme := Q.scheme
  label d := repairLabel b (Q.scheme.scheme.grade d) (Q.label d)
  label_bound d := repairLabel_bound b hαβ _ _
  respects :=
    { orderly := fun d => (repairLabel_selfvis b (Q.respects.orderly d).symm).symm
      locality := fun Sig => by
        obtain ⟨g₁, σ₁, hdec, hvis, hbot, hmono, hcl5, heq⟩ :=
          (Q.respects.locality Sig).truncExt_target hα
        -- suppressor clause 2: self-visibility of the capped suppressor at EVERY
        -- threshold (above the grade of `Sig` the antitone band collapses the cap)
        have hG2 : ∀ k : ℕ,
            min (g₁ k) (min (b.g k) (b.g (Q.scheme.scheme.grade Sig))) =
              extVisibilityReplace
                (min (g₁ k) (min (b.g k) (b.g (Q.scheme.scheme.grade Sig)))) k k := by
          intro k
          rcases le_total k (Q.scheme.scheme.grade Sig) with hk | hk
          · exact (selfVis_min ((hvis k).symm)
              (selfVis_min (b.selfvis k)
                (selfVis_mono (b.selfvis _) hk))).symm
          · rw [min_eq_left (b.antitone hk)]
            exact (selfVis_min ((hvis k).symm) (b.selfvis k)).symm
        refine ⟨fun k => min (g₁ k) (min (b.g k) (b.g (Q.scheme.scheme.grade Sig))), σ₁,
          fun n m hnm => min_le_min (hdec n m hnm) (min_le_min (b.antitone hnm.le) le_rfl),
          hG2, hbot, hmono,
          fun x k hle i hik => hcl5 x k (hle.trans (min_le_left _ _)) i hik, ?_⟩
        -- the transformation equation: pure `min`-shuffling around the compiled
        -- truncated equation
        intro d
        have h1 : truncExt α (min (Q.label d.1) (Q.label Sig)) =
            min (σ₁ (Q.scheme.rows.E Sig d)) (g₁ (Q.scheme.scheme.grade d.1)) := heq d
        change min (min (truncExt α (Q.label d.1)) (b.g (Q.scheme.scheme.grade d.1)))
              (min (truncExt α (Q.label Sig)) (b.g (Q.scheme.scheme.grade Sig))) =
            min (σ₁ (Q.scheme.rows.E Sig d))
              (min (g₁ (Q.scheme.scheme.grade d.1))
                (min (b.g (Q.scheme.scheme.grade d.1)) (b.g (Q.scheme.scheme.grade Sig))))
        rw [min_min_min_comm, ← truncExt_min, h1, min_assoc]
      availability := fun Sig Xi₀ hsub hgr => by
        obtain ⟨Xi, hcell, hle⟩ := Q.respects.availability Sig Xi₀ hsub hgr
        refine ⟨Xi, hcell, ?_⟩
        have hgr' : Q.scheme.scheme.grade Sig = Q.scheme.scheme.grade Xi :=
          hgr.trans (congrArg Prod.snd hcell).symm
        change repairLabel b (Q.scheme.scheme.grade Sig) (Q.label Sig) ≤
          repairLabel b (Q.scheme.scheme.grade Xi) (Q.label Xi)
        rw [← hgr']
        exact repairLabel_mono b _ hle }

@[simp] theorem repairType_scheme (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) : (repairType hα hαβ b Q).scheme = Q.scheme := rfl

@[simp] theorem repairType_label (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) (d : Cell Q.scheme.scheme) :
    (repairType hα hαβ b Q).label d =
      repairLabel b (Q.scheme.scheme.grade d) (Q.label d) := rfl

/-! ### The repair commutes with restriction and is invisible to reduction -/

/-- **Restriction commutes with the repair**: restriction preserves grades
(`grade_restrictFace` is `rfl`), so repairing then restricting is restricting then
repairing — on the nose. -/
theorem typeMap_repairType (hα : Order.IsSuccLimit α) (hαβ : α ≤ β) (b : RepairBand α β)
    {N k : ℕ} (f : Fin k ↪ Fin N) {Q : S β N} {blk : S β k}
    (h : typeMap f Q = some blk) :
    typeMap f (repairType hα hαβ b Q) = some (repairType hα hαβ b blk) := by
  have hr : Finset.univ.image f ∈ Q.scheme.scheme.plan :=
    (typeMap_isSome_iff f Q).mp (by rw [h]; rfl)
  rw [typeMap_eq_some f Q hr] at h
  obtain rfl := (Option.some.inj h).symm
  rw [typeMap_eq_some f (repairType hα hαβ b Q) hr]
  exact congrArg some (StageType.ext rfl (heq_of_eq (funext fun i => rfl)))

/-- **Reduction is invariant under the repair**: the repair happens strictly above the
cutoff, so the source reduction of the repaired block IS that of the unrepaired one. -/
theorem reduceType_repairType (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) :
    reduceType hα hαβ (repairType hα hαβ b Q) = reduceType hα hαβ Q :=
  StageType.ext rfl (heq_of_eq (funext fun d => truncExt_repairLabel b _ (Q.label d)))

/-! ### The confinement of the repair -/

/-- **The repair is confined to the source-`⊤` cells**: at every cell where the source
reduction shows a proper label the repaired and unrepaired blocks agree exactly; at the
source-`⊤` cells both are high.  (The general two-block form — any two blocks
cutoff-pinned to the same source witness, `residue_confined_to_source_top` — lives in
`Knight/RepairConsumers.lean`; here the schemes are shared definitionally.) -/
theorem repairType_confined (hα : Order.IsSuccLimit α) (hαβ : α ≤ β) (b : RepairBand α β)
    (Q : S β N) :
    ∀ Θ : Cell Q.scheme.scheme,
      ((reduceType hα hαβ Q).label Θ ≠ ⊤ →
        (repairType hα hαβ b Q).label Θ = Q.label Θ) ∧
      ((reduceType hα hαβ Q).label Θ = ⊤ →
        ofOrd α ≤ (repairType hα hαβ b Q).label Θ ∧ ofOrd α ≤ Q.label Θ) := by
  intro Θ
  constructor
  · intro htop
    have hlt : Q.label Θ < ofOrd α := by
      by_contra hx
      exact htop (truncExt_eq_top_of_ge (not_lt.mp hx))
    exact repairLabel_of_lt b hlt _
  · intro htop
    have hge : ofOrd α ≤ Q.label Θ := le_of_truncExt_eq_top htop
    exact ⟨repairLabel_high b hge _, hge⟩

/-- Projection: at a source-proper cell the repair changes nothing. -/
theorem repairType_label_of_source_ne_top (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) {Θ : Cell Q.scheme.scheme}
    (hΘ : (reduceType hα hαβ Q).label Θ ≠ ⊤) :
    (repairType hα hαβ b Q).label Θ = Q.label Θ :=
  (repairType_confined hα hαβ b Q Θ).1 hΘ

/-- Projection: at a source-`⊤` cell the repaired label is high. -/
theorem repairType_label_high_of_source_top (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) {Θ : Cell Q.scheme.scheme}
    (hΘ : (reduceType hα hαβ Q).label Θ = ⊤) :
    ofOrd α ≤ (repairType hα hαβ b Q).label Θ :=
  ((repairType_confined hα hαβ b Q Θ).2 hΘ).1

/-- Projection: at a source-`⊤` cell the unrepaired label was already high. -/
theorem label_high_of_source_top (hα : Order.IsSuccLimit α) (hαβ : α ≤ β)
    (b : RepairBand α β) (Q : S β N) {Θ : Cell Q.scheme.scheme}
    (hΘ : (reduceType hα hαβ Q).label Θ = ⊤) :
    ofOrd α ≤ Q.label Θ :=
  ((repairType_confined hα hαβ b Q Θ).2 hΘ).2

end VaughtConjecture.Knight

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.CoatomBoundaryExtension
section _Consolidated_021

/-! # Original-cap extension on the two old coatom faces

The boundary operation in Plan 29 uses only two old lifting clauses. It
does not assume bountifulness, locality, or completion on a new full scope.
The indices and occurrences are those of an actual cell scheme; the rows
outside the two old faces are irrelevant. All grades and caps are variable.

`extend_left` constructs compatible lawful face labellings and preserves
every old boundary coordinate under the original cap. This is a boundary
producer, not yet a supported whole-section operator or an amalgam.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CoatomBoundaryExtension

open Transform Value ExtOrd
open VaughtConjecture.AmalgamationPlan

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {I U V O : Finset ι × ℕ}

/-- The actual union of old occurrence domains, with their overlap
identified by cell identity rather than by equality of source readings. -/
abbrev Boundary (D : CellScheme A) (U V : Finset ι × ℕ) :=
  {d : Cell D // GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V}

def left (d : D.below U) : Boundary D U V := ⟨d.1, Or.inl d.2⟩
def right (d : D.below V) : Boundary D U V := ⟨d.1, Or.inr d.2⟩

/-- Compatible lawful labellings on the two physically retained faces. -/
structure Section (sem : Semantics D) (U V : Finset ι × ℕ) where
  onLeft : D.below U → ExtOrd
  onRight : D.below V → ExtOrd
  left_lawful : RespectsSemanticsBelow sem U onLeft
  right_lawful : RespectsSemanticsBelow sem V onRight
  overlap : ∀ (d : Cell D) (hu : GradedLe (D.cell d) U) (hv : GradedLe (D.cell d) V),
    onLeft ⟨d, hu⟩ = onRight ⟨d, hv⟩

namespace Section

variable (a : Section sem U V)

noncomputable def value (d : Boundary D U V) : ExtOrd := by
  classical
  exact if h : GradedLe (D.cell d.1) U then a.onLeft ⟨d.1, h⟩
    else a.onRight ⟨d.1, d.2.resolve_left h⟩

theorem value_left (d : D.below U) : a.value (left d) = a.onLeft d := by
  simp only [value, left, d.2, ↓reduceDIte]
  rfl

theorem value_right (d : D.below V) : a.value (right d) = a.onRight d := by
  classical
  by_cases h : GradedLe (D.cell d.1) U
  · simp only [value, right, h, ↓reduceDIte]
    exact a.overlap d.1 h d.2
  · simp only [value, right, h, ↓reduceDIte]
    rfl

/-- Both face readbacks include all original controllers and auxiliaries. -/
theorem value_lawful :
    RespectsSemanticsBelow sem U (fun d => a.value (left d)) ∧
    RespectsSemanticsBelow sem V (fun d => a.value (right d)) := by
  simpa only [a.value_left, a.value_right] using ⟨a.left_lawful, a.right_lawful⟩

/-- Read an actual boundary carrier whose every cell belongs to an old face. -/
noncomputable def whole
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (d : Cell D) : ExtOrd := a.value ⟨d, hcover d⟩

theorem whole_left
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (d : D.below U) : a.whole hcover d.1 = a.onLeft d := a.value_left d

theorem whole_right
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (d : D.below V) : a.whole hcover d.1 = a.onRight d := a.value_right d

/-- Lawfulness glues on the actual old boundary. For availability choose
the face containing the target; the requester and witness lie there too.
This does not assert lawfulness after adding a new full-scope owner. -/
theorem whole_respects
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V) :
    RespectsSemantics sem (a.whole hcover) where
  orderly d := by
    rcases hcover d with hd | hd
    · rw [a.whole_left hcover ⟨d, hd⟩]
      exact a.left_lawful.orderly ⟨d, hd⟩
    · rw [a.whole_right hcover ⟨d, hd⟩]
      exact a.right_lawful.orderly ⟨d, hd⟩
  locality c := by
    rcases hcover c with hc | hc
    · have ht := a.left_lawful.locality ⟨c, hc⟩
      have he : (fun d : D.below (D.cell c) =>
          min (a.whole hcover d.1) (a.whole hcover c)) =
          (fun d => min (a.onLeft (CellScheme.below.incl ⟨c, hc⟩ d))
            (a.onLeft ⟨c, hc⟩)) := by
        funext d
        exact congrArg₂ min (a.whole_left hcover ⟨d.1, d.2.trans hc⟩)
          (a.whole_left hcover ⟨c, hc⟩)
      rw [he]
      exact ht
    · have ht := a.right_lawful.locality ⟨c, hc⟩
      have he : (fun d : D.below (D.cell c) =>
          min (a.whole hcover d.1) (a.whole hcover c)) =
          (fun d => min (a.onRight (CellScheme.below.incl ⟨c, hc⟩ d))
            (a.onRight ⟨c, hc⟩)) := by
        funext d
        exact congrArg₂ min (a.whole_right hcover ⟨d.1, d.2.trans hc⟩)
          (a.whole_right hcover ⟨c, hc⟩)
      rw [he]
      exact ht
  availability c t hs hg := by
    have hct : GradedLe (D.cell c) (D.cell t) := ⟨hs, hg.le⟩
    rcases hcover t with ht | ht
    · obtain ⟨w, hw, hle⟩ := a.left_lawful.availability
        ⟨c, hct.trans ht⟩ ⟨t, ht⟩ hs hg
      exact ⟨w.1, hw, (a.whole_left hcover ⟨c, hct.trans ht⟩).trans_le
        (hle.trans_eq (a.whole_left hcover w).symm)⟩
    · obtain ⟨w, hw, hle⟩ := a.right_lawful.availability
        ⟨c, hct.trans ht⟩ ⟨t, ht⟩ hs hg
      exact ⟨w.1, hw, (a.whole_right hcover ⟨c, hct.trans ht⟩).trans_le
        (hle.trans_eq (a.whole_right hcover w).symm)⟩

end Section

/-- A constructed ambient for bottom-cap boundary completion. -/
def bottomSection (sem : Semantics D) (U V : Finset ι × ℕ) : Section sem U V where
  onLeft _ := ⊥
  onRight _ := ⊥
  left_lawful := {
    orderly _ := (extVisibilityReplace_bot _ _).symm
    locality d := by simpa only [min_self] using TransformsTo.to_bot (sem.E d.1)
    availability _ t _ _ := ⟨t, rfl, le_rfl⟩ }
  right_lawful := {
    orderly _ := (extVisibilityReplace_bot _ _).symm
    locality d := by simpa only [min_self] using TransformsTo.to_bot (sem.E d.1)
    availability _ t _ _ := ⟨t, rfl, le_rfl⟩ }
  overlap _ _ _ := rfl

/-- Lift in the left input, then install its overlap in the right input.
The overlap is an exact lower-domain intersection; no anchor is assumed.
Both lift premises are old-face clauses, obtainable by `lift_of_restrictFace`.
The conclusion retains the entire boundary cap vector, not just maxima. -/
theorem extend_left
    (hIU : GradedLe I U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hIU) (hright : CappedLift sem hOV)
    (a : Section sem U V) (p : D.below I → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow sem I p) (hγU : SelfVis U.2 γ) (hγV : SelfVis V.2 γ)
    (hag : ∀ d, min (a.onLeft (CellScheme.below.mono hIU d)) γ = min (p d) γ) :
    ∃ b : Section sem U V,
      (∀ d, min (b.value d) γ = min (a.value d) γ) ∧
      ∀ d, b.value (left (CellScheme.below.mono hIU d)) = p d := by
  obtain ⟨u, hu, hucap, hup⟩ := hleft p a.onLeft γ hp a.left_lawful hγU hag
  let o : D.below O → ExtOrd := fun d => u (CellScheme.below.mono hOU d)
  have ho : RespectsSemanticsBelow sem O o := hu.mono hOU
  have hocap : ∀ d : D.below O,
      min (a.onRight (CellScheme.below.mono hOV d)) γ = min (o d) γ := by
    intro d
    change min (a.onRight ⟨d.1, d.2.trans hOV⟩) γ =
      min (u (CellScheme.below.mono hOU d)) γ
    rw [hucap]
    exact congrArg (fun x => min x γ)
      (a.overlap d.1 (d.2.trans hOU) (d.2.trans hOV)).symm
  obtain ⟨v, hv, hvcap, hvread⟩ := hright o a.onRight γ ho a.right_lawful hγV hocap
  let b : Section sem U V := {
    onLeft := u
    onRight := v
    left_lawful := hu
    right_lawful := hv
    overlap := by
      intro d hdu hdv
      exact (hvread ⟨d, hinter d hdu hdv⟩).symm }
  refine ⟨b, ?_, ?_⟩
  · intro d
    rcases d with ⟨d, hd | hd⟩
    · change min (b.value (left ⟨d, hd⟩)) γ = min (a.value (left ⟨d, hd⟩)) γ
      exact (congrArg (fun x => min x γ) (b.value_left ⟨d, hd⟩)).trans
        ((hucap ⟨d, hd⟩).trans
          (congrArg (fun x => min x γ) (a.value_left ⟨d, hd⟩).symm))
    · change min (b.value (right ⟨d, hd⟩)) γ = min (a.value (right ⟨d, hd⟩)) γ
      exact (congrArg (fun x => min x γ) (b.value_right ⟨d, hd⟩)).trans
        ((hvcap ⟨d, hd⟩).trans
          (congrArg (fun x => min x γ) (a.value_right ⟨d, hd⟩).symm))
  · intro d
    rw [b.value_left]
    exact hup d

/-- Bottom-cap completion does not need an independently supplied ambient
or selected source row. Both old lifting clauses suffice. -/
theorem section_left
    (hIU : GradedLe I U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hIU) (hright : CappedLift sem hOV)
    (p : D.below I → ExtOrd) (hp : RespectsSemanticsBelow sem I p) :
    ∃ b : Section sem U V, ∀ d,
      b.value (left (CellScheme.below.mono hIU d)) = p d := by
  obtain ⟨b, _, hread⟩ := extend_left hIU hOU hOV hinter hleft hright
    (bottomSection sem U V) p ⊥ hp (extVisibilityReplace_bot _ _)
    (extVisibilityReplace_bot _ _) (fun _ => by simp)
  exact ⟨b, hread⟩

/-- The boundary extension is an actual lawful labelling when the carrier
contains exactly the old boundary inventory. It preserves every occurrence
at the original cap, without imposing any whole new-scope lifting premise. -/
theorem extend_boundary
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hIU : GradedLe I U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hIU) (hright : CappedLift sem hOV)
    (a : Section sem U V) (p : D.below I → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow sem I p) (hγU : SelfVis U.2 γ) (hγV : SelfVis V.2 γ)
    (hag : ∀ d, min (a.onLeft (CellScheme.below.mono hIU d)) γ = min (p d) γ) :
    ∃ r : Cell D → ExtOrd, RespectsSemantics sem r ∧
      (∀ d, min (r d) γ = min (a.whole hcover d) γ) ∧
      ∀ d : D.below I, r d.1 = p d := by
  obtain ⟨b, hcap, hread⟩ := extend_left hIU hOU hOV hinter hleft hright
    a p γ hp hγU hγV hag
  exact ⟨b.whole hcover, b.whole_respects hcover,
    fun d => hcap ⟨d, hcover d⟩, hread⟩

/-- The graded intersection is computed from scopes and grades, not from
selected labels. It may be empty or have an unrealized nominal grade. -/
def overlapIndex (U V : Finset ι × ℕ) : Finset ι × ℕ :=
  (U.1 ∩ V.1, min U.2 V.2)

theorem overlap_le_left : GradedLe (overlapIndex U V) U :=
  ⟨Finset.inter_subset_left, min_le_left _ _⟩

theorem overlap_le_right : GradedLe (overlapIndex U V) V :=
  ⟨Finset.inter_subset_right, min_le_right _ _⟩

theorem below_overlap_iff (d : Cell D) :
    GradedLe (D.cell d) (overlapIndex U V) ↔
      GradedLe (D.cell d) U ∧ GradedLe (D.cell d) V := by
  simp only [GradedLe, overlapIndex, Finset.subset_inter_iff, le_min_iff]
  tauto

/-- Clamp the overlap's nominal grade to its actual cardinality before
invoking an old face's graded-plan bountifulness clause. -/
def overlapTarget (U V : Finset ι × ℕ) : Finset ι × ℕ :=
  (U.1 ∩ V.1, min (min U.2 V.2) (U.1 ∩ V.1).card)

theorem target_le_left : GradedLe (overlapTarget U V) U :=
  ⟨Finset.inter_subset_left, (min_le_left _ _).trans (min_le_left _ _)⟩

theorem target_le_right : GradedLe (overlapTarget U V) V :=
  ⟨Finset.inter_subset_right, (min_le_left _ _).trans (min_le_right _ _)⟩

/-- Clamping drops no occurrence, including any high-grade auxiliary. -/
theorem below_target_iff (d : Cell D) :
    GradedLe (D.cell d) (overlapTarget U V) ↔
      GradedLe (D.cell d) U ∧ GradedLe (D.cell d) V := by
  constructor
  · intro h
    exact ⟨h.trans target_le_left, h.trans target_le_right⟩
  · rintro ⟨hu, hv⟩
    have hs : D.scope d ⊆ U.1 ∩ V.1 := Finset.subset_inter hu.1 hv.1
    exact ⟨hs, le_min (le_min hu.2 hv.2)
      ((D.grade_le_card_scope d).trans (Finset.card_le_card hs))⟩

theorem target_mem_gradedPlan (hR : U.1 ∩ V.1 ∈ D.plan)
    (hU : 0 < U.2) (hV : 0 < V.2) (hne : (U.1 ∩ V.1).Nonempty) :
    overlapTarget U V ∈ Plan.gradedPlan D.plan :=
  Plan.mem_gradedPlan.mpr ⟨hR,
    lt_min (lt_min hU hV) (Finset.card_pos.mpr hne), min_le_right _ _⟩

/-- Disjoint old faces have an empty actual overlap domain, regardless of
their nominal grades. `lift_empty` handles the second lifting step. -/
theorem target_empty (he : U.1 ∩ V.1 = ∅) : IsEmpty (D.below (overlapTarget U V)) := by
  refine ⟨fun d => ?_⟩
  have hg : D.grade d.1 ≤ 0 := by
    have h := d.2.2
    simpa only [overlapTarget, he, Finset.card_empty, min_zero, CellScheme.grade] using h
  exact (Nat.not_lt_of_ge hg) (D.grade_pos d.1)

end VaughtConjecture.Knight.CoatomBoundaryExtension

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.RowCorrectness
section _Consolidated_022

/-!
# Row correctness (Def. 8.3.1, finite-value fragment) and its transport along `⇒` (Lemma 8.3.3)

Knight's Def. 8.3.1 states correctness of a *row* `f` relative to reference cells of an enlarged
context: a cap `□` of grade `N`, one representative `□_μ` per limit block `μ` occurring among the
requested finite labels, and a trigger `Σ♦`.  Its finite-value clause (clause 2), guarded by the
trigger `f Σ♦ ≥ 0`, reads

    min (f Θ) (f □) = min (f (□_μ) ⊔⁺_N i) (f □)      whenever the requested label of Θ is μ + i.

Lemma 8.3.3 asserts that correctness is preserved by `⇒`, "as a consequence of the logical form
in which correctness is defined".  This file proves the finite-value fragment of that claim on the
faithful relation (`Transform.TransformsTo`, Def. 2.3.9 verbatim, unguarded clause 5), with no
transitivity of `⇒`, and records the four facts the one-line proof leaves implicit:

1. the common cap at grade `N` absorbs the grade-dependent suppression of the lower-grade cells
   (`g N ≤ g (grade d)`), so the target equation reduces to the source equation under `σ`;
2. visibility replacement at threshold `N` commutes with the shifter (clause 5) when the
   representative's image lies under the cap, and a self-visible cap survives replacement from
   below (`le_extVisibilityReplace_of_selfVis_le`);
3. the trigger survives in the needed direction (`f' Σ♦ ≠ ⊥ → f Σ♦ ≠ ⊥`, from `σ ⊥ = ⊥`);
4. the remaining case — representative above the cap but its replacement below — is impossible:
   clause 5 applied to the *replaced* representative, re-replacement of the finite part
   (`extVisibilityReplace_extVisibilityReplace_finitePart`, which needs the offset `< N`), and
   self-visibility of `g N` contradict it.

The `∞` clauses of Def. 8.3.1 (clauses 3–5, branch-specific) are not treated here.

The transport is stated for a Def. 2.3.9 witness (`TransformWitness`) as well as for the relation
(`FiniteReferenceData.Correct.transport`), and correctness only inspects the reference and
requested cells (`FiniteReferenceData.Correct.congr`), so a row restricted to a lower set can be
transported after extension by `⊥`.  Consumed by the Lemma 10.1.1 readback (in preparation).

Construction-private (not root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Reference data and the finite-value correctness predicate -/

/-- A finite-label request over cells `D`: cell `Θ`, limit block `μ`, finite offset `i`, meaning
the requested label of `Θ` is `μ + i`. -/
structure FiniteRequest (D : Type*) where
  cell : D
  block : Ordinal.{0}
  offset : ℕ

/-- Reference data of the finite fragment: threshold `N`, cap cell (grade `N`), trigger cell, one
representative cell per block, and the requests, with the grade side conditions of Lemma 8.1.1
clause 4 (`N` exceeds the grades of requested and representative cells and every offset). -/
structure FiniteReferenceData (D : Type*) (grade : D → ℕ) where
  N : ℕ
  cap : D
  cap_grade : grade cap = N
  trigger : D
  rep : Ordinal.{0} → D
  requests : List (FiniteRequest D)
  req_grade_le : ∀ r ∈ requests, grade r.cell ≤ N
  rep_grade_le : ∀ r ∈ requests, grade (rep r.block) ≤ N
  offset_lt : ∀ r ∈ requests, r.offset < N

variable {D : Type*} {grade : D → ℕ}

/-- **Finite-value correctness** of a row `f` (Def. 8.3.1, clause 2), guarded by the trigger. -/
def FiniteReferenceData.Correct (R : FiniteReferenceData D grade) (f : D → ExtOrd) : Prop :=
  f R.trigger ≠ ⊥ →
    ∀ r ∈ R.requests,
      min (f r.cell) (f R.cap) =
        min (extVisibilityReplace (f (R.rep r.block)) R.N r.offset) (f R.cap)

/-! ## Value lemmas -/

/-- `min` distributes over a monotone shifter. -/
theorem monotone_min_apply {σ : ExtOrd → ExtOrd} (hσ : Monotone σ) (a b : ExtOrd) :
    σ (min a b) = min (σ a) (σ b) := by
  rcases le_total a b with h | h
  · rw [min_eq_left h, min_eq_left (hσ h)]
  · rw [min_eq_right h, min_eq_right (hσ h)]

/-- A label moved by visibility replacement at threshold `N` is an ordinal with finite part
below `N`. -/
theorem exists_of_extVisibilityReplace_ne {x : ExtOrd} {N i : ℕ}
    (h : extVisibilityReplace x N i ≠ x) : ∃ β : Ordinal.{0}, x = ofOrd β ∧ finitePart β < N := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨β, rfl⟩
  · exact absurd rfl h
  · exact absurd rfl h
  · refine ⟨β, rfl, ?_⟩
    by_contra hge
    push Not at hge
    apply h
    rw [extVisibilityReplace_ofOrd]
    unfold visibilityReplace
    rw [ite_eq_right (not_lt.mpr hge)]

/-- Re-replacing the finite part recovers the label (offset `< N`). -/
theorem extVisibilityReplace_extVisibilityReplace_finitePart {β : Ordinal.{0}} {N i : ℕ}
    (hβ : finitePart β < N) (hi : i < N) :
    extVisibilityReplace (extVisibilityReplace (ofOrd β) N i) N (finitePart β) = ofOrd β := by
  rw [extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  rw [ite_eq_left hβ]
  unfold ordinalReplace
  rw [extVisibilityReplace_ofOrd]
  unfold visibilityReplace
  rw [finitePart_limitPart_add_nat, ite_eq_left hi]
  unfold ordinalReplace
  rw [limitPart_limitPart_add_nat, decomposition]

/-! ## Lemma 8.3.3, finite fragment: correctness is preserved by `⇒` -/

/-- The witness data of Def. 2.3.9 without the target equation: a suppressor and a shifter with
clauses 1–5. -/
structure TransformWitness where
  g : ℕ → ExtOrd
  σ : ExtOrd → ExtOrd
  anti : ∀ n m : ℕ, n < m → g m ≤ g n
  selfVis : ∀ n : ℕ, g n = extVisibilityReplace (g n) n n
  bot : σ ⊥ = ⊥
  mono : Monotone σ
  comm : ∀ (α : ExtOrd) (k : ℕ), σ α ≤ g k → ∀ i : ℕ, i ≤ k →
    σ (extVisibilityReplace α k i) = extVisibilityReplace (σ α) k i

/-- The target of a witness applied to a source row. -/
noncomputable def TransformWitness.apply (W : TransformWitness) (grade : D → ℕ) (f : D → ExtOrd) :
    D → ExtOrd :=
  fun d => min (W.σ (f d)) (W.g (grade d))

/-- Correctness mentions only the trigger, the cap, the representatives and the requested cells. -/
theorem FiniteReferenceData.Correct.congr {R : FiniteReferenceData D grade} {f f' : D → ExtOrd}
    (hc : R.Correct f) (htrig : f R.trigger = f' R.trigger) (hcap : f R.cap = f' R.cap)
    (hreq : ∀ r ∈ R.requests, f r.cell = f' r.cell ∧ f (R.rep r.block) = f' (R.rep r.block)) :
    R.Correct f' := by
  intro ht' r hr
  have := hc (htrig ▸ ht') r hr
  rw [(hreq r hr).1, (hreq r hr).2, hcap] at this
  exact this

/-- **Transport of finite-value correctness along a Def. 2.3.9 witness** (Lemma 8.3.3, finite
fragment).  The cap at grade `N` absorbs the suppression of the lower-grade cells; clause 5 at
threshold `N` moves the shifter through the replacement when the representative's image lies under
the cap; when it does not, both sides collapse to the (self-visible) cap, the impossible middle
case being excluded by clause 5 applied to the replaced representative. -/
theorem FiniteReferenceData.Correct.transport_witness {R : FiniteReferenceData D grade}
    {f : D → ExtOrd} (W : TransformWitness) (hc : R.Correct f) :
    R.Correct (W.apply grade f) := by
  obtain ⟨g, σ, hanti, hsv, hbot, hmono, h5⟩ := W
  have hq : ∀ d, (TransformWitness.apply ⟨g, σ, hanti, hsv, hbot, hmono, h5⟩ grade f) d =
      min (σ (f d)) (g (grade d)) := fun _ => rfl
  intro ht' r hr
  have ht : f R.trigger ≠ ⊥ := by
    intro h0
    apply ht'
    rw [hq, h0, hbot]
    exact min_eq_left bot_le
  have hc' := hc ht r hr
  have hgΘ : g R.N ≤ g (grade r.cell) := suppressor_le_of_grade_le hanti (R.req_grade_le r hr)
  have hgρ : g R.N ≤ g (grade (R.rep r.block)) :=
    suppressor_le_of_grade_le hanti (R.rep_grade_le r hr)
  have hgcap : g (grade R.cap) = g R.N := by rw [R.cap_grade]
  have hsvN : extVisibilityReplace (g R.N) R.N R.N = g R.N := (hsv R.N).symm
  rw [hq r.cell, hq R.cap, hq (R.rep r.block), hgcap]
  -- the left-hand side: the cap absorbs `g (grade Θ)`, then the source equation applies
  have hL : min (min (σ (f r.cell)) (g (grade r.cell))) (min (σ (f R.cap)) (g R.N)) =
      min (σ (extVisibilityReplace (f (R.rep r.block)) R.N r.offset))
        (min (σ (f R.cap)) (g R.N)) := by
    have e1 : min (min (σ (f r.cell)) (g (grade r.cell))) (min (σ (f R.cap)) (g R.N)) =
        min (σ (min (f r.cell) (f R.cap))) (g R.N) := by
      rw [monotone_min_apply hmono, min_min_min_comm, min_eq_right hgΘ]
    have e2 : min (σ (min (extVisibilityReplace (f (R.rep r.block)) R.N r.offset) (f R.cap)))
        (g R.N) =
        min (σ (extVisibilityReplace (f (R.rep r.block)) R.N r.offset))
          (min (σ (f R.cap)) (g R.N)) := by
      rw [monotone_min_apply hmono, min_assoc]
    rw [e1, hc', e2]
  rw [hL]
  by_cases hA : σ (f (R.rep r.block)) ≤ g R.N
  · rw [min_eq_left (hA.trans hgρ), ← h5 _ R.N hA _ (R.offset_lt r hr).le]
  · push Not at hA
    have hρ' : g R.N ≤ min (σ (f (R.rep r.block))) (g (grade (R.rep r.block))) :=
      le_min hA.le hgρ
    have hR : g R.N ≤ extVisibilityReplace
        (min (σ (f (R.rep r.block))) (g (grade (R.rep r.block)))) R.N r.offset :=
      le_extVisibilityReplace_of_selfVis_le hsvN hρ'
    rw [min_eq_right ((min_le_right _ _).trans hR)]
    by_cases hB : g R.N ≤ σ (extVisibilityReplace (f (R.rep r.block)) R.N r.offset)
    · exact min_eq_right ((min_le_right _ _).trans hB)
    · exfalso
      push Not at hB
      have hne : extVisibilityReplace (f (R.rep r.block)) R.N r.offset ≠ f (R.rep r.block) :=
        fun he => absurd (he ▸ hB) (not_lt.mpr hA.le)
      obtain ⟨β, hβ, hfp⟩ := exists_of_extVisibilityReplace_ne hne
      have h5' := h5 _ R.N hB.le (finitePart β) hfp.le
      have hle := extVisibilityReplace_le_of_le_selfVis hfp.le hsvN hB.le
      rw [hβ] at h5' hle hA
      rw [extVisibilityReplace_extVisibilityReplace_finitePart hfp (R.offset_lt r hr)] at h5'
      rw [← h5'] at hle
      exact absurd hle (not_le.mpr hA)

/-- The relation form: correctness is preserved by `⇒`. -/
theorem FiniteReferenceData.Correct.transport {R : FiniteReferenceData D grade}
    {f f' : D → ExtOrd} (h : TransformsTo grade f f') (hc : R.Correct f) : R.Correct f' := by
  obtain ⟨g, σ, hanti, hsv, hbot, hmono, h5, hq⟩ := h
  have := hc.transport_witness ⟨g, σ, hanti, hsv, hbot, hmono, h5⟩
  exact this.congr (hq _).symm (hq _).symm fun r _ => ⟨(hq _).symm, (hq _).symm⟩

end VaughtConjecture.Knight

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.CountedRecoding
section _Consolidated_023

/-! # The counted recoding of a finite row at a target grade

**The one-step interface of construction-time sharp coding.**  Given a finite set `S` of ordinal
values (the nonbottom values of a row), a cap `γ` self-visible at the target grade `l ≥ 1` and
dominating `S`, this module codes each `v ∈ S` at grade `l` and builds the decoder `σ` that is
the Def. 2.3.9 shifter of the clause-4 witness `G ⇒ (F ↾ dom G) ∧ F(G)` of Knight's stacks
(Def. 4.3.5): `transformsTo_of_shift` is the packaged `TransformsTo` witness with the step
suppressor at a cap `ρ` up to grade `l`.

**Why the code has this shape.**  Def. 2.3.9 clause 5 is unguarded: for every `α` with
`σ α ≤ g k` and every `i ≤ k`, `σ (α ⊔⁺_k i) = σ α ⊔⁺_k i`.  At `k = l` this forces the decoder,
on the code block hosting a value `v`, to be `j ↦ v ⊔⁺_l (min j l)`; so the code must carry `v`'s
finite part up to `l`, values of one `ω`-block with finite part `≤ l` share a code block, and a
value with larger finite part needs its own constant block.  (A value-counted code `ω·cnt v + l`
with a block-constant decoder fails clause 5 exactly on values whose finite part is below `l`,
which every row with cells of grade `< l` contains.)  Hence:

* the **key** of `v = lp + fp` is `lp` if `fp ≤ l`, else `v` (`keyOrd`);
* the **block** of `v` is the number of keys of `S` at most its key (`blockOf`) — a count, so
  no enumeration is chosen;
* the **code** is `ω·blockOf v + min (fp v) l` (`code`): coded at `l` (`code_isCoded`),
  self-visible at every cell grade `a ≤ fp v`, `a ≤ l` (`code_selfVis`);
* the **decoder** `shift`: on the block of an `ω`-block key `κ`, `j ↦ κ + min j l`; on the block
  of a large key, constantly that key; `⊥` on block `0`; `γ` on every block past the last key;
  `⊥ ↦ ⊥`, `⊤ ↦ γ`.

**Proved**: `shift_mono` (across blocks a key's block never reaches the next key,
`key_add_le_next`, through the block-key bijection `exists_key_of_block`), `shift_code` (exact
decoding), `shift_capCode` (the cap code `ω·(|keys| + 1) + l` decodes to `γ`),
`shift_evr_of_le` (clause 5 for every `k ≤ l`, unguarded) and `shift_evr_of_bot` (for `k > l`
under `σ α = ⊥`), and `transformsTo_of_shift`.

**Integration notes.**  Positive cell grades come from graded-plan membership
(`CellScheme.grade_pos`), and coded labels are never `⊤` (`IsCodedLabel.ne_top`); neither is a
construction hypothesis.  The value set fed to the recoding is the **primitive** lower-grade
range of
the row (its nonbottom values at proper cells of grade at most the target), and nothing else:
auxiliary cap values must not enter it, since they would change the key count; and the derived
directed values a recursive construction introduces should need no keys of their own, because
each should lie in the decoder image of an already represented lower-stratum value.  That
decoder-image invariant is **proved at three levels** (`Knight/ThreeLevelFragment.lean`,
`Core3.rho1_eq_dec2_rho`); an arbitrary-depth recursion must preserve it level by level — it is
not yet a compiled general theorem.

Construction-private (not root-exported).  Reviewer scout (2026-09-05), graduated: the algebra
has passed unguarded clause 5 above grade one and the `3 → 2 → 1` coherence triangle
(`Knight/RecodingTriangle.lean`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight

open Transform Value ExtOrd

/-! ## Value lemmas -/

/-- The block index `α / ω`. -/
noncomputable def blockIdx (α : Ordinal.{0}) : Ordinal.{0} := α / Ordinal.omega0

theorem blockIdx_mul_add (t : ℕ) (j : ℕ) : blockIdx (Ordinal.omega0 * t + j) = t := by
  unfold blockIdx
  rw [Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
    Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 j), add_zero]

theorem blockIdx_mono {α β : Ordinal.{0}} (h : α ≤ β) : blockIdx α ≤ blockIdx β := by
  unfold blockIdx
  exact (Ordinal.mul_le_iff_le_div Ordinal.omega0_ne_zero).mp
    ((Ordinal.mul_div_le α Ordinal.omega0).trans h)

theorem limitPart_eq_mul_blockIdx (α : Ordinal.{0}) :
    limitPart α = Ordinal.omega0 * blockIdx α := rfl

theorem blockIdx_visibilityReplace (α : Ordinal.{0}) (k i : ℕ) :
    blockIdx (visibilityReplace α k i) = blockIdx α := by
  unfold visibilityReplace
  split_ifs with h
  · unfold ordinalReplace
    rw [limitPart_eq_mul_blockIdx]
    unfold blockIdx
    rw [Ordinal.mul_add_div _ Ordinal.omega0_ne_zero,
      Ordinal.div_eq_zero_of_lt (Ordinal.natCast_lt_omega0 i), add_zero]
  · rfl

theorem finitePart_visibilityReplace (α : Ordinal.{0}) (k i : ℕ) :
    finitePart (visibilityReplace α k i) = if finitePart α < k then i else finitePart α := by
  unfold visibilityReplace
  split_ifs with h
  · unfold ordinalReplace; exact finitePart_limitPart_add_nat _ _
  · rfl

theorem limitPart_mul_nat (t : ℕ) : limitPart (Ordinal.omega0 * t) = Ordinal.omega0 * t := by
  unfold limitPart
  rw [Ordinal.mul_div_cancel _ Ordinal.omega0_ne_zero]

theorem finitePart_mul_add (t j : ℕ) : finitePart (Ordinal.omega0 * t + j) = j := by
  have := finitePart_limitPart_add_nat (Ordinal.omega0 * t) j
  rwa [limitPart_mul_nat] at this

theorem limitPart_mul_add (t j : ℕ) : limitPart (Ordinal.omega0 * t + j) = Ordinal.omega0 * t := by
  have := limitPart_limitPart_add_nat (Ordinal.omega0 * t) j
  rwa [limitPart_mul_nat] at this

theorem selfVis_ofOrd_iff {α : Ordinal.{0}} {k : ℕ} : SelfVis k (ofOrd α) ↔ k ≤ finitePart α := by
  unfold SelfVis
  rw [extVisibilityReplace_ofOrd, ofOrd_inj]
  unfold visibilityReplace
  constructor
  · intro h
    by_contra hlt
    rw [ite_eq_left (not_le.mp hlt)] at h
    unfold ordinalReplace at h
    have := congrArg finitePart h
    rw [finitePart_limitPart_add_nat] at this
    omega
  · intro h
    rw [ite_eq_right (not_lt.mpr h)]

/-- The limit part of a limit part is itself. -/
theorem limitPart_idem (α : Ordinal.{0}) : limitPart (limitPart α) = limitPart α := by
  have := limitPart_limitPart_add_nat α 0
  simpa using this

/-- Two ordinals with the same limit part compare by their finite parts. -/
theorem le_of_finitePart_le {α β : Ordinal.{0}} (hl : limitPart α = limitPart β)
    (hf : finitePart α ≤ finitePart β) : α ≤ β := by
  rw [← limitPart_add_finitePart α, ← limitPart_add_finitePart β, hl]
  exact add_le_add le_rfl (by exact_mod_cast hf)

/-- A larger limit part dominates any finite offset. -/
theorem limitPart_add_nat_le_of_lt {α β : Ordinal.{0}} (h : limitPart α < limitPart β) (j : ℕ) :
    limitPart α + j ≤ limitPart β := by
  rw [limitPart_eq_mul_blockIdx, limitPart_eq_mul_blockIdx] at *
  have hb : blockIdx α < blockIdx β := by
    by_contra hle
    exact absurd h (not_lt.mpr (by gcongr; exact not_lt.mp hle))
  calc Ordinal.omega0 * blockIdx α + j ≤ Ordinal.omega0 * blockIdx α + Ordinal.omega0 :=
        add_le_add le_rfl (Ordinal.natCast_lt_omega0 j).le
    _ = Ordinal.omega0 * (blockIdx α + 1) := by rw [mul_add, mul_one]
    _ ≤ Ordinal.omega0 * blockIdx β := by gcongr; exact Order.add_one_le_of_lt hb

/-! ## Keys, blocks, codes -/

section Recoding

variable (l : ℕ) (S : Finset Ordinal.{0}) (γ : ExtOrd)

/-- The key of a value: its `ω`-block when the finite part is `≤ l`, itself otherwise. -/
noncomputable def keyOrd (v : Ordinal.{0}) : Ordinal.{0} :=
  if finitePart v ≤ l then limitPart v else v

theorem keyOrd_le (v : Ordinal.{0}) : keyOrd l v ≤ v := by
  unfold keyOrd; split_ifs
  · exact limitPart_le v
  · exact le_rfl

theorem limitPart_keyOrd (v : Ordinal.{0}) : limitPart (keyOrd l v) = limitPart v := by
  unfold keyOrd; split_ifs
  · exact limitPart_idem v
  · rfl

/-- A key is an `ω`-block key (finite part `0`) or a large value (finite part `> l`). -/
theorem finitePart_keyOrd (v : Ordinal.{0}) :
    finitePart (keyOrd l v) = 0 ∨ l < finitePart (keyOrd l v) := by
  unfold keyOrd; split_ifs with h
  · exact Or.inl (finitePart_limitPart v)
  · exact Or.inr (not_le.mp h)

/-- The key set of the row. -/
noncomputable def keys : Finset Ordinal.{0} := S.image (keyOrd l)

/-- The block of a key: the number of keys at most it. -/
noncomputable def blockOfKey (κ : Ordinal.{0}) : ℕ := ((keys l S).filter fun κ' => κ' ≤ κ).card

/-- The block of a value. -/
noncomputable def blockOf (v : Ordinal.{0}) : ℕ := blockOfKey l S (keyOrd l v)

theorem blockOfKey_le (κ : Ordinal.{0}) : blockOfKey l S κ ≤ (keys l S).card :=
  Finset.card_le_card (Finset.filter_subset _ _)

theorem blockOfKey_mono {κ κ' : Ordinal.{0}} (h : κ ≤ κ')
    : blockOfKey l S κ ≤ blockOfKey l S κ' := by
  apply Finset.card_le_card
  intro x hx
  rw [Finset.mem_filter] at hx ⊢
  exact ⟨hx.1, hx.2.trans h⟩

theorem blockOfKey_lt {κ κ' : Ordinal.{0}} (hκ' : κ' ∈ keys l S) (h : κ < κ') :
    blockOfKey l S κ < blockOfKey l S κ' := by
  apply Finset.card_lt_card
  refine ⟨fun x hx => ?_, fun hsub => ?_⟩
  · rw [Finset.mem_filter] at hx ⊢; exact ⟨hx.1, hx.2.trans h.le⟩
  · have := hsub (Finset.mem_filter.mpr ⟨hκ', le_rfl⟩)
    exact absurd (Finset.mem_filter.mp this).2 (not_le.mpr h)

theorem blockOfKey_pos {κ : Ordinal.{0}} (hκ : κ ∈ keys l S) : 0 < blockOfKey l S κ :=
  Finset.card_pos.mpr ⟨κ, Finset.mem_filter.mpr ⟨hκ, le_rfl⟩⟩

theorem keyOrd_mem_keys {v : Ordinal.{0}} (hv : v ∈ S) : keyOrd l v ∈ keys l S :=
  Finset.mem_image.mpr ⟨v, hv, rfl⟩

/-- **The code** of a value: `ω·block + min (fp v) l`. -/
noncomputable def code (v : Ordinal.{0}) : Ordinal.{0} :=
  Ordinal.omega0 * (blockOf l S v : ℕ) + (min (finitePart v) l : ℕ)

theorem code_isCoded (v : Ordinal.{0}) : IsCodedLabel l (ofOrd (code l S v)) :=
  Or.inr ⟨blockOf l S v, min (finitePart v) l, by omega, rfl⟩

theorem code_selfVis {v : Ordinal.{0}} {a : ℕ} (ha : a ≤ finitePart v) (hal : a ≤ l) :
    SelfVis a (ofOrd (code l S v)) := by
  rw [selfVis_ofOrd_iff]
  unfold code
  rw [finitePart_mul_add]
  exact le_min ha hal

/-- The cap code: one block past every key, finite part `l`. -/
noncomputable def capCode : Ordinal.{0} := Ordinal.omega0 * (((keys l S).card + 1 : ℕ)
    : Ordinal) + l

theorem capCode_selfVis : SelfVis l (ofOrd (capCode l S)) := by
  rw [selfVis_ofOrd_iff]; unfold capCode; rw [finitePart_mul_add]

theorem capCode_isCoded : IsCodedLabel l (ofOrd (capCode l S)) :=
  Or.inr ⟨(keys l S).card + 1, l, by omega, rfl⟩

theorem code_le_capCode (v : Ordinal.{0}) : code l S v ≤ capCode l S := by
  unfold code capCode
  have h1 : (blockOf l S v : Ordinal) ≤ (((keys l S).card + 1 : ℕ) : Ordinal) := by
    exact_mod_cast (by have := blockOfKey_le l S (keyOrd l v); unfold blockOf; omega :
      blockOf l S v ≤ (keys l S).card + 1)
  have h2 : ((min (finitePart v) l : ℕ) : Ordinal) ≤ (l : Ordinal) := by
    exact_mod_cast min_le_right _ _
  calc Ordinal.omega0 * (blockOf l S v : ℕ) + (min (finitePart v) l : ℕ)
      ≤ Ordinal.omega0 * (blockOf l S v : ℕ) + (l : Ordinal) := add_le_add le_rfl h2
    _ ≤ Ordinal.omega0 * (((keys l S).card + 1 : ℕ) : Ordinal) + l := by gcongr

/-! ## The decoder -/

/-- The key hosted on block `t`: the largest key with block `≤ t` (`⊥` if none). -/
noncomputable def keyAt (t : Ordinal.{0}) : WithBot Ordinal.{0} :=
  ((keys l S).filter fun κ => ((blockOfKey l S κ : ℕ) : Ordinal) ≤ t).max

/-- Decoding on the block of a key `κ` at finite offset `j`. -/
noncomputable def decodeIn (κ : Ordinal.{0}) (j : ℕ) : Ordinal.{0} :=
  if finitePart κ = 0 then κ + (min j l : ℕ) else κ

/-- **The decoder.** -/
noncomputable def shift : ExtOrd → ExtOrd
  | ⊥ => ⊥
  | some ⊤ => γ
  | some (some α) =>
      if (((keys l S).card + 1 : ℕ) : Ordinal) ≤ blockIdx α then γ
      else match keyAt l S (blockIdx α) with
        | ⊥ => ⊥
        | some κ => ofOrd (decodeIn l κ (finitePart α))

theorem shift_bot : shift l S γ ⊥ = ⊥ := rfl
theorem shift_top : shift l S γ ⊤ = γ := rfl
theorem shift_ofOrd (α : Ordinal.{0}) :
    shift l S γ (ofOrd α) =
      if (((keys l S).card + 1 : ℕ) : Ordinal) ≤ blockIdx α then γ
      else match keyAt l S (blockIdx α) with
        | ⊥ => ⊥
        | some κ => ofOrd (decodeIn l κ (finitePart α)) := rfl

theorem keyAt_eq_of_mem {κ : Ordinal.{0}} (hκ : κ ∈ keys l S) :
    keyAt l S (blockOfKey l S κ) = some κ := by
  unfold keyAt
  apply le_antisymm
  · apply Finset.max_le
    intro κ' hκ'
    have h := (Finset.mem_filter.mp hκ').2
    have h' : blockOfKey l S κ' ≤ blockOfKey l S κ := by exact_mod_cast h
    by_contra hlt
    have hlt' : κ < κ' := by
      rcases lt_or_ge κ κ' with hh | hh
      · exact hh
      · exact absurd (WithBot.coe_le_coe.mpr hh) hlt
    exact absurd h' (not_le.mpr (blockOfKey_lt l S (Finset.mem_filter.mp hκ').1 hlt'))
  · exact Finset.le_max (Finset.mem_filter.mpr ⟨hκ, le_rfl⟩)

theorem keyAt_zero : keyAt l S 0 = ⊥ := by
  unfold keyAt
  apply Finset.max_eq_bot.mpr
  apply Finset.filter_eq_empty_iff.mpr
  intro κ hκ h
  have : ((blockOfKey l S κ : ℕ) : Ordinal) = 0 := le_antisymm h zero_le
  have h0 : blockOfKey l S κ = 0 := by exact_mod_cast this
  exact absurd h0 (Nat.pos_iff_ne_zero.mp (blockOfKey_pos l S hκ))

/-- **Exact decoding**: the code of a member of `S` decodes to it. -/
theorem shift_code {v : Ordinal.{0}} (hv : v ∈ S) : shift l S γ (ofOrd (code l S v)) = ofOrd v := by
  rw [shift_ofOrd]
  unfold code
  rw [blockIdx_mul_add, finitePart_mul_add]
  have hb : blockOf l S v ≤ (keys l S).card := blockOfKey_le l S _
  rw [ite_eq_right (by
    intro h
    have : (keys l S).card + 1 ≤ blockOf l S v := by exact_mod_cast h
    omega)]
  unfold blockOf
  rw [keyAt_eq_of_mem l S (keyOrd_mem_keys l S hv)]
  simp only
  congr 1
  unfold decodeIn
  rcases finitePart_keyOrd l v with h0 | hl
  · rw [ite_eq_left h0]
    unfold keyOrd at h0 ⊢
    split_ifs at h0 ⊢ with hfp
    · have hm : min (min (finitePart v) l) l = finitePart v := by
        rw [min_eq_left hfp, min_eq_left hfp]
      rw [hm]; exact limitPart_add_finitePart v
    · exfalso
      have := finitePart_keyOrd l v
      unfold keyOrd at this
      rw [ite_eq_right hfp] at this
      rcases this with h | h
      · exact hfp (by omega)
      · omega
  · rw [ite_eq_right (by omega)]
    unfold keyOrd at hl ⊢
    split_ifs at hl ⊢ with hfp
    · rw [finitePart_limitPart] at hl; omega
    · rfl

/-- **Cap decoding**: the cap code decodes to `γ`. -/
theorem shift_capCode : shift l S γ (ofOrd (capCode l S)) = γ := by
  rw [shift_ofOrd]
  unfold capCode
  rw [blockIdx_mul_add, ite_eq_left le_rfl]

/-! ### Monotonicity -/

/-- The values decoded on the block of a key `κ` lie in `[κ, κ + l]`. -/
theorem decodeIn_ge (κ : Ordinal.{0}) (j : ℕ) : κ ≤ decodeIn l κ j := by
  unfold decodeIn; split_ifs
  · exact le_self_add
  · exact le_rfl

theorem decodeIn_le (κ : Ordinal.{0}) (j : ℕ) : decodeIn l κ j ≤ κ + l := by
  unfold decodeIn; split_ifs
  · exact add_le_add le_rfl (by exact_mod_cast min_le_right _ _)
  · exact le_self_add

theorem decodeIn_mono (κ : Ordinal.{0}) {j j' : ℕ} (h : j ≤ j') :
    decodeIn l κ j ≤ decodeIn l κ j' := by
  unfold decodeIn; split_ifs
  · exact add_le_add le_rfl (by exact_mod_cast min_le_min_right l h)
  · exact le_rfl

/-- **A key's block never reaches the next key**: for keys `κ < κ'`, `κ + l ≤ κ'`. -/
theorem key_add_le_next {κ κ' : Ordinal.{0}} (hκ : κ ∈ keys l S) (hκ' : κ' ∈ keys l S)
    (h : κ < κ') (h0 : finitePart κ = 0) : κ + l ≤ κ' := by
  obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp hκ
  obtain ⟨v', -, rfl⟩ := Finset.mem_image.mp hκ'
  rcases lt_or_ge (limitPart (keyOrd l v)) (limitPart (keyOrd l v')) with hlt | hge
  · -- a later `ω`-block dominates any finite offset
    have h1 : keyOrd l v = limitPart (keyOrd l v) := by
      conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v)]
      rw [h0]; simp
    rw [h1]
    exact (limitPart_add_nat_le_of_lt hlt l).trans (limitPart_le _)
  · -- same `ω`-block: `κ'` is a large value, `κ` the block key
    have heq : limitPart (keyOrd l v) = limitPart (keyOrd l v') :=
      le_antisymm (limitPart_mono h.le) hge
    rcases finitePart_keyOrd l v' with h0' | hl'
    · exfalso
      -- both are block keys of the same block: equal
      have e1 : keyOrd l v = limitPart (keyOrd l v) := by
        conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v)]; rw [h0]; simp
      have e2 : keyOrd l v' = limitPart (keyOrd l v') := by
        conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v')]; rw [h0']; simp
      rw [e1, e2, heq] at h
      exact lt_irrefl _ h
    · have e1 : keyOrd l v = limitPart (keyOrd l v) := by
        conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v)]; rw [h0]; simp
      rw [e1, heq]
      conv_rhs => rw [← limitPart_add_finitePart (keyOrd l v')]
      exact add_le_add le_rfl (by exact_mod_cast hl'.le)

theorem keyAt_mono {t t' : Ordinal.{0}} (h : t ≤ t') : keyAt l S t ≤ keyAt l S t' := by
  unfold keyAt
  apply Finset.max_mono
  intro κ hκ
  rw [Finset.mem_filter] at hκ ⊢
  exact ⟨hκ.1, hκ.2.trans h⟩

theorem keyAt_mem {t : Ordinal.{0}} {κ : Ordinal.{0}} (h : keyAt l S t = some κ) : κ ∈ keys l S :=
  (Finset.mem_filter.mp (Finset.mem_of_max h)).1

/-- Below a cap `γ` self-visible at `l` that dominates the values, the key-block values
`κ + l` stay below `γ`. -/
theorem key_add_l_le {v : Ordinal.{0}} {g : Ordinal.{0}} (hv : v ≤ g) (hg : l ≤ finitePart g)
    (h0 : finitePart (keyOrd l v) = 0) : keyOrd l v + l ≤ g := by
  have e1 : keyOrd l v = limitPart v := by
    conv_lhs => rw [← limitPart_add_finitePart (keyOrd l v)]
    rw [h0, limitPart_keyOrd]; simp
  rw [e1]
  rcases lt_or_ge (limitPart v) (limitPart g) with hlt | hge
  · exact (limitPart_add_nat_le_of_lt hlt l).trans (limitPart_le g)
  · have heq : limitPart v = limitPart g := le_antisymm (limitPart_mono hv) hge
    rw [heq]
    conv_rhs => rw [← limitPart_add_finitePart g]
    exact add_le_add le_rfl (by exact_mod_cast hg)

theorem decodeIn_le_of_key {v : Ordinal.{0}} {g : Ordinal.{0}} (hv : v ≤ g)
    (hg : l ≤ finitePart g) (j : ℕ) : decodeIn l (keyOrd l v) j ≤ g := by
  unfold decodeIn
  split_ifs with h0
  · exact (add_le_add le_rfl (by exact_mod_cast min_le_right j l)).trans (key_add_l_le l hv hg h0)
  · exact (keyOrd_le l v).trans hv

theorem shift_ofOrd_le_γ (hγ : SelfVis l γ) (hS : ∀ v ∈ S, ofOrd v ≤ γ) (α : Ordinal.{0}) :
    shift l S γ (ofOrd α) ≤ γ := by
  rw [shift_ofOrd]
  split_ifs with h
  · exact le_rfl
  · rcases hk : keyAt l S (blockIdx α) with _ | κ
    · exact bot_le
    · simp only
      obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp (keyAt_mem l S hk)
      have hvγ := hS v hv
      rcases ExtOrd.cases γ with rfl | rfl | ⟨g, rfl⟩
      · exact absurd hvγ (not_ofOrd_le_bot v)
      · exact le_top
      · rw [ofOrd_le_ofOrd] at hvγ ⊢
        exact decodeIn_le_of_key l hvγ (selfVis_ofOrd_iff.mp hγ) _

/-! ### The block-key bijection -/

theorem blockOfKey_injOn : Set.InjOn (blockOfKey l S) (keys l S) := by
  intro κ hκ κ' hκ' h
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · exact absurd h (ne_of_lt (blockOfKey_lt l S hκ' hlt))
  · exact absurd h (ne_of_gt (blockOfKey_lt l S hκ hgt))

theorem blockOfKey_mem_Icc {κ : Ordinal.{0}} (hκ : κ ∈ keys l S) :
    blockOfKey l S κ ∈ Finset.Icc 1 (keys l S).card :=
  Finset.mem_Icc.mpr ⟨blockOfKey_pos l S hκ, blockOfKey_le l S κ⟩

/-- Every block `1 … |keys|` is the block of exactly one key. -/
theorem exists_key_of_block {n : ℕ} (h1 : 1 ≤ n) (hn : n ≤ (keys l S).card) :
    ∃ κ ∈ keys l S, blockOfKey l S κ = n := by
  have himg : (keys l S).image (blockOfKey l S) = Finset.Icc 1 (keys l S).card := by
    apply Finset.eq_of_subset_of_card_le
    · intro b hb
      obtain ⟨κ, hκ, rfl⟩ := Finset.mem_image.mp hb
      exact blockOfKey_mem_Icc l S hκ
    · rw [Finset.card_image_of_injOn (blockOfKey_injOn l S), Nat.card_Icc]
      omega
  have : n ∈ (keys l S).image (blockOfKey l S) := by
    rw [himg]; exact Finset.mem_Icc.mpr ⟨h1, hn⟩
  obtain ⟨κ, hκ, hb⟩ := Finset.mem_image.mp this
  exact ⟨κ, hκ, hb⟩

/-- On a block `t ≤ |keys|`, the hosted key has block exactly `t`. -/
theorem blockOfKey_of_keyAt {t : ℕ} (ht : t ≤ (keys l S).card) {κ : Ordinal.{0}}
    (h : keyAt l S t = some κ) : blockOfKey l S κ = t := by
  have hκ := keyAt_mem l S h
  have hle : blockOfKey l S κ ≤ t := by
    have := (Finset.mem_filter.mp (Finset.mem_of_max h)).2
    exact_mod_cast this
  rcases Nat.eq_zero_or_pos t with rfl | hpos
  · exact absurd hle (not_le.mpr (blockOfKey_pos l S hκ))
  · obtain ⟨κ', hκ', hb⟩ := exists_key_of_block l S hpos ht
    -- `κ'` is in the filter, hence `≤ κ`, hence `t = block κ' ≤ block κ`
    have hmem : κ' ∈ (keys l S).filter fun κ'' => ((blockOfKey l S κ'' : ℕ) : Ordinal) ≤ t :=
      Finset.mem_filter.mpr ⟨hκ', by rw [hb]⟩
    have hle' : κ' ≤ κ := by
      have this : (κ' : WithBot Ordinal.{0}) ≤ keyAt l S t := Finset.le_max hmem
      rw [h] at this
      exact WithBot.coe_le_coe.mp this
    have := blockOfKey_mono l S hle'
    omega

theorem keyAt_nat_eq_some {t : ℕ} (h1 : 1 ≤ t) (ht : t ≤ (keys l S).card) :
    ∃ κ ∈ keys l S, keyAt l S t = some κ ∧ blockOfKey l S κ = t := by
  obtain ⟨κ, hκ, hb⟩ := exists_key_of_block l S h1 ht
  refine ⟨κ, hκ, ?_, hb⟩
  have := keyAt_eq_of_mem l S hκ
  rw [hb] at this
  exact this

/-- Block indices below `|keys| + 1` are naturals. -/
theorem exists_nat_of_lt_card {t : Ordinal.{0}} (h : t < (((keys l S).card + 1 : ℕ) : Ordinal)) :
    ∃ n : ℕ, t = n ∧ n ≤ (keys l S).card := by
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp (h.trans_le (Ordinal.natCast_lt_omega0 _).le)
  rw [Nat.cast_succ] at h
  exact ⟨n, rfl, by exact_mod_cast Order.lt_add_one_iff.mp h⟩

/-! ### Monotonicity -/

theorem finitePart_le_of_le_of_limitPart_eq {α β : Ordinal.{0}} (h : α ≤ β)
    (hl : limitPart α = limitPart β) : finitePart α ≤ finitePart β := by
  by_contra hlt
  have := le_of_finitePart_le (α := β) (β := α) hl.symm (not_le.mp hlt).le
  have heq : α = β := le_antisymm h this
  subst heq
  exact hlt le_rfl

theorem shift_mono (hγ : SelfVis l γ) (hS : ∀ v ∈ S, ofOrd v ≤ γ) : Monotone (shift l S γ) := by
  intro x y hxy
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · rw [shift_bot]; exact bot_le
  · have := top_le_iff.mp hxy; subst this; exact le_rfl
  · rcases ExtOrd.cases y with rfl | rfl | ⟨β, rfl⟩
    · exact absurd hxy (not_ofOrd_le_bot α)
    · rw [shift_top]; exact shift_ofOrd_le_γ l S γ hγ hS α
    · have hαβ := ofOrd_le_ofOrd.mp hxy
      have hb := blockIdx_mono hαβ
      rw [shift_ofOrd, shift_ofOrd]
      by_cases h1 : (((keys l S).card + 1 : ℕ) : Ordinal) ≤ blockIdx α
      · rw [ite_eq_left h1, ite_eq_left (h1.trans hb)]
      · rw [ite_eq_right h1]
        by_cases h2 : (((keys l S).card + 1 : ℕ) : Ordinal) ≤ blockIdx β
        · rw [ite_eq_left h2]
          have := shift_ofOrd_le_γ l S γ hγ hS α
          rw [shift_ofOrd, ite_eq_right h1] at this
          exact this
        · rw [ite_eq_right h2]
          obtain ⟨n, hn, hnle⟩ := exists_nat_of_lt_card l S (not_le.mp h1)
          obtain ⟨m, hm, hmle⟩ := exists_nat_of_lt_card l S (not_le.mp h2)
          rw [hn, hm]
          rw [hn, hm] at hb
          have hnm : n ≤ m := by exact_mod_cast hb
          rcases Nat.eq_zero_or_pos n with rfl | hnpos
          · rw [Nat.cast_zero, keyAt_zero]; exact bot_le
          · obtain ⟨κ, hκ, hk, hbκ⟩ := keyAt_nat_eq_some l S hnpos hnle
            obtain ⟨κ', hκ', hk', hbκ'⟩ := keyAt_nat_eq_some l S (hnpos.trans_le hnm) hmle
            rw [hk, hk']
            simp only
            rw [ofOrd_le_ofOrd]
            rcases Nat.eq_or_lt_of_le hnm with heq | hlt
            · -- same block: same key, compare finite parts
              subst heq
              have : κ = κ' := blockOfKey_injOn l S hκ hκ' (hbκ.trans hbκ'.symm)
              subst this
              have hlp : limitPart α = limitPart β := by
                rw [limitPart_eq_mul_blockIdx, limitPart_eq_mul_blockIdx, hn, hm]
              exact decodeIn_mono l κ (finitePart_le_of_le_of_limitPart_eq hαβ hlp)
            · -- different blocks: `κ < κ'`, and the block of `κ` never reaches `κ'`
              have hκlt : κ < κ' := by
                by_contra hge
                have := blockOfKey_mono l S (not_lt.mp hge)
                omega
              rcases Nat.eq_zero_or_pos (finitePart κ) with h0 | hpos
              · exact (decodeIn_le l κ _).trans
                  ((key_add_le_next l S hκ hκ' hκlt h0).trans (decodeIn_ge l κ' _))
              · have e : decodeIn l κ (finitePart α) = κ := by
                  unfold decodeIn; rw [ite_eq_right (by omega)]
                rw [e]; exact hκlt.le.trans (decodeIn_ge l κ' _)

/-! ### Clause 5 -/

theorem limitPart_mul (μ : Ordinal.{0}) : limitPart (Ordinal.omega0 * μ) = Ordinal.omega0 * μ := by
  unfold limitPart
  rw [Ordinal.mul_div_cancel _ Ordinal.omega0_ne_zero]

theorem finitePart_mul_add' (μ : Ordinal.{0}) (m : ℕ) :
    finitePart (Ordinal.omega0 * μ + m) = m := by
  have := finitePart_limitPart_add_nat (Ordinal.omega0 * μ) m
  rwa [limitPart_mul] at this

theorem limitPart_mul_add' (μ : Ordinal.{0}) (m : ℕ) :
    limitPart (Ordinal.omega0 * μ + m) = Ordinal.omega0 * μ := by
  have := limitPart_limitPart_add_nat (Ordinal.omega0 * μ) m
  rwa [limitPart_mul] at this

theorem finitePart_mul (μ : Ordinal.{0}) : finitePart (Ordinal.omega0 * μ) = 0 := by
  rw [← limitPart_mul μ]
  exact finitePart_limitPart _

theorem key_finitePart {κ : Ordinal.{0}} (hκ : κ ∈ keys l S)
    : finitePart κ = 0 ∨ l < finitePart κ := by
  obtain ⟨v, -, rfl⟩ := Finset.mem_image.mp hκ
  exact finitePart_keyOrd l v

/-- **Clause 5 below the target grade, unguarded**: for `k ≤ l`, the decoder commutes with
visibility replacement at threshold `k`. -/
theorem shift_evr_of_le (hγ : SelfVis l γ) {k : ℕ} (hk : k ≤ l) (x : ExtOrd) {i : ℕ} (hi : i ≤ k) :
    shift l S γ (extVisibilityReplace x k i) = extVisibilityReplace (shift l S γ x) k i := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · simp [shift_bot]
  · rw [extVisibilityReplace_top, shift_top]
    exact (evr_eq_self_of_selfVis (hγ.mono hk) i).symm
  · rw [extVisibilityReplace_ofOrd, shift_ofOrd, shift_ofOrd, blockIdx_visibilityReplace]
    split_ifs with h
    · exact (evr_eq_self_of_selfVis (hγ.mono hk) i).symm
    · rcases hkA : keyAt l S (blockIdx α) with _ | κ
      · simp
      · simp only
        rw [extVisibilityReplace_ofOrd, ofOrd_inj, finitePart_visibilityReplace]
        have hκ := keyAt_mem l S hkA
        rcases key_finitePart l S hκ with h0 | hl
        · -- an `ω`-block key: `κ = ω·μ`
          obtain ⟨μ, rfl⟩ : ∃ μ, κ = Ordinal.omega0 * μ :=
            ⟨blockIdx κ, by
              rw [← limitPart_eq_mul_blockIdx]
              conv_lhs => rw [← limitPart_add_finitePart κ]
              rw [h0]; simp⟩
          unfold decodeIn
          rw [ite_eq_left (finitePart_mul μ), ite_eq_left (finitePart_mul μ)]
          unfold visibilityReplace
          rw [finitePart_mul_add']
          by_cases hfp : finitePart α < k
          · rw [ite_eq_left hfp, ite_eq_left (lt_of_le_of_lt (min_le_left _ _) hfp)]
            unfold ordinalReplace
            rw [limitPart_mul_add', min_eq_left (hi.trans hk)]
          · rw [ite_eq_right hfp, ite_eq_right (by
              intro hlt
              apply hfp
              rcases min_choice (finitePart α) l with e | e
              · rw [e] at hlt; exact hlt
              · rw [e] at hlt; omega)]
        · -- a large key: constant block, finite part `> l ≥ k`
          unfold decodeIn
          rw [ite_eq_right (by omega), ite_eq_right (by omega)]
          unfold visibilityReplace
          rw [ite_eq_right (by omega)]

/-- **Clause 5 above the target grade**: a `⊥` value stays `⊥` under replacement. -/
theorem shift_evr_of_bot (x : ExtOrd) (k i : ℕ) (h : shift l S γ x = ⊥) :
    shift l S γ (extVisibilityReplace x k i) = ⊥ := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨α, rfl⟩
  · simp [shift_bot]
  · rw [extVisibilityReplace_top]; exact h
  · rw [extVisibilityReplace_ofOrd, shift_ofOrd, blockIdx_visibilityReplace]
    rw [shift_ofOrd] at h
    split_ifs at h ⊢ with h1
    · exact h
    · rcases hkA : keyAt l S (blockIdx α) with _ | κ
      · rfl
      · rw [hkA] at h
        simp only at h
        exact absurd h (ofOrd_ne_bot _)

/-- **The packaged transformation witness**: any row `G` transforms to its decoding capped at a
self-visible `ρ` up to grade `l`. -/
theorem transformsTo_of_shift {D : Type*} (grade : D → ℕ) (hγ : SelfVis l γ)
    (hS : ∀ v ∈ S, ofOrd v ≤ γ) (G : D → ExtOrd) {ρ : ExtOrd} (hρ : SelfVis l ρ) :
    TransformsTo grade G (fun d => min (shift l S γ (G d)) (if grade d ≤ l then ρ else ⊥)) := by
  refine ⟨fun k => if k ≤ l then ρ else ⊥, shift l S γ, ?_, ?_, shift_bot l S γ,
    shift_mono l S γ hγ hS, ?_, fun _ => rfl⟩
  · intro a b hab
    dsimp only
    split_ifs with h1 h2 <;> first | exact le_rfl | exact bot_le | omega
  · intro n
    dsimp only
    split_ifs with h
    · exact (hρ.mono h).symm
    · simp
  · intro α k hle i hi
    by_cases hk : k ≤ l
    · exact shift_evr_of_le l S γ hγ hk α hi
    · dsimp only at hle
      rw [ite_eq_right hk] at hle
      have h0 : shift l S γ α = ⊥ := le_bot_iff.mp hle
      rw [shift_evr_of_bot l S γ α k i h0, h0]
      simp

end Recoding

/-! ## Integration bridges: nothing here is a construction hypothesis -/

/-- A coded label is never `⊤`. -/
theorem ExtOrd.IsCodedLabel.ne_top {k : ℕ} {x : ExtOrd} (h : IsCodedLabel k x) : x ≠ ⊤ := by
  rcases h with rfl | ⟨i, j, -, rfl⟩
  · exact bot_ne_top
  · exact ofOrd_ne_top _

/-- Cell grades of a scheme are positive (graded-plan membership). -/
theorem CellScheme.one_le_grade {ι : Type*} [DecidableEq ι] {A : Finset ι} (D : CellScheme A)
    (d : Cell D) : 1 ≤ D.grade d :=
  D.grade_pos d

end VaughtConjecture.Knight

end

end _Consolidated_023
