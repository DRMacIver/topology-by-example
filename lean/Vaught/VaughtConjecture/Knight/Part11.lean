/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Data.Finset.Sort
public import Mathlib.Logic.Relation
public import VaughtConjecture.Knight.Part09
public import VaughtConjecture.Knight.Part10

/-!
# `VaughtConjecture.Knight.Part11`

Consolidated from 18 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.TwoContextGlue
section _Consolidated_001

/-! # The glued four-point domain of the two contexts (claim 2: a legal common extension)

Two independently legal three-point inputs glued along the shared pair `{1, 2}`: input A
(`semScheme₀`) on the points `0, 1, 2`, input B (`semScheme₁`) on the points `1, 2, 3` (fold
`3 ↦ 0`).

* **Claim 1 (matching shared faces)** is `shared_face_agree`: the two top rows agree at every
  proper cell, in particular on the shared pair.  It is kept separate from claim 2.
* **The glued scheme `D₂`** (`Knight/ExtendOneWith` over `C₀`): old cells = input A literally;
  copies of input B's cells along `{3}, {1,3}, {1,2,3}`; one fresh copy at `(univ, k)` of every
  full cell of the three-cell family `family₂` (the mixed controllers); a mute cell at `(univ, 4)`.
  Rows: `family₂`'s rows pulled back along `ret₂ : Cell D₂ → Cell C₂`.
* **Legality.**  `D₂_complete`, `rows₂_isCoded`, **`rows₂_isConsistent`** (partial sections:
  a grade-three cell inside a face already has the face's index).  Bountifulness inside input A's
  face (`bountiful₂_A`) and input B's face (`bountiful₂_B`) transports from the inputs; full-scope
  pairs are `bountiful_full_scope`; every scope-changing pair off the two grade-three faces goes
  through rigidity (`rigidity₂`), descent along a section, `semScheme₂`'s bountifulness, and
  pullback with partial sections (`ext_of_bij`, `scopeChange_of_ext`).  The two grade-three faces
  are the obligations `FaceExtA'`, `FaceExtB'` — in three-point terms: a respecting labelling of
  one input's top lower set and a respecting labelling of the three-cell family agreeing with it
  below `γ` have a common respecting extension.  Given these, `semSchemeGlue' : SemScheme 4`; both
  are proved in `Knight/FaceExtA.lean` and `Knight/FaceExtB.lean`.
* **Literal preservation of input A**: `extendsDomainGlue`; input B's face lower sets are input
  B's with input B's rows through the bijection `eB`.
* **Freshness** (`fresh_not_duplicate`): the fresh face's level-three cell reads `ω·2+3` at itself,
  no level-three cell of input A's face does — a row/diagonal distinction only, not a distinction
  of logical extension types.

Not claimed: claim 3 (logical extension-spectrum control).  Construction-private (not
root-exported).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight

open AmalgamationPlan Transform Value ExtOrd
open CellScheme.restrictFace (toCell belowMap pushGraded)

attribute [local instance] decEqRow1 decEqCore2 decEqCappedCore3

/-! ## Part B4: the glued four-point scheme

Points `0, 1, 2` carry input A (`family₀`, literally the old cells), points `1, 2, 3` carry input B
(`family₁`, as copies along the fold `3 ↦ 0`), the shared pair `{1, 2}` is literally shared, and the
full-scope indices carry one fresh copy of every full cell of the three-cell family `family₂`
(the mixed controllers), plus one mute cell at `(univ, 4)`.  The rows are `family₂`'s rows pulled
back along the retraction `ret₂ : Cell D₂ → Cell C₂`. -/

section Glue

noncomputable abbrev C₁ : CellScheme (ι := Fin 3) Finset.univ := family₁.scheme
noncomputable abbrev C₂ : CellScheme (ι := Fin 3) Finset.univ := family₂.scheme

theorem S₃₀_sub {a : CappedCore3 Prop3.gradeP T₀} (h : a ∈ family₀.S₃) : a ∈ family₂.S₃ := by
  have h' : a ∈ ({a₁, a₂} : Finset (CappedCore3 Prop3.gradeP T₀)) := h
  rcases Finset.mem_insert.mp h' with rfl | h''
  · exact Finset.mem_insert_self _ _
  · rw [Finset.mem_singleton.mp h'']
    exact Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)

theorem S₃₁_sub {a : CappedCore3 Prop3.gradeP T₀} (h : a ∈ family₁.S₃) : a ∈ family₂.S₃ := by
  have h' : a ∈ ({b₁} : Finset (CappedCore3 Prop3.gradeP T₀)) := h
  rw [Finset.mem_singleton.mp h']
  exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))

/-- The inclusions of the inputs' cells into the three-cell family. -/
def embX₀ : family₀.X → family₂.X
  | .inl c => .inl c
  | .inr (.inl H) => .inr (.inl ⟨H.1, H.2⟩)
  | .inr (.inr (.inl s)) => .inr (.inr (.inl ⟨s.1, s.2⟩))
  | .inr (.inr (.inr a)) => .inr (.inr (.inr ⟨a.1, S₃₀_sub a.2⟩))

def embX₁ : family₁.X → family₂.X
  | .inl c => .inl c
  | .inr (.inl H) => .inr (.inl ⟨H.1, H.2⟩)
  | .inr (.inr (.inl s)) => .inr (.inr (.inl ⟨s.1, s.2⟩))
  | .inr (.inr (.inr a)) => .inr (.inr (.inr ⟨a.1, S₃₁_sub a.2⟩))

theorem cellX_embX₀ (w : family₀.X) : family₂.cellX (embX₀ w) = family₀.cellX w := by
  rcases w with c | H | s | a <;> rfl
theorem cellX_embX₁ (w : family₁.X) : family₂.cellX (embX₁ w) = family₁.cellX w := by
  rcases w with c | H | s | a <;> rfl

theorem embX₀_injective : Function.Injective embX₀ := by
  rintro (c | ⟨H, hH⟩ | ⟨s, hs⟩ | ⟨a, ha⟩) (c' | ⟨H', hH'⟩ | ⟨s', hs'⟩ | ⟨a', ha'⟩) h
  all_goals simp only [embX₀, Sum.inl.injEq, Sum.inr.injEq, Subtype.mk.injEq, reduceCtorEq] at h
  all_goals first | (subst h; rfl) | (cases h; rfl)

theorem embX₁_injective : Function.Injective embX₁ := by
  rintro (c | ⟨H, hH⟩ | ⟨s, hs⟩ | ⟨a, ha⟩) (c' | ⟨H', hH'⟩ | ⟨s', hs'⟩ | ⟨a', ha'⟩) h
  all_goals simp only [embX₁, Sum.inl.injEq, Sum.inr.injEq, Subtype.mk.injEq, reduceCtorEq] at h
  all_goals first | (subst h; rfl) | (cases h; rfl)

/-- The chosen level-one and level-two representatives are the shared witnesses. -/
theorem H₀_eq₀ : family₀.H₀ = H₀c := mem_S₁_eq family₀.ne₁.choose_spec
theorem H₀_eq₁ : family₁.H₀ = H₀c := family₁_S₁ _ family₁.ne₁.choose_spec
theorem H₀_eq₂ : family₂.H₀ = H₀c := family₂_S₁ _ family₂.ne₁.choose_spec
theorem s₀_eq₀ : family₀.s₀ = s₀c := Finset.mem_singleton.mp family₀.ne₂.choose_spec
theorem s₀_eq₁ : family₁.s₀ = s₀c := Finset.mem_singleton.mp family₁.ne₂.choose_spec
theorem s₀_eq₂ : family₂.s₀ = s₀c := Finset.mem_singleton.mp family₂.ne₂.choose_spec

theorem toLow1_embX₀ (y : family₀.X) : family₂.toLow1 (embX₀ y) = family₀.toLow1 y := by
  rcases y with c | H | s | a
  · simp only [embX₀, Family.toLow1]
    split_ifs
    · rfl
    · rw [H₀_eq₂, H₀_eq₀]
  · rfl
  · simp only [embX₀, Family.toLow1]; rw [H₀_eq₂, H₀_eq₀]
  · simp only [embX₀, Family.toLow1]; rw [H₀_eq₂, H₀_eq₀]

theorem toLow1_embX₁ (y : family₁.X) : family₂.toLow1 (embX₁ y) = family₁.toLow1 y := by
  rcases y with c | H | s | a
  · simp only [embX₁, Family.toLow1]
    split_ifs
    · rfl
    · rw [H₀_eq₂, H₀_eq₁]
  · rfl
  · simp only [embX₁, Family.toLow1]; rw [H₀_eq₂, H₀_eq₁]
  · simp only [embX₁, Family.toLow1]; rw [H₀_eq₂, H₀_eq₁]

theorem toLow2_embX₀ (y : family₀.X) : family₂.toLow2 (embX₀ y) = family₀.toLow2 y := by
  rcases y with c | H | s | a
  · rfl
  · rfl
  · rfl
  · simp only [embX₀, Family.toLow2]; rw [s₀_eq₂, s₀_eq₀]

theorem toLow2_embX₁ (y : family₁.X) : family₂.toLow2 (embX₁ y) = family₁.toLow2 y := by
  rcases y with c | H | s | a
  · rfl
  · rfl
  · rfl
  · simp only [embX₁, Family.toLow2]; rw [s₀_eq₂, s₀_eq₁]

theorem toLow3_embX₀ (y : family₀.X) : family₂.toLow3 (embX₀ y) = family₀.toLow3 y := by
  rcases y with c | H | s | a <;> rfl
theorem toLow3_embX₁ (y : family₁.X) : family₂.toLow3 (embX₁ y) = family₁.toLow3 y := by
  rcases y with c | H | s | a <;> rfl

/-- **The rows of the three-cell family restrict to the inputs' rows.** -/
theorem rowX_embX₀ (x y : family₀.X) : family₂.rowX (embX₀ x) (embX₀ y) = family₀.rowX x y := by
  rcases x with c | H | s | a
  · rfl
  · change H.1.row (family₂.toLow1 (embX₀ y)) = H.1.row (family₀.toLow1 y)
    rw [toLow1_embX₀]
  · change s.1.row st₀ (family₂.toLow2 (embX₀ y)) = s.1.row st₀ (family₀.toLow2 y)
    rw [toLow2_embX₀]
  · change CappedCore3.expandedRow st₀ a.1 (family₂.toLow3 (embX₀ y)) =
      CappedCore3.expandedRow st₀ a.1 (family₀.toLow3 y)
    rw [toLow3_embX₀]

theorem rowX_embX₁ (x y : family₁.X) : family₂.rowX (embX₁ x) (embX₁ y) = family₁.rowX x y := by
  rcases x with c | H | s | a
  · rfl
  · change H.1.row (family₂.toLow1 (embX₁ y)) = H.1.row (family₁.toLow1 y)
    rw [toLow1_embX₁]
  · change s.1.row st₀ (family₂.toLow2 (embX₁ y)) = s.1.row st₀ (family₁.toLow2 y)
    rw [toLow2_embX₁]
  · change CappedCore3.expandedRow st₀ a.1 (family₂.toLow3 (embX₁ y)) =
      CappedCore3.expandedRow st₀ a.1 (family₁.toLow3 y)
    rw [toLow3_embX₁]

/-- The inclusions on cells. -/
noncomputable def emb₀ (i : Cell C₀) : Cell C₂ := family₂.e (embX₀ (family₀.e.symm i))
noncomputable def emb₁ (i : Cell C₁) : Cell C₂ := family₂.e (embX₁ (family₁.e.symm i))

theorem cell_emb₀ (i : Cell C₀) : C₂.cell (emb₀ i) = C₀.cell i := by
  change C₂.cell (family₂.e _) = _
  rw [Family.cell_e, cellX_embX₀, ← Family.cell_eq]
theorem cell_emb₁ (i : Cell C₁) : C₂.cell (emb₁ i) = C₁.cell i := by
  change C₂.cell (family₂.e _) = _
  rw [Family.cell_e, cellX_embX₁, ← Family.cell_eq]

theorem emb₀_injective : Function.Injective emb₀ := fun _ _ h =>
  family₀.e.symm.injective (embX₀_injective (family₂.e.injective h))
theorem emb₁_injective : Function.Injective emb₁ := fun _ _ h =>
  family₁.e.symm.injective (embX₁_injective (family₂.e.injective h))

/-- A cell of the three-cell family of grade `≤ 2`, or of proper scope, is in either input. -/
theorem exists_emb₀_of_cell (Xi' : Cell C₂) (i : Cell C₀)
    (h : C₂.cell Xi' = C₀.cell i) (hk : C₀.grade i ≤ 2 ∨ C₀.scope i ≠ Finset.univ) :
    ∃ i' : Cell C₀, emb₀ i' = Xi' ∧ C₀.cell i' = C₀.cell i := by
  rw [Family.cell_eq] at h
  rcases hw : family₂.e.symm Xi' with c | H | s | a
  · refine ⟨family₀.e (.inl c), ?_, ?_⟩
    · change family₂.e (embX₀ (family₀.e.symm (family₀.e (Sum.inl c)))) = _
      rw [Equiv.symm_apply_apply]
      change family₂.e (Sum.inl c) = _
      rw [← hw, Equiv.apply_symm_apply]
    · rw [Family.cell_e, ← h, hw]; rfl
  · refine ⟨family₀.e (.inr (.inl ⟨H.1, H.2⟩)), ?_, ?_⟩
    · change family₂.e (embX₀ (family₀.e.symm (family₀.e (Sum.inr (Sum.inl ⟨H.1, H.2⟩))))) = _
      rw [Equiv.symm_apply_apply]
      change family₂.e (Sum.inr (Sum.inl H)) = _
      rw [← hw, Equiv.apply_symm_apply]
    · rw [Family.cell_e, ← h, hw]; rfl
  · refine ⟨family₀.e (.inr (.inr (.inl ⟨s.1, s.2⟩))), ?_, ?_⟩
    · change family₂.e (embX₀ (family₀.e.symm
        (family₀.e (Sum.inr (Sum.inr (Sum.inl ⟨s.1, s.2⟩)))))) = _
      rw [Equiv.symm_apply_apply]
      change family₂.e (Sum.inr (Sum.inr (Sum.inl s))) = _
      rw [← hw, Equiv.apply_symm_apply]
    · rw [Family.cell_e, ← h, hw]; rfl
  · exfalso
    rw [hw] at h
    have hS : Finset.univ = C₀.scope i := congrArg Prod.fst h
    have hk3 : (3 : ℕ) = C₀.grade i := congrArg Prod.snd h
    rcases hk with hk | hk
    · omega
    · exact hk hS.symm

theorem exists_emb₁_of_cell (Xi' : Cell C₂) (i : Cell C₁)
    (h : C₂.cell Xi' = C₁.cell i) (hk : C₁.grade i ≤ 2 ∨ C₁.scope i ≠ Finset.univ) :
    ∃ i' : Cell C₁, emb₁ i' = Xi' ∧ C₁.cell i' = C₁.cell i := by
  rw [Family.cell_eq] at h
  rcases hw : family₂.e.symm Xi' with c | H | s | a
  · refine ⟨family₁.e (.inl c), ?_, ?_⟩
    · change family₂.e (embX₁ (family₁.e.symm (family₁.e (Sum.inl c)))) = _
      rw [Equiv.symm_apply_apply]
      change family₂.e (Sum.inl c) = _
      rw [← hw, Equiv.apply_symm_apply]
    · rw [Family.cell_e, ← h, hw]; rfl
  · refine ⟨family₁.e (.inr (.inl ⟨H.1, H.2⟩)), ?_, ?_⟩
    · change family₂.e (embX₁ (family₁.e.symm (family₁.e (Sum.inr (Sum.inl ⟨H.1, H.2⟩))))) = _
      rw [Equiv.symm_apply_apply]
      change family₂.e (Sum.inr (Sum.inl H)) = _
      rw [← hw, Equiv.apply_symm_apply]
    · rw [Family.cell_e, ← h, hw]; rfl
  · refine ⟨family₁.e (.inr (.inr (.inl ⟨s.1, s.2⟩))), ?_, ?_⟩
    · change family₂.e (embX₁ (family₁.e.symm
        (family₁.e (Sum.inr (Sum.inr (Sum.inl ⟨s.1, s.2⟩)))))) = _
      rw [Equiv.symm_apply_apply]
      change family₂.e (Sum.inr (Sum.inr (Sum.inl s))) = _
      rw [← hw, Equiv.apply_symm_apply]
    · rw [Family.cell_e, ← h, hw]; rfl
  · exfalso
    rw [hw] at h
    have hS : Finset.univ = C₁.scope i := congrArg Prod.fst h
    have hk3 : (3 : ℕ) = C₁.grade i := congrArg Prod.snd h
    rcases hk with hk | hk
    · omega
    · exact hk hS.symm

/-! ### The scheme -/

/-- The faces of the fresh point other than the domain. -/
def newFacesB : Finset (Finset (Fin 4)) := {{3}, {1, 3}, {1, 2, 3}}

theorem newFacesB_subset : ∀ B ∈ newFacesB, B ∈ plan₄ := by decide
theorem last_mem_newFacesB : ∀ B ∈ newFacesB, (3 : Fin 4) ∈ B := by decide
theorem newFacesB_ne_univ : ∀ B ∈ newFacesB, B ≠ Finset.univ := by decide
theorem mem_newFacesB_of_last : ∀ B ∈ plan₄, (3 : Fin 4) ∈ B → B ≠ Finset.univ →
    B ∈ newFacesB := by decide
theorem fold_newFacesB_mem : ∀ B ∈ newFacesB, B.image fold ∈ Prop3.plan := by decide
theorem card_fold_newFacesB : ∀ B ∈ newFacesB, (B.image fold).card = B.card := by decide

/-- **Copies of input B's cells** along the fresh faces. -/
abbrev CopyB : Type := {p : ↥newFacesB × Cell C₁ // C₁.scope p.2 = (p.1.1).image fold}
/-- **The fresh full cells**: one copy of every full cell of the three-cell family. -/
abbrev Fresh : Type := {c : Cell C₂ // C₂.scope c = Finset.univ}
abbrev New₂ : Type := CopyB ⊕ Fresh ⊕ Unit

noncomputable def newCell₂ : New₂ → Finset (Fin 4) × ℕ
  | .inl p => (p.1.1.1, C₁.grade p.1.2)
  | .inr (.inl f) => (Finset.univ, C₂.grade f.1)
  | .inr (.inr _) => (Finset.univ, 4)

theorem newCell₂_mem (x : New₂) : newCell₂ x ∈ Plan.gradedPlan plan₄ := by
  rcases x with p | f | _
  · refine Plan.mem_gradedPlan.mpr ⟨newFacesB_subset _ p.1.1.2, C₁.grade_pos _, ?_⟩
    change C₁.grade p.1.2 ≤ (p.1.1.1).card
    calc C₁.grade p.1.2 ≤ (C₁.scope p.1.2).card := C₁.grade_le_card_scope _
      _ = ((p.1.1.1).image fold).card := by rw [p.2]
      _ ≤ (p.1.1.1).card := Finset.card_image_le
  · refine Plan.mem_gradedPlan.mpr ⟨isPlan₄.domain_mem, C₂.grade_pos _, ?_⟩
    change C₂.grade f.1 ≤ (Finset.univ : Finset (Fin 4)).card
    calc C₂.grade f.1 ≤ (C₂.scope f.1).card := C₂.grade_le_card_scope _
      _ = 3 := by rw [f.2]; rfl
      _ ≤ _ := by decide
  · change (Finset.univ, 4) ∈ _
    exact Plan.mem_gradedPlan.mpr ⟨by decide, by decide, by decide⟩

theorem newCell₂_last (x : New₂) : Fin.last 3 ∈ (newCell₂ x).1 := by
  rcases x with p | f | _
  · exact last_mem_newFacesB _ p.1.1.2
  · exact Finset.mem_univ _
  · exact Finset.mem_univ _

/-- **The glued four-point scheme.** -/
noncomputable abbrev D₂ : CellScheme (ι := Fin 4) Finset.univ :=
  CellScheme.extendOneWith C₀ plan₄ isPlan₄ hface₄ newCell₂ newCell₂_mem

theorem D₂_complete : D₂.IsComplete := by
  refine CellScheme.IsComplete.extendOneWith family₀.scheme_isComplete ?_
  rintro ⟨B, j⟩ hBJ hlast
  obtain ⟨hB, hj0, hjB⟩ := Plan.mem_gradedPlan.mp hBJ
  dsimp only at hB hj0 hjB hlast
  by_cases hBu : B = Finset.univ
  · subst hBu
    by_cases hj4 : j = 4
    · exact ⟨.inr (.inr ()), by rw [hj4]; rfl⟩
    · have hj3 : j ≤ 3 := by
        rw [Finset.card_univ, Fintype.card_fin] at hjB; omega
      obtain ⟨x, hx⟩ := family₂.scheme_isComplete (Finset.univ, j)
        (Plan.mem_gradedPlan.mpr ⟨C₂.isPlan.domain_mem, hj0, by
          change j ≤ (Finset.univ : Finset (Fin 3)).card
          rw [Finset.card_univ, Fintype.card_fin]; exact hj3⟩)
      refine ⟨.inr (.inl ⟨x, congrArg Prod.fst hx⟩), ?_⟩
      change (Finset.univ, C₂.grade x) = (Finset.univ, j)
      rw [show C₂.grade x = j from congrArg Prod.snd hx]
  · have hBn : B ∈ newFacesB := mem_newFacesB_of_last B hB hlast hBu
    obtain ⟨x, hx⟩ := family₁.scheme_isComplete (B.image fold, j)
      (Plan.mem_gradedPlan.mpr ⟨fold_newFacesB_mem B hBn, hj0, by
        rw [card_fold_newFacesB B hBn]; exact hjB⟩)
    refine ⟨.inl ⟨(⟨B, hBn⟩, x), congrArg Prod.fst hx⟩, ?_⟩
    change (B, C₁.grade x) = (B, j)
    rw [show C₁.grade x = j from congrArg Prod.snd hx]

/-- The retraction on new cells; the mute cell goes anywhere. -/
noncomputable def retNew₂ : New₂ → Cell C₂
  | .inl p => emb₁ p.1.2
  | .inr (.inl f) => f.1
  | .inr (.inr _) => emb₀ a₂cell

/-- **The retraction** into the three-cell family. -/
noncomputable def ret₂ : Cell D₂ → Cell C₂ :=
  Fin.addCases emb₀ (fun j => retNew₂ ((Fintype.equivFin New₂).symm j))

theorem ret₂_castAdd (i : Cell C₀) : ret₂ (Fin.castAdd (Fintype.card New₂) i) = emb₀ i := by
  unfold ret₂; exact Fin.addCases_left i
theorem ret₂_natAdd (j : Fin (Fintype.card New₂)) :
    ret₂ (Fin.natAdd C₀.card j) = retNew₂ ((Fintype.equivFin New₂).symm j) := by
  unfold ret₂; exact Fin.addCases_right j

noncomputable def mute₂ (d : Cell D₂) : Prop := D₂.cell d = (Finset.univ, 4)
noncomputable instance : DecidablePred mute₂ := fun d => inferInstanceAs (Decidable (D₂.cell d = _))

theorem D₂_cell_castAdd (i : Cell C₀) :
    D₂.cell (Fin.castAdd (Fintype.card New₂) i) = pushGraded Fin.castSuccEmb (C₀.cell i) :=
  CellScheme.extendOneWith_cell_castAdd i
theorem D₂_cell_natAdd (j : Fin (Fintype.card New₂)) :
    D₂.cell (Fin.natAdd C₀.card j) = newCell₂ ((Fintype.equivFin New₂).symm j) :=
  CellScheme.extendOneWith_cell_natAdd j
theorem D₂_scope_castAdd (i : Cell C₀) :
    D₂.scope (Fin.castAdd (Fintype.card New₂) i) = (C₀.scope i).image Fin.castSuccEmb :=
  CellScheme.extendOneWith_scope_castAdd i
theorem D₂_grade_castAdd (i : Cell C₀) :
    D₂.grade (Fin.castAdd (Fintype.card New₂) i) = C₀.grade i :=
  CellScheme.extendOneWith_grade_castAdd i

theorem not_mute₂_natAdd_of_ne {j : Fin (Fintype.card New₂)} {x : New₂}
    (hy : (Fintype.equivFin New₂).symm j = x) (hx : ∀ u, x ≠ .inr (.inr u)) :
    ¬ mute₂ (Fin.natAdd C₀.card j) := by
  intro h
  change D₂.cell (Fin.natAdd _ j) = _ at h
  rw [D₂_cell_natAdd, hy] at h
  rcases x with p | f | u
  · exact absurd (congrArg Prod.fst h) (newFacesB_ne_univ _ p.1.1.2)
  · have := congrArg Prod.snd h
    change C₂.grade f.1 = 4 at this
    have h3 := C₂.grade_le_card_scope f.1
    rw [f.2] at h3
    change C₂.grade f.1 ≤ (Finset.univ : Finset (Fin 3)).card at h3
    rw [Finset.card_univ, Fintype.card_fin] at h3
    omega
  · exact hx u rfl

theorem mute₂_natAdd_unit {j : Fin (Fintype.card New₂)} {u : Unit}
    (hy : (Fintype.equivFin New₂).symm j = .inr (.inr u)) : mute₂ (Fin.natAdd C₀.card j) := by
  change D₂.cell (Fin.natAdd _ j) = _
  rw [D₂_cell_natAdd, hy]; rfl

/-- The scope of the retraction of a non-mute cell is the fold of its scope. -/
theorem scope_ret₂ (x : Cell D₂) (hx : ¬ mute₂ x) :
    C₂.scope (ret₂ x) = (D₂.scope x).image fold := by
  induction x using Fin.addCases with
  | left i =>
    rw [ret₂_castAdd]
    change (C₂.cell (emb₀ i)).1 = ((D₂.cell (Fin.castAdd _ i)).1).image fold
    rw [cell_emb₀, D₂_cell_castAdd]
    exact (image_fold_image_castSucc _).symm
  | right j =>
    rw [ret₂_natAdd]
    change (C₂.cell (retNew₂ _)).1 = ((D₂.cell (Fin.natAdd _ j)).1).image fold
    rw [D₂_cell_natAdd]
    rcases hy : (Fintype.equivFin New₂).symm j with p | f | u
    · change (C₂.cell (emb₁ p.1.2)).1 = _
      rw [cell_emb₁]; exact p.2
    · change C₂.scope f.1 = (Finset.univ : Finset (Fin 4)).image fold
      rw [f.2, image_fold_univ]
    · exact absurd (mute₂_natAdd_unit hy) hx

theorem grade_ret₂ (x : Cell D₂) (hx : ¬ mute₂ x) : D₂.grade x = C₂.grade (ret₂ x) := by
  induction x using Fin.addCases with
  | left i =>
    rw [ret₂_castAdd]
    change _ = (C₂.cell (emb₀ i)).2
    rw [cell_emb₀]
    exact CellScheme.extendOneWith_grade_castAdd i
  | right j =>
    rw [ret₂_natAdd]
    change (D₂.cell (Fin.natAdd _ j)).2 = _
    rw [D₂_cell_natAdd]
    rcases hy : (Fintype.equivFin New₂).symm j with p | f | u
    · change C₁.grade p.1.2 = (C₂.cell (emb₁ p.1.2)).2
      rw [cell_emb₁]; rfl
    · rfl
    · exact absurd (mute₂_natAdd_unit hy) hx

theorem hscope₂ (x y : Cell D₂) (hx : ¬ mute₂ x) (hy : ¬ mute₂ y) (h : D₂.scope x ⊆ D₂.scope y) :
    C₂.scope (ret₂ x) ⊆ C₂.scope (ret₂ y) := by
  rw [scope_ret₂ x hx, scope_ret₂ y hy]
  exact Finset.image_subset_image h

theorem hmute_below₂ (x d : Cell D₂) (hx : ¬ mute₂ x) (h : GradedLe (D₂.cell d) (D₂.cell x)) :
    ¬ mute₂ d := by
  intro hd
  apply hx
  change D₂.cell d = (Finset.univ, 4) at hd
  have hs : Finset.univ ⊆ D₂.scope x := by
    have := h.1; rw [hd] at this; exact this
  have hg : 4 ≤ D₂.grade x := by
    have := h.2; rw [hd] at this; exact this
  have hcard : D₂.grade x ≤ 4 := by
    have := D₂.grade_le_card_scope x
    have h4 : (D₂.scope x).card ≤ 4 := (Finset.card_le_univ _).trans (by simp)
    omega
  change D₂.cell x = (Finset.univ, 4)
  exact Prod.ext (Finset.univ_subset_iff.mp hs) (by change D₂.grade x = 4; omega)

/-- A cell of grade three whose scope lies in a three-element face has that face as scope. -/
theorem scope_eq_of_grade_three {x : Cell D₂} {B : Finset (Fin 4)} (hB : B.card = 3)
    (hs : D₂.scope x ⊆ B) (hg : D₂.grade x = 3) : D₂.scope x = B := by
  apply Finset.eq_of_subset_of_card_le hs
  rw [hB, ← hg]
  exact D₂.grade_le_card_scope x

/-- **Partial sections**: availability witnesses at a distinct larger index lift — at a full index
every cell of the three-cell family has a fresh copy; at a face only the input's own cells are
needed, since a cell of grade three inside a face already has the face's index. -/
theorem hsect₂ : PartialSections ret₂ mute₂ := by
  intro Sig Xi₀ Xi' hSig hXi₀ hs hg hne hcell
  induction Xi₀ using Fin.addCases with
  | left i =>
    rw [ret₂_castAdd, cell_emb₀] at hcell
    have hk : C₀.grade i ≤ 2 ∨ C₀.scope i ≠ Finset.univ := by
      by_contra hcon
      rw [not_or, not_le, not_ne_iff] at hcon
      apply hne
      have hg3 : D₂.grade Sig = 3 := by
        rw [hg, D₂_grade_castAdd]
        have h3 := C₀.grade_le_card_scope i
        rw [hcon.2] at h3
        change C₀.grade i ≤ (Finset.univ : Finset (Fin 3)).card at h3
        rw [Finset.card_univ, Fintype.card_fin] at h3
        omega
      have hsc : D₂.scope (Fin.castAdd _ i) = Finset.univ.image Fin.castSuccEmb := by
        rw [D₂_scope_castAdd, hcon.2]
      have hs' : D₂.scope Sig ⊆ Finset.univ.image Fin.castSuccEmb := by rw [← hsc]; exact hs
      have hSs : D₂.scope Sig = Finset.univ.image Fin.castSuccEmb :=
        scope_eq_of_grade_three (by decide) hs' hg3
      exact Prod.ext (hSs.trans hsc.symm) hg
    obtain ⟨i', hi', hci'⟩ := exists_emb₀_of_cell Xi' i hcell hk
    refine ⟨Fin.castAdd _ i', ?_, by rw [ret₂_castAdd, hi']⟩
    rw [D₂_cell_castAdd, D₂_cell_castAdd, hci']
  | right j =>
    rw [ret₂_natAdd] at hcell
    rcases hy : (Fintype.equivFin New₂).symm j with p | f | u
    · rw [hy] at hcell
      change C₂.cell Xi' = C₂.cell (emb₁ p.1.2) at hcell
      rw [cell_emb₁] at hcell
      have hk : C₁.grade p.1.2 ≤ 2 ∨ C₁.scope p.1.2 ≠ Finset.univ := by
        by_contra hcon
        rw [not_or, not_le, not_ne_iff] at hcon
        apply hne
        have hcellXi₀ : D₂.cell (Fin.natAdd C₀.card j) = (p.1.1.1, 3) := by
          rw [D₂_cell_natAdd, hy]
          change (p.1.1.1, C₁.grade p.1.2) = _
          have h3 := C₁.grade_le_card_scope p.1.2
          rw [hcon.2] at h3
          change C₁.grade p.1.2 ≤ (Finset.univ : Finset (Fin 3)).card at h3
          rw [Finset.card_univ, Fintype.card_fin] at h3
          rw [show C₁.grade p.1.2 = 3 by omega]
        have hcardB : (p.1.1.1).card = 3 := by
          rw [← card_fold_newFacesB _ p.1.1.2, ← p.2, hcon.2]; rfl
        have hg3 : D₂.grade Sig = 3 := by
          rw [hg]; exact congrArg Prod.snd hcellXi₀
        have hs' : D₂.scope Sig ⊆ p.1.1.1 := by
          have := hs; rw [show D₂.scope (Fin.natAdd C₀.card j) = p.1.1.1 from
            congrArg Prod.fst hcellXi₀] at this; exact this
        rw [hcellXi₀]
        exact Prod.ext (scope_eq_of_grade_three hcardB hs' hg3) hg3
      obtain ⟨i', hi', hci'⟩ := exists_emb₁_of_cell Xi' p.1.2 hcell hk
      have hs' : C₁.scope i' = (p.1.1.1).image fold := by
        rw [← p.2]; exact congrArg Prod.fst hci'
      refine ⟨Fin.natAdd C₀.card ((Fintype.equivFin New₂) (.inl ⟨(p.1.1, i'), hs'⟩)), ?_, ?_⟩
      · rw [D₂_cell_natAdd, D₂_cell_natAdd, Equiv.symm_apply_apply, hy]
        change (p.1.1.1, C₁.grade i') = (p.1.1.1, C₁.grade p.1.2)
        rw [show C₁.grade i' = C₁.grade p.1.2 from congrArg Prod.snd hci']
      · rw [ret₂_natAdd, Equiv.symm_apply_apply]; exact hi'
    · rw [hy] at hcell
      change C₂.cell Xi' = C₂.cell f.1 at hcell
      have hsu : C₂.scope Xi' = Finset.univ := (congrArg Prod.fst hcell).trans f.2
      refine ⟨Fin.natAdd C₀.card ((Fintype.equivFin New₂) (.inr (.inl ⟨Xi', hsu⟩))), ?_, ?_⟩
      · rw [D₂_cell_natAdd, D₂_cell_natAdd, Equiv.symm_apply_apply, hy]
        change (Finset.univ, C₂.grade Xi') = (Finset.univ, C₂.grade f.1)
        rw [show C₂.grade Xi' = C₂.grade f.1 from congrArg Prod.snd hcell]
      · rw [ret₂_natAdd, Equiv.symm_apply_apply]; rfl
    · exact absurd (mute₂_natAdd_unit hy) hXi₀

/-- **The rows of the glued scheme**: the three-cell family's rows pulled back. -/
noncomputable def rows₂ : Semantics D₂ :=
  family₂.rows.pullback ret₂ mute₂ grade_ret₂ hscope₂ hmute_below₂

theorem rows₂_E_of_not_mute {x : Cell D₂} (hx : ¬ mute₂ x) (d : D₂.below (D₂.cell x)) :
    rows₂.E x d =
      family₂.rows.E (ret₂ x) (retBelow ret₂ mute₂ grade_ret₂ hscope₂ hmute_below₂ hx d) :=
  Semantics.pullback_E_of_not_mute hx d

theorem rows₂_isCoded : rows₂.IsCoded := Semantics.pullback_isCoded family₂.rows_isCoded

/-- **The mixed controllers are consistent.** -/
theorem rows₂_isConsistent : rows₂.IsConsistent :=
  Semantics.pullback_isConsistent' family₂.rows_isConsistent hsect₂

end Glue

/-! ## Part B6: bountifulness inside the two faces, by transport from the inputs -/

section Faces

/-- The retraction onto input A (junk off the old cells). -/
noncomputable def retA : Cell D₂ → Cell C₀ := Fin.addCases (fun i => i) (fun _ => a₂cell)

theorem retA_castAdd (i : Cell C₀) : retA (Fin.castAdd (Fintype.card New₂) i) = i := by
  unfold retA; exact Fin.addCases_left i

theorem not_mute₂_castAdd (i : Cell C₀) : ¬ mute₂ (Fin.castAdd (Fintype.card New₂) i) := by
  intro h
  change D₂.cell _ = _ at h
  rw [D₂_cell_castAdd] at h
  have h3 : (3 : Fin 4) ∈ (C₀.scope i).image Fin.castSuccEmb := by
    rw [show (C₀.scope i).image Fin.castSuccEmb = Finset.univ from congrArg Prod.fst h]
    exact Finset.mem_univ _
  obtain ⟨x, -, hx⟩ := Finset.mem_image.mp h3
  exact (Fin.castSucc_lt_last x).ne hx

/-- Cells below an old face are old cells. -/
theorem old_of_A {B : Finset (Fin 4)} (hB : B ⊆ Finset.univ.image Fin.castSuccEmb) {j : ℕ}
    (a : D₂.below (B, j)) : ∃ i, Fin.castAdd (Fintype.card New₂) i = a.1 :=
  (CellScheme.extendOneWith_scope_subset_iff newCell₂_last a.1).mp (a.2.1.trans hB)

theorem sub_castSucc_of_not_last : ∀ B ∈ plan₄, (3 : Fin 4) ∉ B →
    B ⊆ Finset.univ.image Fin.castSuccEmb := by decide
theorem fold_inj_old : ∀ B ∈ plan₄, ∀ B' ∈ plan₄, (3 : Fin 4) ∉ B → (3 : Fin 4) ∉ B' →
    B.image fold = B'.image fold → B = B' := by decide
theorem old_ne_univ : ∀ B ∈ plan₄, (3 : Fin 4) ∉ B → B ≠ Finset.univ := by decide

/-- **Rows on old cells are input A's rows.** -/
theorem rows₂_E_castAdd (i : Cell C₀) (d : D₂.below (D₂.cell (Fin.castAdd (Fintype.card New₂) i)))
    (i' : Cell C₀) (hi' : Fin.castAdd (Fintype.card New₂) i' = d.1)
    (hd : GradedLe (C₀.cell i') (C₀.cell i)) :
    rows₂.E (Fin.castAdd (Fintype.card New₂) i) d = family₀.rows.E i ⟨i', hd⟩ := by
  rw [rows₂_E_of_not_mute (not_mute₂_castAdd i)]
  change family₂.rowX (family₂.e.symm (ret₂ (Fin.castAdd _ i))) (family₂.e.symm (ret₂ d.1)) =
    family₀.rowX (family₀.e.symm i) (family₀.e.symm i')
  rw [← hi', ret₂_castAdd, ret₂_castAdd]
  change family₂.rowX (family₂.e.symm (family₂.e _)) (family₂.e.symm (family₂.e _)) = _
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, rowX_embX₀]

theorem retA_mem_below {B : Finset (Fin 4)} (hB : B ⊆ Finset.univ.image Fin.castSuccEmb) {j : ℕ}
    (a : D₂.below (B, j)) : GradedLe (C₀.cell (retA a.1)) (B.image fold, j) := by
  obtain ⟨i, hi⟩ := old_of_A hB a
  have ha := a.2
  rw [← hi, D₂_cell_castAdd] at ha
  rw [← hi, retA_castAdd]
  refine ⟨?_, ha.2⟩
  change C₀.scope i ⊆ _
  rw [← image_fold_image_castSucc (C₀.scope i)]
  exact Finset.image_subset_image ha.1

/-- **The old-face bijection** onto input A's lower sets. -/
noncomputable def eA {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (h3 : (3 : Fin 4) ∉ B) (j : ℕ) :
    D₂.below (B, j) ≃ C₀.below (B.image fold, j) :=
  Equiv.ofBijective (fun a => ⟨retA a.1, retA_mem_below (sub_castSucc_of_not_last B hBp h3) a⟩)
    ⟨by
      intro a b hab
      have hB := sub_castSucc_of_not_last B hBp h3
      obtain ⟨i, hi⟩ := old_of_A hB a
      obtain ⟨i', hi'⟩ := old_of_A hB b
      have : retA a.1 = retA b.1 := congrArg Subtype.val hab
      rw [← hi, ← hi', retA_castAdd, retA_castAdd] at this
      apply Subtype.ext
      rw [← hi, ← hi', this],
     by
      intro y
      refine ⟨⟨Fin.castAdd (Fintype.card New₂) y.1, ?_⟩, ?_⟩
      · rw [D₂_cell_castAdd]
        refine ⟨?_, y.2.2⟩
        change (C₀.scope y.1).image Fin.castSuccEmb ⊆ B
        exact castSucc_sub_old B hBp h3 _ y.2.1
      · apply Subtype.ext
        change retA (Fin.castAdd _ y.1) = y.1
        exact retA_castAdd y.1⟩

theorem eA_val {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (h3 : (3 : Fin 4) ∉ B) (j : ℕ)
    (a : D₂.below (B, j)) : (eA hBp h3 j a).1 = retA a.1 := rfl

theorem eA_grade {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (h3 : (3 : Fin 4) ∉ B) (j : ℕ)
    (a : D₂.below (B, j)) : D₂.grade a.1 = C₀.grade (eA hBp h3 j a).1 := by
  obtain ⟨i, hi⟩ := old_of_A (sub_castSucc_of_not_last B hBp h3) a
  rw [eA_val, ← hi, retA_castAdd, D₂_grade_castAdd]

theorem eA_scope {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (h3 : (3 : Fin 4) ∉ B) (j : ℕ)
    (a b : D₂.below (B, j)) :
    D₂.scope a.1 ⊆ D₂.scope b.1 ↔ C₀.scope (eA hBp h3 j a).1 ⊆ C₀.scope (eA hBp h3 j b).1 := by
  obtain ⟨i, hi⟩ := old_of_A (sub_castSucc_of_not_last B hBp h3) a
  obtain ⟨i', hi'⟩ := old_of_A (sub_castSucc_of_not_last B hBp h3) b
  rw [eA_val, eA_val, ← hi, ← hi', retA_castAdd, retA_castAdd, D₂_scope_castAdd, D₂_scope_castAdd]
  exact Finset.image_subset_image_iff Fin.castSuccEmb.injective

theorem eA_rows {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (h3 : (3 : Fin 4) ∉ B) (j : ℕ)
    (Sig : D₂.below (B, j)) (d : D₂.below (D₂.cell Sig.1))
    (hd : GradedLe (C₀.cell (eA hBp h3 j ⟨d.1, d.2.trans Sig.2⟩).1)
      (C₀.cell (eA hBp h3 j Sig).1)) :
    rows₂.E Sig.1 d = family₀.rows.E (eA hBp h3 j Sig).1
      ⟨(eA hBp h3 j ⟨d.1, d.2.trans Sig.2⟩).1, hd⟩ := by
  obtain ⟨i, hi⟩ := old_of_A (sub_castSucc_of_not_last B hBp h3) Sig
  obtain ⟨i', hi'⟩ := old_of_A (sub_castSucc_of_not_last B hBp h3) ⟨d.1, d.2.trans Sig.2⟩
  have e1 : (eA hBp h3 j Sig).1 = i := by
    change retA Sig.1 = i; rw [← hi, retA_castAdd]
  have e2 : (eA hBp h3 j ⟨d.1, d.2.trans Sig.2⟩).1 = i' := by
    change retA d.1 = i'; rw [← hi', retA_castAdd]
  have hd' : GradedLe (C₀.cell i') (C₀.cell i) := by rw [← e1, ← e2]; exact hd
  have hSig : Sig.1 = Fin.castAdd (Fintype.card New₂) i := hi.symm
  have key := rows₂_E_castAdd i ⟨d.1, by rw [← hSig]; exact d.2⟩ i' hi' hd'
  refine (rows₂.E_congr' hSig rfl).trans (key.trans ?_)
  exact family₀.rows.E_congr' e1.symm e2.symm

theorem respects_iff_A {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (h3 : (3 : Fin 4) ∉ B) (j : ℕ)
    (q : D₂.below (B, j) → ExtOrd) :
    RespectsSemanticsBelow rows₂ (B, j) q ↔
      RespectsSemanticsBelow family₀.rows (B.image fold, j) (q ∘ (eA hBp h3 j).symm) :=
  respects_iff_of_equiv (eA hBp h3 j) (eA_grade hBp h3 j) (eA_scope hBp h3 j) (eA_rows hBp h3 j) q

/-- **Bountifulness inside the old face**: transported from input A. -/
theorem bountiful₂_A (CI BJ : Finset (Fin 4) × ℕ) (hCI : CI ∈ Plan.gradedPlan plan₄)
    (hBJ : BJ ∈ Plan.gradedPlan plan₄) (h : GradedLe CI BJ) (h3 : (3 : Fin 4) ∉ BJ.1)
    (p : D₂.below CI → ExtOrd) (q : D₂.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows₂ CI p) (hq : RespectsSemanticsBelow rows₂ BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (hagree : ∀ d : D₂.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₂.below BJ → ExtOrd, RespectsSemanticsBelow rows₂ BJ q' ∧
      (∀ d : D₂.below BJ, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨C, i⟩ := CI
  obtain ⟨B, j⟩ := BJ
  dsimp only at h3 hγ
  have hBp : B ∈ plan₄ := (Plan.mem_gradedPlan.mp hBJ).1
  have hCp : C ∈ plan₄ := (Plan.mem_gradedPlan.mp hCI).1
  have hC3 : (3 : Fin 4) ∉ C := fun hx => h3 (h.1 hx)
  by_cases hne : (C, i) = (B, j)
  · obtain ⟨hCB, hij⟩ := Prod.mk.inj hne
    subst hCB; subst hij
    refine ⟨p, hp, fun d => ?_, fun d => ?_⟩
    · have := hagree d
      rw [show CellScheme.below.mono h d = d from Subtype.ext rfl] at this
      exact this.symm
    · rw [show CellScheme.below.mono h d = d from Subtype.ext rfl]
  have hfoldC : (C.image fold, i) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hi0, hiC⟩ := Plan.mem_gradedPlan.mp hCI
    exact Plan.mem_gradedPlan.mpr ⟨fold_mem_plan C hCp (old_ne_univ C hCp hC3), hi0, by
      change i ≤ (C.image fold).card; rw [card_fold_proper C hCp (old_ne_univ C hCp hC3)]
      exact hiC⟩
  have hfoldB : (B.image fold, j) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hj0, hjB⟩ := Plan.mem_gradedPlan.mp hBJ
    exact Plan.mem_gradedPlan.mpr ⟨fold_mem_plan B hBp (old_ne_univ B hBp h3), hj0, by
      change j ≤ (B.image fold).card; rw [card_fold_proper B hBp (old_ne_univ B hBp h3)]
      exact hjB⟩
  have h' : GradedLe (C.image fold, i) (B.image fold, j) := ⟨Finset.image_subset_image h.1, h.2⟩
  have hne' : (C.image fold, i) ≠ (B.image fold, j) := by
    intro he
    apply hne
    have hc := fold_inj_old C hCp B hBp hC3 h3 (congrArg Prod.fst he)
    rw [hc, show i = j from congrArg Prod.snd he]
  exact bountiful_of_equiv h h' (eA hBp h3 j) (eA hCp hC3 i) (fun d => Subtype.ext rfl)
    (respects_iff_A hBp h3 j) (respects_iff_A hCp hC3 i)
    (semScheme₀.bountiful _ _ hfoldC hfoldB h' hne') rfl p q γ hp hq hγ hagree

end Faces

theorem Prop3.scope_mem : ∀ c : Prop3, c.scope ∈ Prop3.plan := by decide

section FacesB

/-- The identification of input A's proper cells with input B's (junk on full cells). -/
noncomputable def embX₀₁ : family₀.X → family₁.X
  | .inl c => .inl c
  | .inr (.inl H) => .inr (.inl ⟨H.1, H.2⟩)
  | .inr (.inr (.inl s)) => .inr (.inr (.inl ⟨s.1, s.2⟩))
  | .inr (.inr (.inr _)) => .inr (.inr (.inr ⟨b₁, Finset.mem_singleton_self _⟩))

noncomputable def toC₁ (i : Cell C₀) : Cell C₁ := family₁.e (embX₀₁ (family₀.e.symm i))

noncomputable def retNewB : New₂ → Cell C₁
  | .inl p => p.1.2
  | .inr _ => family₁.e (.inl .s0)

/-- **The retraction onto input B**: shared proper cells to themselves, copies to their
originals. -/
noncomputable def retB : Cell D₂ → Cell C₁ :=
  Fin.addCases toC₁ (fun j => retNewB ((Fintype.equivFin New₂).symm j))

theorem retB_castAdd (i : Cell C₀) : retB (Fin.castAdd (Fintype.card New₂) i) = toC₁ i := by
  unfold retB; exact Fin.addCases_left i
theorem retB_natAdd (j : Fin (Fintype.card New₂)) :
    retB (Fin.natAdd C₀.card j) = retNewB ((Fintype.equivFin New₂).symm j) := by
  unfold retB; exact Fin.addCases_right j

theorem exists_inl_of_scope (i : Cell C₀) (h : C₀.scope i ≠ Finset.univ) :
    ∃ c, family₀.e.symm i = .inl c := by
  have hs : C₀.scope i = (family₀.cellX (family₀.e.symm i)).1 :=
    congrArg Prod.fst (Family.cell_eq family₀ i)
  rcases hw : family₀.e.symm i with c | H | s | a
  · exact ⟨c, rfl⟩
  all_goals exact absurd (by rw [hs, hw]; rfl) h

theorem emb₁_toC₁ (i : Cell C₀) (h : C₀.scope i ≠ Finset.univ) : emb₁ (toC₁ i) = emb₀ i := by
  obtain ⟨c, hc⟩ := exists_inl_of_scope i h
  change family₂.e (embX₁ (family₁.e.symm (family₁.e (embX₀₁ (family₀.e.symm i))))) =
    family₂.e (embX₀ (family₀.e.symm i))
  rw [Equiv.symm_apply_apply, hc]; rfl

/-- The B-side faces: the faces avoiding the point `0`. -/
theorem B_ne_univ : ∀ B ∈ plan₄, (0 : Fin 4) ∉ B → B ≠ Finset.univ := by decide
theorem fold_inj_B : ∀ B ∈ plan₄, ∀ B' ∈ plan₄, (0 : Fin 4) ∉ B → (0 : Fin 4) ∉ B' →
    B.image fold = B'.image fold → B = B' := by decide
theorem fold_univ_of_B : ∀ B ∈ plan₄, (0 : Fin 4) ∉ B → B.image fold = Finset.univ →
    B = {1, 2, 3} := by decide
theorem three_mem_of_zero_mem_fold : ∀ B ∈ plan₄, (0 : Fin 4) ∉ B →
    (0 : Fin 3) ∈ B.image fold → (3 : Fin 4) ∈ B := by decide
theorem castSucc_sub_B : ∀ B ∈ plan₄, (0 : Fin 4) ∉ B →
    ∀ S : Finset (Fin 3), S ⊆ B.image fold → (0 : Fin 3) ∉ S → S.image Fin.castSuccEmb ⊆ B := by
  decide
theorem unfold_spec_B : ∀ B ∈ plan₄, (0 : Fin 4) ∉ B →
    ∀ S ∈ Prop3.plan, S ⊆ B.image fold → (0 : Fin 3) ∈ S →
      unfold S ∈ newFacesB ∧ unfold S ⊆ B ∧ (unfold S).image fold = S := by decide
theorem one_two_three_mem_newFacesB : ({1, 2, 3} : Finset (Fin 4)) ∈ newFacesB := by decide
theorem image_fold_one_two_three : ({1, 2, 3} : Finset (Fin 4)).image fold = Finset.univ := by
  decide
theorem zero_not_mem_of_castSucc_sub {S : Finset (Fin 3)} {B : Finset (Fin 4)}
    (hB0 : (0 : Fin 4) ∉ B) (h : S.image Fin.castSuccEmb ⊆ B) : (0 : Fin 3) ∉ S := fun h0 =>
  hB0 (h (Finset.mem_image_of_mem _ h0))

/-- On the B side the retraction into the three-cell family factors through input B. -/
theorem ret₂_eq_emb₁_retB {B : Finset (Fin 4)} (hB0 : (0 : Fin 4) ∉ B) {j : ℕ}
    (a : D₂.below (B, j)) : ret₂ a.1 = emb₁ (retB a.1) := by
  obtain ⟨x, hx⟩ := a
  induction x using Fin.addCases with
  | left i =>
    rw [ret₂_castAdd, retB_castAdd, emb₁_toC₁]
    intro hu
    have hs : D₂.scope (Fin.castAdd _ i) ⊆ B := hx.1
    rw [D₂_scope_castAdd, hu] at hs
    exact hB0 (hs (Finset.mem_image_of_mem _ (Finset.mem_univ (0 : Fin 3))))
  | right j' =>
    rw [ret₂_natAdd, retB_natAdd]
    rcases hy : (Fintype.equivFin New₂).symm j' with p | f | u
    · rfl
    · exfalso
      have hs : D₂.scope (Fin.natAdd _ j') ⊆ B := hx.1
      rw [show D₂.scope (Fin.natAdd C₀.card j') = Finset.univ from by
        change (D₂.cell _).1 = _; rw [D₂_cell_natAdd, hy]; rfl] at hs
      exact hB0 (hs (Finset.mem_univ _))
    · exfalso
      have hs : D₂.scope (Fin.natAdd _ j') ⊆ B := hx.1
      rw [show D₂.scope (Fin.natAdd C₀.card j') = Finset.univ from by
        change (D₂.cell _).1 = _; rw [D₂_cell_natAdd, hy]; rfl] at hs
      exact hB0 (hs (Finset.mem_univ _))

theorem not_mute₂_of_B {B : Finset (Fin 4)} (hB0 : (0 : Fin 4) ∉ B) {j : ℕ}
    (a : D₂.below (B, j)) : ¬ mute₂ a.1 := by
  intro h
  change D₂.cell a.1 = (Finset.univ, 4) at h
  have := a.2.1
  rw [h] at this
  exact hB0 (this (Finset.mem_univ _))

theorem cell_retB {B : Finset (Fin 4)} (hB0 : (0 : Fin 4) ∉ B) {j : ℕ} (a : D₂.below (B, j)) :
    C₁.cell (retB a.1) = ((D₂.scope a.1).image fold, D₂.grade a.1) := by
  rw [← cell_emb₁, ← ret₂_eq_emb₁_retB hB0 a]
  exact Prod.ext (scope_ret₂ a.1 (not_mute₂_of_B hB0 a))
    (grade_ret₂ a.1 (not_mute₂_of_B hB0 a)).symm

theorem retB_mem_below {B : Finset (Fin 4)} (hB0 : (0 : Fin 4) ∉ B) {j : ℕ}
    (a : D₂.below (B, j)) : GradedLe (C₁.cell (retB a.1)) (B.image fold, j) := by
  rw [cell_retB hB0 a]
  exact ⟨Finset.image_subset_image a.2.1, a.2.2⟩

/-- **Rows on B-side cells are input B's rows.** -/
theorem rows₂_E_emb₁ {x : Cell D₂} (hx : ¬ mute₂ x) (d : D₂.below (D₂.cell x)) (a b : Cell C₁)
    (ha : ret₂ x = emb₁ a) (hb : ret₂ d.1 = emb₁ b) (hab : GradedLe (C₁.cell b) (C₁.cell a)) :
    rows₂.E x d = family₁.rows.E a ⟨b, hab⟩ := by
  rw [rows₂_E_of_not_mute hx]
  change family₂.rowX (family₂.e.symm (ret₂ x)) (family₂.e.symm (ret₂ d.1)) =
    family₁.rowX (family₁.e.symm a) (family₁.e.symm b)
  rw [ha, hb]
  change family₂.rowX (family₂.e.symm (family₂.e _)) (family₂.e.symm (family₂.e _)) = _
  rw [Equiv.symm_apply_apply, Equiv.symm_apply_apply, rowX_embX₁]

/-- The retraction is injective on B-side lower sets. -/
theorem retB_inj {B : Finset (Fin 4)} (hB0 : (0 : Fin 4) ∉ B) {j : ℕ}
    (a b : D₂.below (B, j)) (h : retB a.1 = retB b.1) : a = b := by
  have h2 : ret₂ a.1 = ret₂ b.1 := by
    rw [ret₂_eq_emb₁_retB hB0 a, ret₂_eq_emb₁_retB hB0 b, h]
  apply Subtype.ext
  obtain ⟨a, ha⟩ := a
  obtain ⟨b, hb⟩ := b
  change ret₂ a = ret₂ b at h2
  change a = b
  induction a using Fin.addCases with
  | left i =>
    induction b using Fin.addCases with
    | left i' =>
      rw [ret₂_castAdd, ret₂_castAdd] at h2
      rw [emb₀_injective h2]
    | right j' =>
      exfalso
      rw [ret₂_castAdd, ret₂_natAdd] at h2
      rcases hy : (Fintype.equivFin New₂).symm j' with p | f | u
      · rw [hy] at h2
        change emb₀ i = emb₁ p.1.2 at h2
        have hc : C₂.cell (emb₀ i) = C₂.cell (emb₁ p.1.2) := by rw [h2]
        rw [cell_emb₀, cell_emb₁] at hc
        have h0 : (0 : Fin 3) ∈ C₀.scope i := by
          change (0 : Fin 3) ∈ (C₀.cell i).1
          rw [hc]
          change (0 : Fin 3) ∈ C₁.scope p.1.2
          rw [p.2]
          exact Finset.mem_image_of_mem fold (last_mem_newFacesB _ p.1.1.2)
        have hsub : D₂.scope (Fin.castAdd _ i) ⊆ B := ha.1
        rw [D₂_scope_castAdd] at hsub
        exact hB0 (hsub (Finset.mem_image_of_mem _ h0))
      · have hs : D₂.scope (Fin.natAdd _ j') ⊆ B := hb.1
        rw [show D₂.scope (Fin.natAdd C₀.card j') = Finset.univ from by
          change (D₂.cell _).1 = _; rw [D₂_cell_natAdd, hy]; rfl] at hs
        exact hB0 (hs (Finset.mem_univ _))
      · exact absurd (mute₂_natAdd_unit hy) (not_mute₂_of_B hB0 ⟨_, hb⟩)
  | right j' =>
    induction b using Fin.addCases with
    | left i' =>
      exfalso
      rw [ret₂_natAdd, ret₂_castAdd] at h2
      rcases hy : (Fintype.equivFin New₂).symm j' with p | f | u
      · rw [hy] at h2
        change emb₁ p.1.2 = emb₀ i' at h2
        have hc : C₂.cell (emb₀ i') = C₂.cell (emb₁ p.1.2) := by rw [h2]
        rw [cell_emb₀, cell_emb₁] at hc
        have h0 : (0 : Fin 3) ∈ C₀.scope i' := by
          change (0 : Fin 3) ∈ (C₀.cell i').1
          rw [hc]
          change (0 : Fin 3) ∈ C₁.scope p.1.2
          rw [p.2]
          exact Finset.mem_image_of_mem fold (last_mem_newFacesB _ p.1.1.2)
        have hsub : D₂.scope (Fin.castAdd _ i') ⊆ B := hb.1
        rw [D₂_scope_castAdd] at hsub
        exact hB0 (hsub (Finset.mem_image_of_mem _ h0))
      · have hs : D₂.scope (Fin.natAdd _ j') ⊆ B := ha.1
        rw [show D₂.scope (Fin.natAdd C₀.card j') = Finset.univ from by
          change (D₂.cell _).1 = _; rw [D₂_cell_natAdd, hy]; rfl] at hs
        exact hB0 (hs (Finset.mem_univ _))
      · exact absurd (mute₂_natAdd_unit hy) (not_mute₂_of_B hB0 ⟨_, ha⟩)
    | right j'' =>
      rw [ret₂_natAdd, ret₂_natAdd] at h2
      rcases hy : (Fintype.equivFin New₂).symm j' with p | f | u
      · rcases hy' : (Fintype.equivFin New₂).symm j'' with p' | f' | u'
        · rw [hy, hy'] at h2
          change emb₁ p.1.2 = emb₁ p'.1.2 at h2
          have hpp2 := emb₁_injective h2
          have hf : p.1.1.1.image fold = p'.1.1.1.image fold := by rw [← p.2, ← p'.2, hpp2]
          have hfaces : p.1.1.1 = p'.1.1.1 :=
            fold_inj_B _ (newFacesB_subset _ p.1.1.2) _ (newFacesB_subset _ p'.1.1.2)
              (fun h0 => hB0 (ha.1 (by
                change (0 : Fin 4) ∈ D₂.scope (Fin.natAdd C₀.card j')
                rw [show D₂.scope (Fin.natAdd C₀.card j') = p.1.1.1 from by
                  change (D₂.cell _).1 = _; rw [D₂_cell_natAdd, hy]; rfl]
                exact h0)))
              (fun h0 => hB0 (hb.1 (by
                change (0 : Fin 4) ∈ D₂.scope (Fin.natAdd C₀.card j'')
                rw [show D₂.scope (Fin.natAdd C₀.card j'') = p'.1.1.1 from by
                  change (D₂.cell _).1 = _; rw [D₂_cell_natAdd, hy']; rfl]
                exact h0))) hf
          have hpp : p = p' := Subtype.ext (Prod.ext (Subtype.ext hfaces) hpp2)
          have : j' = j'' := by
            apply (Fintype.equivFin New₂).symm.injective
            rw [hy, hy', hpp]
          rw [this]
        · exfalso
          have hs : D₂.scope (Fin.natAdd _ j'') ⊆ B := hb.1
          rw [show D₂.scope (Fin.natAdd C₀.card j'') = Finset.univ from by
            change (D₂.cell _).1 = _; rw [D₂_cell_natAdd, hy']; rfl] at hs
          exact hB0 (hs (Finset.mem_univ _))
        · exact absurd (mute₂_natAdd_unit hy') (not_mute₂_of_B hB0 ⟨_, hb⟩)
      · exfalso
        have hs : D₂.scope (Fin.natAdd _ j') ⊆ B := ha.1
        rw [show D₂.scope (Fin.natAdd C₀.card j') = Finset.univ from by
          change (D₂.cell _).1 = _; rw [D₂_cell_natAdd, hy]; rfl] at hs
        exact hB0 (hs (Finset.mem_univ _))
      · exact absurd (mute₂_natAdd_unit hy) (not_mute₂_of_B hB0 ⟨_, ha⟩)

/-- The retraction is surjective from B-side lower sets onto input B's. -/
theorem retB_surj {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (hB0 : (0 : Fin 4) ∉ B) {j : ℕ}
    (y : C₁.below (B.image fold, j)) : ∃ a : D₂.below (B, j), retB a.1 = y.1 := by
  have hy2 := y.2
  rw [Family.cell_eq] at hy2
  rcases hw : family₁.e.symm y.1 with c | H | s | a
  · rw [hw] at hy2
    have hsc : c.scope ⊆ B.image fold := hy2.1
    have hgc : c.gradeP ≤ j := hy2.2
    by_cases h0 : (0 : Fin 3) ∈ c.scope
    · obtain ⟨hnf, hsub, hfold⟩ := unfold_spec_B B hBp hB0 c.scope (Prop3.scope_mem c) hsc h0
      let p : CopyB := ⟨(⟨unfold c.scope, hnf⟩, y.1), by
        change (C₁.cell y.1).1 = _
        rw [Family.cell_eq, hw, hfold]; rfl⟩
      refine ⟨⟨Fin.natAdd C₀.card ((Fintype.equivFin New₂) (.inl p)), ?_⟩, ?_⟩
      · rw [D₂_cell_natAdd, Equiv.symm_apply_apply]
        exact ⟨hsub, by
          change (C₁.cell y.1).2 ≤ j
          rw [Family.cell_eq, hw]; exact hgc⟩
      · rw [retB_natAdd, Equiv.symm_apply_apply]; rfl
    · refine ⟨⟨Fin.castAdd (Fintype.card New₂) (family₀.e (.inl c)), ?_⟩, ?_⟩
      · rw [D₂_cell_castAdd, Family.cell_e]
        exact ⟨castSucc_sub_B B hBp hB0 c.scope hsc h0, hgc⟩
      · rw [retB_castAdd]
        change family₁.e (embX₀₁ (family₀.e.symm (family₀.e _))) = y.1
        rw [Equiv.symm_apply_apply, ← Equiv.apply_symm_apply family₁.e y.1, hw]; rfl
  all_goals
    rw [hw] at hy2
    have hu : B.image fold = Finset.univ := Finset.univ_subset_iff.mp hy2.1
    have hB : B = {1, 2, 3} := fold_univ_of_B B hBp hB0 hu
    let p : CopyB := ⟨(⟨{1, 2, 3}, one_two_three_mem_newFacesB⟩, y.1), by
      change (C₁.cell y.1).1 = _
      rw [Family.cell_eq, hw, image_fold_one_two_three]; rfl⟩
    refine ⟨⟨Fin.natAdd C₀.card ((Fintype.equivFin New₂) (.inl p)), ?_⟩, ?_⟩
    · rw [D₂_cell_natAdd, Equiv.symm_apply_apply]
      exact ⟨by rw [hB]; exact Finset.Subset.refl _, by
        change (C₁.cell y.1).2 ≤ j
        rw [Family.cell_eq, hw]; exact hy2.2⟩
    · rw [retB_natAdd, Equiv.symm_apply_apply]; rfl

/-- **The B-side bijection** onto input B's lower sets. -/
noncomputable def eB {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (hB0 : (0 : Fin 4) ∉ B) (j : ℕ) :
    D₂.below (B, j) ≃ C₁.below (B.image fold, j) :=
  Equiv.ofBijective (fun a => ⟨retB a.1, retB_mem_below hB0 a⟩)
    ⟨fun a b hab => retB_inj hB0 a b (congrArg Subtype.val hab),
     fun y => by obtain ⟨a, ha⟩ := retB_surj hBp hB0 y; exact ⟨a, Subtype.ext ha⟩⟩

theorem eB_val {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (hB0 : (0 : Fin 4) ∉ B) (j : ℕ)
    (a : D₂.below (B, j)) : (eB hBp hB0 j a).1 = retB a.1 := rfl

theorem eB_grade {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (hB0 : (0 : Fin 4) ∉ B) (j : ℕ)
    (a : D₂.below (B, j)) : D₂.grade a.1 = C₁.grade (eB hBp hB0 j a).1 := by
  rw [eB_val]
  change _ = (C₁.cell (retB a.1)).2
  rw [cell_retB hB0 a]

theorem eB_scope {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (hB0 : (0 : Fin 4) ∉ B) (j : ℕ)
    (a b : D₂.below (B, j)) :
    D₂.scope a.1 ⊆ D₂.scope b.1 ↔ C₁.scope (eB hBp hB0 j a).1 ⊆ C₁.scope (eB hBp hB0 j b).1 := by
  rw [eB_val, eB_val]
  change _ ↔ (C₁.cell (retB a.1)).1 ⊆ (C₁.cell (retB b.1)).1
  rw [cell_retB hB0 a, cell_retB hB0 b]
  constructor
  · exact Finset.image_subset_image
  · intro hs x hx
    have hx' : fold x ∈ (D₂.scope b.1).image fold :=
      hs (Finset.mem_image_of_mem fold hx)
    obtain ⟨y, hy, hxy⟩ := Finset.mem_image.mp hx'
    have := fold_injOn B hBp (B_ne_univ B hBp hB0) y (b.2.1 hy) x (a.2.1 hx) hxy
    rw [← this]; exact hy

theorem eB_rows {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (hB0 : (0 : Fin 4) ∉ B) (j : ℕ)
    (Sig : D₂.below (B, j)) (d : D₂.below (D₂.cell Sig.1))
    (hd : GradedLe (C₁.cell (eB hBp hB0 j ⟨d.1, d.2.trans Sig.2⟩).1)
      (C₁.cell (eB hBp hB0 j Sig).1)) :
    rows₂.E Sig.1 d = family₁.rows.E (eB hBp hB0 j Sig).1
      ⟨(eB hBp hB0 j ⟨d.1, d.2.trans Sig.2⟩).1, hd⟩ :=
  rows₂_E_emb₁ (not_mute₂_of_B hB0 Sig) d _ _ (ret₂_eq_emb₁_retB hB0 Sig)
    (ret₂_eq_emb₁_retB hB0 ⟨d.1, d.2.trans Sig.2⟩) hd

theorem respects_iff_B {B : Finset (Fin 4)} (hBp : B ∈ plan₄) (hB0 : (0 : Fin 4) ∉ B) (j : ℕ)
    (q : D₂.below (B, j) → ExtOrd) :
    RespectsSemanticsBelow rows₂ (B, j) q ↔
      RespectsSemanticsBelow family₁.rows (B.image fold, j) (q ∘ (eB hBp hB0 j).symm) :=
  respects_iff_of_equiv (eB hBp hB0 j) (eB_grade hBp hB0 j) (eB_scope hBp hB0 j)
    (eB_rows hBp hB0 j) q

/-- **Bountifulness inside the fresh face**: transported from input B. -/
theorem bountiful₂_B (CI BJ : Finset (Fin 4) × ℕ) (hCI : CI ∈ Plan.gradedPlan plan₄)
    (hBJ : BJ ∈ Plan.gradedPlan plan₄) (h : GradedLe CI BJ) (hB0 : (0 : Fin 4) ∉ BJ.1)
    (p : D₂.below CI → ExtOrd) (q : D₂.below BJ → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows₂ CI p) (hq : RespectsSemanticsBelow rows₂ BJ q)
    (hγ : extVisibilityReplace γ BJ.2 BJ.2 = γ)
    (hagree : ∀ d : D₂.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₂.below BJ → ExtOrd, RespectsSemanticsBelow rows₂ BJ q' ∧
      (∀ d : D₂.below BJ, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨C, i⟩ := CI
  obtain ⟨B, j⟩ := BJ
  dsimp only at hB0 hγ
  have hBp : B ∈ plan₄ := (Plan.mem_gradedPlan.mp hBJ).1
  have hCp : C ∈ plan₄ := (Plan.mem_gradedPlan.mp hCI).1
  have hC0 : (0 : Fin 4) ∉ C := fun hx => hB0 (h.1 hx)
  by_cases hne : (C, i) = (B, j)
  · obtain ⟨hCB, hij⟩ := Prod.mk.inj hne
    subst hCB; subst hij
    refine ⟨p, hp, fun d => ?_, fun d => ?_⟩
    · have := hagree d
      rw [show CellScheme.below.mono h d = d from Subtype.ext rfl] at this
      exact this.symm
    · rw [show CellScheme.below.mono h d = d from Subtype.ext rfl]
  have hfoldC : (C.image fold, i) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hi0, hiC⟩ := Plan.mem_gradedPlan.mp hCI
    exact Plan.mem_gradedPlan.mpr ⟨fold_mem_plan C hCp (B_ne_univ C hCp hC0), hi0, by
      change i ≤ (C.image fold).card; rw [card_fold_proper C hCp (B_ne_univ C hCp hC0)]
      exact hiC⟩
  have hfoldB : (B.image fold, j) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hj0, hjB⟩ := Plan.mem_gradedPlan.mp hBJ
    exact Plan.mem_gradedPlan.mpr ⟨fold_mem_plan B hBp (B_ne_univ B hBp hB0), hj0, by
      change j ≤ (B.image fold).card; rw [card_fold_proper B hBp (B_ne_univ B hBp hB0)]
      exact hjB⟩
  have h' : GradedLe (C.image fold, i) (B.image fold, j) := ⟨Finset.image_subset_image h.1, h.2⟩
  have hne' : (C.image fold, i) ≠ (B.image fold, j) := by
    intro he
    apply hne
    have hc := fold_inj_B C hCp B hBp hC0 hB0 (congrArg Prod.fst he)
    rw [hc, show i = j from congrArg Prod.snd he]
  exact bountiful_of_equiv h h' (eB hBp hB0 j) (eB hCp hC0 i) (fun d => Subtype.ext rfl)
    (respects_iff_B hBp hB0 j) (respects_iff_B hCp hC0 i)
    (semScheme₁.bountiful _ _ hfoldC hfoldB h' hne') rfl p q γ hp hq hγ hagree

end FacesB

/-! ## Part B7: the scope-changing pairs — rigidity, descent, and the extension principle -/

section ScopeChange

theorem not_mute₂_of_low {j : ℕ} (hj : j ≤ 3) (a : D₂.below (Finset.univ, j)) : ¬ mute₂ a.1 := by
  intro h
  change D₂.cell a.1 = (Finset.univ, 4) at h
  have := a.2.2
  rw [h] at this
  change 4 ≤ j at this
  omega

theorem not_mute₂_of_proper {C : Finset (Fin 4)} {i : ℕ} (hC : C ≠ Finset.univ)
    (a : D₂.below (C, i)) : ¬ mute₂ a.1 := by
  intro h
  change D₂.cell a.1 = (Finset.univ, 4) at h
  have := a.2.1
  rw [h] at this
  exact hC (Finset.univ_subset_iff.mp this)

/-- **Rigidity — uniqueness of extension over a fixed labelling of the three-cell family**: a
respecting labelling of a full-scope lower set of grade at most three is constant on the fibres
of the retraction (the controller-probe lemma: every controller reads the pulled-back row). -/
theorem rigidity₂ {j : ℕ} (hj : j ≤ 3) {q : D₂.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows₂ (Finset.univ, j) q) (x y : D₂.below (Finset.univ, j))
    (hxy : ret₂ x.1 = ret₂ y.1) : q x = q y := by
  apply hq.eq_of_controller_probes x y
  · rw [grade_ret₂ _ (not_mute₂_of_low hj x), grade_ret₂ _ (not_mute₂_of_low hj y), hxy]
  · obtain ⟨c, hc⟩ := D₂_complete (Finset.univ, D₂.grade x.1)
      (Plan.mem_gradedPlan.mpr ⟨D₂.isPlan.domain_mem, D₂.grade_pos x.1,
        (x.2.2.trans hj).trans (by decide : 3 ≤ (Finset.univ : Finset (Fin 4)).card)⟩)
    exact ⟨⟨c, by rw [hc]; exact ⟨Finset.Subset.refl _, x.2.2⟩⟩, hc⟩
  · intro c hx hy hc
    exact (rows₂_E_of_not_mute (not_mute₂_of_low hj c) ⟨x.1, hx⟩).trans
      ((family₂.rows.E_congr' rfl hxy).trans
        (rows₂_E_of_not_mute (not_mute₂_of_low hj c) ⟨y.1, hy⟩).symm)

theorem exists_emb₀_of_proper (c : Cell C₂) (hc : C₂.scope c ≠ Finset.univ) :
    ∃ i, emb₀ i = c := by
  rcases hw : family₂.e.symm c with p | H | s | a
  · refine ⟨family₀.e (.inl p), ?_⟩
    change family₂.e (embX₀ (family₀.e.symm (family₀.e _))) = _
    rw [Equiv.symm_apply_apply]
    change family₂.e (Sum.inl p) = c
    rw [← hw, Equiv.apply_symm_apply]
  all_goals exact absurd (by change (C₂.cell c).1 = _; rw [Family.cell_eq, hw]; rfl) hc

/-- **A section of the retraction** over the three-cell family, on cells: full cells to their
fresh copies, proper cells to the old cells. -/
noncomputable def secCell (c : Cell C₂) : Cell D₂ :=
  if h : C₂.scope c = Finset.univ then
    Fin.natAdd C₀.card ((Fintype.equivFin New₂) (.inr (.inl ⟨c, h⟩)))
  else
    Fin.castAdd (Fintype.card New₂) (Classical.choose (exists_emb₀_of_proper c h))

theorem secCell_of_full (c : Cell C₂) (h : C₂.scope c = Finset.univ) :
    secCell c = Fin.natAdd C₀.card ((Fintype.equivFin New₂) (.inr (.inl ⟨c, h⟩))) := by
  unfold secCell; exact dite_of_pos h

theorem secCell_of_proper (c : Cell C₂) (h : ¬ C₂.scope c = Finset.univ) :
    secCell c = Fin.castAdd (Fintype.card New₂) (Classical.choose (exists_emb₀_of_proper c h)) := by
  unfold secCell; exact dite_of_neg h

theorem ret₂_secCell (c : Cell C₂) : ret₂ (secCell c) = c := by
  by_cases h : C₂.scope c = Finset.univ
  · rw [secCell_of_full c h, ret₂_natAdd, Equiv.symm_apply_apply]; rfl
  · rw [secCell_of_proper c h, ret₂_castAdd]
    exact Classical.choose_spec (exists_emb₀_of_proper c h)

theorem cell_secCell (c : Cell C₂) :
    D₂.cell (secCell c) =
      (if C₂.scope c = Finset.univ then Finset.univ else (C₂.scope c).image Fin.castSuccEmb,
        C₂.grade c) := by
  by_cases h : C₂.scope c = Finset.univ
  · rw [secCell_of_full c h, D₂_cell_natAdd, Equiv.symm_apply_apply, ite_eq_left h]; rfl
  · rw [secCell_of_proper c h, D₂_cell_castAdd, ite_eq_right h]
    have hc := Classical.choose_spec (exists_emb₀_of_proper c h)
    have e : C₀.cell (Classical.choose (exists_emb₀_of_proper c h)) = C₂.cell c := by
      rw [← cell_emb₀, hc]
    rw [e]; rfl

/-- The section on lower sets. -/
noncomputable def sec₂ (j : ℕ) (c : C₂.below (Finset.univ, j)) : D₂.below (Finset.univ, j) :=
  ⟨secCell c.1, by rw [cell_secCell]; exact ⟨Finset.subset_univ _, c.2.2⟩⟩

theorem sec₂_val {j : ℕ} (c : C₂.below (Finset.univ, j)) : (sec₂ j c).1 = secCell c.1 := rfl

theorem sec₂_ret {j : ℕ} (c : C₂.below (Finset.univ, j)) : ret₂ (sec₂ j c).1 = c.1 :=
  ret₂_secCell c.1

theorem cell_sec₂ {j : ℕ} (c : C₂.below (Finset.univ, j)) :
    D₂.cell (sec₂ j c).1 =
      (if C₂.scope c.1 = Finset.univ then Finset.univ else (C₂.scope c.1).image Fin.castSuccEmb,
        C₂.grade c.1) := cell_secCell c.1

theorem not_mute₂_sec₂ {j : ℕ} (hj : j ≤ 3) (c : C₂.below (Finset.univ, j)) :
    ¬ mute₂ (sec₂ j c).1 := not_mute₂_of_low hj _

theorem hsec₂_le {j : ℕ} (d Sig : C₂.below (Finset.univ, j))
    (h : GradedLe (C₂.cell d.1) (C₂.cell Sig.1)) :
    GradedLe (D₂.cell (sec₂ j d).1) (D₂.cell (sec₂ j Sig).1) := by
  rw [cell_sec₂, cell_sec₂]
  refine ⟨?_, h.2⟩
  dsimp only
  split_ifs with h1 h2 h2
  · exact Finset.Subset.refl _
  · exfalso; apply h2
    have := h.1
    change C₂.scope d.1 ⊆ C₂.scope Sig.1 at this
    rw [h1] at this
    exact Finset.univ_subset_iff.mp this
  · exact Finset.subset_univ _
  · exact Finset.image_subset_image h.1

theorem hsec₂_scope {j : ℕ} (d Sig : C₂.below (Finset.univ, j))
    (h : C₂.scope d.1 ⊆ C₂.scope Sig.1) :
    D₂.scope (sec₂ j d).1 ⊆ D₂.scope (sec₂ j Sig).1 := by
  change (D₂.cell (sec₂ j d).1).1 ⊆ (D₂.cell (sec₂ j Sig).1).1
  rw [cell_sec₂, cell_sec₂]
  dsimp only
  split_ifs with h1 h2 h2
  · exact Finset.Subset.refl _
  · exfalso; apply h2
    rw [h1] at h
    exact Finset.univ_subset_iff.mp h
  · exact Finset.subset_univ _
  · exact Finset.image_subset_image h

theorem hretB₂ {j : ℕ} (hj : j ≤ 3) (a : D₂.below (Finset.univ, j)) :
    GradedLe (C₂.cell (ret₂ a.1)) (Finset.univ, j) := by
  refine ⟨Finset.subset_univ _, ?_⟩
  change C₂.grade (ret₂ a.1) ≤ j
  rw [← grade_ret₂ a.1 (not_mute₂_of_low hj a)]
  exact a.2.2

/-- **Descent**: a respecting labelling of a full-scope lower set of grade `≤ 3` descends along
the section to a respecting labelling of the three-cell family. -/
theorem descend₂ {j : ℕ} (hj : j ≤ 3) {q : D₂.below (Finset.univ, j) → ExtOrd}
    (hq : RespectsSemanticsBelow rows₂ (Finset.univ, j) q) :
    RespectsSemanticsBelow family₂.rows (Finset.univ, j) (fun d => q (sec₂ j d)) :=
  RespectsSemanticsBelow.descend hq (not_mute₂_of_low hj) (hretB₂ hj) (rigidity₂ hj hq) (sec₂ j)
    sec₂_ret hsec₂_le hsec₂_scope

theorem ret₂_le_univ {C : Finset (Fin 4)} {i j : ℕ} (hC : C ≠ Finset.univ)
    (h : GradedLe (C, i) (Finset.univ, j)) (d : D₂.below (C, i)) :
    GradedLe (C₂.cell (ret₂ d.1)) (Finset.univ, j) := by
  refine ⟨Finset.subset_univ _, ?_⟩
  change C₂.grade (ret₂ d.1) ≤ j
  rw [← grade_ret₂ d.1 (not_mute₂_of_proper hC d)]
  exact d.2.2.trans h.2

/-- **The extension principle on the three-cell family** for a proper pair `(C, i)` below
`(univ, j)`: a respecting labelling `p` of the pair's lower set, read into the three-cell family
along the retraction, extends to a respecting labelling of `(univ, j)` agreeing below `γ` with a
given one.  When the retraction is onto the fold's lower set this is `family₂`'s bountifulness;
for the two grade-three faces it is the genuine two-context obligation. -/
def Ext (C : Finset (Fin 4)) (i j : ℕ) (hC : C ≠ Finset.univ)
    (h : GradedLe (C, i) (Finset.univ, j)) : Prop :=
  ∀ (p : D₂.below (C, i) → ExtOrd) (q : C₂.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd),
    RespectsSemanticsBelow rows₂ (C, i) p →
    RespectsSemanticsBelow family₂.rows (Finset.univ, j) q →
    extVisibilityReplace γ j j = γ →
    (∀ d : D₂.below (C, i), min (q ⟨ret₂ d.1, ret₂_le_univ hC h d⟩) γ = min (p d) γ) →
    ∃ q' : C₂.below (Finset.univ, j) → ExtOrd,
      RespectsSemanticsBelow family₂.rows (Finset.univ, j) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below (C, i), q' ⟨ret₂ d.1, ret₂_le_univ hC h d⟩ = p d)

/-- **Scope change from the extension principle**: descend, extend, pull back. -/
theorem scopeChange_of_ext {C : Finset (Fin 4)} {i j : ℕ} (hj : j ≤ 3) (hC : C ≠ Finset.univ)
    (h : GradedLe (C, i) (Finset.univ, j)) (hext : Ext C i j hC h)
    (p : D₂.below (C, i) → ExtOrd) (q : D₂.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows₂ (C, i) p)
    (hq : RespectsSemanticsBelow rows₂ (Finset.univ, j) q)
    (hγ : extVisibilityReplace γ j j = γ)
    (hagree : ∀ d : D₂.below (C, i), min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₂.below (Finset.univ, j) → ExtOrd, RespectsSemanticsBelow rows₂ (Finset.univ, j) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below (C, i), q' (CellScheme.below.mono h d) = p d) := by
  have hqq := descend₂ hj hq
  obtain ⟨qq', hqq', hqq'γ, hqq'p⟩ := hext p (fun d => q (sec₂ j d)) γ hp hqq hγ (by
    intro d
    rw [← hagree d]
    congr 1
    exact rigidity₂ hj hq _ _ (sec₂_ret _))
  refine ⟨fun a => qq' ⟨ret₂ a.1, hretB₂ hj a⟩,
    RespectsSemanticsBelow.pullback_of_sect' (not_mute₂_of_low hj) (hretB₂ hj) hsect₂ hqq',
    ?_, ?_⟩
  · intro a
    rw [hqq'γ ⟨ret₂ a.1, hretB₂ hj a⟩]
    congr 1
    exact rigidity₂ hj hq _ _ (sec₂_ret _)
  · intro d
    exact hqq'p d

end ScopeChange

section Assembly

theorem exists_emb₁_of_proper (c : Cell C₂) (hc : C₂.scope c ≠ Finset.univ) :
    ∃ i, emb₁ i = c := by
  rcases hw : family₂.e.symm c with p | H | s | a
  · refine ⟨family₁.e (.inl p), ?_⟩
    change family₂.e (embX₁ (family₁.e.symm (family₁.e _))) = _
    rw [Equiv.symm_apply_apply]
    change family₂.e (Sum.inl p) = c
    rw [← hw, Equiv.apply_symm_apply]
  all_goals exact absurd (by change (C₂.cell c).1 = _; rw [Family.cell_eq, hw]; rfl) hc

theorem exists_emb₀_of_grade_le_two (c : Cell C₂) (hc : C₂.grade c ≤ 2) : ∃ i, emb₀ i = c := by
  rcases hw : family₂.e.symm c with p | H | s | a
  · exact exists_emb₀_of_proper c (by
      change (C₂.cell c).1 ≠ _; rw [Family.cell_eq, hw]; exact Prop3.scope_ne_univ p)
  · refine ⟨family₀.e (.inr (.inl ⟨H.1, H.2⟩)), ?_⟩
    change family₂.e (embX₀ (family₀.e.symm (family₀.e _))) = _
    rw [Equiv.symm_apply_apply]
    change family₂.e (Sum.inr (Sum.inl H)) = c
    rw [← hw, Equiv.apply_symm_apply]
  · refine ⟨family₀.e (.inr (.inr (.inl ⟨s.1, s.2⟩))), ?_⟩
    change family₂.e (embX₀ (family₀.e.symm (family₀.e _))) = _
    rw [Equiv.symm_apply_apply]
    change family₂.e (Sum.inr (Sum.inr (Sum.inl s))) = c
    rw [← hw, Equiv.apply_symm_apply]
  · exfalso
    have : C₂.grade c = 3 := by change (C₂.cell c).2 = 3; rw [Family.cell_eq, hw]; rfl
    omega

theorem exists_emb₁_of_grade_le_two (c : Cell C₂) (hc : C₂.grade c ≤ 2) : ∃ i, emb₁ i = c := by
  rcases hw : family₂.e.symm c with p | H | s | a
  · exact exists_emb₁_of_proper c (by
      change (C₂.cell c).1 ≠ _; rw [Family.cell_eq, hw]; exact Prop3.scope_ne_univ p)
  · refine ⟨family₁.e (.inr (.inl ⟨H.1, H.2⟩)), ?_⟩
    change family₂.e (embX₁ (family₁.e.symm (family₁.e _))) = _
    rw [Equiv.symm_apply_apply]
    change family₂.e (Sum.inr (Sum.inl H)) = c
    rw [← hw, Equiv.apply_symm_apply]
  · refine ⟨family₁.e (.inr (.inr (.inl ⟨s.1, s.2⟩))), ?_⟩
    change family₂.e (embX₁ (family₁.e.symm (family₁.e _))) = _
    rw [Equiv.symm_apply_apply]
    change family₂.e (Sum.inr (Sum.inr (Sum.inl s))) = c
    rw [← hw, Equiv.apply_symm_apply]
  · exfalso
    have : C₂.grade c = 3 := by change (C₂.cell c).2 = 3; rw [Family.cell_eq, hw]; rfl
    omega

theorem exists_emb₀_below {S : Finset (Fin 3)} {i : ℕ} (hk : i ≤ 2 ∨ S ≠ Finset.univ)
    (y : Cell C₂) (hy : GradedLe (C₂.cell y) (S, i)) : ∃ i', emb₀ i' = y := by
  by_cases hs : C₂.scope y = Finset.univ
  · rcases hk with hk | hk
    · exact exists_emb₀_of_grade_le_two y ((hy.2 : C₂.grade y ≤ i).trans hk)
    · exfalso; apply hk
      have := hy.1
      change C₂.scope y ⊆ S at this
      rw [hs] at this
      exact Finset.univ_subset_iff.mp this
  · exact exists_emb₀_of_proper y hs

theorem exists_emb₁_below {S : Finset (Fin 3)} {i : ℕ} (hk : i ≤ 2 ∨ S ≠ Finset.univ)
    (y : Cell C₂) (hy : GradedLe (C₂.cell y) (S, i)) : ∃ i', emb₁ i' = y := by
  by_cases hs : C₂.scope y = Finset.univ
  · rcases hk with hk | hk
    · exact exists_emb₁_of_grade_le_two y ((hy.2 : C₂.grade y ≤ i).trans hk)
    · exfalso; apply hk
      have := hy.1
      change C₂.scope y ⊆ S at this
      rw [hs] at this
      exact Finset.univ_subset_iff.mp this
  · exact exists_emb₁_of_proper y hs

/-- Every proper face avoids `3` or avoids `0`. -/
theorem proper_side : ∀ C ∈ plan₄, C ≠ Finset.univ → (3 : Fin 4) ∉ C ∨ (0 : Fin 4) ∉ C := by
  decide

theorem ret₂_inj_proper {C : Finset (Fin 4)} {i : ℕ} (hCp : C ∈ plan₄) (hC : C ≠ Finset.univ)
    (a b : D₂.below (C, i)) (h : ret₂ a.1 = ret₂ b.1) : a = b := by
  rcases proper_side C hCp hC with h3 | h0
  · have hB := sub_castSucc_of_not_last C hCp h3
    obtain ⟨x, hx⟩ := old_of_A hB a
    obtain ⟨y, hy⟩ := old_of_A hB b
    rw [← hx, ← hy, ret₂_castAdd, ret₂_castAdd] at h
    apply Subtype.ext
    rw [← hx, ← hy, emb₀_injective h]
  · apply retB_inj h0
    rw [ret₂_eq_emb₁_retB h0 a, ret₂_eq_emb₁_retB h0 b] at h
    exact emb₁_injective h

theorem ret₂_mem_fold {C : Finset (Fin 4)} {i : ℕ} (hC : C ≠ Finset.univ) (a : D₂.below (C, i)) :
    GradedLe (C₂.cell (ret₂ a.1)) (C.image fold, i) := by
  have hnm := not_mute₂_of_proper hC a
  refine ⟨?_, ?_⟩
  · change C₂.scope (ret₂ a.1) ⊆ _
    rw [scope_ret₂ _ hnm]
    exact Finset.image_subset_image a.2.1
  · change C₂.grade (ret₂ a.1) ≤ i
    rw [← grade_ret₂ _ hnm]; exact a.2.2

theorem ret₂_surj_proper {C : Finset (Fin 4)} {i : ℕ} (hCp : C ∈ plan₄) (hC : C ≠ Finset.univ)
    (hk : i ≤ 2 ∨ C.image fold ≠ Finset.univ) (y : C₂.below (C.image fold, i)) :
    ∃ a : D₂.below (C, i), ret₂ a.1 = y.1 := by
  rcases proper_side C hCp hC with h3 | h0
  · obtain ⟨i', hi'⟩ := exists_emb₀_below hk y.1 y.2
    have hy' : GradedLe (C₀.cell i') (C.image fold, i) := by rw [← cell_emb₀, hi']; exact y.2
    obtain ⟨a, ha⟩ := (eA hCp h3 i).surjective ⟨i', hy'⟩
    refine ⟨a, ?_⟩
    obtain ⟨x, hx⟩ := old_of_A (sub_castSucc_of_not_last C hCp h3) a
    have hr : retA a.1 = i' := congrArg Subtype.val ha
    rw [← hx, retA_castAdd] at hr
    rw [← hx, ret₂_castAdd, hr, hi']
  · obtain ⟨i', hi'⟩ := exists_emb₁_below hk y.1 y.2
    have hy' : GradedLe (C₁.cell i') (C.image fold, i) := by rw [← cell_emb₁, hi']; exact y.2
    obtain ⟨a, ha⟩ := retB_surj hCp h0 ⟨i', hy'⟩
    exact ⟨a, by rw [ret₂_eq_emb₁_retB h0 a, ha]; exact hi'⟩

/-- **The retraction is a bijection** from the lower set of a proper pair onto the fold's lower
set in the three-cell family, except at the two grade-three faces. -/
noncomputable def eC₂ {C : Finset (Fin 4)} {i : ℕ} (hCp : C ∈ plan₄) (hC : C ≠ Finset.univ)
    (hk : i ≤ 2 ∨ C.image fold ≠ Finset.univ) : D₂.below (C, i) ≃ C₂.below (C.image fold, i) :=
  Equiv.ofBijective (fun a => ⟨ret₂ a.1, ret₂_mem_fold hC a⟩)
    ⟨fun a b hab => ret₂_inj_proper hCp hC a b (congrArg Subtype.val hab),
     fun y => by obtain ⟨a, ha⟩ := ret₂_surj_proper hCp hC hk y; exact ⟨a, Subtype.ext ha⟩⟩

theorem eC₂_val {C : Finset (Fin 4)} {i : ℕ} (hCp : C ∈ plan₄) (hC : C ≠ Finset.univ)
    (hk : i ≤ 2 ∨ C.image fold ≠ Finset.univ) (a : D₂.below (C, i)) :
    (eC₂ hCp hC hk a).1 = ret₂ a.1 := rfl

theorem eC₂_scope {C : Finset (Fin 4)} {i : ℕ} (hCp : C ∈ plan₄) (hC : C ≠ Finset.univ)
    (hk : i ≤ 2 ∨ C.image fold ≠ Finset.univ) (a b : D₂.below (C, i)) :
    D₂.scope a.1 ⊆ D₂.scope b.1 ↔
      C₂.scope (eC₂ hCp hC hk a).1 ⊆ C₂.scope (eC₂ hCp hC hk b).1 := by
  rw [eC₂_val, eC₂_val, scope_ret₂ _ (not_mute₂_of_proper hC a),
    scope_ret₂ _ (not_mute₂_of_proper hC b)]
  constructor
  · exact Finset.image_subset_image
  · intro hs x hx
    have hx' : fold x ∈ (D₂.scope b.1).image fold := hs (Finset.mem_image_of_mem fold hx)
    obtain ⟨y, hy, hxy⟩ := Finset.mem_image.mp hx'
    have := fold_injOn C hCp hC y (b.2.1 hy) x (a.2.1 hx) hxy
    rw [← this]; exact hy

theorem respects_iff_C₂ {C : Finset (Fin 4)} {i : ℕ} (hCp : C ∈ plan₄) (hC : C ≠ Finset.univ)
    (hk : i ≤ 2 ∨ C.image fold ≠ Finset.univ) (q : D₂.below (C, i) → ExtOrd) :
    RespectsSemanticsBelow rows₂ (C, i) q ↔
      RespectsSemanticsBelow family₂.rows (C.image fold, i) (q ∘ (eC₂ hCp hC hk).symm) :=
  respects_iff_of_equiv (eC₂ hCp hC hk) (fun a => grade_ret₂ _ (not_mute₂_of_proper hC a))
    (eC₂_scope hCp hC hk) (fun Sig d _ => rows₂_E_of_not_mute (not_mute₂_of_proper hC Sig) d) q

/-- **The extension principle holds off the grade-three faces**: it is `family₂`'s bountifulness
through the bijection. -/
theorem ext_of_bij {C : Finset (Fin 4)} {i j : ℕ} (hCp : C ∈ plan₄) (hC : C ≠ Finset.univ)
    (hCI : (C, i) ∈ Plan.gradedPlan plan₄) (hj : (Finset.univ, j) ∈ Plan.gradedPlan plan₄)
    (hj3 : j ≤ 3) (h : GradedLe (C, i) (Finset.univ, j))
    (hk : i ≤ 2 ∨ C.image fold ≠ Finset.univ) : Ext C i j hC h := by
  intro p q γ hp hq hγ hagree
  set e := eC₂ hCp hC hk with he
  have hp' : RespectsSemanticsBelow family₂.rows (C.image fold, i) (p ∘ e.symm) :=
    (respects_iff_C₂ hCp hC hk p).mp hp
  have hfoldC : (C.image fold, i) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hi0, hiC⟩ := Plan.mem_gradedPlan.mp hCI
    exact Plan.mem_gradedPlan.mpr ⟨fold_mem_plan C hCp hC, hi0, by
      change i ≤ (C.image fold).card; rw [card_fold_proper C hCp hC]; exact hiC⟩
  have hunivj : (Finset.univ, j) ∈ Plan.gradedPlan Prop3.plan := by
    obtain ⟨-, hj0, -⟩ := Plan.mem_gradedPlan.mp hj
    exact Plan.mem_gradedPlan.mpr ⟨C₂.isPlan.domain_mem, hj0, by
      change j ≤ (Finset.univ : Finset (Fin 3)).card
      rw [Finset.card_univ, Fintype.card_fin]; exact hj3⟩
  have h' : GradedLe (C.image fold, i) (Finset.univ, j) := ⟨Finset.subset_univ _, h.2⟩
  have hag' : ∀ d' : C₂.below (C.image fold, i),
      min (q (CellScheme.below.mono h' d')) γ = min ((p ∘ e.symm) d') γ := by
    intro d'
    have := hagree (e.symm d')
    have e1 : (⟨ret₂ (e.symm d').1, ret₂_le_univ hC h (e.symm d')⟩ : C₂.below (Finset.univ, j)) =
        CellScheme.below.mono h' d' := by
      apply Subtype.ext
      change ret₂ (e.symm d').1 = d'.1
      exact congrArg Subtype.val (e.apply_symm_apply d')
    rw [e1] at this
    exact this
  by_cases hne : (C.image fold, i) = (Finset.univ, j)
  · refine ⟨fun d => (p ∘ e.symm) ⟨d.1, by rw [hne]; exact d.2⟩,
      RespectsSemanticsBelow.cast hne hp', ?_, ?_⟩
    · intro d
      exact (hag' ⟨d.1, by rw [hne]; exact d.2⟩).symm
    · intro d
      change p (e.symm ⟨ret₂ d.1, _⟩) = p d
      rw [show (⟨ret₂ d.1, _⟩ : C₂.below (C.image fold, i)) = e d from Subtype.ext rfl,
        e.symm_apply_apply]
  · obtain ⟨q', hq', hq'γ, hq'p⟩ :=
      semScheme₂.bountiful _ _ hfoldC hunivj h' hne (p ∘ e.symm) q γ hp' hq hγ hag'
    refine ⟨q', hq', hq'γ, fun d => ?_⟩
    have h2 := hq'p (e d)
    change q' (CellScheme.below.mono h' (e d)) = p (e.symm (e d)) at h2
    rw [e.symm_apply_apply] at h2
    have e3 : (⟨ret₂ d.1, ret₂_le_univ hC h d⟩ : C₂.below (Finset.univ, j)) =
        CellScheme.below.mono h' (e d) := Subtype.ext rfl
    rw [e3]; exact h2

theorem face_of_fold_univ : ∀ C ∈ plan₄, C ≠ Finset.univ → C.image fold = Finset.univ →
    C = {0, 1, 2} ∨ C = {1, 2, 3} := by decide

/-- **The two grade-three face obligations** — the genuine two-context content: a respecting
labelling of a face's top lower set (input A's, resp. input B's), together with a respecting
labelling of the three-cell family agreeing with it below `γ`, extends to a respecting labelling
of the three-cell family agreeing with the given one below `γ`. -/
def FaceExtA : Prop := Ext {0, 1, 2} 3 3 (by decide) ⟨Finset.subset_univ _, le_rfl⟩
def FaceExtB : Prop := Ext {1, 2, 3} 3 3 (by decide) ⟨Finset.subset_univ _, le_rfl⟩

def ProperToFull₂ : Prop :=
  ∀ (CI : Finset (Fin 4) × ℕ) (j : ℕ), CI ∈ Plan.gradedPlan plan₄ → CI.1 ≠ Finset.univ →
    (Finset.univ, j) ∈ Plan.gradedPlan plan₄ → (h : GradedLe CI (Finset.univ, j)) →
    ∀ (p : D₂.below CI → ExtOrd) (q : D₂.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd),
      RespectsSemanticsBelow rows₂ CI p → RespectsSemanticsBelow rows₂ (Finset.univ, j) q →
      extVisibilityReplace γ j j = γ →
      (∀ d : D₂.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
      ∃ q' : D₂.below (Finset.univ, j) → ExtOrd, RespectsSemanticsBelow rows₂ (Finset.univ, j) q' ∧
        (∀ d, min (q' d) γ = min (q d) γ) ∧
        (∀ d : D₂.below CI, q' (CellScheme.below.mono h d) = p d)

/-- The scope-changing cases of grade at most three: `family₂`'s bountifulness off the grade-three
faces, the two face obligations at them. -/
theorem properToFull₂_low (HA : FaceExtA) (HB : FaceExtB) (CI : Finset (Fin 4) × ℕ) (j : ℕ)
    (hj3 : j ≤ 3) (hCI : CI ∈ Plan.gradedPlan plan₄) (hC : CI.1 ≠ Finset.univ)
    (hj : (Finset.univ, j) ∈ Plan.gradedPlan plan₄) (h : GradedLe CI (Finset.univ, j))
    (p : D₂.below CI → ExtOrd) (q : D₂.below (Finset.univ, j) → ExtOrd) (γ : ExtOrd)
    (hp : RespectsSemanticsBelow rows₂ CI p) (hq : RespectsSemanticsBelow rows₂ (Finset.univ, j) q)
    (hγ : extVisibilityReplace γ j j = γ)
    (hagree : ∀ d : D₂.below CI, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    ∃ q' : D₂.below (Finset.univ, j) → ExtOrd, RespectsSemanticsBelow rows₂ (Finset.univ, j) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧
      (∀ d : D₂.below CI, q' (CellScheme.below.mono h d) = p d) := by
  obtain ⟨C, i⟩ := CI
  dsimp only at hC
  have hCp : C ∈ plan₄ := (Plan.mem_gradedPlan.mp hCI).1
  by_cases hk : i ≤ 2 ∨ C.image fold ≠ Finset.univ
  · exact scopeChange_of_ext hj3 hC h (ext_of_bij hCp hC hCI hj hj3 h hk) p q γ hp hq hγ hagree
  · rw [not_or, not_le, not_ne_iff] at hk
    obtain ⟨hi2, hfu⟩ := hk
    have hi3 : i = 3 := by
      obtain ⟨-, -, hiC⟩ := Plan.mem_gradedPlan.mp hCI
      have h1 : (C.image fold).card = 3 := by
        rw [hfu, Finset.card_univ, Fintype.card_fin]
      have h2 := card_fold_proper C hCp hC
      change i ≤ C.card at hiC
      omega
    have hj3' : j = 3 := by
      have := h.2
      change i ≤ j at this
      omega
    subst hi3
    subst hj3'
    rcases face_of_fold_univ C hCp hC hfu with rfl | rfl
    · exact scopeChange_of_ext le_rfl hC h HA p q γ hp hq hγ hagree
    · exact scopeChange_of_ext le_rfl hC h HB p q γ hp hq hγ hagree

/-- **The scope-changing cases**: grade four by the general full-scope extension. -/
theorem properToFull₂ (HA : FaceExtA) (HB : FaceExtB) : ProperToFull₂ := by
  intro CI j hCI hC hj h p q γ hp hq hγ hagree
  by_cases hj3 : j ≤ 3
  · exact properToFull₂_low HA HB CI j hj3 hCI hC hj h p q γ hp hq hγ hagree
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
    obtain ⟨q₃, hq₃, hq₃γ, hq₃ext⟩ := properToFull₂_low HA HB CI 3 le_rfl hCI hC hu3 hC3
      p (fun d => q (CellScheme.below.mono h₃ d)) γ hp (hq.mono h₃)
      ((show SelfVis 4 γ from hγ).mono (by omega)) (fun d => hagree d)
    obtain ⟨q', hq', hq'γ, hq'ext⟩ := bountiful_full_scope rows₂ h₃ q₃ q γ hq₃ hq hγ
      (fun d => (hq₃γ d).symm)
    refine ⟨q', hq', hq'γ, fun d => ?_⟩
    have e : CellScheme.below.mono h d =
        CellScheme.below.mono h₃ (CellScheme.below.mono hC3 d) := rfl
    rw [e, hq'ext, hq₃ext]

/-- **Bountifulness of the glued scheme**, conditional on the two face obligations. -/
theorem rows₂_isBountiful_of (HA : FaceExtA) (HB : FaceExtB) : rows₂.IsBountiful := by
  intro CI BJ hCI hBJ h _ p q γ hp hq hγ hagree
  by_cases hB : BJ.1 = Finset.univ
  · by_cases hC : CI.1 = Finset.univ
    · obtain ⟨B, j⟩ := BJ
      obtain ⟨C, i⟩ := CI
      dsimp only at hB hC
      subst hB hC
      exact bountiful_full_scope rows₂ h p q γ hp hq hγ hagree
    · obtain ⟨B, j⟩ := BJ
      dsimp only at hB
      subst hB
      exact properToFull₂ HA HB CI j hCI hC hBJ h p q γ hp hq hγ hagree
  · have hBp : BJ.1 ∈ plan₄ := (Plan.mem_gradedPlan.mp hBJ).1
    rcases proper_side BJ.1 hBp hB with h3 | h0
    · exact bountiful₂_A CI BJ hCI hBJ h h3 p q γ hp hq hγ hagree
    · exact bountiful₂_B CI BJ hCI hBJ h h0 p q γ hp hq hγ hagree

/-- **The glued four-point domain with its associated semantics**, conditional on the two
grade-three face obligations. -/
noncomputable abbrev semSchemeGlue (HA : FaceExtA) (HB : FaceExtB) : SemScheme 4 where
  scheme := D₂
  rows := rows₂
  rows_coded := rows₂_isCoded
  consistent := rows₂_isConsistent
  bountiful := rows₂_isBountiful_of HA HB
  complete := D₂_complete

end Assembly

/-! ## Part B8: literal preservation of input A, freshness, and the face obligations in
three-point terms -/

section Endpoint

theorem vis₂ : Finset.univ.image Fin.castSuccEmb ∈ D₂.plan := CellScheme.extendOneWith_visible

/-- **Input A is preserved literally**: the initial face of the glued scheme is `family₀`'s
scheme. -/
theorem hE₂ : D₂.restrictFace Fin.castSuccEmb vis₂ = C₀ :=
  CellScheme.restrictFace_extendOneWith newCell₂_last

theorem hcard₂ : (D₂.restrictFace Fin.castSuccEmb vis₂).card = C₀.card :=
  congrArg CellScheme.card hE₂

theorem toCell_cast₂ (i : Cell C₀) :
    toCell D₂ Fin.castSuccEmb vis₂ (Fin.cast hcard₂.symm i) = Fin.castAdd (Fintype.card New₂) i :=
  CellScheme.restrictFace.toCell_cast_eq_of_emb D₂ Fin.castSuccEmb vis₂ (e := Fin.castAdd _)
    (Fin.strictMono_castAdd _)
    (fun c => (CellScheme.extendOneWith_scope_subset_iff newCell₂_last _).mpr ⟨c, rfl⟩) hcard₂ i

/-- The restricted rows are input A's rows. -/
theorem rows₂_restrict (Sig : Cell C₀) (d : C₀.below (C₀.cell Sig))
    (pf : GradedLe ((D₂.restrictFace Fin.castSuccEmb vis₂).cell (Fin.cast hcard₂.symm d.1))
      ((D₂.restrictFace Fin.castSuccEmb vis₂).cell (Fin.cast hcard₂.symm Sig))) :
    (rows₂.restrictFace Fin.castSuccEmb vis₂).E (Fin.cast hcard₂.symm Sig)
      ⟨Fin.cast hcard₂.symm d.1, pf⟩ = family₀.rows.E Sig d := by
  change rows₂.E (toCell D₂ Fin.castSuccEmb vis₂ (Fin.cast hcard₂.symm Sig))
    ⟨toCell D₂ Fin.castSuccEmb vis₂ (Fin.cast hcard₂.symm d.1), _⟩ = family₀.rows.E Sig d
  have hc : GradedLe (D₂.cell (Fin.castAdd (Fintype.card New₂) d.1))
      (D₂.cell (Fin.castAdd (Fintype.card New₂) Sig)) := by
    rw [D₂_cell_castAdd, D₂_cell_castAdd]
    exact (CellScheme.restrictFace.gradedLe_pushGraded_iff _).mpr d.2
  rw [rows₂.E_congr (toCell_cast₂ Sig) (toCell_cast₂ d.1) (hd := hc)]
  exact rows₂_E_castAdd Sig ⟨Fin.castAdd _ d.1, hc⟩ d.1 rfl d.2

/-- **Literal old-face preservation of input A** (rows included), for the conditional domain. -/
theorem extendsDomainGlue (HA : FaceExtA) (HB : FaceExtB) :
    ExtendsDomain p₀ (semSchemeGlue HA HB) where
  visible := vis₂
  restrict := by
    refine SemScheme.ext_of_components (congrArg CellScheme.plan hE₂) (congrArg CellScheme.card hE₂)
      (fun i => CellScheme.cell_cast_of_eq hE₂ i) (fun Sig d => ?_)
    exact rows₂_restrict Sig d _

/-! ### Freshness: the fresh face's level-three cell is nobody's copy -/

noncomputable def b₁cell₁ : Cell C₁ :=
  family₁.e (.inr (.inr (.inr ⟨b₁, Finset.mem_singleton_self _⟩)))

theorem scope_b₁cell₁ : C₁.scope b₁cell₁ = Finset.univ := by
  change (C₁.cell (family₁.e _)).1 = _
  rw [Family.cell_e]; rfl

/-- The copy of input B's level-three cell at the fresh face `{1, 2, 3}`. -/
noncomputable def b₁copy : Cell D₂ :=
  Fin.natAdd C₀.card ((Fintype.equivFin New₂)
    (.inl ⟨(⟨{1, 2, 3}, one_two_three_mem_newFacesB⟩, b₁cell₁),
      by rw [scope_b₁cell₁, image_fold_one_two_three]⟩))

theorem cell_b₁copy : D₂.cell b₁copy = ({1, 2, 3}, 3) := by
  unfold b₁copy
  rw [D₂_cell_natAdd, Equiv.symm_apply_apply]
  change (({1, 2, 3} : Finset (Fin 4)), (C₁.cell b₁cell₁).2) = _
  unfold b₁cell₁
  rw [Family.cell_e]; rfl

theorem ret₂_b₁copy : ret₂ b₁copy = emb₁ b₁cell₁ := by
  unfold b₁copy
  rw [ret₂_natAdd, Equiv.symm_apply_apply]; rfl

theorem not_mute₂_b₁copy : ¬ mute₂ b₁copy := by
  intro h
  change D₂.cell b₁copy = _ at h
  rw [cell_b₁copy] at h
  exact absurd (congrArg Prod.snd h) (by decide)

/-- The fresh face's level-three cell reads its own cap `γ₁ = ω·2 + 3`. -/
theorem diag_b₁copy : rows₂.E b₁copy ⟨b₁copy, ⟨Finset.Subset.refl _, le_rfl⟩⟩ = γ₁ := by
  have hab : GradedLe (C₁.cell b₁cell₁) (C₁.cell b₁cell₁) := ⟨Finset.Subset.refl _, le_rfl⟩
  refine (rows₂_E_emb₁ not_mute₂_b₁copy _ b₁cell₁ b₁cell₁ ret₂_b₁copy ret₂_b₁copy hab).trans ?_
  change family₁.rowX (family₁.e.symm (family₁.e _)) (family₁.e.symm (family₁.e _)) = γ₁
  rw [Equiv.symm_apply_apply, Family.rowX_a_a]
  change min (meet₃ st₀ t₁ t₁) (min γ₁ γ₁) = γ₁
  rw [CappedCore3.meet₃_self', min_self]
  exact min_self _

theorem η₁_ne_γ₁ : η₁ ≠ γ₁ := by
  unfold η₁ γ₁
  intro h
  have h' := congrArg blockIdx (ofOrd_inj.mp h)
  rw [blockIdx_mul_add, blockIdx_mul_add] at h'
  exact absurd (Nat.cast_injective h') (by decide)

theorem A_face_mem : ({0, 1, 2} : Finset (Fin 4)) ∈ plan₄ := by decide
theorem three_not_mem_A : (3 : Fin 4) ∉ ({0, 1, 2} : Finset (Fin 4)) := by decide

/-- **Freshness**: no level-three cell of input A's face reads `γ₁` at itself — the fresh point
is not a duplicate of an old point (contrast `fourPointDomain`, whose copies read the old rows). -/
theorem fresh_not_duplicate (x : D₂.below ({0, 1, 2}, 3)) (hx : D₂.grade x.1 = 3) :
    rows₂.E x.1 ⟨x.1, ⟨Finset.Subset.refl _, le_rfl⟩⟩ ≠ γ₁ := by
  obtain ⟨i, hi⟩ := old_of_A (sub_castSucc_of_not_last _ A_face_mem three_not_mem_A) x
  have hgi : C₀.grade i = 3 := by rw [← D₂_grade_castAdd, hi]; exact hx
  have hcell : family₀.cellX (family₀.e.symm i) = (Finset.univ, 3) := by
    rw [← Family.cell_eq]
    refine Prod.ext ?_ hgi
    apply Finset.eq_univ_of_card
    rw [Fintype.card_fin]
    have h3 := C₀.grade_le_card_scope i
    rw [hgi] at h3
    exact le_antisymm ((Finset.card_le_univ _).trans (by simp)) h3
  obtain ⟨a, ha⟩ := old_full_three hcell
  have key : rows₂.E x.1 ⟨x.1, ⟨Finset.Subset.refl _, le_rfl⟩⟩ =
      family₀.rowX (family₀.e.symm i) (family₀.e.symm i) := by
    have hle : GradedLe (C₀.cell i) (C₀.cell i) := ⟨Finset.Subset.refl _, le_rfl⟩
    have e1 := rows₂_E_castAdd i ⟨Fin.castAdd _ i, by rw [D₂_cell_castAdd]; exact
      (CellScheme.restrictFace.gradedLe_pushGraded_iff _).mpr hle⟩ i rfl hle
    exact (rows₂.E_congr' hi.symm hi.symm).trans e1
  rw [key, ha, Family.rowX_a_a]
  have ha2 : a.1 ∈ ({a₁, a₂} : Finset (CappedCore3 Prop3.gradeP T₀)) := a.2
  rcases Finset.mem_insert.mp ha2 with h1 | h1
  · rw [h1]
    change min (meet₃ st₀ t₀ t₀) (min η₁ η₁) ≠ γ₁
    rw [CappedCore3.meet₃_self', min_self]
    change min γ₀ η₁ ≠ γ₁
    rw [min_eq_right η₁_le_γ₀]
    exact η₁_ne_γ₁
  · rw [Finset.mem_singleton.mp h1]
    change min (meet₃ st₀ t₀ t₀) (min γ₀ γ₀) ≠ γ₁
    rw [CappedCore3.meet₃_self', min_self]
    change min γ₀ γ₀ ≠ γ₁
    rw [min_self]
    exact γ₁_ne_γ₀.symm

/-! ### The face obligations in three-point terms -/

/-- The inclusion of input A's top lower set into the three-cell family's. -/
noncomputable def embBelow₀ (d : C₀.below (Finset.univ, 3)) : C₂.below (Finset.univ, 3) :=
  ⟨emb₀ d.1, by rw [cell_emb₀]; exact d.2⟩
noncomputable def embBelow₁ (d : C₁.below (Finset.univ, 3)) : C₂.below (Finset.univ, 3) :=
  ⟨emb₁ d.1, by rw [cell_emb₁]; exact d.2⟩

/-- **The A-face obligation, in three-point terms**: a respecting labelling of `family₀`'s top
lower set and a respecting labelling of `family₂`'s top lower set agreeing with it below `γ` on
`family₀`'s cells have a common respecting extension on `family₂`'s top lower set: equal to the
first on `family₀`'s cells (in particular at `a₁`, `a₂`), agreeing with the second below `γ`
(in particular at `b₁`). -/
def FaceExtA' : Prop :=
  ∀ (p : C₀.below (Finset.univ, 3) → ExtOrd) (q : C₂.below (Finset.univ, 3) → ExtOrd)
    (γ : ExtOrd), RespectsSemanticsBelow family₀.rows (Finset.univ, 3) p →
    RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q → extVisibilityReplace γ 3 3 = γ →
    (∀ d, min (q (embBelow₀ d)) γ = min (p d) γ) →
    ∃ q' : C₂.below (Finset.univ, 3) → ExtOrd,
      RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧ (∀ d, q' (embBelow₀ d) = p d)

/-- **The B-face obligation, in three-point terms** (with `family₁`'s cells; the free cells are
`a₁`, `a₂`). -/
def FaceExtB' : Prop :=
  ∀ (p : C₁.below (Finset.univ, 3) → ExtOrd) (q : C₂.below (Finset.univ, 3) → ExtOrd)
    (γ : ExtOrd), RespectsSemanticsBelow family₁.rows (Finset.univ, 3) p →
    RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q → extVisibilityReplace γ 3 3 = γ →
    (∀ d, min (q (embBelow₁ d)) γ = min (p d) γ) →
    ∃ q' : C₂.below (Finset.univ, 3) → ExtOrd,
      RespectsSemanticsBelow family₂.rows (Finset.univ, 3) q' ∧
      (∀ d, min (q' d) γ = min (q d) γ) ∧ (∀ d, q' (embBelow₁ d) = p d)

theorem image_fold_A : (({0, 1, 2} : Finset (Fin 4)).image fold, 3) =
    ((Finset.univ : Finset (Fin 3)), 3) := by decide
theorem image_fold_B : (({1, 2, 3} : Finset (Fin 4)).image fold, 3) =
    ((Finset.univ : Finset (Fin 3)), 3) := by decide
theorem univ_sub_fold_A :
    (Finset.univ : Finset (Fin 3)) ⊆ ({0, 1, 2} : Finset (Fin 4)).image fold := by
  decide
theorem univ_sub_fold_B :
    (Finset.univ : Finset (Fin 3)) ⊆ ({1, 2, 3} : Finset (Fin 4)).image fold := by
  decide
theorem zero_not_mem_B : (0 : Fin 4) ∉ ({1, 2, 3} : Finset (Fin 4)) := by decide
theorem B_face_mem : ({1, 2, 3} : Finset (Fin 4)) ∈ plan₄ := by decide

/-- The A-face obligation reduces to its three-point form. -/
theorem faceExtA_of (H : FaceExtA') : FaceExtA := by
  intro p q γ hp hq hγ hagree
  let e := eA A_face_mem three_not_mem_A 3
  have hp' := (respects_iff_A A_face_mem three_not_mem_A 3 p).mp hp
  let cast : C₀.below (Finset.univ, 3) → C₀.below (({0, 1, 2} : Finset (Fin 4)).image fold, 3) :=
    fun d => ⟨d.1, ⟨d.2.1.trans univ_sub_fold_A, d.2.2⟩⟩
  have hp'' : RespectsSemanticsBelow family₀.rows (Finset.univ, 3) ((p ∘ e.symm) ∘ cast) :=
    RespectsSemanticsBelow.cast image_fold_A hp'
  have hret : ∀ d : D₂.below ({0, 1, 2}, 3), ret₂ d.1 = emb₀ (e d).1 := by
    intro d
    obtain ⟨i, hi⟩ := old_of_A (sub_castSucc_of_not_last _ A_face_mem three_not_mem_A) d
    rw [← hi, ret₂_castAdd, eA_val, ← hi, retA_castAdd]
  have hC : ({0, 1, 2} : Finset (Fin 4)) ≠ Finset.univ := by decide
  have h : GradedLe (({0, 1, 2} : Finset (Fin 4)), 3) (Finset.univ, 3) :=
    ⟨Finset.subset_univ _, le_rfl⟩
  have key : ∀ d : C₀.below (Finset.univ, 3),
      (⟨ret₂ (e.symm (cast d)).1, ret₂_le_univ hC h (e.symm (cast d))⟩ :
        C₂.below (Finset.univ, 3)) = embBelow₀ d := by
    intro d
    apply Subtype.ext
    change ret₂ (e.symm (cast d)).1 = emb₀ d.1
    rw [hret, e.apply_symm_apply]
  obtain ⟨q', hq', hq'γ, hq'p⟩ := H ((p ∘ e.symm) ∘ cast) q γ hp'' hq hγ (by
    intro d
    exact (congrArg (fun z => min (q z) γ) (key d).symm).trans (hagree (e.symm (cast d))))
  refine ⟨q', hq', hq'γ, fun d => ?_⟩
  have h2 := hq'p ⟨(e d).1, ⟨(e d).2.1.trans (Finset.subset_univ _), (e d).2.2⟩⟩
  change q' (embBelow₀ _) = p (e.symm (cast ⟨(e d).1, _⟩)) at h2
  rw [show cast ⟨(e d).1, ⟨(e d).2.1.trans (Finset.subset_univ _), (e d).2.2⟩⟩ = e d from
    Subtype.ext rfl, e.symm_apply_apply] at h2
  have e4 : (⟨ret₂ d.1, ret₂_le_univ hC h d⟩ : C₂.below (Finset.univ, 3)) =
      embBelow₀ ⟨(e d).1, ⟨(e d).2.1.trans (Finset.subset_univ _), (e d).2.2⟩⟩ :=
    Subtype.ext (hret d)
  exact (congrArg q' e4).trans h2

/-- The B-face obligation reduces to its three-point form. -/
theorem faceExtB_of (H : FaceExtB') : FaceExtB := by
  intro p q γ hp hq hγ hagree
  let e := eB B_face_mem zero_not_mem_B 3
  have hp' := (respects_iff_B B_face_mem zero_not_mem_B 3 p).mp hp
  let cast : C₁.below (Finset.univ, 3) → C₁.below (({1, 2, 3} : Finset (Fin 4)).image fold, 3) :=
    fun d => ⟨d.1, ⟨d.2.1.trans univ_sub_fold_B, d.2.2⟩⟩
  have hp'' : RespectsSemanticsBelow family₁.rows (Finset.univ, 3) ((p ∘ e.symm) ∘ cast) :=
    RespectsSemanticsBelow.cast image_fold_B hp'
  have hret : ∀ d : D₂.below ({1, 2, 3}, 3), ret₂ d.1 = emb₁ (e d).1 :=
    fun d => ret₂_eq_emb₁_retB zero_not_mem_B d
  have hC : ({1, 2, 3} : Finset (Fin 4)) ≠ Finset.univ := by decide
  have h : GradedLe (({1, 2, 3} : Finset (Fin 4)), 3) (Finset.univ, 3) :=
    ⟨Finset.subset_univ _, le_rfl⟩
  have key : ∀ d : C₁.below (Finset.univ, 3),
      (⟨ret₂ (e.symm (cast d)).1, ret₂_le_univ hC h (e.symm (cast d))⟩ :
        C₂.below (Finset.univ, 3)) = embBelow₁ d := by
    intro d
    apply Subtype.ext
    change ret₂ (e.symm (cast d)).1 = emb₁ d.1
    rw [hret, e.apply_symm_apply]
  obtain ⟨q', hq', hq'γ, hq'p⟩ := H ((p ∘ e.symm) ∘ cast) q γ hp'' hq hγ (by
    intro d
    exact (congrArg (fun z => min (q z) γ) (key d).symm).trans (hagree (e.symm (cast d))))
  refine ⟨q', hq', hq'γ, fun d => ?_⟩
  have h2 := hq'p ⟨(e d).1, ⟨(e d).2.1.trans (Finset.subset_univ _), (e d).2.2⟩⟩
  change q' (embBelow₁ _) = p (e.symm (cast ⟨(e d).1, _⟩)) at h2
  rw [show cast ⟨(e d).1, ⟨(e d).2.1.trans (Finset.subset_univ _), (e d).2.2⟩⟩ = e d from
    Subtype.ext rfl, e.symm_apply_apply] at h2
  have e4 : (⟨ret₂ d.1, ret₂_le_univ hC h d⟩ : C₂.below (Finset.univ, 3)) =
      embBelow₁ ⟨(e d).1, ⟨(e d).2.1.trans (Finset.subset_univ _), (e d).2.2⟩⟩ :=
    Subtype.ext (hret d)
  exact (congrArg q' e4).trans h2

/-- **The glued domain from the three-point obligations.** -/
noncomputable def semSchemeGlue' (HA : FaceExtA') (HB : FaceExtB') : SemScheme 4 :=
  semSchemeGlue (faceExtA_of HA) (faceExtB_of HB)

end Endpoint

/-- **Claim 1 — matching shared faces**: the two inputs' top rows agree at every proper cell
(both read the common proper row, under caps above it), in particular on the shared pair. -/
theorem shared_face_agree (c : Prop3) :
    family₀.rowX (.inr (.inr (.inr ⟨a₂, Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩)))
        (.inl c) =
      family₁.rowX (.inr (.inr (.inr ⟨b₁, Finset.mem_singleton_self _⟩))) (.inl c) := by
  rw [Family.rowX_a_inl, Family.rowX_a_inl]
  change min (t₀.F c) γ₀ = min (t₁.F c) γ₁
  rw [min_eq_left (show t₀.F c ≤ γ₀ from t₀.F_le c), min_eq_left (show t₁.F c ≤ γ₁ from t₁.F_le c)]
  rfl

end VaughtConjecture.Knight

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.VisibleOrderInterpolation
section _Consolidated_002

/-! # Interpolating a finite table of self-visible values

When all sources and targets are self-visible at K, source order and the bottom
read suffice to construct a bounded-commuting monotone map. Take the finite upper
envelope: at a nonbottom x, the least target whose source is at least x, or top
if there is none. Source cuts are invariant under every bounded replacement.

This map need not itself be a faithful witness at thresholds above K. For
positive-cap lifting, the existing source-block repair theorem supplies exactly
that missing step. This eliminates infinite shifter variables from the
grade-one lifting criterion, retaining finite occurrence-indexed label variables.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

section Interpolation

variable {X : Type*} [Fintype X]

open Classical in
/-- Finite upper envelope, with the actual bottom input treated separately. -/
noncomputable def orderInterpolate (E r : X → ExtOrd) (x : ExtOrd) : ExtOrd :=
  if x = ⊥ then ⊥ else Finset.univ.inf (fun i => if x ≤ E i then r i else ⊤)

theorem orderInterpolate_bot (E r : X → ExtOrd) : orderInterpolate E r ⊥ = ⊥ := by
  simp [orderInterpolate]

theorem orderInterpolate_mono (E r : X → ExtOrd) : Monotone (orderInterpolate E r) := by
  classical
  intro x y hxy
  by_cases hx : x = ⊥
  · rw [hx, orderInterpolate_bot]
    exact bot_le
  have hy : y ≠ ⊥ := fun hy => hx (le_bot_iff.mp (hy ▸ hxy))
  simp only [orderInterpolate, ite_eq_right hx, ite_eq_right hy]
  apply Finset.le_inf
  intro i _
  by_cases hi : y ≤ E i
  · rw [ite_eq_left hi]
    have hb := Finset.inf_le (f := fun j => if x ≤ E j then r j else ⊤)
      (Finset.mem_univ i)
    rwa [ite_eq_left (hxy.trans hi)] at hb
  · rw [ite_eq_right hi]
    exact le_top

theorem orderInterpolate_visible {E r : X → ExtOrd} {K : ℕ}
    (hr : ∀ i, SelfVis K (r i)) (x : ExtOrd) : SelfVis K (orderInterpolate E r x) := by
  classical
  unfold orderInterpolate
  split_ifs
  · exact extVisibilityReplace_bot _ _
  · apply Finset.inf_induction (p := SelfVis K) (extVisibilityReplace_top _ _)
      (fun _ ha _ hb => selfVis_min ha hb)
    intro i _
    split_ifs
    · exact hr i
    · exact extVisibilityReplace_top _ _

/-- The interpolation commutes with all replacements at thresholds at most K. -/
theorem orderInterpolate_bounded {E r : X → ExtOrd} {K : ℕ}
    (hE : ∀ i, SelfVis K (E i)) (hr : ∀ i, SelfVis K (r i)) :
    BoundedMap K (orderInterpolate E r) where
  bot := orderInterpolate_bot E r
  mono := orderInterpolate_mono E r
  comm x k i hk hi := by
    classical
    rw [evr_eq_self_of_selfVis ((orderInterpolate_visible hr x).mono hk) i]
    by_cases hx : x = ⊥
    · rw [hx, extVisibilityReplace_bot]
    · have he : extVisibilityReplace x k i ≠ ⊥ := extVisibilityReplace_ne_bot hx k i
      simp only [orderInterpolate, ite_eq_right hx, ite_eq_right he]
      apply Finset.inf_congr rfl
      intro j _
      simp only [replace_le_visible_cut_iff (hE j) hk hi]

/-- Equal source occurrences must have equal targets, as a consequence of the
two source-order implications. No quotient of the occurrences is taken. -/
theorem orderInterpolate_read {E r : X → ExtOrd}
    (hord : ∀ i j, E i ≤ E j → r i ≤ r j)
    (hbot : ∀ i, E i = ⊥ → r i = ⊥) (i : X) : orderInterpolate E r (E i) = r i := by
  classical
  by_cases hi : E i = ⊥
  · rw [hi, orderInterpolate_bot, hbot i hi]
  simp only [orderInterpolate, ite_eq_right hi]
  apply le_antisymm
  · have hh := Finset.inf_le (f := fun j => if E i ≤ E j then r j else ⊤)
      (Finset.mem_univ i)
    simpa only [ite_eq_left le_rfl] using hh
  · apply Finset.le_inf
    intro j _
    split_ifs with hij
    · exact hord i j hij
    · exact le_top

end Interpolation

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- Finite occurrence constraints only: visibility, source order, source-bottom
readback, protected labels, and ambient caps. There is no scalar-map variable. -/
def OrderQuery {X : Type*} (embed : X → D.below BJ) (p : X → ExtOrd)
    (q : D.below BJ → ExtOrd) (γ : ExtOrd) : Prop :=
  ∃ c : Controller D BJ, ∃ r : D.below BJ → ExtOrd,
    (∀ d, SelfVis BJ.2 (r d)) ∧
    (∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e) ∧
    (∀ d, c.row sem d = ⊥ → r d = ⊥) ∧ Boundary embed p q γ r

theorem orderQuery_of_lift (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (h : HasLift (sem := sem) embed p q γ) : OrderQuery (sem := sem) embed p q γ := by
  obtain ⟨r, hr, hb⟩ := h
  obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
  refine ⟨c, r, ?_, ?_, ?_, hb⟩
  · intro d
    have hv : SelfVis (D.grade d.1) (r d) := (hr.orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hv
  · intro d e hde
    rw [← he d, ← he e]
    exact hτ.mono hde
  · intro d hd
    rw [← he d, hd, hτ.bot]

/-- The finite order query suffices at positive cap: first interpolate the
visible table, then repair every nested locality using the ambient bottom pattern. -/
theorem lift_of_orderQuery (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    {X : Type*} {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : γ ≠ ⊥)
    (h : OrderQuery (sem := sem) embed p q γ) : HasLift (sem := sem) embed p q γ := by
  classical
  let := Fintype.ofFinite (D.below BJ)
  obtain ⟨c, r, hv, hord, hbot, hb⟩ := h
  have hE : ∀ d, SelfVis BJ.2 (c.row sem d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (c.row sem d) := ((c.row_respects hc).orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hh
  have he := funext (orderInterpolate_read hord hbot)
  have hcap : ∀ d, min (orderInterpolate (c.row sem) r (c.row sem d)) γ = min (q d) γ :=
    fun d => by rw [orderInterpolate_read hord hbot]; exact hb.1 d
  have hr := map_respects_of_positive_cap_agreement (c.row_respects hc) hq
    (fun d => d.2.2) (orderInterpolate_bounded hE hv) hγ hcap
  exact ⟨r, he ▸ hr, hb⟩

/-- Exact finite-variable criterion. The finite carrier is not being confused
with a bounded alphabet: the remaining label variables are still ExtOrd values. -/
theorem lift_iff_orderQuery (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : γ ≠ ⊥) :
    HasLift (sem := sem) embed p q γ ↔ OrderQuery (sem := sem) embed p q γ :=
  ⟨orderQuery_of_lift hgrade c₀, lift_of_orderQuery hc hgrade hq hγ⟩

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.GradeOneLeastLift
section _Consolidated_003

/-! # A finite least-lift test at grade one

For a fixed full controller, propagate the prescribed values and the ambient's
capped values upward along source order. The maximum of these lower bounds is
the least order-compatible candidate. Check only its pinned inactive values,
protected values, and bottom-source reads. At a nonbottom visible cap, consistency
and the interpolation theorem make a passing candidate a genuine lawful lift.

Taking the finite disjunction over full controllers is exact. The result is not
a proof that every input passes. No mixed-grade claim or general transitivity
of faithful transformations is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace Propagation

section Order

variable {Y X S L : Type*} [Fintype Y] [Fintype X]
  [LinearOrder S] [LinearOrder L] [OrderBot L]

/-- Least source-monotone candidate above the two sets of required lower bounds.
It is computed by finite maxima, not an iteration to an unspecified fixed point. -/
def close (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L) (γ : L) (d : Y) : L :=
  max (Finset.univ.sup (fun e => if E e ≤ E d then min (q e) γ else ⊥))
    (Finset.univ.sup (fun x => if E (embed x) ≤ E d then p x else ⊥))

theorem cap_le_close (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L)
    (γ : L) (d : Y) : min (q d) γ ≤ close E embed p q γ d := by
  apply le_trans _ (le_max_left _ _)
  apply Finset.le_sup_of_le (Finset.mem_univ d)
  rw [ite_eq_left (le_refl (E d))]

theorem prescribed_le_close (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L)
    (γ : L) (x : X) : p x ≤ close E embed p q γ (embed x) := by
  apply le_trans _ (le_max_right _ _)
  apply Finset.le_sup_of_le (Finset.mem_univ x)
  rw [ite_eq_left (le_refl (E (embed x)))]

theorem close_order (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L)
    (γ : L) {d e : Y} (hde : E d ≤ E e) : close E embed p q γ d ≤ close E embed p q γ e := by
  apply max_le_max
  · apply Finset.sup_le
    intro a _
    split_ifs with ha
    · apply Finset.le_sup_of_le (Finset.mem_univ a)
      rw [ite_eq_left (ha.trans hde)]
    · exact bot_le
  · apply Finset.sup_le
    intro x _
    split_ifs with hx
    · apply Finset.le_sup_of_le (Finset.mem_univ x)
      rw [ite_eq_left (hx.trans hde)]
    · exact bot_le

/-- Least among ALL source-order-compatible assignments meeting the required
lower bounds, not just among assignments made by this formula. -/
theorem close_le {E : Y → S} {embed : X → Y} {p : X → L} {q : Y → L} {γ : L}
    {r : Y → L} (hord : ∀ d e, E d ≤ E e → r d ≤ r e)
    (hcap : ∀ d, min (q d) γ ≤ r d) (hface : ∀ x, p x ≤ r (embed x)) (d : Y) :
    close E embed p q γ d ≤ r d := by
  apply max_le
  · apply Finset.sup_le
    intro e _
    split_ifs with he
    · exact (hcap e).trans (hord e d he)
    · exact bot_le
  · apply Finset.sup_le
    intro x _
    split_ifs with hx
    · exact (hface x).trans (hord _ d hx)
    · exact bot_le

/-- The output uses only bottom, an ambient capped value, or a prescribed value.
In particular, no new ordinal value or palette generator is introduced. -/
theorem close_value (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L)
    (γ : L) (d : Y) :
    close E embed p q γ d = ⊥ ∨
      (∃ e, close E embed p q γ d = min (q e) γ) ∨
      ∃ x, close E embed p q γ d = p x := by
  let P : L → Prop := fun v => v = ⊥ ∨ (∃ e, v = min (q e) γ) ∨ ∃ x, v = p x
  have hb : P ⊥ := Or.inl rfl
  have hm : ∀ a, P a → ∀ b, P b → P (max a b) := by
    intro a ha b hb
    rcases le_total a b with h | h
    · simpa only [max_eq_right h] using hb
    · simpa only [max_eq_left h] using ha
  apply hm
  · apply Finset.sup_induction (p := P) hb hm
    intro e _
    split_ifs
    · exact Or.inr (Or.inl ⟨e, rfl⟩)
    · exact hb
  · apply Finset.sup_induction (p := P) hb hm
    intro x _
    split_ifs
    · exact Or.inr (Or.inr ⟨x, rfl⟩)
    · exact hb

variable [OrderBot S]

/-- The remaining upper bounds after lower-bound propagation. -/
def Check (E : Y → S) (embed : X → Y) (p : X → L) (q : Y → L) (γ : L) : Prop :=
  (∀ d, q d < γ → close E embed p q γ d ≤ q d) ∧
  (∀ x, close E embed p q γ (embed x) ≤ p x) ∧
  (∀ d, E d = ⊥ → close E embed p q γ d = ⊥)

/-- An exact finite order test. The conclusion of the reverse direction uses
the displayed closure itself, so no search over output labels is needed. -/
theorem check_iff {E : Y → S} {embed : X → Y} {p : X → L} {q : Y → L} {γ : L} :
    Check E embed p q γ ↔
      ∃ r : Y → L, (∀ d e, E d ≤ E e → r d ≤ r e) ∧
        (∀ d, E d = ⊥ → r d = ⊥) ∧
        (∀ d, min (r d) γ = min (q d) γ) ∧ (∀ x, r (embed x) = p x) := by
  constructor
  · rintro ⟨hinactive, hprotected, hbot⟩
    refine ⟨close E embed p q γ, fun _ _ => close_order E embed p q γ, hbot, ?_, ?_⟩
    · intro d
      apply (cap_eq_iff_profile _ _ _).mpr
      constructor
      · intro hd
        apply le_antisymm (hinactive d hd)
        have h := cap_le_close E embed p q γ d
        rwa [min_eq_left hd.le] at h
      · intro hd
        have h := cap_le_close E embed p q γ d
        rwa [min_eq_right hd] at h
    · intro x
      exact le_antisymm (hprotected x) (prescribed_le_close E embed p q γ x)
  · rintro ⟨r, hord, hbot, hcap, hface⟩
    have hleast := close_le hord
      (fun d => (hcap d) ▸ min_le_left (r d) γ) (fun x => (hface x).ge)
    refine ⟨?_, fun x => (hleast (embed x)).trans_eq (hface x), ?_⟩
    · intro d hd
      exact (hleast d).trans_eq (((cap_eq_iff_profile _ _ _).mp (hcap d)).1 hd)
    · intro d hd
      exact le_bot_iff.mp ((hleast d).trans_eq (hbot d hd))

end Order

section Visibility

variable {Y X S : Type*} [Fintype Y] [Fintype X] [LinearOrder S]

private theorem visible_max {a b : ExtOrd} {K : ℕ}
    (ha : SelfVis K a) (hb : SelfVis K b) : SelfVis K (max a b) := by
  rcases le_total a b with h | h
  · simpa only [max_eq_right h] using hb
  · simpa only [max_eq_left h] using ha

/-- No visibility repairs or extra palette generators are required: finite
maxima of the input's visible lower bounds are visible at the same grade. -/
theorem close_visible (E : Y → S) (embed : X → Y)
    {p : X → ExtOrd} {q : Y → ExtOrd} {γ : ExtOrd} {K : ℕ}
    (hp : ∀ x, SelfVis K (p x)) (hq : ∀ d, SelfVis K (q d)) (hγ : SelfVis K γ) (d : Y) :
    SelfVis K (close E embed p q γ d) := by
  apply visible_max
  · apply Finset.sup_induction (p := SelfVis K) (extVisibilityReplace_bot _ _)
      (fun _ ha _ hb => visible_max ha hb)
    intro e _
    split_ifs
    · exact selfVis_min (hq e) hγ
    · exact extVisibilityReplace_bot _ _
  · apply Finset.sup_induction (p := SelfVis K) (extVisibilityReplace_bot _ _)
      (fun _ ha _ hb => visible_max ha hb)
    intro x _
    split_ifs
    · exact hp x
    · exact extVisibilityReplace_bot _ _

end Visibility

end Propagation

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

noncomputable local instance : Fintype (D.below BJ) := Fintype.ofFinite _

/-- A passing controller test constructs its least source-order-compatible
lawful lift. No other section, completion, or faithful witness is assumed. -/
theorem least_lift_of_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    {X : Type*} [Fintype X] {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hp : ∀ x, SelfVis BJ.2 (p x))
    (hγvis : SelfVis BJ.2 γ) (hγ : γ ≠ ⊥) (c : Controller D BJ)
    (hcheck : Propagation.Check (c.row sem) embed p q γ) :
    RespectsSemanticsBelow sem BJ (Propagation.close (c.row sem) embed p q γ) ∧
      Boundary embed p q γ (Propagation.close (c.row sem) embed p q γ) := by
  have hvq : ∀ d, SelfVis BJ.2 (q d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (q d) := (hq.orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hh
  have hboundary : Boundary embed p q γ (Propagation.close (c.row sem) embed p q γ) := by
    constructor
    · intro d
      apply (cap_eq_iff_profile _ _ _).mpr
      constructor
      · intro hd
        apply le_antisymm (hcheck.1 d hd)
        have hh := Propagation.cap_le_close (c.row sem) embed p q γ d
        rwa [min_eq_left hd.le] at hh
      · intro hd
        have hh := Propagation.cap_le_close (c.row sem) embed p q γ d
        rwa [min_eq_right hd] at hh
    · intro x
      exact le_antisymm (hcheck.2.1 x)
        (Propagation.prescribed_le_close (c.row sem) embed p q γ x)
  have hE : ∀ d, SelfVis BJ.2 (c.row sem d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (c.row sem d) := ((c.row_respects hc).orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hh
  let r := Propagation.close (c.row sem) embed p q γ
  have hord : ∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e :=
    fun _ _ => Propagation.close_order _ _ _ _ _
  have hbot : ∀ d, c.row sem d = ⊥ → r d = ⊥ := hcheck.2.2
  have hread := funext (orderInterpolate_read hord hbot)
  have hmap := orderInterpolate_bounded hE
    (Propagation.close_visible (c.row sem) embed hp hvq hγvis)
  have hr := map_respects_of_positive_cap_agreement (c.row_respects hc) hq
    (fun d => d.2.2) hmap hγ
    (fun d => by rw [orderInterpolate_read hord hbot]; exact hboundary.1 d)
  have hfinal : RespectsSemanticsBelow sem BJ r := hread ▸ hr
  exact ⟨hfinal, hboundary⟩

/-- Exact grade-one lift test at a permitted positive cap: enumerate the full
controllers and check each finite closure. No output-label or shifter search
remains. A failed particular controller is not failure of the disjunction. -/
theorem lift_iff_exists_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hp : ∀ x, SelfVis BJ.2 (p x))
    (hγvis : SelfVis BJ.2 γ) (hγ : γ ≠ ⊥) :
    HasLift (sem := sem) embed p q γ ↔
      ∃ c : Controller D BJ, Propagation.Check (c.row sem) embed p q γ := by
  constructor
  · intro h
    obtain ⟨c, r, _, hord, hbot, hcap, hface⟩ := orderQuery_of_lift hgrade c₀ h
    exact ⟨c, Propagation.check_iff.mpr ⟨r, hord, hbot, hcap, hface⟩⟩
  · rintro ⟨c, hcheck⟩
    exact ⟨_, least_lift_of_check hc hgrade hq hp hγvis hγ c hcheck⟩

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.GradeOneBottomLift
section _Consolidated_004

/-! # Bottom-cap grade-one sections by finite bottom-pattern branching

At bottom cap the ambient imposes no equations. Enumerate the bottom flags of
the target occurrences instead. A flag assignment must satisfy the source-block
bottom implications at every actual nested controller. Seed each nonbottom
occurrence with the least nonbottom grade-one-visible value, ordinal one, and
use the existing finite source-order closure for each full controller.

The test is necessary and sufficient, and a passing branch constructs its least
source-order-compatible section. The ordinal one used to encode the flags is
not a replacement external cap: the actual clause remains at bottom. This is
a finite test on supplied inputs, not an enumeration of all ordinal inputs, and
has no mixed-grade conclusion.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace BottomPattern

/-- Ordinal one is the least nonbottom self-visible label at grade one. -/
theorem one_le_of_visible {x : ExtOrd} (hv : SelfVis 1 x) (hx : x ≠ ⊥) :
    ofOrd 1 ≤ x := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨a, rfl⟩
  · exact (hx rfl).elim
  · exact le_top
  · apply ofOrd_le_ofOrd.mpr
    have hf := selfVis_ofOrd_iff.mp hv
    calc
      (1 : Ordinal) ≤ (finitePart a : Ordinal) := by exact_mod_cast hf
      _ ≤ limitPart a + (finitePart a : Ordinal) := le_add_self
      _ = a := decomposition a

theorem one_visible : SelfVis 1 (ofOrd 1) := by
  rw [selfVis_ofOrd_iff]
  simpa only [Nat.cast_one] using (finitePart_natCast 1).ge

/-- True means bottom. A false flag is represented by ordinal one, not zero. -/
def seed {Y : Type*} (z : Y → Bool) (d : Y) : ExtOrd :=
  if z d then ⊥ else ofOrd 1

@[simp] theorem seed_eq_bot {Y : Type*} (z : Y → Bool) (d : Y) :
    seed z d = ⊥ ↔ z d = true := by
  cases hz : z d <;> simp [seed, hz]

theorem seed_visible {Y : Type*} (z : Y → Bool) (d : Y) : SelfVis 1 (seed z d) := by
  unfold seed
  split_ifs
  · exact selfVis_bot 1
  · exact one_visible

/-- Capping a visible labelling at ordinal one records exactly its bottom flags. -/
theorem seed_cap {Y : Type*} {r : Y → ExtOrd} (hr : ∀ d, SelfVis 1 (r d))
    {z : Y → Bool} (hz : ∀ d, z d = true ↔ r d = ⊥) (d : Y) :
    min (r d) (ofOrd 1) = min (seed z d) (ofOrd 1) := by
  by_cases hd : z d = true
  · rw [(hz d).mp hd]
    simp [seed, hd]
  · have hn : r d ≠ ⊥ := fun h => hd ((hz d).mpr h)
    simp only [seed, ite_eq_right hd, min_self,
      min_eq_right (one_le_of_visible (hr d) hn)]

end BottomPattern

namespace Propagation

/-- A passing propagation check certifies the displayed closure's boundary,
without any semantic hypothesis about its seed values. -/
theorem close_boundary {Y X S : Type*} [Fintype Y] [Fintype X]
    [LinearOrder S] [OrderBot S] {E : Y → S} {embed : X → Y}
    {p : X → ExtOrd} {q : Y → ExtOrd} {γ : ExtOrd} (h : Check E embed p q γ) :
    (∀ d, min (close E embed p q γ d) γ = min (q d) γ) ∧
      (∀ x, close E embed p q γ (embed x) = p x) := by
  constructor
  · intro d
    apply (cap_eq_iff_profile _ _ _).mpr
    constructor
    · intro hd
      apply le_antisymm (h.1 d hd)
      have hh := cap_le_close E embed p q γ d
      rwa [min_eq_left hd.le] at hh
    · intro hd
      have hh := cap_le_close E embed p q γ d
      rwa [min_eq_right hd] at hh
  · intro x
    exact le_antisymm (h.2.1 x) (prescribed_le_close E embed p q γ x)

end Propagation

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

noncomputable local instance : Fintype (D.below BJ) := Fintype.ofFinite _

namespace BottomPattern

/-- Boolean source-block implications at every actual controller and occurrence.
No row-locality witness or completion is part of this predicate. -/
def Compatible (sem : Semantics D) (z : D.below BJ → Bool) : Prop :=
  ∀ (c : D.below BJ) (d e : D.below (D.cell c.1)),
    blockFloor (sem.E c.1 d) = blockFloor (sem.E c.1 e) →
    (z (CellScheme.below.incl c d) = true ∨ z c = true) →
    (z (CellScheme.below.incl c e) = true ∨ z c = true)

theorem compatible_iff (z : D.below BJ → Bool) :
    Compatible sem z ↔ RowBlockBottom sem BJ (seed z) := by
  simp only [Compatible, RowBlockBottom, min_eq_bot, seed_eq_bot]

/-- Exact branch check: finite source-order propagation plus Boolean block laws. -/
def Check {X : Type*} [Fintype X] (c : Controller D BJ) (z : D.below BJ → Bool)
    (embed : X → D.below BJ) (p : X → ExtOrd) : Prop :=
  Propagation.Check (c.row sem) embed p (seed z) (ofOrd 1) ∧ Compatible sem z

end BottomPattern

/-- A visible source-monotone table is lawful exactly when the actual source-block
bottom laws hold. Consistency supplies the donor row, not the requested section. -/
theorem respects_of_order_and_blocks (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c : Controller D BJ) {r : D.below BJ → ExtOrd}
    (hv : ∀ d, SelfVis BJ.2 (r d))
    (hord : ∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e)
    (hbot : ∀ d, c.row sem d = ⊥ → r d = ⊥)
    (hblocks : RowBlockBottom sem BJ r) : RespectsSemanticsBelow sem BJ r := by
  have hE : ∀ d, SelfVis BJ.2 (c.row sem d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (c.row sem d) := ((c.row_respects hc).orderly d).symm
    rwa [grade_eq_one hgrade d, ← hgrade] at hh
  have he := funext (orderInterpolate_read hord hbot)
  have hr := (map_respects_iff_rowBlockBottom (c.row_respects hc)
    (fun d => d.2.2) (orderInterpolate_bounded hE hv)).mpr (he.symm ▸ hblocks)
  exact he ▸ hr

/-- The least candidate in a passing bottom-pattern branch is an actual section.
No lawful ambient or ambient completion is needed at bottom cap. -/
theorem least_bottom_lift_of_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    {X : Type*} [Fintype X] {embed : X → D.below BJ} {p : X → ExtOrd}
    (hp : ∀ x, SelfVis BJ.2 (p x)) (c : Controller D BJ) (z : D.below BJ → Bool)
    (hcheck : BottomPattern.Check (sem := sem) c z embed p)
    (q : D.below BJ → ExtOrd) :
    RespectsSemanticsBelow sem BJ
        (Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1)) ∧
      Boundary embed p q ⊥
        (Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1)) := by
  have hb := Propagation.close_boundary hcheck.1
  have hpattern := bottom_pattern_of_cap_agreement (ofOrd_ne_bot 1) hb.1
  have hblocks := rowBlockBottom_of_same_pattern
    ((BottomPattern.compatible_iff z).mp hcheck.2) hpattern
  have hv : ∀ d, SelfVis BJ.2
      (Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d) := by
    intro d
    apply Propagation.close_visible (c.row sem) embed hp
    · intro e
      rw [hgrade]
      exact BottomPattern.seed_visible z e
    · rw [hgrade]
      exact BottomPattern.one_visible
  refine ⟨respects_of_order_and_blocks hc hgrade c hv
    (fun _ _ => Propagation.close_order _ _ _ _ _) hcheck.1.2.2 hblocks, ?_⟩
  exact ⟨fun _ => by simp only [min_bot_right], hb.2⟩

/-- Exact grade-one bottom-cap test. The only search variables are a full
controller and finitely many Boolean bottom flags; the output is propagated. -/
theorem bottom_lift_iff_exists_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} (hp : ∀ x, SelfVis BJ.2 (p x)) :
    HasLift (sem := sem) embed p q ⊥ ↔
      ∃ c : Controller D BJ, ∃ z : D.below BJ → Bool,
        BottomPattern.Check (sem := sem) c z embed p := by
  classical
  constructor
  · rintro ⟨r, hr, hb⟩
    obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
    let z : D.below BJ → Bool := fun d => decide (r d = ⊥)
    have hz : ∀ d, z d = true ↔ r d = ⊥ := fun d => by simp [z]
    have hv : ∀ d, SelfVis 1 (r d) := by
      intro d
      have hh : SelfVis (D.grade d.1) (r d) := (hr.orderly d).symm
      rwa [grade_eq_one hgrade d] at hh
    refine ⟨c, z, Propagation.check_iff.mpr ⟨r, ?_, ?_,
      BottomPattern.seed_cap hv hz, hb.2⟩, ?_⟩
    · intro d e hde
      rw [← he d, ← he e]
      exact hτ.mono hde
    · intro d hd
      rw [← he d, hd, hτ.bot]
    · apply (BottomPattern.compatible_iff z).mpr
      apply rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hr)
      intro d
      exact (BottomPattern.seed_eq_bot z d).trans (hz d)
  · rintro ⟨c, z, hcheck⟩
    exact ⟨_, least_bottom_lift_of_check hc hgrade hp c z hcheck q⟩

/-- Minimality is within a fixed controller and bottom-pattern branch. There
is no assertion that different controller branches share one least section. -/
theorem bottom_close_le {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} (c : Controller D BJ) (z : D.below BJ → Bool)
    {r : D.below BJ → ExtOrd} (hv : ∀ d, SelfVis 1 (r d))
    (hz : ∀ d, z d = true ↔ r d = ⊥)
    (hord : ∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e)
    (hface : ∀ x, r (embed x) = p x) (d : D.below BJ) :
    Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d ≤ r d := by
  apply Propagation.close_le hord _ (fun x => (hface x).ge)
  intro e
  rw [← BottomPattern.seed_cap hv hz]
  exact min_le_left _ _

/-- Finite output alphabet for bottom-cap sections: prescribed values together
with bottom and ordinal one suffice. Literal top, if prescribed, remains top. -/
theorem bottom_close_value {X : Type*} [Fintype X] (embed : X → D.below BJ)
    (p : X → ExtOrd) (c : Controller D BJ) (z : D.below BJ → Bool) (d : D.below BJ) :
    Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d = ⊥ ∨
      Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d = ofOrd 1 ∨
      ∃ x, Propagation.close (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d = p x := by
  rcases Propagation.close_value (c.row sem) embed p (BottomPattern.seed z) (ofOrd 1) d
    with h | ⟨e, he⟩ | h
  · exact Or.inl h
  · cases hz : z e
    · exact Or.inr (Or.inl (by simpa [BottomPattern.seed, hz] using he))
    · exact Or.inl (by simpa [BottomPattern.seed, hz] using he)
  · exact Or.inr (Or.inr h)

/-- One exact grade-one criterion for all permitted caps, bottom and literal top
included. Positive caps retain their original value and need no flag search. -/
theorem lift_iff_all_cap_check (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hp : ∀ x, SelfVis BJ.2 (p x))
    (hγvis : SelfVis BJ.2 γ) :
    HasLift (sem := sem) embed p q γ ↔
      (γ = ⊥ ∧ ∃ c : Controller D BJ, ∃ z : D.below BJ → Bool,
        BottomPattern.Check (sem := sem) c z embed p) ∨
      (γ ≠ ⊥ ∧ ∃ c : Controller D BJ, Propagation.Check (c.row sem) embed p q γ) := by
  by_cases hγ : γ = ⊥
  · subst γ
    simpa only [true_and, ne_eq, not_true_eq_false, false_and, or_false] using
      (bottom_lift_iff_exists_check hc hgrade c₀ hp (q := q))
  · simpa only [hγ, false_and, ne_eq, not_false_eq_true, true_and, false_or] using
      (lift_iff_exists_check hc hgrade c₀ hq hp hγvis hγ)

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.GradeOneInputEncoding
section _Consolidated_005

/-! # Finite ordered encoding of grade-one inputs

A finite inventory of self-visible grade-one values, including arbitrary
ordinals and literal top, can be encoded by bottom and bounded positive natural
ordinals. Explicit monotone, bottom-reflecting maps encode and decode the
inventory exactly. They commute with visibility replacement up to grade one.

Both maps preserve actual respect on grade-one lower domains, with rows fixed.
This uses source-block witness repair, not transitivity of faithful transforms.
The inverse is required only on the input inventory, not on all possible
outputs. That is enough to preserve lift existence in both directions.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-- A finite ordinal alphabet. Ordinal zero is omitted: it is not self-visible
at grade one. Bottom is different from ordinal zero. -/
def InAlphabet (N : ℕ) (x : ExtOrd) : Prop :=
  x = ⊥ ∨ ∃ n : ℕ, 1 ≤ n ∧ n ≤ N ∧ x = ofOrd n

theorem InAlphabet.visible {N : ℕ} {x : ExtOrd} (h : InAlphabet N x) : SelfVis 1 x := by
  rcases h with rfl | ⟨n, hn, _, rfl⟩
  · exact selfVis_bot 1
  · rwa [selfVis_ofOrd_iff, finitePart_natCast]

theorem InAlphabet.mono {N M : ℕ} {x : ExtOrd} (h : InAlphabet N x) (hNM : N ≤ M) :
    InAlphabet M x := by
  rcases h with h | ⟨n, hn, hN, he⟩
  · exact Or.inl h
  · exact Or.inr ⟨n, hn, hN.trans hNM, he⟩

/-- An interpolation between tables with matching bottom flags reflects bottom
on its entire domain, not just at the represented source values. -/
theorem orderInterpolate_bottom_iff {Y : Type*} [Fintype Y] {E r : Y → ExtOrd}
    (hbot : ∀ i, r i = ⊥ → E i = ⊥) (x : ExtOrd) :
    orderInterpolate E r x = ⊥ ↔ x = ⊥ := by
  classical
  constructor
  · intro h
    by_contra hx
    have hn : Finset.univ.inf (fun i => if x ≤ E i then r i else ⊤) ≠ (⊥ : ExtOrd) := by
      apply Finset.inf_induction (p := fun v : ExtOrd => v ≠ ⊥) top_ne_bot
        (fun _ ha _ hb => bot_lt_iff_ne_bot.mp
          (lt_min (bot_lt_iff_ne_bot.mpr ha) (bot_lt_iff_ne_bot.mpr hb)))
      intro i _
      split_ifs with hi
      · intro hz
        exact hx (le_bot_iff.mp ((hbot i hz) ▸ hi))
      · exact top_ne_bot
    exact hn (by simpa only [orderInterpolate, ite_eq_right hx] using h)
  · rintro rfl
    exact orderInterpolate_bot E r

namespace InputEncoding

open Classical in
/-- Positive values get their inventory order index plus one; bottom remains bottom. -/
noncomputable def code (S : Finset ExtOrd) (x : S) : ExtOrd :=
  if x.1 = ⊥ then ⊥ else ofOrd ((((S.orderIsoOfFin rfl).symm x).val + 1 : ℕ) : Ordinal)

theorem code_bot_iff (S : Finset ExtOrd) (x : S) : code S x = ⊥ ↔ x.1 = ⊥ := by
  classical
  by_cases hx : x.1 = ⊥ <;> simp [code, hx]

theorem code_le_iff (S : Finset ExtOrd) (x y : S) : code S x ≤ code S y ↔ x.1 ≤ y.1 := by
  classical
  by_cases hx : x.1 = ⊥
  · simp [code, hx]
  by_cases hy : y.1 = ⊥
  · simp [code, hx, hy]
  simp only [code, ite_eq_right hx, ite_eq_right hy, ofOrd_le_ofOrd,
    Nat.cast_le, Nat.add_le_add_iff_right]
  change (S.orderIsoOfFin rfl).symm x ≤ (S.orderIsoOfFin rfl).symm y ↔ x ≤ y
  exact (S.orderIsoOfFin rfl).symm.le_iff_le

theorem code_alphabet (S : Finset ExtOrd) (x : S) : InAlphabet S.card (code S x) := by
  classical
  by_cases hx : x.1 = ⊥
  · exact Or.inl ((code_bot_iff S x).mpr hx)
  · refine Or.inr ⟨((S.orderIsoOfFin rfl).symm x).val + 1, by omega, ?_, ?_⟩
    · exact Nat.succ_le_of_lt ((S.orderIsoOfFin rfl).symm x).isLt
    · exact ite_eq_right hx

/-- The encoder is defined on all labels, although its bounded alphabet claim
is needed and stated only on the finite input inventory. -/
noncomputable def encode (S : Finset ExtOrd) : ExtOrd → ExtOrd :=
  orderInterpolate (fun x : S => x.1) (code S)

/-- Exact finite inverse, extended monotonically away from the encoded values. -/
noncomputable def decode (S : Finset ExtOrd) : ExtOrd → ExtOrd :=
  orderInterpolate (code S) (fun x : S => x.1)

theorem encode_read (S : Finset ExtOrd) (x : S) : encode S x.1 = code S x :=
  orderInterpolate_read (fun a b h => (code_le_iff S a b).mpr h)
    (fun a h => (code_bot_iff S a).mpr h) x

theorem decode_read (S : Finset ExtOrd) (x : S) : decode S (code S x) = x.1 :=
  orderInterpolate_read (fun a b h => (code_le_iff S a b).mp h)
    (fun a h => (code_bot_iff S a).mp h) x

theorem decode_encode {S : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ S) :
    decode S (encode S x) = x := by
  rw [encode_read S ⟨x, hx⟩, decode_read]

theorem encode_alphabet {S : Finset ExtOrd} {x : ExtOrd} (hx : x ∈ S) :
    InAlphabet S.card (encode S x) := by
  rw [encode_read S ⟨x, hx⟩]
  exact code_alphabet S ⟨x, hx⟩

theorem encode_bounded {S : Finset ExtOrd} (hS : ∀ x ∈ S, SelfVis 1 x) :
    BoundedMap 1 (encode S) :=
  orderInterpolate_bounded (fun x => hS x.1 x.2) (fun x => (code_alphabet S x).visible)

theorem decode_bounded {S : Finset ExtOrd} (hS : ∀ x ∈ S, SelfVis 1 x) :
    BoundedMap 1 (decode S) :=
  orderInterpolate_bounded (fun x => (code_alphabet S x).visible) (fun x => hS x.1 x.2)

theorem encode_bot_iff (S : Finset ExtOrd) (x : ExtOrd) : encode S x = ⊥ ↔ x = ⊥ :=
  orderInterpolate_bottom_iff (fun a h => (code_bot_iff S a).mp h) x

theorem decode_bot_iff (S : Finset ExtOrd) (x : ExtOrd) : decode S x = ⊥ ↔ x = ⊥ :=
  orderInterpolate_bottom_iff (fun a h => (code_bot_iff S a).mpr h) x

end InputEncoding

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

/-- Bottom reflection supplies the exact source-block conditions needed for
transport by a bounded-commuting map. No global faithful outer map is assumed. -/
theorem map_respects_of_bounded_reflecting {K : ℕ} {f : ExtOrd → ExtOrd}
    (hf : BoundedMap K f) (hb : ∀ x, f x = ⊥ ↔ x = ⊥)
    (hK : ∀ d : D.below BJ, D.grade d.1 ≤ K) {q : D.below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) :
    RespectsSemanticsBelow sem BJ (fun d => f (q d)) := by
  apply (map_respects_iff_rowBlockBottom hq hK hf).mpr
  exact rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hq) (fun d => hb (q d))

/-- All cap equations and literal protected equations transport under a
monotone scalar map. The external cap is encoded along with the input. -/
theorem map_boundary {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q r : D.below BJ → ExtOrd} {γ : ExtOrd}
    {f : ExtOrd → ExtOrd} (hf : Monotone f) (h : Boundary embed p q γ r) :
    Boundary embed (fun x => f (p x)) (fun d => f (q d)) (f γ) (fun d => f (r d)) := by
  constructor
  · intro d
    rw [← hf.map_min, ← hf.map_min, h.1 d]
  · intro x
    change f (r (embed x)) = f (p x)
    rw [h.2 x]

/-- Exact equivalence, not just counterexample preservation in one direction.
The decoded output need not have belonged to the input inventory. -/
theorem lift_iff_encoded {S : Finset ExtOrd} (hS : ∀ x ∈ S, SelfVis 1 x)
    (hgrade : BJ.2 = 1) {X : Type*} {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hp : ∀ x, p x ∈ S) (hq : ∀ d, q d ∈ S) (hγ : γ ∈ S) :
    HasLift (sem := sem) embed p q γ ↔
      HasLift (sem := sem) embed (fun x => InputEncoding.encode S (p x))
        (fun d => InputEncoding.encode S (q d)) (InputEncoding.encode S γ) := by
  have hK : ∀ d : D.below BJ, D.grade d.1 ≤ 1 := fun d => by
    rw [grade_eq_one hgrade d]
  constructor
  · rintro ⟨r, hr, hb⟩
    exact ⟨_, map_respects_of_bounded_reflecting (InputEncoding.encode_bounded hS)
      (InputEncoding.encode_bot_iff S) hK hr,
      map_boundary (InputEncoding.encode_bounded hS).mono hb⟩
  · rintro ⟨r, hr, hb⟩
    refine ⟨fun d => InputEncoding.decode S (r d),
      map_respects_of_bounded_reflecting (InputEncoding.decode_bounded hS)
        (InputEncoding.decode_bot_iff S) hK hr, ?_⟩
    have h := map_boundary (InputEncoding.decode_bounded hS).mono hb
    simpa only [InputEncoding.decode_encode (hp _), InputEncoding.decode_encode (hq _),
      InputEncoding.decode_encode hγ] using h

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.GradeOneFiniteBountiful
section _Consolidated_006

/-! # A bounded universal test for a grade-one bountifulness clause

For a face with m occurrences and a target with n occurrences, all ordinal
inputs reduce to the alphabet {bottom, 1, ..., m+n+1}. Input lawfulness, cap
agreement, and the existence or nonexistence of a lift survive the reduction.

For consistent semantics and inhabited grade-one face and target indices,
lawfulness and lifting are then replaced by finite source-order and block-bottom
tests. Source rows and all occurrences remain literal. This proves a finite
universal characterization; it does not run an exhaustive solver on KVC's rows
or assert that any new construction passes. No mixed-grade claim is made.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace InputEncoding

section Inventory

variable {X Y : Type*} [Fintype X] [Fintype Y]

open Classical in
/-- The joint input inventory, including the actual cap. -/
noncomputable def inventory (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) : Finset ExtOrd :=
  insert γ ((Finset.univ.image p) ∪ (Finset.univ.image q))

theorem prescribed_mem (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) (x : X) :
    p x ∈ inventory p q γ := by classical simp [inventory]

theorem ambient_mem (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) (y : Y) :
    q y ∈ inventory p q γ := by classical simp [inventory]

theorem cap_mem (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) :
    γ ∈ inventory p q γ := by classical simp [inventory]

theorem inventory_card (p : X → ExtOrd) (q : Y → ExtOrd) (γ : ExtOrd) :
    (inventory p q γ).card ≤ Fintype.card X + Fintype.card Y + 1 := by
  classical
  calc
    (inventory p q γ).card ≤ ((Finset.univ.image p) ∪ (Finset.univ.image q)).card + 1 :=
      Finset.card_insert_le _ _
    _ ≤ (Finset.univ.image p).card + (Finset.univ.image q).card + 1 :=
      Nat.add_le_add_right (Finset.card_union_le _ _) _
    _ ≤ Fintype.card X + Fintype.card Y + 1 := by
      have hp := Finset.card_image_le (s := Finset.univ) (f := p)
      have hq := Finset.card_image_le (s := Finset.univ) (f := q)
      simpa only [Finset.card_univ] using Nat.add_le_add_right (Nat.add_le_add hp hq) 1

theorem inventory_visible {p : X → ExtOrd} {q : Y → ExtOrd} {γ : ExtOrd}
    (hp : ∀ x, SelfVis 1 (p x)) (hq : ∀ y, SelfVis 1 (q y)) (hγ : SelfVis 1 γ) :
    ∀ v ∈ inventory p q γ, SelfVis 1 v := by
  classical
  intro v hv
  simp only [inventory, Finset.mem_insert, Finset.mem_union, Finset.mem_image,
    Finset.mem_univ, true_and] at hv
  rcases hv with rfl | ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact hγ
  · exact hp x
  · exact hq y

end Inventory

end InputEncoding

/-- Explicit finite enumeration of the bounded alphabet. -/
noncomputable def finiteValue {N : ℕ} (i : Fin (N + 1)) : ExtOrd :=
  if i.val = 0 then ⊥ else ofOrd i.val

theorem finiteValue_mem {N : ℕ} (i : Fin (N + 1)) : InAlphabet N (finiteValue i) := by
  by_cases hi : i.val = 0
  · exact Or.inl (ite_eq_left hi)
  · exact Or.inr ⟨i.val, Nat.one_le_iff_ne_zero.mpr hi, Nat.le_of_lt_succ i.isLt,
      ite_eq_right hi⟩

theorem InAlphabet.exists_finiteValue {N : ℕ} {x : ExtOrd} (hx : InAlphabet N x) :
    ∃ i : Fin (N + 1), finiteValue i = x := by
  rcases hx with rfl | ⟨n, hn, hN, rfl⟩
  · exact ⟨0, rfl⟩
  · refine ⟨⟨n, Nat.lt_succ_of_le hN⟩, ?_⟩
    exact ite_eq_right (Nat.ne_of_gt (Nat.zero_lt_of_lt hn))

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {CI BJ : Finset ι × ℕ}

noncomputable local instance (J : Finset ι × ℕ) : Fintype (D.below J) := Fintype.ofFinite _

/-- Exactly one literal lifting clause; plan membership and strictness can be
supplied by the caller quantifying over the pairs in IsBountiful. -/
def LiftsAt (sem : Semantics D) (h : GradedLe CI BJ) : Prop :=
  ∀ (p : D.below CI → ExtOrd) (q : D.below BJ → ExtOrd) (γ : ExtOrd),
    RespectsSemanticsBelow sem CI p → RespectsSemanticsBelow sem BJ q →
    SelfVis BJ.2 γ →
    (∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
    HasLift (sem := sem) (CellScheme.below.mono h) p q γ

/-- Number of input labels, counting occurrences rather than their distinct values. -/
noncomputable def inputBound (D : CellScheme A) (CI BJ : Finset ι × ℕ) : ℕ :=
  Fintype.card (D.below CI) + Fintype.card (D.below BJ) + 1

/-- The same literal clause, restricted to a bounded finite alphabet. -/
def FiniteLiftsAt (N : ℕ) (sem : Semantics D) (h : GradedLe CI BJ) : Prop :=
  ∀ (p : D.below CI → ExtOrd) (q : D.below BJ → ExtOrd) (γ : ExtOrd),
    (∀ d, InAlphabet N (p d)) → (∀ d, InAlphabet N (q d)) → InAlphabet N γ →
    RespectsSemanticsBelow sem CI p → RespectsSemanticsBelow sem BJ q →
    (∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) →
    HasLift (sem := sem) (CellScheme.below.mono h) p q γ

/-- Every ordinal input is represented, with no assumption of consistency or
completeness needed for the encoding argument itself. -/
theorem liftsAt_iff_finite (h : GradedLe CI BJ) (hgrade : BJ.2 = 1) :
    LiftsAt sem h ↔ FiniteLiftsAt (inputBound D CI BJ) sem h := by
  constructor
  · intro hl p q γ _ _ hγ hp hq hag
    apply hl p q γ hp hq
    · rw [hgrade]
      exact hγ.visible
    · exact hag
  · intro hl p q γ hp hq hγ hag
    have hpv : ∀ d, SelfVis 1 (p d) := by
      intro d
      have hd : D.grade d.1 = 1 := grade_eq_one hgrade (CellScheme.below.mono h d)
      have hh : SelfVis (D.grade d.1) (p d) := (hp.orderly d).symm
      rwa [hd] at hh
    have hqv : ∀ d, SelfVis 1 (q d) := by
      intro d
      have hh : SelfVis (D.grade d.1) (q d) := (hq.orderly d).symm
      rwa [grade_eq_one hgrade d] at hh
    have hγv : SelfVis 1 γ := by rwa [hgrade] at hγ
    let S := InputEncoding.inventory p q γ
    have hS : ∀ v ∈ S, SelfVis 1 v := InputEncoding.inventory_visible hpv hqv hγv
    have hsize : S.card ≤ inputBound D CI BJ := InputEncoding.inventory_card p q γ
    let f := InputEncoding.encode S
    have hf := InputEncoding.encode_bounded hS
    have hsmall : ∀ d : D.below CI, D.grade d.1 ≤ 1 := fun d => by
      exact (grade_eq_one hgrade (CellScheme.below.mono h d)).le
    have hlarge : ∀ d : D.below BJ, D.grade d.1 ≤ 1 := fun d => by
      rw [grade_eq_one hgrade d]
    have hpm := InputEncoding.prescribed_mem p q γ
    have hqm := InputEncoding.ambient_mem p q γ
    have hγm := InputEncoding.cap_mem p q γ
    have hp' := map_respects_of_bounded_reflecting hf (InputEncoding.encode_bot_iff S) hsmall hp
    have hq' := map_respects_of_bounded_reflecting hf (InputEncoding.encode_bot_iff S) hlarge hq
    have hg' : ∀ d, min (f (q (CellScheme.below.mono h d))) (f γ) =
        min (f (p d)) (f γ) := by
      intro d
      rw [← hf.mono.map_min, ← hf.mono.map_min, hag d]
    have henc := hl (fun d => f (p d)) (fun d => f (q d)) (f γ)
      (fun d => (InputEncoding.encode_alphabet (hpm d)).mono hsize)
      (fun d => (InputEncoding.encode_alphabet (hqm d)).mono hsize)
      ((InputEncoding.encode_alphabet hγm).mono hsize) hp' hq' hg'
    exact (lift_iff_encoded hS hgrade hpm hqm hγm).mpr henc

/-- The bounded quantifiers can be over genuinely finite types, not over
ordinal-valued variables with an implicit promise to enumerate them. -/
theorem finiteLiftsAt_iff_codes (N : ℕ) (h : GradedLe CI BJ) :
    FiniteLiftsAt N sem h ↔
      ∀ (p : D.below CI → Fin (N + 1)) (q : D.below BJ → Fin (N + 1)) (γ : Fin (N + 1)),
        RespectsSemanticsBelow sem CI (fun d => finiteValue (p d)) →
        RespectsSemanticsBelow sem BJ (fun d => finiteValue (q d)) →
        (∀ d, min (finiteValue (q (CellScheme.below.mono h d))) (finiteValue γ) =
          min (finiteValue (p d)) (finiteValue γ)) →
        HasLift (sem := sem) (CellScheme.below.mono h)
          (fun d => finiteValue (p d)) (fun d => finiteValue (q d)) (finiteValue γ) := by
  classical
  constructor
  · intro hl p q γ hp hq hag
    exact hl _ _ _ (fun d => finiteValue_mem (p d)) (fun d => finiteValue_mem (q d))
      (finiteValue_mem γ) hp hq hag
  · intro hl p q γ hpN hqN hγN hp hq hag
    choose pc hpc using fun d => (hpN d).exists_finiteValue
    choose qc hqc using fun d => (hqN d).exists_finiteValue
    obtain ⟨gc, hgc⟩ := hγN.exists_finiteValue
    have hpce : (fun d => finiteValue (pc d)) = p := funext hpc
    have hqce : (fun d => finiteValue (qc d)) = q := funext hqc
    have hh := hl pc qc gc
    rw [hpce, hqce, hgc] at hh
    exact hh hp hq (fun d => by rw [hqc, hpc]; exact hag d)

/-- Input respect at a grade-one domain reduces to finite order and source-block
conditions, once the input labels are known visible. -/
def FiniteRespect (sem : Semantics D) (J : Finset ι × ℕ) (r : D.below J → ExtOrd) : Prop :=
  RowBlockBottom sem J r ∧ ∃ c : Controller D J,
    (∀ d e, c.row sem d ≤ c.row sem e → r d ≤ r e) ∧
    (∀ d, c.row sem d = ⊥ → r d = ⊥)

theorem respects_iff_finiteRespect (hc : sem.IsConsistent) {J : Finset ι × ℕ}
    (hgrade : J.2 = 1) (c₀ : Controller D J) {r : D.below J → ExtOrd}
    (hv : ∀ d, SelfVis J.2 (r d)) :
    RespectsSemanticsBelow sem J r ↔ FiniteRespect sem J r := by
  constructor
  · intro hr
    obtain ⟨c, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c₀ hr
    refine ⟨rowBlockBottom_of_respects hr, c, ?_, ?_⟩
    · intro d e hde
      rw [← he d, ← he e]
      exact hτ.mono hde
    · intro d hd
      rw [← he d, hd, hτ.bot]
  · rintro ⟨hb, c, hord, hbot⟩
    exact respects_of_order_and_blocks hc hgrade c hv hord hbot hb

/-- The previously proved exact output test, with no ordinal output variables. -/
def CapCheck {X : Type*} [Fintype X] (sem : Semantics D) (embed : X → D.below BJ)
    (p : X → ExtOrd) (q : D.below BJ → ExtOrd) (γ : ExtOrd) : Prop :=
  (γ = ⊥ ∧ ∃ c : Controller D BJ, ∃ z : D.below BJ → Bool,
    BottomPattern.Check (sem := sem) c z embed p) ∨
  (γ ≠ ⊥ ∧ ∃ c : Controller D BJ, Propagation.Check (c.row sem) embed p q γ)

/-- A genuinely finite universal test, after the fixed row comparisons are
identified: finite input arrays, finite controller choices, and Boolean flags.
There is no respect, locality-witness, or extension-existence assumption inside. -/
def FiniteTest (N : ℕ) (sem : Semantics D) (h : GradedLe CI BJ) : Prop :=
  ∀ (p : D.below CI → Fin (N + 1)) (q : D.below BJ → Fin (N + 1)) (γ : Fin (N + 1)),
    FiniteRespect sem CI (fun d => finiteValue (p d)) →
    FiniteRespect sem BJ (fun d => finiteValue (q d)) →
    (∀ d, min (finiteValue (q (CellScheme.below.mono h d))) (finiteValue γ) =
      min (finiteValue (p d)) (finiteValue γ)) →
    CapCheck sem (CellScheme.below.mono h)
      (fun d => finiteValue (p d)) (fun d => finiteValue (q d)) (finiteValue γ)

/-- Exact universal grade-one bountifulness test at the explicit bound m+n+1.
Failure of the universal test is equivalent to an actual failed lifting input,
not just to failure of one selected witness or branch. -/
theorem liftsAt_iff_finiteTest (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hsmall : CI.2 = 1) (hlarge : BJ.2 = 1)
    (csmall : Controller D CI) (clarge : Controller D BJ) :
    LiftsAt sem h ↔ FiniteTest (inputBound D CI BJ) sem h := by
  rw [liftsAt_iff_finite h hlarge, finiteLiftsAt_iff_codes]
  have hs (p : D.below CI → Fin (inputBound D CI BJ + 1)) :
      RespectsSemanticsBelow sem CI (fun d => finiteValue (p d)) ↔
        FiniteRespect sem CI (fun d => finiteValue (p d)) :=
    respects_iff_finiteRespect hc hsmall csmall (fun d => by
      rw [hsmall]; exact (finiteValue_mem (p d)).visible)
  have ht (q : D.below BJ → Fin (inputBound D CI BJ + 1)) :
      RespectsSemanticsBelow sem BJ (fun d => finiteValue (q d)) ↔
        FiniteRespect sem BJ (fun d => finiteValue (q d)) :=
    respects_iff_finiteRespect hc hlarge clarge (fun d => by
      rw [hlarge]; exact (finiteValue_mem (q d)).visible)
  constructor
  · intro hl p q γ hp hq hag
    have hr := hl p q γ ((hs p).mpr hp) ((ht q).mpr hq) hag
    exact (lift_iff_all_cap_check hc hlarge clarge ((ht q).mpr hq)
      (fun d => by rw [hlarge]; exact (finiteValue_mem (p d)).visible)
      (by rw [hlarge]; exact (finiteValue_mem γ).visible)).mp hr
  · intro hl p q γ hp hq hag
    exact (lift_iff_all_cap_check hc hlarge clarge hq
      (fun d => by rw [hlarge]; exact (finiteValue_mem (p d)).visible)
      (by rw [hlarge]; exact (finiteValue_mem γ).visible)).mpr
      (hl p q γ ((hs p).mp hp) ((ht q).mp hq) hag)

/-- Small-counterexample property: every failed grade-one clause has a lawful
counterexample in the same bounded finite alphabet, with every branch rejected. -/
theorem not_liftsAt_iff_finite_counterexample (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hsmall : CI.2 = 1) (hlarge : BJ.2 = 1)
    (csmall : Controller D CI) (clarge : Controller D BJ) :
    ¬ LiftsAt sem h ↔
      ∃ (p : D.below CI → Fin (inputBound D CI BJ + 1))
        (q : D.below BJ → Fin (inputBound D CI BJ + 1)) (γ : Fin (inputBound D CI BJ + 1)),
        FiniteRespect sem CI (fun d => finiteValue (p d)) ∧
        FiniteRespect sem BJ (fun d => finiteValue (q d)) ∧
        (∀ d, min (finiteValue (q (CellScheme.below.mono h d))) (finiteValue γ) =
          min (finiteValue (p d)) (finiteValue γ)) ∧
        ¬ CapCheck sem (CellScheme.below.mono h)
          (fun d => finiteValue (p d)) (fun d => finiteValue (q d)) (finiteValue γ) := by
  classical
  rw [liftsAt_iff_finiteTest hc h hsmall hlarge csmall clarge]
  simp only [FiniteTest, not_forall, exists_prop]

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.GradeOneExecutable
section _Consolidated_007

/-! # Executable grade-one row queries

The executable data contains natural-number source ranks for every full
controller and triples recording the block-bottom implications at every nested
row. The interpretation of label zero is bottom, not ordinal zero. All other
label codes are proper natural ordinals. The checker uses only finite maxima,
natural comparisons, and Boolean flags; no ordinal comparison is executed.

The semantic adapter below requires exact source-order, source-bottom, and
nested-block identifications. A controller enumeration must be exhaustive.
Rejecting the resulting complete query is distinct from rejecting a proposed
witness. This file does not manufacture a consistent scheme from numerical data.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting.Executable

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

/-- Zero encodes bottom; positive codes encode proper natural ordinals. -/
noncomputable def value (n : ℕ) : ExtOrd := if n = 0 then ⊥ else ofOrd n

@[simp] theorem value_zero : value 0 = ⊥ := rfl

@[simp] theorem value_one : value 1 = ofOrd 1 := by simp [value]

@[simp] theorem value_eq_bot {n : ℕ} : value n = ⊥ ↔ n = 0 := by
  by_cases hn : n = 0 <;> simp [value, hn]

@[simp] theorem value_le {a b : ℕ} : value a ≤ value b ↔ a ≤ b := by
  by_cases ha : a = 0
  · simp [ha]
  by_cases hb : b = 0
  · simp [hb, ha, le_bot_iff]
  simp only [value, ite_eq_right ha, ite_eq_right hb, ofOrd_le_ofOrd]
  exact_mod_cast Iff.rfl

theorem value_mono : Monotone value := fun _ _ h => value_le.mpr h

@[simp] theorem value_lt {a b : ℕ} : value a < value b ↔ a < b := by
  simp only [lt_iff_le_not_ge, value_le]

@[simp] theorem value_inj {a b : ℕ} : value a = value b ↔ a = b := by
  simp only [le_antisymm_iff, value_le]

@[simp] theorem value_min (a b : ℕ) : value (min a b) = min (value a) (value b) :=
  value_mono.map_min

@[simp] theorem value_max (a b : ℕ) : value (max a b) = max (value a) (value b) :=
  value_mono.map_max

theorem value_visible (n : ℕ) : SelfVis 1 (value n) := by
  by_cases hn : n = 0
  · simp only [hn, value_zero]; exact selfVis_bot 1
  · simp only [value, ite_eq_right hn, selfVis_ofOrd_iff, finitePart_natCast]
    exact Nat.one_le_iff_ne_zero.mpr hn

theorem value_finiteValue {N : ℕ} (i : Fin (N + 1)) : value i.val = finiteValue i := rfl

section Propagation

variable {X Y : Type*} [Fintype X] [Fintype Y]

theorem value_sup (f : Y → ℕ) :
    value (Finset.univ.sup f) = Finset.univ.sup (fun y => value (f y)) :=
  Finset.apply_sup_eq_sup_comp_of_linearOrder value value_mono value_zero

/-- Exact interpretation of the numerical closure. Sources need only have the
same order; they are not changed in the semantic scheme. -/
theorem value_close {S : Type*} [LinearOrder S] (E : Y → ℕ) (F : Y → S)
    (horder : ∀ d e, E d ≤ E e ↔ F d ≤ F e)
    (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) (d : Y) :
    value (Propagation.close E embed p q γ d) =
      Propagation.close F embed (fun x => value (p x)) (fun y => value (q y)) (value γ) d := by
  unfold Propagation.close
  rw [value_max, value_sup, value_sup]
  congr 1 <;> apply Finset.sup_congr rfl <;> intro e _
  all_goals simp only [horder]; split_ifs <;> simp

theorem check_iff {E : Y → ℕ} {F : Y → ExtOrd}
    (horder : ∀ d e, E d ≤ E e ↔ F d ≤ F e)
    (hbot : ∀ d, E d = 0 ↔ F d = ⊥)
    (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    Propagation.Check E embed p q γ ↔
      Propagation.Check F embed (fun x => value (p x)) (fun y => value (q y)) (value γ) := by
  simp only [Propagation.Check, ← value_close E F horder, value_le, value_lt,
    value_eq_bot, ← hbot]
  rfl

end Propagation

/-- Fixed finite data. A triple (c,d,e) records the implication at owner c
from a bottom capped reading at d to one at e. Cells remain distinct. -/
structure Data (Y C : Type*) where
  source : C → Y → ℕ
  blocks : Finset (Y × Y × Y)

namespace Data

variable {Y C X B : Type*} [Fintype Y] [Fintype C] [Fintype X] [Fintype B]
  [DecidableEq X] [DecidableEq Y]

/-- All nested-row bottom implications, including the actual owner cap. -/
def Blocks (T : Data Y C) (r : Y → ℕ) : Prop :=
  ∀ t ∈ T.blocks, (r t.2.1 = 0 ∨ r t.1 = 0) → (r t.2.2 = 0 ∨ r t.1 = 0)

/-- Lawfulness test: block implications and an exhaustive full-row order query. -/
def Respect (T : Data Y C) (r : Y → ℕ) : Prop :=
  T.Blocks r ∧ ∃ c, (∀ d e, T.source c d ≤ T.source c e → r d ≤ r e) ∧
    (∀ d, T.source c d = 0 → r d = 0)

/-- True flags denote bottom; the numerical seed one is the least positive label. -/
def seed (z : Y → Bool) (d : Y) : ℕ := if z d then 0 else 1

/-- Exact output query, not a test of a preselected witness. -/
def Lift (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) : Prop :=
  (γ = 0 ∧ ∃ c, ∃ z : Y → Bool,
    Propagation.Check (T.source c) embed p (seed z) 1 ∧ T.Blocks (seed z)) ∨
  (γ ≠ 0 ∧ ∃ c, Propagation.Check (T.source c) embed p q γ)

instance (T : Data Y C) (r : Y → ℕ) : Decidable (T.Blocks r) :=
  inferInstanceAs (Decidable (∀ t ∈ T.blocks, _))

instance (T : Data Y C) (r : Y → ℕ) : Decidable (T.Respect r) :=
  inferInstanceAs (Decidable (T.Blocks r ∧ ∃ _, _))

instance (E : Y → ℕ) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    Decidable (Propagation.Check E embed p q γ) :=
  inferInstanceAs (Decidable ((_ : Prop) ∧ (_ : Prop) ∧ (_ : Prop)))

instance (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    Decidable (T.Lift embed p q γ) :=
  inferInstanceAs (Decidable ((_ : Prop) ∨ (_ : Prop)))

def liftCheck (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) : Bool :=
  decide (T.Lift embed p q γ)

/-- At positive caps, do not evaluate the bottom-pattern search. -/
def fastLiftCheck (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) : Bool :=
  if γ = 0 then
    decide (∃ c, ∃ z : Y → Bool,
      Propagation.Check (T.source c) embed p (seed z) 1 ∧ T.Blocks (seed z))
  else decide (∃ c, Propagation.Check (T.source c) embed p q γ)

omit [DecidableEq X] in
theorem fastLiftCheck_eq (T : Data Y C) (embed : X → Y)
    (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    fastLiftCheck T embed p q γ = liftCheck T embed p q γ := by
  by_cases hγ : γ = 0 <;> simp [fastLiftCheck, liftCheck, Lift, hγ]

/-- Universal bounded test; no ordinal-valued variables occur. -/
def Universal (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) : Prop :=
  ∀ (p : X → Fin (N + 1)) (q : Y → Fin (N + 1)) (γ : Fin (N + 1)),
    P.Respect (fun x => (p x).val) → T.Respect (fun y => (q y).val) →
    (∀ x, min (q (embed x)).val γ.val = min (p x).val γ.val) →
    T.Lift embed (fun x => (p x).val) (fun y => (q y).val) γ.val

instance (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) :
    Decidable (Universal P T embed N) :=
  inferInstanceAs (Decidable (∀ (_ : X → Fin (N + 1)) (_ : Y → Fin (N + 1))
    (_ : Fin (N + 1)), _))

def universalCheck (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) : Bool :=
  decide (Universal P T embed N)

/-- Screen each ambient once, then each prescription, before trying the caps.
This avoids recomputing the same row-law tests for every cap and boundary. -/
def screenedCheck (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) : Bool :=
  decide (∀ (q : Y → Fin (N + 1)), T.Respect (fun y => (q y).val) →
    ∀ (p : X → Fin (N + 1)), P.Respect (fun x => (p x).val) →
    ∀ (γ : Fin (N + 1)),
      (∀ x, min (q (embed x)).val γ.val = min (p x).val γ.val) →
      T.fastLiftCheck embed (fun x => (p x).val) (fun y => (q y).val) γ.val = true)

/-- Screening changes only evaluation order; every input and output branch is retained. -/
theorem screenedCheck_eq (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) :
    screenedCheck P T embed N = universalCheck P T embed N := by
  unfold screenedCheck universalCheck
  simp only [fastLiftCheck_eq, liftCheck, decide_eq_true_eq]
  congr 1
  apply propext
  constructor
  · intro hs p q γ hp hq hag
    exact hs q hq p hp γ hag
  · intro hs q hq p hp γ hag
    exact hs p q γ hp hq hag

end Data

section Semantics

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ} {C B : Type*}

/-- Exact identification with an existing scheme. The block soundness field
excludes spurious triples; completeness retains every actual nested occurrence.
No respect or lifting assumption is concealed in the data identification. -/
structure Realizes (T : Data (D.below BJ) C) (sem : Semantics D) where
  owner : C → Controller D BJ
  covers : Function.Surjective owner
  source_order : ∀ c d e, T.source c d ≤ T.source c e ↔
    (owner c).row sem d ≤ (owner c).row sem e
  source_bottom : ∀ c d, T.source c d = 0 ↔ (owner c).row sem d = ⊥
  blocks_sound : ∀ c d e, (c, d, e) ∈ T.blocks →
    ∃ hd : GradedLe (D.cell d.1) (D.cell c.1),
    ∃ he : GradedLe (D.cell e.1) (D.cell c.1),
      blockFloor (sem.E c.1 ⟨d.1, hd⟩) = blockFloor (sem.E c.1 ⟨e.1, he⟩)
  blocks_complete : ∀ (c : D.below BJ) (d e : D.below (D.cell c.1)),
    blockFloor (sem.E c.1 d) = blockFloor (sem.E c.1 e) →
    (c, CellScheme.below.incl c d, CellScheme.below.incl c e) ∈ T.blocks

namespace Realizes

variable {T : Data (D.below BJ) C} (R : Realizes T sem)

include R

theorem blocks_iff (r : D.below BJ → ℕ) :
    T.Blocks r ↔ RowBlockBottom sem BJ (fun d => value (r d)) := by
  constructor
  · intro h c d e heq hz
    have hh := h _ (R.blocks_complete c d e heq)
    simpa only [min_eq_bot, value_eq_bot] using
      hh (by simpa only [min_eq_bot, value_eq_bot] using hz)
  · intro h ⟨c, d, e⟩ ht hz
    obtain ⟨hd, he, hb⟩ := R.blocks_sound c d e ht
    have hh := h c ⟨d.1, hd⟩ ⟨e.1, he⟩ hb
    change min (value (r d)) (value (r c)) = ⊥ →
      min (value (r e)) (value (r c)) = ⊥ at hh
    simpa only [min_eq_bot, value_eq_bot] using
      hh (by simpa only [min_eq_bot, value_eq_bot] using hz)

theorem finiteRespect_iff (r : D.below BJ → ℕ) :
    T.Respect r ↔ FiniteRespect sem BJ (fun d => value (r d)) := by
  constructor
  · rintro ⟨hb, c, hord, hbot⟩
    refine ⟨(R.blocks_iff r).mp hb, R.owner c, ?_, ?_⟩
    · intro d e hde
      exact value_le.mpr (hord d e ((R.source_order c d e).mpr hde))
    · intro d hd
      exact value_eq_bot.mpr (hbot d ((R.source_bottom c d).mpr hd))
  · rintro ⟨hb, c, hord, hbot⟩
    obtain ⟨i, rfl⟩ := R.covers c
    refine ⟨(R.blocks_iff r).mpr hb, i, ?_, ?_⟩
    · intro d e hde
      exact value_le.mp (hord d e ((R.source_order i d e).mp hde))
    · intro d hd
      exact value_eq_bot.mp (hbot d ((R.source_bottom i d).mp hd))

theorem respects_iff (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) (r : D.below BJ → ℕ) :
    T.Respect r ↔ RespectsSemanticsBelow sem BJ (fun d => value (r d)) := by
  rw [respects_iff_finiteRespect hc hgrade c₀ (fun d => hgrade ▸ value_visible (r d))]
  exact R.finiteRespect_iff r

omit R in
theorem seed_value (z : D.below BJ → Bool) :
    (fun d => value (Data.seed z d)) = BottomPattern.seed z := by
  funext d
  cases h : z d <;> simp [Data.seed, BottomPattern.seed, h, value]

theorem seed_blocks_iff (z : D.below BJ → Bool) :
    T.Blocks (Data.seed z) ↔ BottomPattern.Compatible sem z := by
  rw [R.blocks_iff, seed_value, BottomPattern.compatible_iff]

variable {X : Type*} [Fintype X] [Fintype (D.below BJ)]

/-- Every branch of the finite output query is identified with the semantic
test, in both directions. This theorem uses no consistency assumption. -/
theorem capCheck_iff (embed : X → D.below BJ) (p : X → ℕ)
    (q : D.below BJ → ℕ) (γ : ℕ) :
    T.Lift embed p q γ ↔
      CapCheck sem embed (fun x => value (p x)) (fun d => value (q d)) (value γ) := by
  have hp c : Propagation.Check (T.source c) embed p q γ ↔
      Propagation.Check ((R.owner c).row sem) embed
        (fun x => value (p x)) (fun d => value (q d)) (value γ) :=
    check_iff (R.source_order c) (R.source_bottom c) embed p q γ
  have hb c z : Propagation.Check (T.source c) embed p (Data.seed z) 1 ↔
      Propagation.Check ((R.owner c).row sem) embed
        (fun x => value (p x)) (BottomPattern.seed z) (ofOrd 1) := by
    simpa only [seed_value, value_one] using
      check_iff (R.source_order c) (R.source_bottom c) embed p (Data.seed z) 1
  constructor
  · rintro (⟨hg, c, z, hc, hz⟩ | ⟨hg, c, hc⟩)
    · refine Or.inl ⟨value_eq_bot.mpr hg, R.owner c, z, ?_,
        (R.seed_blocks_iff z).mp hz⟩
      simpa only [Propagation.check_iff] using (hb c z).mp hc
    · refine Or.inr ⟨fun h => hg (value_eq_bot.mp h), R.owner c, ?_⟩
      simpa only [Propagation.check_iff] using (hp c).mp hc
  · rintro (⟨hg, c, z, hc, hz⟩ | ⟨hg, c, hc⟩)
    · obtain ⟨i, rfl⟩ := R.covers c
      refine Or.inl ⟨value_eq_bot.mp hg, i, z, (hb i z).mpr ?_,
        (R.seed_blocks_iff z).mpr hz⟩
      simpa only [Propagation.check_iff] using hc
    · obtain ⟨i, rfl⟩ := R.covers c
      refine Or.inr ⟨fun h => hg (value_eq_bot.mpr h), i, (hp i).mpr ?_⟩
      simpa only [Propagation.check_iff] using hc

variable [Fintype C]

/-- A passing computation is equivalent to an actual lift; the ambient's
lawfulness is checked by the numerical test, not assumed as an ordinal completion. -/
theorem liftCheck_iff [DecidableEq (D.below BJ)]
    (hc : sem.IsConsistent) (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    (embed : X → D.below BJ) (p : X → ℕ) (q : D.below BJ → ℕ) (γ : ℕ)
    (hq : T.Respect q) :
    T.liftCheck embed p q γ = true ↔
      HasLift (sem := sem) embed (fun x => value (p x))
        (fun d => value (q d)) (value γ) := by
  rw [Data.liftCheck, decide_eq_true_eq, R.capCheck_iff]
  exact (lift_iff_all_cap_check hc hgrade c₀ ((R.respects_iff hc hgrade c₀ q).mp hq)
    (fun x => hgrade ▸ value_visible (p x)) (hgrade ▸ value_visible γ)).symm

/-- With the exact data and lawful ambient, a false *complete* check rules out
every lift, unlike rejection of a single serialized witness. -/
theorem liftCheck_false_iff [DecidableEq (D.below BJ)]
    (hc : sem.IsConsistent) (hgrade : BJ.2 = 1) (c₀ : Controller D BJ)
    (embed : X → D.below BJ) (p : X → ℕ) (q : D.below BJ → ℕ) (γ : ℕ)
    (hq : T.Respect q) :
    T.liftCheck embed p q γ = false ↔
      ¬ HasLift (sem := sem) embed (fun x => value (p x))
        (fun d => value (q d)) (value γ) := by
  rw [← R.liftCheck_iff hc hgrade c₀ embed p q γ hq]
  exact Bool.eq_false_iff

end Realizes

variable [Fintype B] [Fintype C] [Fintype (D.below CI)] [Fintype (D.below BJ)]
  [DecidableEq (D.below CI)] [DecidableEq (D.below BJ)]

/-- The executable universal test is equivalent to the literal unrestricted
grade-one clause. The numerical bound is identified explicitly, so executing
the test never has to compute a classical cardinality or an ordinal. -/
theorem universalCheck_iff (P : Data (D.below CI) B) (T : Data (D.below BJ) C)
    (RP : Realizes P sem) (RT : Realizes T sem) (hc : sem.IsConsistent)
    (h : GradedLe CI BJ) (hsmall : CI.2 = 1) (hlarge : BJ.2 = 1)
    (csmall : Controller D CI) (clarge : Controller D BJ)
    (N : ℕ) (hN : N = inputBound D CI BJ) :
    Data.universalCheck P T (CellScheme.below.mono h) N = true ↔ LiftsAt sem h := by
  rw [Data.universalCheck, decide_eq_true_eq,
    liftsAt_iff_finiteTest hc h hsmall hlarge csmall clarge, ← hN]
  unfold Data.Universal FiniteTest
  simp only [← value_finiteValue, ← RP.finiteRespect_iff, ← RT.finiteRespect_iff,
    ← RT.capCheck_iff, ← value_min, value_inj]
  simp only [Data.Lift, Propagation.check_iff]

end Semantics

end VaughtConjecture.Knight.FullRowLifting.Executable

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.GradeOneSectionLifting
section _Consolidated_008

/-! # Grade-one sections give capped lifts under a common full-row order

A lawful section and a lawful ambient that follow the same full-row source
order can be joined by the finite least-order closure. Positive cap agreement
retains the ambient's bottom pattern, so the existing locality-repair theorem
proves respect without assuming composition of faithful transformations.

In particular, a unique full controller makes the common-order condition
automatic. At such a grade-one target, arbitrary sections are equivalent to
unrestricted capped lifting. Every target occurrence is retained, and neither
the external cap nor any prescribed label is changed. Bottom uses the supplied
section itself. This does not identify a KVC scheme or apply to mixed grades.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace Propagation

section Order

variable {X Y S L : Type*} [Fintype X] [Fintype Y]
  [LinearOrder S] [OrderBot S] [LinearOrder L] [OrderBot L]

/-- If the prescription and ambient obey one source order, cap agreement
is enough for the least closure to pass. No assumption on the cap is needed
for this purely ordered statement. -/
theorem check_of_compatible_order {E : Y → S} {embed : X → Y}
    {p : X → L} {q : Y → L} {γ : L}
    (hp : ∀ x y, E (embed x) ≤ E (embed y) → p x ≤ p y)
    (hq : ∀ d e, E d ≤ E e → q d ≤ q e)
    (hpb : ∀ x, E (embed x) = ⊥ → p x = ⊥)
    (hqb : ∀ d, E d = ⊥ → q d = ⊥)
    (hag : ∀ x, min (q (embed x)) γ = min (p x) γ) :
    Check E embed p q γ := by
  refine ⟨?_, ?_, ?_⟩
  · intro d hd
    apply max_le
    · apply Finset.sup_le
      intro e _
      split_ifs with he
      · exact (min_le_left _ _).trans (hq e d he)
      · exact bot_le
    · apply Finset.sup_le
      intro x _
      split_ifs with hx
      · have he : q (embed x) < γ := (hq _ _ hx).trans_lt hd
        have hpin := ((cap_eq_iff_profile _ _ _).mp (hag x).symm).1 he
        exact hpin ▸ hq _ _ hx
      · exact bot_le
  · intro x
    apply max_le
    · apply Finset.sup_le
      intro e _
      split_ifs with he
      · calc
          min (q e) γ ≤ min (q (embed x)) γ := min_le_min_right _ (hq _ _ he)
          _ = min (p x) γ := hag x
          _ ≤ p x := min_le_left _ _
      · exact bot_le
    · apply Finset.sup_le
      intro y _
      split_ifs with hy
      · exact hp y x hy
      · exact bot_le
  · intro d hd
    apply le_bot_iff.mp
    apply max_le
    · apply Finset.sup_le
      intro e _
      split_ifs with he
      · rw [hqb e (le_bot_iff.mp (he.trans_eq hd)), min_bot_left]
      · exact bot_le
    · apply Finset.sup_le
      intro x _
      split_ifs with hx
      · exact (hpb x (le_bot_iff.mp (hx.trans_eq hd))).le
      · exact bot_le

end Order

end Propagation

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ}

noncomputable local instance (J : Finset ι × ℕ) : Fintype (D.below J) := Fintype.ofFinite _

/-- One full row whose source comparisons and bottom sources hold in every
full row. This is structural data, not an assumed existence of sections. -/
structure CommonOrder (c : Controller D BJ) : Prop where
  order : ∀ a : Controller D BJ, ∀ d e,
    c.row sem d ≤ c.row sem e → a.row sem d ≤ a.row sem e
  bottom : ∀ a : Controller D BJ, ∀ d,
    c.row sem d = ⊥ → a.row sem d = ⊥

/-- Uniqueness at this target, not global index injectivity, suffices. -/
theorem commonOrder_of_unique (c : Controller D BJ)
    (hu : ∀ a : Controller D BJ, a = c) : CommonOrder (sem := sem) c where
  order a d e h := by simpa only [hu a] using h
  bottom a d h := by simpa only [hu a] using h

/-- Every lawful labelling follows the common row order and its bottom set. -/
theorem CommonOrder.of_respects {c : Controller D BJ}
    (H : CommonOrder (sem := sem) c) (hgrade : BJ.2 = 1)
    {q : D.below BJ → ExtOrd} (hq : RespectsSemanticsBelow sem BJ q) :
    (∀ d e, c.row sem d ≤ c.row sem e → q d ≤ q e) ∧
      (∀ d, c.row sem d = ⊥ → q d = ⊥) := by
  obtain ⟨a, τ, hτ, _, he⟩ := exists_full_row_representation hgrade c hq
  constructor
  · intro d e hde
    rw [← he d, ← he e]
    exact hτ.mono (H.order a d e hde)
  · intro d hd
    rw [← he d, H.bottom a d hd, hτ.bot]

/-- Any lawful section gives a cap-preserving lift against any compatible
lawful ambient under the common-order condition. The protected map is arbitrary;
it need not be injective or enumerate an entire face. -/
theorem lift_of_section_commonOrder (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    {c : Controller D BJ} (H : CommonOrder (sem := sem) c)
    {X : Type*} [Finite X] {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : SelfVis BJ.2 γ)
    (hag : ∀ x, min (q (embed x)) γ = min (p x) γ)
    (hs : ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ x, s (embed x) = p x) :
    HasLift (sem := sem) embed p q γ := by
  let := Fintype.ofFinite X
  obtain ⟨s, hs, hsp⟩ := hs
  by_cases hb : γ = ⊥
  · exact ⟨s, hs, by simp [hb], hsp⟩
  obtain ⟨hsord, hsbot⟩ := H.of_respects hgrade hs
  obtain ⟨hqord, hqbot⟩ := H.of_respects hgrade hq
  have hpord : ∀ x y, c.row sem (embed x) ≤ c.row sem (embed y) → p x ≤ p y := by
    intro x y hxy
    rw [← hsp x, ← hsp y]
    exact hsord _ _ hxy
  have hpbot : ∀ x, c.row sem (embed x) = ⊥ → p x = ⊥ := by
    intro x hx
    rw [← hsp x]
    exact hsbot _ hx
  have hpvis : ∀ x, SelfVis BJ.2 (p x) := by
    intro x
    have hv : SelfVis (D.grade (embed x).1) (s (embed x)) := (hs.orderly (embed x)).symm
    rw [grade_eq_one hgrade (embed x), hsp x, ← hgrade] at hv
    exact hv
  exact ⟨_, least_lift_of_check hc hgrade hq hpvis hγ hb c
    (Propagation.check_of_compatible_order hpord hqord hpbot hqbot hag)⟩

/-- At a unique grade-one target the only existence obligation is a section. -/
theorem lift_iff_section_of_unique (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c : Controller D BJ) (hu : ∀ a : Controller D BJ, a = c)
    {X : Type*} [Finite X] {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hγ : SelfVis BJ.2 γ)
    (hag : ∀ x, min (q (embed x)) γ = min (p x) γ) :
    HasLift (sem := sem) embed p q γ ↔
      ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ x, s (embed x) = p x := by
  constructor
  · rintro ⟨s, hs, _, hsp⟩
    exact ⟨s, hs, hsp⟩
  · exact lift_of_section_commonOrder hc hgrade (commonOrder_of_unique c hu) hq hγ hag

/-- The full literal clause reduces to arbitrary lawful face sections.
The reverse implication uses an actual consistent row at bottom cap. -/
theorem liftsAt_iff_sections_of_unique (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hgrade : BJ.2 = 1) (c : Controller D BJ) (hu : ∀ a : Controller D BJ, a = c) :
    LiftsAt sem h ↔ ∀ p : D.below CI → ExtOrd,
      RespectsSemanticsBelow sem CI p → ∃ s, RespectsSemanticsBelow sem BJ s ∧
        ∀ x, s (CellScheme.below.mono h x) = p x := by
  constructor
  · intro hl p hp
    obtain ⟨s, hs, _, hsp⟩ := hl p (c.row sem) ⊥ hp (c.row_respects hc)
      (selfVis_bot _) (by simp)
    exact ⟨s, hs, hsp⟩
  · intro hsec p q γ hp hq hγ hag
    exact (lift_iff_section_of_unique hc hgrade c hu hq hγ hag).mpr (hsec p hp)

/-- Source information at a face: comparisons and bottom reads required by
the target row are already required by the face row. No label appears here. -/
structure RowTrace (h : GradedLe CI BJ) (b : Controller D CI) (c : Controller D BJ) : Prop where
  order : ∀ d e, c.row sem (CellScheme.below.mono h d) ≤
    c.row sem (CellScheme.below.mono h e) → b.row sem d ≤ b.row sem e
  bottom : ∀ d, c.row sem (CellScheme.below.mono h d) = ⊥ → b.row sem d = ⊥

/-- Literal restriction of the row supplies the trace condition. This is the
form used by a family of mixed rows obtained by restricting one donor row. -/
theorem rowTrace_of_restriction (h : GradedLe CI BJ)
    (b : Controller D CI) (c : Controller D BJ)
    (he : ∀ d, c.row sem (CellScheme.below.mono h d) = b.row sem d) :
    RowTrace (sem := sem) h b c where
  order d e hd := by simpa only [he] using hd
  bottom d hd := by simpa only [he] using hd

/-- Positive-cap lifting follows directly from structural row traces and
common full-row orders on the face and target. No face-completion hypothesis
is required. Bottom-cap sections remain a separate obligation. -/
theorem positive_lift_of_rowTrace (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    {b : Controller D CI} {c : Controller D BJ}
    (Hb : CommonOrder (sem := sem) b) (Hc : CommonOrder (sem := sem) c)
    (Ht : RowTrace (sem := sem) h b c)
    {p : D.below CI → ExtOrd} {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hp : RespectsSemanticsBelow sem CI p) (hq : RespectsSemanticsBelow sem BJ q)
    (hγ : SelfVis BJ.2 γ) (hne : γ ≠ ⊥)
    (hag : ∀ d, min (q (CellScheme.below.mono h d)) γ = min (p d) γ) :
    HasLift (sem := sem) (CellScheme.below.mono h) p q γ := by
  obtain ⟨hpo, hpb⟩ := Hb.of_respects hface hp
  obtain ⟨hqo, hqb⟩ := Hc.of_respects htarget hq
  have hv : ∀ d, SelfVis BJ.2 (p d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (p d) := (hp.orderly d).symm
    rwa [grade_eq_one hface d, ← htarget] at hh
  exact ⟨_, least_lift_of_check hc htarget hq hv hγ hne c
    (Propagation.check_of_compatible_order
      (fun d e he => hpo d e (Ht.order d e he)) hqo
      (fun d he => hpb d (Ht.bottom d he)) hqb hag)⟩

/-- Structural index injectivity supplies the unique-controller specialization. -/
theorem liftsAt_iff_sections_of_cell_injective (hc : sem.IsConsistent)
    (hinj : Function.Injective D.cell) (h : GradedLe CI BJ)
    (hgrade : BJ.2 = 1) (c : Controller D BJ) :
    LiftsAt sem h ↔ ∀ p : D.below CI → ExtOrd,
      RespectsSemanticsBelow sem CI p → ∃ s, RespectsSemanticsBelow sem BJ s ∧
        ∀ x, s (CellScheme.below.mono h x) = p x :=
  liftsAt_iff_sections_of_unique hc h hgrade c
    (fun a => Subtype.ext (hinj (a.2.trans c.2.symm)))

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.GradeOneBottomCuts
section _Consolidated_009

/-! # Bottom patterns are source cuts

For a fixed full row, every source-monotone labelling has an initial-segment
bottom set. Thus at most n+1 cuts replace the 2^n Boolean bottom patterns in
the exact grade-one query. All nested block implications are still checked.
This is an equivalence, not heuristic pruning or a new consistency theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace BottomCut

variable {Y X S L : Type*} [LinearOrder S] [LinearOrder L] [OrderBot L]

/-- None is the empty bottom set. A selected occurrence supplies a closed
source cut, retaining ties and all distinct occurrences. -/
def flag (E : Y → S) : Option Y → Y → Bool
  | none, _ => false
  | some a, d => decide (E d ≤ E a)

/-- The binary seed for any nonbottom value u. -/
def seed (u : L) (z : Y → Bool) (d : Y) : L := if z d then ⊥ else u

theorem seed_eq_bot {u : L} (hu : u ≠ ⊥) (z : Y → Bool) (d : Y) :
    seed u z d = ⊥ ↔ z d = true := by
  cases hz : z d <;> simp [seed, hz, hu]

/-- A finite source-monotone labelling has one of the n+1 source-cut patterns. -/
theorem exists_flag [Finite Y] {E : Y → S} {r : Y → L}
    (hr : ∀ d e, E d ≤ E e → r d ≤ r e) :
    ∃ a : Option Y, ∀ d, flag E a d = true ↔ r d = ⊥ := by
  classical
  by_cases hb : ∃ d, r d = ⊥
  · let Z := {d : Y // r d = ⊥}
    have : Nonempty Z := ⟨⟨hb.choose, hb.choose_spec⟩⟩
    obtain ⟨a, ha⟩ := Finite.exists_max (fun d : Z => E d.1)
    refine ⟨some a.1, fun d => ?_⟩
    simp only [flag, decide_eq_true_eq]
    constructor
    · intro hd
      exact le_bot_iff.mp ((hr d a.1 hd).trans_eq a.2)
    · intro hd
      exact ha ⟨d, hd⟩
  · refine ⟨none, fun d => ?_⟩
    simp only [flag, Bool.false_eq_true, false_iff]
    exact fun hd => hb ⟨d, hd⟩

variable [Fintype X] [Fintype Y] [OrderBot S]

/-- Passing an order-closure check forces its chosen Boolean flags to be a
source cut. Hence replacing arbitrary flags by cuts loses no passing branch. -/
theorem flag_of_check {E : Y → S} {embed : X → Y} {p : X → L}
    {u : L} (hu : u ≠ ⊥) {z : Y → Bool}
    (h : Propagation.Check E embed p (seed u z) u) :
    ∃ a : Option Y, flag E a = z := by
  obtain ⟨r, hr, _, hcap, _⟩ := Propagation.check_iff.mp h
  obtain ⟨a, ha⟩ := exists_flag hr
  refine ⟨a, funext fun d => Bool.eq_iff_iff.mpr ?_⟩
  have hb : r d = ⊥ ↔ seed u z d = ⊥ := by
    have he : min (r d) u = ⊥ ↔ min (seed u z d) u = ⊥ := by rw [hcap d]
    simpa only [min_eq_bot, hu, or_false] using he
  exact (ha d).trans (hb.trans (seed_eq_bot hu z d))

end BottomCut

section Semantic

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ : Finset ι × ℕ}

noncomputable local instance : Fintype (D.below BJ) := Fintype.ofFinite _

/-- Exact bottom-cap test with source cuts rather than arbitrary flags.
The complete controller disjunction and every block condition are retained. -/
theorem bottom_lift_iff_exists_cut (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c₀ : Controller D BJ) {X : Type*} [Fintype X] {embed : X → D.below BJ}
    {p : X → ExtOrd} {q : D.below BJ → ExtOrd} (hp : ∀ x, SelfVis BJ.2 (p x)) :
    HasLift (sem := sem) embed p q ⊥ ↔
      ∃ c : Controller D BJ, ∃ a : Option (D.below BJ),
        BottomPattern.Check (sem := sem) c (BottomCut.flag (c.row sem) a) embed p := by
  rw [bottom_lift_iff_exists_check hc hgrade c₀ hp]
  constructor
  · rintro ⟨c, z, hz⟩
    obtain ⟨a, ha⟩ := BottomCut.flag_of_check (ofOrd_ne_bot 1) hz.1
    exact ⟨c, a, ha.symm ▸ hz⟩
  · rintro ⟨c, a, ha⟩
    exact ⟨c, BottomCut.flag (c.row sem) a, ha⟩

/-- At a unique grade-one target, all cap-compatible lawful ambients have
the same lift-existence answer: the prescription's n+1 section-cut tests. -/
theorem lift_iff_fixed_cut_of_unique (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c : Controller D BJ) (hu : ∀ a : Controller D BJ, a = c)
    {X : Type*} [Fintype X] {embed : X → D.below BJ} {p : X → ExtOrd}
    {q : D.below BJ → ExtOrd} {γ : ExtOrd}
    (hq : RespectsSemanticsBelow sem BJ q) (hp : ∀ x, SelfVis BJ.2 (p x))
    (hγ : SelfVis BJ.2 γ)
    (hag : ∀ x, min (q (embed x)) γ = min (p x) γ) :
    HasLift (sem := sem) embed p q γ ↔
      ∃ a : Option (D.below BJ),
        BottomPattern.Check (sem := sem) c (BottomCut.flag (c.row sem) a) embed p := by
  have he : HasLift (sem := sem) embed p q γ ↔ HasLift (sem := sem) embed p q ⊥ := by
    rw [lift_iff_section_of_unique hc hgrade c hu hq hγ hag,
      lift_iff_section_of_unique hc hgrade c hu hq (selfVis_bot _) (by simp)]
  rw [he, bottom_lift_iff_exists_cut hc hgrade c hp]
  constructor
  · rintro ⟨b, a, ha⟩
    exact ⟨a, hu b ▸ ha⟩
  · rintro ⟨a, ha⟩
    exact ⟨c, a, ha⟩

end Semantic

namespace Executable.Data

variable {X Y C : Type*} [Fintype X] [Fintype Y] [Fintype C] [DecidableEq Y]

/-- Only the n+1 initial-segment bottom patterns are needed. The positive
branch is unchanged; the external bottom cap is never replaced by the seed. -/
def cutLiftCheck (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) : Bool :=
  if γ = 0 then
    decide (∃ c, ∃ a : Option Y,
      Propagation.Check (T.source c) embed p (seed (BottomCut.flag (T.source c) a)) 1 ∧
        T.Blocks (seed (BottomCut.flag (T.source c) a)))
  else decide (∃ c, Propagation.Check (T.source c) embed p q γ)

/-- Equality holds for all raw finite data, not merely semantically lawful
inputs. The old nested block tests are transported without changing flags. -/
theorem cutLiftCheck_eq
    (T : Data Y C) (embed : X → Y) (p : X → ℕ) (q : Y → ℕ) (γ : ℕ) :
    T.cutLiftCheck embed p q γ = T.liftCheck embed p q γ := by
  rw [← fastLiftCheck_eq]
  unfold cutLiftCheck fastLiftCheck
  by_cases hγ : γ = 0
  · simp only [hγ, ↓reduceIte]
    congr 1
    apply propext
    constructor
    · rintro ⟨c, a, ha⟩
      exact ⟨c, BottomCut.flag (T.source c) a, ha⟩
    · rintro ⟨c, z, hz⟩
      obtain ⟨a, ha⟩ := BottomCut.flag_of_check (by decide : (1 : ℕ) ≠ ⊥) hz.1
      exact ⟨c, a, ha.symm ▸ hz⟩
  · simp only [hγ, ↓reduceIte]

/-- The universal checker with the same input domain, now using cut branches. -/
def cutUniversalCheck [DecidableEq X] {B : Type*} [Fintype B]
    (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) : Bool :=
  decide (∀ (q : Y → Fin (N + 1)), T.Respect (fun y => (q y).val) →
    ∀ (p : X → Fin (N + 1)), P.Respect (fun x => (p x).val) →
    ∀ (γ : Fin (N + 1)),
      (∀ x, min (q (embed x)).val γ.val = min (p x).val γ.val) →
      T.cutLiftCheck embed (fun x => (p x).val) (fun y => (q y).val) γ.val = true)

theorem cutUniversalCheck_eq [DecidableEq X]
    {B : Type*} [Fintype B] (P : Data X B) (T : Data Y C) (embed : X → Y) (N : ℕ) :
    cutUniversalCheck P T embed N = universalCheck P T embed N := by
  rw [← screenedCheck_eq]
  simp only [cutUniversalCheck, screenedCheck, cutLiftCheck_eq, fastLiftCheck_eq]

end Executable.Data

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.GradeOneCutExtension
section _Consolidated_010

/-! # Appending a source above the inherited inventory

Inherited cuts extend with the new occurrence nonbottom. If the new owner's
old block triples copy a source-maximal donor, their bottom implications add
no restriction on those cuts. The new all-bottom cut is also permitted.

The block table is an explicit hypothesis, not a constructed row or scheme.
This proves bottom-pattern preservation only: source witnesses, geometry,
availability, prescribed labels, and successor closure are not supplied.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting.BottomCut

variable {Y S : Type*} [LinearOrder S]

/-- The new occurrence is none; every old occurrence is retained by some. -/
def adjoin (E : Y → S) (κ : S) : Option Y → S
  | none => κ
  | some d => E d

/-- Extend flags without killing the new occurrence. -/
def extend (z : Y → Bool) : Option Y → Bool
  | none => false
  | some d => z d

theorem flag_adjoin_old (E : Y → S) (κ : S) (hκ : ∀ d, E d < κ) (a : Option Y) :
    flag (adjoin E κ) (a.map some) = extend (flag E a) := by
  funext d
  cases a with
  | none => cases d <;> rfl
  | some a =>
    cases d with
    | none => simp [flag, adjoin, extend, not_le_of_gt (hκ a)]
    | some d => rfl

theorem flag_adjoin_top (E : Y → S) (κ : S) (hκ : ∀ d, E d ≤ κ) :
    flag (adjoin E κ) (some none) = fun _ => true := by
  funext d
  cases d <;> simp [flag, adjoin, hκ]

/-- Nested block implications, written directly on the bottom flags. -/
def Closed (B : Y → Y → Y → Prop) (z : Y → Bool) : Prop :=
  ∀ c d e, B c d e → (z d = true ∨ z c = true) → (z e = true ∨ z c = true)

instance [Fintype Y] (B : Y → Y → Y → Prop) [∀ c d e, Decidable (B c d e)]
    (z : Y → Bool) : Decidable (Closed B z) :=
  inferInstanceAs (Decidable (∀ c d e, B c d e →
    (z d = true ∨ z c = true) → (z e = true ∨ z c = true)))

/-- Retain all old triples, copy a donor's old triples to the new owner,
and give the fresh occurrence its own block. No cross-block triple is added. -/
def donorBlocks (B : Y → Y → Y → Prop) (t : Y) :
    Option Y → Option Y → Option Y → Prop
  | some c, some d, some e => B c d e
  | none, some d, some e => B t d e
  | none, none, none => True
  | _, _, _ => False

instance (B : Y → Y → Y → Prop) [∀ c d e, Decidable (B c d e)]
    (t : Y) (c d e : Option Y) : Decidable (donorBlocks B t c d e) := by
  cases c <;> cases d <;> cases e <;> unfold donorBlocks <;> infer_instance

/-- If killing the donor kills all old occurrences, copying its blocks
introduces no additional bottom restriction when the new owner is nonbottom. -/
theorem closed_extend_iff (B : Y → Y → Y → Prop) (t : Y) (z : Y → Bool)
    (ht : z t = true → ∀ d, z d = true) :
    Closed (donorBlocks B t) (extend z) ↔ Closed B z := by
  constructor
  · intro h c d e hb hz
    exact h (some c) (some d) (some e) hb hz
  · intro h c d e hb hz
    cases c with
    | some c =>
      cases d <;> cases e <;> simp only [donorBlocks] at hb
      exact h _ _ _ hb hz
    | none =>
      cases d with
      | none => simp [extend] at hz
      | some d =>
        cases e with
        | none => exact False.elim hb
        | some e =>
          have hd : z d = true := by simpa [extend] using hz
          have he : z e = true := by
            rcases h t d e hb (Or.inl hd) with he | ht'
            · exact he
            · exact ht ht' e
          exact Or.inl he

/-- At a source-maximal donor, every inherited cut satisfies the needed
condition. The new source and copied blocks therefore preserve all old cuts. -/
theorem closed_adjoin_cut_iff (E : Y → S) (κ : S) (hκ : ∀ d, E d < κ)
    (B : Y → Y → Y → Prop) (t : Y) (ht : ∀ d, E d ≤ E t) (a : Option Y) :
    Closed (donorBlocks B t) (flag (adjoin E κ) (a.map some)) ↔
      Closed B (flag E a) := by
  rw [flag_adjoin_old E κ hκ]
  apply closed_extend_iff
  intro hz d
  cases a with
  | none => contradiction
  | some a =>
    simp only [flag, decide_eq_true_eq] at hz ⊢
    exact (ht d).trans hz

theorem closed_all_bottom (B : Y → Y → Y → Prop) : Closed B (fun _ => true) := by
  intro c d e _ _
  exact Or.inl rfl

theorem closed_adjoin_top (E : Y → S) (κ : S) (hκ : ∀ d, E d ≤ κ)
    (B : Y → Y → Y → Prop) (t : Y) :
    Closed (donorBlocks B t) (flag (adjoin E κ) (some none)) := by
  rw [flag_adjoin_top E κ hκ]
  exact closed_all_bottom _

/-- The Boolean predicate is exactly the executable check's nested blocks. -/
theorem blocks_seed_iff {C : Type*} (T : Executable.Data Y C) (z : Y → Bool) :
    T.Blocks (Executable.Data.seed z) ↔ Closed (fun c d e => (c, d, e) ∈ T.blocks) z := by
  simp only [Executable.Data.Blocks, Closed]
  have hs (d : Y) : Executable.Data.seed z d = 0 ↔ z d = true := by
    cases hz : z d <;> simp [Executable.Data.seed, hz]
  simp only [hs, Prod.forall]

end VaughtConjecture.Knight.FullRowLifting.BottomCut

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.GradeOneCutTrace
section _Consolidated_011

/-! # A structural criterion for all grade-one face lifts

With common full-row orders on the face and target, unrestricted lifting
is equivalent to source-order trace and extension of admissible bottom cuts.
Both conditions concern the source rows only: no section, lawful completion,
ambient, or output-label search is hidden in the structural criterion.

Unique full controllers supply common order. All actual nested block laws,
bottom sources, and distinct occurrences are retained. This is grade one
only, and is not a native identification of KVC's semantics.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd SharpWitnessComposition

namespace BottomCut

variable {Y S : Type*} [LinearOrder S]

/-- The binary seed of a source cut is source-monotone. -/
theorem seed_order (E : Y → S) (a : Option Y) (d e : Y) (hde : E d ≤ E e) :
    BottomPattern.seed (flag E a) d ≤ BottomPattern.seed (flag E a) e := by
  by_cases he : flag E a e = true
  · have hd : flag E a d = true := by
      cases a with
      | none => contradiction
      | some a =>
        simp only [flag, decide_eq_true_eq] at he ⊢
        exact hde.trans he
    simp [BottomPattern.seed, hd, he]
  · simp only [BottomPattern.seed, ite_eq_right he]
    split_ifs <;> simp

end BottomCut

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ}

noncomputable local instance (J : Finset ι × ℕ) : Fintype (D.below J) := Fintype.ofFinite _

namespace BottomCut

/-- Admissible source cuts satisfy every nested block implication and kill
every bottom source. This definition has no semantic existence hypothesis. -/
def Admissible (c : Controller D BJ) (a : Option (D.below BJ)) : Prop :=
  BottomPattern.Compatible sem (flag (c.row sem) a) ∧
    ∀ d, c.row sem d = ⊥ → flag (c.row sem) a d = true

/-- Every admissible cut has a canonical lawful binary labelling. -/
theorem seed_respects (hc : sem.IsConsistent) (hgrade : BJ.2 = 1)
    (c : Controller D BJ) (a : Option (D.below BJ))
    (ha : Admissible (sem := sem) c a) :
    RespectsSemanticsBelow sem BJ (BottomPattern.seed (flag (c.row sem) a)) := by
  apply respects_of_order_and_blocks hc hgrade c
  · intro d
    rw [hgrade]
    exact BottomPattern.seed_visible _ d
  · exact seed_order _ a
  · intro d hd
    exact (BottomPattern.seed_eq_bot _ d).mpr (ha.2 d hd)
  · exact (BottomPattern.compatible_iff _).mp ha.1

/-- A common row order identifies every lawful labelling's bottom pattern
with an admissible cut, including bottom sources and all block conditions. -/
theorem admissible_of_respects (hgrade : BJ.2 = 1) {c : Controller D BJ}
    (H : CommonOrder (sem := sem) c) {p : D.below BJ → ExtOrd}
    (hp : RespectsSemanticsBelow sem BJ p) :
    ∃ a, Admissible (sem := sem) c a ∧
      ∀ d, flag (c.row sem) a d = true ↔ p d = ⊥ := by
  obtain ⟨hord, hbot⟩ := H.of_respects hgrade hp
  obtain ⟨a, ha⟩ := exists_flag hord
  refine ⟨a, ⟨?_, fun d hd => (ha d).mpr (hbot d hd)⟩, ha⟩
  apply (BottomPattern.compatible_iff _).mpr
  apply rowBlockBottom_of_same_pattern (rowBlockBottom_of_respects hp)
  intro d
  exact (BottomPattern.seed_eq_bot _ d).trans (ha d)

end BottomCut

/-- Every admissible source cut on the face extends to an admissible cut
of the target, with the same bottom flags at every actual face occurrence. -/
def CutTrace (h : GradedLe CI BJ) (b : Controller D CI) (c : Controller D BJ) : Prop :=
  ∀ a : Option (D.below CI), BottomCut.Admissible (sem := sem) b a →
    ∃ t : Option (D.below BJ), BottomCut.Admissible (sem := sem) c t ∧
      ∀ d, BottomCut.flag (c.row sem) t (CellScheme.below.mono h d) =
        BottomCut.flag (b.row sem) a d

/-- Source-order trace and finite cut extension construct a section of
every lawful prescribed face. No section or ambient is an input hypothesis. -/
theorem section_of_cutTrace (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    {b : Controller D CI} {c : Controller D BJ}
    (Hb : CommonOrder (sem := sem) b) (Ht : RowTrace (sem := sem) h b c)
    (Hz : CutTrace (sem := sem) h b c)
    {p : D.below CI → ExtOrd} (hp : RespectsSemanticsBelow sem CI p) :
    ∃ s, RespectsSemanticsBelow sem BJ s ∧
      ∀ d, s (CellScheme.below.mono h d) = p d := by
  obtain ⟨a, ha, hpa⟩ := BottomCut.admissible_of_respects hface Hb hp
  obtain ⟨t, ht, hta⟩ := Hz a ha
  obtain ⟨hpo, hpb⟩ := Hb.of_respects hface hp
  have hv : ∀ d, SelfVis 1 (p d) := by
    intro d
    have hh : SelfVis (D.grade d.1) (p d) := (hp.orderly d).symm
    rwa [grade_eq_one hface d] at hh
  have hm : ∀ d, BottomCut.flag (c.row sem) t (CellScheme.below.mono h d) = true ↔
      p d = ⊥ := by
    intro d
    rw [hta d]
    exact hpa d
  have hcheck : BottomPattern.Check (sem := sem) c (BottomCut.flag (c.row sem) t)
      (CellScheme.below.mono h) p := by
    refine ⟨Propagation.check_of_compatible_order ?_ (BottomCut.seed_order _ t) ?_ ?_ ?_, ht.1⟩
    · exact fun d e hde => hpo d e (Ht.order d e hde)
    · exact fun d hd => hpb d (Ht.bottom d hd)
    · intro d hd
      exact (BottomPattern.seed_eq_bot _ d).mpr (ht.2 d hd)
    · intro d
      exact (BottomPattern.seed_cap hv hm d).symm
  obtain ⟨hr, _, he⟩ := least_bottom_lift_of_check hc htarget
    (by simpa only [htarget] using hv) c _ hcheck (fun _ => ⊥)
  exact ⟨_, hr, he⟩

/-- Any all-face section theorem forces the source trace: use the face's
own lawful row as the prescription and read its section in the target order. -/
theorem rowTrace_of_sections (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (htarget : BJ.2 = 1) (b : Controller D CI) {c : Controller D BJ}
    (Hc : CommonOrder (sem := sem) c)
    (hs : ∀ p : D.below CI → ExtOrd, RespectsSemanticsBelow sem CI p →
      ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ d, s (CellScheme.below.mono h d) = p d) :
    RowTrace (sem := sem) h b c := by
  obtain ⟨s, hs, he⟩ := hs (b.row sem) (b.row_respects hc)
  obtain ⟨ho, hb⟩ := Hc.of_respects htarget hs
  refine ⟨?_, ?_⟩
  · intro d e hde
    rw [← he d, ← he e]
    exact ho _ _ hde
  · intro d hd
    rw [← he d]
    exact hb _ hd

/-- The binary seed of each admissible face cut makes cut extension
necessary for any all-face section theorem. -/
theorem cutTrace_of_sections (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1) (b : Controller D CI)
    {c : Controller D BJ} (Hc : CommonOrder (sem := sem) c)
    (hs : ∀ p : D.below CI → ExtOrd, RespectsSemanticsBelow sem CI p →
      ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ d, s (CellScheme.below.mono h d) = p d) :
    CutTrace (sem := sem) h b c := by
  intro a ha
  obtain ⟨s, hs, he⟩ := hs _ (BottomCut.seed_respects hc hface b a ha)
  obtain ⟨t, ht, hst⟩ := BottomCut.admissible_of_respects htarget Hc hs
  refine ⟨t, ht, fun d => Bool.eq_iff_iff.mpr ?_⟩
  rw [hst, he d]
  exact BottomPattern.seed_eq_bot _ d

/-- Exact structural characterization of arbitrary sections under common
full-row orders. CutTrace quantifies only over finite source-cut indices. -/
theorem sections_iff_traces (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    {b : Controller D CI} {c : Controller D BJ}
    (Hb : CommonOrder (sem := sem) b) (Hc : CommonOrder (sem := sem) c) :
    (∀ p : D.below CI → ExtOrd, RespectsSemanticsBelow sem CI p →
      ∃ s, RespectsSemanticsBelow sem BJ s ∧ ∀ d, s (CellScheme.below.mono h d) = p d) ↔
      RowTrace (sem := sem) h b c ∧ CutTrace (sem := sem) h b c := by
  constructor
  · intro hs
    exact ⟨rowTrace_of_sections hc h htarget b Hc hs,
      cutTrace_of_sections hc h hface htarget b Hc hs⟩
  · rintro ⟨Ht, Hz⟩ p hp
    exact section_of_cutTrace hc h hface htarget Hb Ht Hz hp

/-- Under unique full controllers, the entire all-ordinal lifting clause
is equivalent to source-order trace and finite admissible-cut extension. -/
theorem liftsAt_iff_traces_of_unique (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ)
    (hb : ∀ b' : Controller D CI, b' = b) (hc' : ∀ c' : Controller D BJ, c' = c) :
    LiftsAt sem h ↔ RowTrace (sem := sem) h b c ∧ CutTrace (sem := sem) h b c := by
  rw [liftsAt_iff_sections_of_unique hc h htarget c hc']
  exact sections_iff_traces hc h hface htarget
    (commonOrder_of_unique b hb) (commonOrder_of_unique c hc')

/-- A missing admissible cut gives an explicit lawful binary prescribed
face with no section, not merely a rejected proposed witness. -/
theorem no_section_of_missing_cut (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1) (b : Controller D CI)
    {c : Controller D BJ} (Hc : CommonOrder (sem := sem) c)
    (a : Option (D.below CI)) (ha : BottomCut.Admissible (sem := sem) b a)
    (hmiss : ¬ ∃ t : Option (D.below BJ), BottomCut.Admissible (sem := sem) c t ∧
      ∀ d, BottomCut.flag (c.row sem) t (CellScheme.below.mono h d) =
        BottomCut.flag (b.row sem) a d) :
    RespectsSemanticsBelow sem CI (BottomPattern.seed (BottomCut.flag (b.row sem) a)) ∧
      ¬ ∃ s, RespectsSemanticsBelow sem BJ s ∧
        ∀ d, s (CellScheme.below.mono h d) =
          BottomPattern.seed (BottomCut.flag (b.row sem) a) d := by
  refine ⟨BottomCut.seed_respects hc hface b a ha, ?_⟩
  rintro ⟨s, hs, he⟩
  obtain ⟨t, ht, hst⟩ := BottomCut.admissible_of_respects htarget Hc hs
  apply hmiss
  refine ⟨t, ht, fun d => Bool.eq_iff_iff.mpr ?_⟩
  rw [hst, he d]
  exact BottomPattern.seed_eq_bot _ d

/-- Source traces compose along literal lower-domain inclusions. -/
theorem RowTrace.comp {AJ : Finset ι × ℕ} {h : GradedLe AJ CI} {h' : GradedLe CI BJ}
    {a : Controller D AJ} {b : Controller D CI} {c : Controller D BJ}
    (H : RowTrace (sem := sem) h a b) (H' : RowTrace (sem := sem) h' b c) :
    RowTrace (sem := sem) ⟨h.1.trans h'.1, h.2.trans h'.2⟩ a c where
  order d e hd := H.order d e (H'.order _ _ hd)
  bottom d hd := H.bottom d (H'.bottom _ hd)

/-- Cut-extension certificates compose; no faithful transformations are
composed, and every intermediate bottom flag is retained exactly. -/
theorem CutTrace.comp {AJ : Finset ι × ℕ} {h : GradedLe AJ CI} {h' : GradedLe CI BJ}
    {a : Controller D AJ} {b : Controller D CI} {c : Controller D BJ}
    (H : CutTrace (sem := sem) h a b) (H' : CutTrace (sem := sem) h' b c) :
    CutTrace (sem := sem) ⟨h.1.trans h'.1, h.2.trans h'.2⟩ a c := by
  intro x hx
  obtain ⟨y, hy, hxy⟩ := H x hx
  obtain ⟨z, hz, hyz⟩ := H' y hy
  exact ⟨z, hz, fun d => (hyz (CellScheme.below.mono h d)).trans (hxy d)⟩

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.GradeOneCutGraph
section _Consolidated_012

/-! # Unary implication graphs for grade-one bottom cuts

In a fixed source order, the guarded block implication
`bottom d → bottom e ∨ bottom c` is unary: it forces bottom at the
source-smaller of c and e. Together with downward source-order edges,
these implications describe exactly the admissible bottom cuts.

Extension is possible exactly when reachability from the required bottom
occurrences does not reach a protected nonbottom occurrence. A retraction
of the new implication graph into the old reachability relation proves
preservation, without assuming sections or choosing ordinal output labels.

These are grade-one structural results. A source/block table must still
be identified with the actual consistent semantics before the semantic
corollary applies. No new geometry or general successor is constructed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd

namespace CutGraph

variable {X Y S : Type*} [LinearOrder S]

/-- Select an occurrence, not a quotient source class. -/
def lower (E : Y → S) (c e : Y) : Y := if E c ≤ E e then c else e

theorem lower_le_left (E : Y → S) (c e : Y) : E (lower E c e) ≤ E c := by
  unfold lower
  split_ifs with h
  · exact le_rfl
  · exact le_of_lt (lt_of_not_ge h)

theorem lower_le_right (E : Y → S) (c e : Y) : E (lower E c e) ≤ E e := by
  unfold lower
  split_ifs with h
  · exact h
  · exact le_rfl

/-- Downward source propagation and one unary edge per actual block triple. -/
def Edge (E : Y → S) (B : Y → Y → Y → Prop) (d e : Y) : Prop :=
  E e ≤ E d ∨ ∃ c f, B c d f ∧ e = lower E c f

/-- Bottom flags are downward closed in the full source order. -/
def Down (E : Y → S) (z : Y → Bool) : Prop :=
  ∀ d e, E e ≤ E d → z d = true → z e = true

/-- Closed under unary bottom implications. -/
def Closed (R : Y → Y → Prop) (z : Y → Bool) : Prop :=
  ∀ d e, R d e → z d = true → z e = true

/-- The guarded block laws become unary exactly, not merely sufficiently. -/
theorem closed_iff (E : Y → S) (B : Y → Y → Y → Prop) (z : Y → Bool) :
    Closed (Edge E B) z ↔ Down E z ∧ BottomCut.Closed B z := by
  constructor
  · intro h
    refine ⟨fun d e hd => h d e (Or.inl hd), ?_⟩
    intro c d e hb hz
    rcases hz with hd | hc
    · have hl := h d (lower E c e) (Or.inr ⟨c, e, hb, rfl⟩) hd
      unfold lower at hl
      split_ifs at hl with he
      · exact Or.inr hl
      · exact Or.inl hl
    · exact Or.inr hc
  · rintro ⟨hd, hb⟩ d e (he | ⟨c, f, hcf, rfl⟩) hz
    · exact hd d e he hz
    · rcases hb c d f hcf (Or.inl hz) with hf | hc
      · exact hd f _ (lower_le_right E c f) hf
      · exact hd c _ (lower_le_left E c f) hc

theorem flag_down (E : Y → S) (a : Option Y) : Down E (BottomCut.flag E a) := by
  intro d e he hd
  cases a with
  | none => contradiction
  | some a =>
    simp only [BottomCut.flag, decide_eq_true_eq] at hd ⊢
    exact he.trans hd

/-- The least implication-closed set containing the mandatory bottom seeds. -/
def Forced (R : Y → Y → Prop) (Z : Y → Prop) (e : Y) : Prop :=
  ∃ d, Z d ∧ Relation.ReflTransGen R d e

theorem forced_self {R : Y → Y → Prop} {Z : Y → Prop} {d : Y} (hd : Z d) :
    Forced R Z d := ⟨d, hd, .refl⟩

theorem forced_step {R : Y → Y → Prop} {Z : Y → Prop} {d e : Y}
    (hd : Forced R Z d) (hde : R d e) : Forced R Z e := by
  obtain ⟨a, ha, had⟩ := hd
  exact ⟨a, ha, had.tail hde⟩

theorem Closed.reachable {R : Y → Y → Prop} {z : Y → Bool}
    (h : Closed R z) {d e : Y} (hde : Relation.ReflTransGen R d e)
    (hd : z d = true) : z e = true := by
  induction hde with
  | refl => exact hd
  | tail _ he ih => exact h _ _ he ih

theorem forced_le {R : Y → Y → Prop} {Z : Y → Prop} {z : Y → Bool}
    (h : Closed R z) (hZ : ∀ d, Z d → z d = true) {e : Y}
    (he : Forced R Z e) : z e = true := by
  obtain ⟨d, hd, hde⟩ := he
  exact h.reachable hde (hZ d hd)

variable [OrderBot S]

/-- Required bottom sources and literal protected bottom occurrences. -/
def Seeds (E : Y → S) (embed : X → Y) (z : X → Bool) (d : Y) : Prop :=
  E d = ⊥ ∨ ∃ x, embed x = d ∧ z x = true

/-- Raw admissibility retains both block laws and bottom-source obligations. -/
def Admissible (E : Y → S) (B : Y → Y → Y → Prop) (a : Option Y) : Prop :=
  BottomCut.Closed B (BottomCut.flag E a) ∧
    ∀ d, E d = ⊥ → BottomCut.flag E a d = true

omit [OrderBot S] in
/-- Every downward Boolean pattern on a finite source inventory is an
actual source cut; no distinct occurrences are identified. -/
theorem exists_cut [Finite Y] {E : Y → S} {z : Y → Bool} (hz : Down E z) :
    ∃ a : Option Y, BottomCut.flag E a = z := by
  have ho : ∀ d e, E d ≤ E e → BottomPattern.seed z d ≤ BottomPattern.seed z e := by
    intro d e hde
    by_cases he : z e = true
    · have hd := hz e d hde he
      simp [BottomPattern.seed, hd, he]
    · simp only [BottomPattern.seed, ite_eq_right he]
      split_ifs <;> simp
  obtain ⟨a, ha⟩ := BottomCut.exists_flag ho
  exact ⟨a, funext fun d => Bool.eq_iff_iff.mpr
    ((ha d).trans (BottomPattern.seed_eq_bot z d))⟩

/-- Exact extension test: no forced bottom may leak into a protected
nonbottom occurrence. Reachability includes bottom-source seeds. -/
theorem extension_iff [Finite Y] (E : Y → S) (B : Y → Y → Y → Prop)
    (embed : X → Y) (z : X → Bool) :
    (∃ a, Admissible E B a ∧ ∀ x, BottomCut.flag E a (embed x) = z x) ↔
      ∀ x, Forced (Edge E B) (Seeds E embed z) (embed x) → z x = true := by
  constructor
  · rintro ⟨a, ha, he⟩ x hx
    rw [← he x]
    apply forced_le ((closed_iff E B _).mpr ⟨flag_down E a, ha.1⟩) ?_ hx
    intro d hd
    rcases hd with hb | ⟨x, rfl, hz⟩
    · exact ha.2 d hb
    · exact (he x).trans hz
  · intro h
    classical
    let w : Y → Bool := fun d => decide (Forced (Edge E B) (Seeds E embed z) d)
    have hw : Closed (Edge E B) w := by
      intro d e hde hd
      exact decide_eq_true (forced_step (of_decide_eq_true hd) hde)
    obtain ⟨a, ha⟩ := exists_cut ((closed_iff E B w).mp hw).1
    refine ⟨a, ⟨?_, ?_⟩, ?_⟩
    · rw [ha]
      exact ((closed_iff E B w).mp hw).2
    · intro d hd
      rw [ha]
      exact decide_eq_true (forced_self (Or.inl hd))
    · intro x
      rw [ha]
      apply Bool.eq_iff_iff.mpr
      change decide (Forced (Edge E B) (Seeds E embed z) (embed x)) = true ↔ z x = true
      rw [decide_eq_true_eq]
      exact ⟨h x, fun hx => forced_self (Or.inr ⟨x, rfl, hx⟩)⟩

variable {T : Type*} [LinearOrder T] [OrderBot T]

/-- A graph retraction preserves every admissible old cut. New edges may
map to multi-step old implications; semantic section existence is not assumed. -/
theorem extension_of_retraction [Finite Y]
    (E : X → T) (F : Y → S) (B : X → X → X → Prop) (C : Y → Y → Y → Prop)
    (embed : X → Y) (π : Y → X) (hπ : ∀ x, π (embed x) = x)
    (hEdge : ∀ d e, Edge F C d e → Relation.ReflTransGen (Edge E B) (π d) (π e))
    (hBot : ∀ d, F d = ⊥ → E (π d) = ⊥)
    (a : Option X) (ha : Admissible E B a) :
    ∃ t, Admissible F C t ∧ ∀ x, BottomCut.flag F t (embed x) = BottomCut.flag E a x := by
  apply (extension_iff F C embed (BottomCut.flag E a)).mpr
  have ho := (closed_iff E B _).mpr ⟨flag_down E a, ha.1⟩
  have hn : Closed (Edge F C) (fun d => BottomCut.flag E a (π d)) :=
    fun d e hd => ho.reachable (hEdge d e hd)
  intro x hx
  have hh := forced_le hn (fun d hd => ?_) hx
  · simpa only [hπ] using hh
  · rcases hd with hb | ⟨x, rfl, hz⟩
    · exact ha.2 _ (hBot d hb)
    · simpa only [hπ] using hz

/-- Graph retractions compose at the implication level. This transports
paths, not faithful transformations. -/
theorem map_reachable {U V : Type*} {R : U → U → Prop} {R' : V → V → Prop}
    (π : U → V) (hπ : ∀ d e, R d e → Relation.ReflTransGen R' (π d) (π e))
    {d e : U} (h : Relation.ReflTransGen R d e) :
    Relation.ReflTransGen R' (π d) (π e) := by
  induction h with
  | refl => exact .refl
  | tail _ he ih => exact ih.trans (hπ _ _ he)

end CutGraph

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.GradeOneGraphConservativity
section _Consolidated_013

/-! # Exact preservation by no new inherited bottom consequences

Every admissible inherited cut extends if and only if the target graph
has no new bottom consequences on inherited occurrences. Consequences
are computed from bottom sources and optionally one assumed bottom
occurrence. The no-assumption case is essential.

Unlike the sufficient graph-retraction rule, this is an exact criterion
and requires no choice of a donor for each new occurrence. It composes
under literal occurrence maps. These are finite source/block statements,
not a construction of consistent rows or a uniform successor theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting.CutGraph

variable {X Y S T : Type*} [LinearOrder S] [OrderBot S] [LinearOrder T] [OrderBot T]

/-- Bottom consequences with zero or one assumed bottom occurrence, always
including consequences of actual bottom sources. -/
def Rooted (E : X → S) (B : X → X → X → Prop) (a : Option X) (d : X) : Prop :=
  Forced (Edge E B) (fun e => E e = ⊥ ∨ a = some e) d

theorem rooted_self (E : X → S) (B : X → X → X → Prop) (d : X) :
    Rooted E B (some d) d := forced_self (Or.inr rfl)

/-- Every admissible bottom pattern obeys these rooted consequences. -/
theorem rooted_le {E : X → S} {B : X → X → X → Prop} {z : X → Bool}
    (hz : Closed (Edge E B) z) (hbot : ∀ d, E d = ⊥ → z d = true)
    {a : Option X} (ha : ∀ d, a = some d → z d = true)
    {d : X} (hd : Rooted E B a d) : z d = true := by
  apply forced_le hz ?_ hd
  intro e he
  exact he.elim (hbot e) (ha e)

/-- The complete set of rooted consequences is itself an admissible cut.
This gives the separating test pattern used in the necessity proof. -/
theorem rooted_cut [Finite X] (E : X → S) (B : X → X → X → Prop) (a : Option X) :
    ∃ b, Admissible E B b ∧ ∀ d, BottomCut.flag E b d = true ↔ Rooted E B a d := by
  classical
  let z : X → Bool := fun d => decide (Rooted E B a d)
  have hz : Closed (Edge E B) z := by
    intro d e he hd
    exact decide_eq_true (forced_step (of_decide_eq_true hd) he)
  obtain ⟨b, hb⟩ := exists_cut ((closed_iff E B z).mp hz).1
  refine ⟨b, ⟨?_, ?_⟩, ?_⟩
  · rw [hb]
    exact ((closed_iff E B z).mp hz).2
  · intro d hd
    rw [hb]
    exact decide_eq_true (forced_self (Or.inl hd))
  · intro d
    rw [hb]
    change decide (Rooted E B a d) = true ↔ Rooted E B a d
    exact ⟨of_decide_eq_true, decide_eq_true⟩

/-- Reflection of all inherited bottom consequences. The root `none`
tests mandatory bottom-source consequences, not an assumed bottom label. -/
def Conservative (E : X → S) (F : Y → T)
    (B : X → X → X → Prop) (C : Y → Y → Y → Prop) (embed : X → Y) : Prop :=
  ∀ (a : Option X) (d : X), Rooted F C (a.map embed) (embed d) → Rooted E B a d

/-- No new inherited consequence is exactly extension of every admissible
old cut. There is no graph-retraction or semantic-section hypothesis. -/
theorem allCuts_iff_conservative [Finite X] [Finite Y]
    (E : X → S) (F : Y → T) (B : X → X → X → Prop) (C : Y → Y → Y → Prop)
    (embed : X → Y) :
    (∀ a, Admissible E B a →
      ∃ b, Admissible F C b ∧ ∀ d, BottomCut.flag F b (embed d) = BottomCut.flag E a d) ↔
      Conservative E F B C embed := by
  constructor
  · intro hext a d hd
    obtain ⟨b, hb, hpat⟩ := rooted_cut E B a
    obtain ⟨t, ht, he⟩ := hext b hb
    have hclosed := (closed_iff F C _).mpr ⟨flag_down F t, ht.1⟩
    have hflag : BottomCut.flag F t (embed d) = true := by
      apply rooted_le hclosed ht.2 ?_ hd
      intro e heq
      cases a with
      | none => cases heq
      | some a =>
        have he' : embed a = e := Option.some.inj heq
        subst e
        rw [he a]
        exact (hpat a).mpr (rooted_self E B a)
    exact (hpat d).mp ((he d).symm.trans hflag)
  · intro h a ha
    apply (extension_iff F C embed (BottomCut.flag E a)).mpr
    have hclosed := (closed_iff E B _).mpr ⟨flag_down E a, ha.1⟩
    intro d hd
    obtain ⟨e, he, hed⟩ := hd
    rcases he with he | ⟨x, rfl, hx⟩
    · have hr : Rooted F C none (embed d) := ⟨e, Or.inl he, hed⟩
      apply rooted_le (a := none) hclosed ha.2 ?_ (h none d hr)
      intro e he
      cases he
    · have hr : Rooted F C (some (embed x)) (embed d) :=
        ⟨embed x, Or.inr rfl, hed⟩
      apply rooted_le hclosed ha.2 ?_ (h (some x) d hr)
      intro e he
      have he' : x = e := Option.some.inj he
      exact he' ▸ hx

/-- The earlier graph-retraction rule implies the exact condition, with
no finiteness needed for this implication. -/
theorem conservative_of_retraction
    (E : X → S) (F : Y → T) (B : X → X → X → Prop) (C : Y → Y → Y → Prop)
    (embed : X → Y) (π : Y → X) (hπ : ∀ d, π (embed d) = d)
    (hEdge : ∀ d e, Edge F C d e → Relation.ReflTransGen (Edge E B) (π d) (π e))
    (hBot : ∀ d, F d = ⊥ → E (π d) = ⊥) : Conservative E F B C embed := by
  intro a d hd
  obtain ⟨e, he, hed⟩ := hd
  have hp := map_reachable π hEdge hed
  rw [hπ] at hp
  refine ⟨π e, ?_, hp⟩
  rcases he with he | he
  · exact Or.inl (hBot e he)
  · cases a with
    | none => cases he
    | some a =>
      have he' : embed a = e := Option.some.inj he
      rw [← he', hπ]
      exact Or.inr rfl

/-- Consequence reflection composes, independently of any chosen retraction. -/
theorem Conservative.comp {Z U : Type*} [LinearOrder U] [OrderBot U]
    {E : X → S} {F : Y → T} {G : Z → U}
    {B : X → X → X → Prop} {C : Y → Y → Y → Prop} {H : Z → Z → Z → Prop}
    {i : X → Y} {j : Y → Z} (hi : Conservative E F B C i)
    (hj : Conservative F G C H j) : Conservative E G B H (j ∘ i) := by
  intro a d hd
  apply hi a d
  apply hj (a.map i) (i d)
  simpa only [Option.map_map, Function.comp_apply] using hd

end VaughtConjecture.Knight.FullRowLifting.CutGraph

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.GradeOneGraphPreservation
section _Consolidated_014

/-! # Semantic grade-one preservation from implication graphs

The block relation is extracted from every actual nested row and its lower
domain. A retraction fixing the protected occurrences, preserving bottom
sources, and sending target edges to face paths supplies the cut trace.
With source-order trace and unique full controllers this gives every
original-cap lift of every lawful face, not just an installed display.

The graph retraction is a sufficient structural test, not a necessary
condition or a proof that a particular proposed graft satisfies it.
Consistency and the literal source equations are still required. No
grade-two, request-service, or uniform successor claim is made.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ}

namespace CutGraph

/-- All block triples on the actual target lower domain. Nested occurrences
are included by their own cell maps, not identified by source equality. -/
def blocks (sem : Semantics D) (c d e : D.below BJ) : Prop :=
  ∃ (d' e' : D.below (D.cell c.1)),
    CellScheme.below.incl c d' = d ∧ CellScheme.below.incl c e' = e ∧
      blockFloor (sem.E c.1 d') = blockFloor (sem.E c.1 e')

theorem compatible_iff_closed (z : D.below BJ → Bool) :
    BottomPattern.Compatible sem z ↔ BottomCut.Closed (blocks sem) z := by
  constructor
  · intro h c d e hb hz
    obtain ⟨d', e', rfl, rfl, he⟩ := hb
    exact h c d' e' he hz
  · intro h c d e he hz
    exact h c _ _ ⟨d, e, rfl, rfl, he⟩ hz

/-- The raw graph's admissibility is the previously proved semantic
cut criterion with exactly the same flags and bottom-source obligations. -/
theorem admissible_iff (c : Controller D BJ) (a : Option (D.below BJ)) :
    BottomCut.Admissible (sem := sem) c a ↔ Admissible (c.row sem) (blocks sem) a := by
  exact and_congr (compatible_iff_closed _) Iff.rfl

/-- No ordinal-label or table-witness search occurs in this exact cut test. -/
theorem cutTrace_iff_reachability (h : GradedLe CI BJ)
    (b : Controller D CI) (c : Controller D BJ) :
    CutTrace (sem := sem) h b c ↔
      ∀ a, BottomCut.Admissible (sem := sem) b a → ∀ x,
        Forced (Edge (c.row sem) (blocks sem))
          (Seeds (c.row sem) (CellScheme.below.mono h) (BottomCut.flag (b.row sem) a))
          (CellScheme.below.mono h x) → BottomCut.flag (b.row sem) a x = true := by
  unfold CutTrace
  simp only [admissible_iff c]
  exact forall_congr' fun a => imp_congr_right fun _ =>
    extension_iff (c.row sem) (blocks sem) _ _

/-- A purely source/graph retraction constructs the cut trace for every
admissible protected face pattern. -/
theorem cutTrace_of_retraction (h : GradedLe CI BJ)
    (b : Controller D CI) (c : Controller D BJ)
    (π : D.below BJ → D.below CI) (hπ : ∀ d, π (CellScheme.below.mono h d) = d)
    (hEdge : ∀ d e, Edge (c.row sem) (blocks sem) d e →
      Relation.ReflTransGen (Edge (b.row sem) (blocks sem)) (π d) (π e))
    (hBot : ∀ d, c.row sem d = ⊥ → b.row sem (π d) = ⊥) :
    CutTrace (sem := sem) h b c := by
  intro a ha
  obtain ⟨t, ht, he⟩ := extension_of_retraction (b.row sem) (c.row sem)
    (blocks sem) (blocks sem) (CellScheme.below.mono h) π hπ hEdge hBot a
      ((admissible_iff b a).mp ha)
  exact ⟨t, (admissible_iff c t).mpr ht, he⟩

/-- Every lawful face lifts against every compatible target-local ambient
at the original permitted cap. The inputs contain no section hypothesis. -/
theorem liftsAt_of_retraction (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ)
    (hb : ∀ b' : Controller D CI, b' = b) (hc' : ∀ c' : Controller D BJ, c' = c)
    (hTrace : RowTrace (sem := sem) h b c)
    (π : D.below BJ → D.below CI) (hπ : ∀ d, π (CellScheme.below.mono h d) = d)
    (hEdge : ∀ d e, Edge (c.row sem) (blocks sem) d e →
      Relation.ReflTransGen (Edge (b.row sem) (blocks sem)) (π d) (π e))
    (hBot : ∀ d, c.row sem d = ⊥ → b.row sem (π d) = ⊥) :
    LiftsAt sem h :=
  (liftsAt_iff_traces_of_unique hc h hface htarget b c hb hc').mpr
    ⟨hTrace, cutTrace_of_retraction h b c π hπ hEdge hBot⟩

end CutGraph

end VaughtConjecture.Knight.FullRowLifting

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.GradeOneConservativeLifting
section _Consolidated_015

/-! # Exact grade-one lifting from conservative bottom implications

Under consistency and unique grade-one full controllers, unrestricted
lifting is equivalent to source-order trace and reflection of inherited
rooted bottom consequences. The latter includes the no-assumption case
for mandatory bottom sources. There is no cut-extension, section, ambient
completion, or graph-retraction existence hypothesis in the criterion.

All block triples come from the actual semantic rows. The theorem does
not identify KVC's rows, construct geometry, or prove a successor theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.FullRowLifting.CutGraph

open AmalgamationPlan Transform Value ExtOrd

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  {sem : Semantics D} {BJ CI : Finset ι × ℕ}

/-- The exact source-graph condition, with every actual row block retained. -/
theorem cutTrace_iff_conservative (h : GradedLe CI BJ)
    (b : Controller D CI) (c : Controller D BJ) :
    CutTrace (sem := sem) h b c ↔
      Conservative (b.row sem) (c.row sem) (blocks sem) (blocks sem)
        (CellScheme.below.mono h) := by
  unfold CutTrace
  simp only [admissible_iff]
  exact allCuts_iff_conservative (b.row sem) (c.row sem) _ _ _

/-- All lawful face inputs and target-local ambients, at all permitted
original caps, are governed exactly by these two source-data predicates. -/
theorem liftsAt_iff_conservative (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ)
    (hb : ∀ b' : Controller D CI, b' = b) (hc' : ∀ c' : Controller D BJ, c' = c) :
    LiftsAt sem h ↔ RowTrace (sem := sem) h b c ∧
      Conservative (b.row sem) (c.row sem) (blocks sem) (blocks sem)
        (CellScheme.below.mono h) := by
  rw [liftsAt_iff_traces_of_unique hc h hface htarget b c hb hc',
    cutTrace_iff_conservative]

/-- A new rooted consequence supplies a lawful binary face with no section.
This is semantic impossibility, not failure of a chosen replay certificate. -/
theorem no_section_of_new_consequence (hc : sem.IsConsistent) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ) (Hc : CommonOrder (sem := sem) c)
    (hnew : ¬ Conservative (b.row sem) (c.row sem) (blocks sem) (blocks sem)
      (CellScheme.below.mono h)) :
    ∃ a : Option (D.below CI),
      RespectsSemanticsBelow sem CI (BottomPattern.seed (BottomCut.flag (b.row sem) a)) ∧
      ¬ ∃ s, RespectsSemanticsBelow sem BJ s ∧
        ∀ d, s (CellScheme.below.mono h d) =
          BottomPattern.seed (BottomCut.flag (b.row sem) a) d := by
  classical
  have hz : ¬ CutTrace (sem := sem) h b c :=
    fun hz => hnew ((cutTrace_iff_conservative h b c).mp hz)
  unfold CutTrace at hz
  push Not at hz
  obtain ⟨a, ha, hmiss⟩ := hz
  refine ⟨a, no_section_of_missing_cut hc h hface htarget b Hc a ha ?_⟩
  rintro ⟨t, ht, he⟩
  obtain ⟨d, hd⟩ := hmiss t ht
  exact hd (he d)

end VaughtConjecture.Knight.FullRowLifting.CutGraph

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.SeparatedGradeOne
section _Consolidated_016

/-! # Actual rows from a separated grade-one source profile

Grade-one rows are literal restrictions of one profile. Other rows are mute.
The profile is visible at grade one, monotone along same-grade availability
requests, and has at most one value in each source block. These are source
conditions, not assumptions of consistency, sections, or bountifulness.

Consistency and all inhabited grade-one lifts follow. The construction is
deliberately restricted: it does not preserve arbitrary pre-existing rows,
and it has no non-mute higher-grade controller.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SeparatedGradeOne

open AmalgamationPlan Transform Value ExtOrd FullRowLifting

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- The source data of the construction; cells are never quotiented by value. -/
structure Profile (D : CellScheme A) where
  source : Cell D → ExtOrd
  visible : ∀ d, SelfVis 1 (source d)
  separated : ∀ d e, blockFloor (source d) = blockFloor (source e) → source d = source e
  available : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 →
    source d ≤ source e

namespace Profile

variable (F : Profile D)

/-- All rows are actual functions: shared-profile restrictions at grade one,
and constant bottom at the other grades. -/
def rows : Semantics D where
  E c d := if D.grade c = 1 then F.source d.1 else ⊥
  orderly c d := by
    split_ifs with hc
    · have hd : D.grade d.1 = 1 := le_antisymm (hc ▸ d.2.2) (D.grade_pos d.1)
      simpa only [hd] using (F.visible d.1).symm
    · exact (selfVis_bot _).symm

@[simp] theorem row_one {c : Cell D} (hc : D.grade c = 1)
    (d : D.below (D.cell c)) : F.rows.E c d = F.source d.1 := by
  simp only [rows, hc, ↓reduceIte]

@[simp] theorem row_mute {c : Cell D} (hc : D.grade c ≠ 1)
    (d : D.below (D.cell c)) : F.rows.E c d = ⊥ := by
  simp only [rows, hc, ↓reduceIte]

/-- Joint consistency, including actual availability inside every owner's
lower domain, follows directly from the source profile. -/
theorem consistent : F.rows.IsConsistent := by
  intro c
  refine ⟨F.rows.orderly c, ?_, ?_⟩
  · intro d
    by_cases hc : D.grade c = 1
    · have hd : D.grade d.1 = 1 := le_antisymm (hc ▸ d.2.2) (D.grade_pos d.1)
      have ht := (TransformsTo.refl
        (grade := fun e : D.below (D.cell d.1) => D.grade e.1) (F.rows.E d.1)).cap
        (fun e => e.2.2.trans hd.le) (F.visible d.1)
      simpa only [rows, hc, hd, ↓reduceIte, CellScheme.below.incl] using ht
    · have ht := (TransformsTo.refl
        (grade := fun e : D.below (D.cell d.1) => D.grade e.1) (F.rows.E d.1)).cap
        (fun e => e.2.2) (selfVis_bot (D.grade d.1))
      simpa only [F.row_mute hc, min_bot_right] using ht
  · intro d e hs _
    refine ⟨e, rfl, ?_⟩
    by_cases hc : D.grade c = 1
    · rw [F.row_one hc, F.row_one hc]
      exact F.available d.1 e.1 hs
        (le_antisymm (hc ▸ d.2.2) (D.grade_pos d.1))
        (le_antisymm (hc ▸ e.2.2) (D.grade_pos e.1))
    · simp only [F.row_mute hc, le_refl]

variable {CI BJ : Finset ι × ℕ}

theorem controller_row (c : Controller D BJ) (hgrade : BJ.2 = 1) (d : D.below BJ) :
    c.row F.rows d = F.source d.1 :=
  F.row_one ((congrArg Prod.snd c.2).trans hgrade) _

/-- Every block implication is already downward in the common source order.
This is the property the failed agreement-cap tower does not supply. -/
theorem edge_le (hgrade : BJ.2 = 1) (c : Controller D BJ) (d e : D.below BJ)
    (h : CutGraph.Edge (c.row F.rows) (CutGraph.blocks F.rows) d e) :
    F.source e.1 ≤ F.source d.1 := by
  rcases h with h | ⟨b, f, hb, rfl⟩
  · simpa only [F.controller_row c hgrade] using h
  · obtain ⟨d', f', rfl, rfl, he⟩ := hb
    have hb : D.grade b.1 = 1 := le_antisymm (hgrade ▸ b.2.2) (D.grade_pos b.1)
    rw [F.row_one hb, F.row_one hb] at he
    have heq := F.separated d'.1 f'.1 he
    have hlow := CutGraph.lower_le_right (c.row F.rows) b (CellScheme.below.incl b f')
    rw [F.controller_row c hgrade, F.controller_row c hgrade] at hlow
    exact hlow.trans_eq heq.symm

/-- No target path creates a new bottom consequence at a protected occurrence. -/
theorem conservative (h : GradedLe CI BJ) (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ) :
    CutGraph.Conservative (b.row F.rows) (c.row F.rows)
      (CutGraph.blocks F.rows) (CutGraph.blocks F.rows) (CellScheme.below.mono h) := by
  intro a d hd
  obtain ⟨e, he, hed⟩ := hd
  have path_le : ∀ {u v : D.below BJ},
      Relation.ReflTransGen (CutGraph.Edge (c.row F.rows) (CutGraph.blocks F.rows)) u v →
      F.source v.1 ≤ F.source u.1 := by
    intro u v huv
    induction huv with
    | refl => exact le_rfl
    | tail _ hf ih => exact (F.edge_le htarget c _ _ hf).trans ih
  have hle : F.source d.1 ≤ F.source e.1 := path_le hed
  rcases he with he | he
  · have hed : b.row F.rows d = ⊥ := by
      rw [F.controller_row b hface]
      rw [F.controller_row c htarget] at he
      exact le_antisymm (he ▸ hle) bot_le
    exact CutGraph.forced_self (Or.inl hed)
  · cases a with
    | none => cases he
    | some a =>
      have hea : CellScheme.below.mono h a = e := Option.some.inj he
      subst e
      refine ⟨a, Or.inr rfl, .single (Or.inl ?_)⟩
      simpa only [F.controller_row b hface, CellScheme.below.mono_val] using hle

/-- All lawful grade-one face inputs lift against arbitrary target-local
ambients at every original cap, bottom and literal top included. -/
theorem liftsAt (hinj : Function.Injective D.cell) (h : GradedLe CI BJ)
    (hface : CI.2 = 1) (htarget : BJ.2 = 1)
    (b : Controller D CI) (c : Controller D BJ) : LiftsAt F.rows h := by
  apply (CutGraph.liftsAt_iff_conservative F.consistent h hface htarget b c
    (fun b' => Subtype.ext (hinj (b'.2.trans b.2.symm)))
    (fun c' => Subtype.ext (hinj (c'.2.trans c.2.symm)))).mpr
  refine ⟨rowTrace_of_restriction h b c ?_, F.conservative h hface htarget b c⟩
  intro d
  rw [F.controller_row c htarget, F.controller_row b hface]
  rfl

end Profile

end VaughtConjecture.Knight.SeparatedGradeOne

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.SeparatedGradeOneMute
section _Consolidated_017

/-! # Whole bountifulness of separated grade-one rows with mute higher rows

Mute labels are derived from locality, not imposed on the input. Restriction
to grade one and extension by bottom preserve respect in both directions.
Thus the constructed family is bountiful at every literal graded pair when
the carrier is complete and index-injective. The cap is never raised.

No higher-grade nonbottom request is served by this construction.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SeparatedGradeOne.Profile

open AmalgamationPlan Transform Value ExtOrd FullRowLifting

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
  (F : Profile D) {BJ : Finset ι × ℕ}

private theorem below_eta (d : D.below BJ) (h : GradedLe (D.cell d.1) BJ) :
    (⟨d.1, h⟩ : D.below BJ) = d := Subtype.ext rfl

/-- A mute owner's label is bottom in every lawful local input. -/
theorem mute_label {p : D.below BJ → ExtOrd} (hp : RespectsSemanticsBelow F.rows BJ p)
    (c : D.below BJ) (hc : D.grade c.1 ≠ 1) : p c = ⊥ := by
  rcases c with ⟨c, hcBJ⟩
  obtain ⟨g, σ, _, _, hbot, _, _, he⟩ := hp.locality ⟨c, hcBJ⟩
  have hh := he ⟨c, GradedLe.refl _⟩
  change min (p ⟨c, hcBJ⟩) (p ⟨c, hcBJ⟩) =
    min (σ (if D.grade c = 1 then F.source c else ⊥)) (g (D.grade c)) at hh
  simpa only [hc, ↓reduceIte, hbot, min_bot_left, min_self] using hh

/-- Extend a grade-one labelling by bottom at every higher-grade occurrence. -/
def extend (r : D.below (BJ.1, 1) → ExtOrd) (d : D.below BJ) : ExtOrd :=
  if hd : D.grade d.1 = 1 then r ⟨d.1, d.2.1, hd.le⟩ else ⊥

theorem extend_respects {r : D.below (BJ.1, 1) → ExtOrd}
    (hr : RespectsSemanticsBelow F.rows (BJ.1, 1) r) :
    RespectsSemanticsBelow F.rows BJ (extend r) where
  orderly d := by
    by_cases hd : D.grade d.1 = 1
    · simpa only [extend, hd, ↓reduceDIte] using hr.orderly ⟨d.1, d.2.1, hd.le⟩
    · simp only [extend, hd, ↓reduceDIte, extVisibilityReplace_bot]
  locality c := by
    by_cases hc : D.grade c.1 = 1
    · have ht := hr.locality ⟨c.1, c.2.1, hc.le⟩
      convert ht using 1
      funext d
      have hd : D.grade d.1 = 1 := le_antisymm (hc ▸ d.2.2) (D.grade_pos d.1)
      simp only [extend, CellScheme.below.incl, hd, hc, ↓reduceDIte]
    · have ht := (TransformsTo.refl
        (grade := fun d : D.below (D.cell c.1) => D.grade d.1) (F.rows.E c.1)).cap
        (fun d => d.2.2) (selfVis_bot (D.grade c.1))
      simpa only [extend, hc, ↓reduceDIte, min_bot_right] using ht
  availability d e hs hg := by
    by_cases hd : D.grade d.1 = 1
    · have he : D.grade e.1 = 1 := hg.symm.trans hd
      obtain ⟨⟨f, hf₀⟩, hf, hle⟩ :=
        hr.availability ⟨d.1, d.2.1, hd.le⟩ ⟨e.1, e.2.1, he.le⟩ hs hg
      have hfgrade : D.grade f = 1 := (congrArg Prod.snd hf).trans he
      have hfbelow : GradedLe (D.cell f) BJ := by rw [hf]; exact e.2
      refine ⟨⟨f, hfbelow⟩, hf, ?_⟩
      simpa only [extend, hd, hfgrade, ↓reduceDIte] using hle
    · exact ⟨e, rfl, by simp only [extend, hd, ↓reduceDIte, bot_le]⟩

/-- Every lawful input is recovered from its grade-one restriction; no
ambient extension is needed for this normal form. -/
theorem extend_restrict {p : D.below BJ → ExtOrd} (hJ : 1 ≤ BJ.2)
    (hp : RespectsSemanticsBelow F.rows BJ p) :
    extend (fun d => p (CellScheme.below.mono (show GradedLe (BJ.1, 1) BJ from
      ⟨Finset.Subset.refl _, hJ⟩) d)) = p := by
  funext d
  by_cases hd : D.grade d.1 = 1
  · simp only [extend, hd, ↓reduceDIte, CellScheme.below.mono, below_eta]
  · simp only [extend, hd, ↓reduceDIte, F.mute_label hp d hd]

/-- Grade one belongs to the plan at every scope appearing in a graded index. -/
theorem one_mem {J : Finset ι × ℕ} (hJ : J ∈ Plan.gradedPlan D.plan) :
    (J.1, 1) ∈ Plan.gradedPlan D.plan := by
  obtain ⟨hs, hg, hcard⟩ := Plan.mem_gradedPlan.mp hJ
  exact Plan.mem_gradedPlan.mpr ⟨hs, Nat.zero_lt_one, (Nat.succ_le_of_lt hg).trans hcard⟩

/-- Whole-scheme unrestricted bountifulness for the constructed rows.
Completeness and index injectivity are geometric, not extension hypotheses. -/
theorem bountiful (hinj : Function.Injective D.cell) (hcomplete : D.IsComplete) :
    F.rows.IsBountiful := by
  intro CI BJ hCI hBJ h _ p q γ hp hq hγ hag
  have hI : 1 ≤ CI.2 := (Plan.mem_gradedPlan.mp hCI).2.1
  have hJ : 1 ≤ BJ.2 := (Plan.mem_gradedPlan.mp hBJ).2.1
  let i : GradedLe (CI.1, 1) CI := ⟨Finset.Subset.refl _, hI⟩
  let j : GradedLe (BJ.1, 1) BJ := ⟨Finset.Subset.refl _, hJ⟩
  let ij : GradedLe (CI.1, 1) (BJ.1, 1) := ⟨h.1, le_rfl⟩
  obtain ⟨b, hb⟩ := hcomplete _ (one_mem hCI)
  obtain ⟨c, hc⟩ := hcomplete _ (one_mem hBJ)
  have hp1 := hp.mono i
  have hq1 := hq.mono j
  have hγJ : SelfVis BJ.2 γ := hγ
  have hγ1 : SelfVis 1 γ := hγJ.mono hJ
  obtain ⟨r, hr, hcap, hpres⟩ := F.liftsAt hinj ij rfl rfl ⟨b, hb⟩ ⟨c, hc⟩
    _ _ γ hp1 hq1 hγ1 (fun d => hag (CellScheme.below.mono i d))
  refine ⟨extend r, F.extend_respects hr, ?_, ?_⟩
  · intro d
    by_cases hd : D.grade d.1 = 1
    · have hh := hcap ⟨d.1, d.2.1, hd.le⟩
      simpa only [extend, hd, ↓reduceDIte, CellScheme.below.mono, below_eta] using hh
    · simp only [extend, hd, ↓reduceDIte, F.mute_label hq d hd]
  · intro d
    by_cases hd : D.grade d.1 = 1
    · have hh := hpres ⟨d.1, d.2.1, hd.le⟩
      simpa only [extend, CellScheme.below.mono, hd, ↓reduceDIte, below_eta] using hh
    · simp only [extend, CellScheme.below.mono, hd, ↓reduceDIte, F.mute_label hp d hd]

end VaughtConjecture.Knight.SeparatedGradeOne.Profile

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.SeparatedGradeOneCoding
section _Consolidated_018

/-! # Producing separated source profiles by one common codebook

Grade-one coding of visible labels has exactly offset one at every nonbottom
value. Thus equality of block floors is equality of codes. This supplies the
separation hypothesis of the actual bountiful row construction, including
inputs with literal top. The selected uncoded labels themselves respect the
new rows by direct outgoing witnesses, not by faithful composition.

This is not a replacement for arbitrary inherited rows. The source profile
is shared by all grade-one rows, and every higher-grade row remains mute.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.Knight.SeparatedGradeOne

open AmalgamationPlan Transform Value ExtOrd FullRowLifting

/-- The fixed offset-one source form. -/
noncomputable def band (n : ℕ) : ExtOrd := ofOrd (Ordinal.omega0 * n + (1 : ℕ))

theorem band_visible (n : ℕ) : SelfVis 1 (band n) := by
  rw [band, selfVis_ofOrd_iff]
  exact (finitePart_mul_add n 1).ge

theorem band_coded (n k : ℕ) : IsCodedLabel k (band n) :=
  Or.inr ⟨n, 1, by omega, rfl⟩

theorem band_mono {m n : ℕ} (h : m ≤ n) : band m ≤ band n := by
  apply ofOrd_le_ofOrd.mpr
  gcongr

theorem band_floor (n : ℕ) : blockFloor (band n) = ofOrd (Ordinal.omega0 * n) := by
  rw [band, blockFloor_ofOrd, limitPart_mul_add n 1]

theorem band_separated {m n : ℕ} (h : blockFloor (band m) = blockFloor (band n)) :
    band m = band n := by
  rw [band_floor, band_floor] at h
  have he : Ordinal.omega0 * m = Ordinal.omega0 * n := ofOrd_inj.mp h
  exact congrArg (fun a => ofOrd (a + (1 : ℕ))) he

/-- Shared grade-one coding puts every nonbottom source at offset exactly one. -/
theorem encode_shape (S : Finset Ordinal.{0}) {x : ExtOrd} (hx : SelfVis 1 x) :
    SourceCode.encode 1 S x = ⊥ ∨ ∃ n, SourceCode.encode 1 S x = band n := by
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨(keys 1 S).card + 1, rfl⟩
  · refine Or.inr ⟨blockOf 1 S v, ?_⟩
    change ofOrd (Ordinal.omega0 * blockOf 1 S v + (min (finitePart v) 1 : ℕ)) = _
    rw [min_eq_right (selfVis_ofOrd_iff.mp hx)]
    rfl

theorem encode_separated (S : Finset Ordinal.{0}) {x y : ExtOrd}
    (hx : SelfVis 1 x) (hy : SelfVis 1 y)
    (h : blockFloor (SourceCode.encode 1 S x) = blockFloor (SourceCode.encode 1 S y)) :
    SourceCode.encode 1 S x = SourceCode.encode 1 S y := by
  rcases encode_shape S hx with hx | ⟨m, hx⟩
  · rcases encode_shape S hy with hy | ⟨n, hy⟩
    · exact hx.trans hy.symm
    · rw [hx, hy, blockFloor_bot, band_floor] at h
      exact False.elim ((ofOrd_ne_bot _) h.symm)
  · rcases encode_shape S hy with hy | ⟨n, hy⟩
    · rw [hx, hy, band_floor, blockFloor_bot] at h
      exact False.elim ((ofOrd_ne_bot _) h)
    · rw [hx, hy] at h ⊢
      exact band_separated h

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- A numerical rank monotone along the grade-one scope inclusions produces
actual separated source data, independently of output labels. -/
noncomputable def ofRanks (rank : Cell D → ℕ)
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → rank d ≤ rank e) :
    Profile D where
  source d := band (rank d)
  visible _ := band_visible _
  separated _ _ h := band_separated h
  available d e hs hd he := band_mono (hm d e hs hd he)

/-- A common finite codebook constructs a profile from scope-monotone labels.
Supported values may include bottom and literal top. -/
noncomputable def ofLabels (S : Finset Ordinal.{0}) (p : Cell D → ExtOrd)
    (hv : ∀ d, SelfVis 1 (p d)) (hS : ∀ d, SourceCode.Supported S (p d))
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → p d ≤ p e) :
    Profile D where
  source d := SourceCode.encode 1 S (p d)
  visible d := SourceCode.encode_selfVis 1 S le_rfl (hv d)
  separated d e := encode_separated S (hv d) (hv e)
  available d e hs hd he := SourceCode.encode_le 1 S (hS d) (hS e) (hm d e hs hd he)

theorem ofLabels_coded (S : Finset Ordinal.{0}) (p : Cell D → ExtOrd)
    (hv : ∀ d, SelfVis 1 (p d)) (hS : ∀ d, SourceCode.Supported S (p d))
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → p d ≤ p e) :
    (ofLabels S p hv hS hm).rows.IsCoded := by
  intro c d
  by_cases hc : D.grade c = 1
  · rw [Profile.row_one _ hc, hc]
    exact SourceCode.encode_coded 1 S _
  · exact Or.inl (Profile.row_mute _ hc d)

/-- The original selected labels respect the newly constructed rows. The
outgoing witness is direct at each actual owner cap; top is recovered literally. -/
theorem ofLabels_respects (S : Finset Ordinal.{0}) (p : Cell D → ExtOrd)
    (hv : ∀ d, SelfVis 1 (p d)) (hS : ∀ d, SourceCode.Supported S (p d))
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → p d ≤ p e)
    (hMute : ∀ d, D.grade d ≠ 1 → p d = ⊥) :
    RespectsSemantics (ofLabels S p hv hS hm).rows p where
  orderly d := by
    by_cases hd : D.grade d = 1
    · simpa only [hd] using (hv d).symm
    · simp only [hMute d hd, extVisibilityReplace_bot]
  locality c := by
    by_cases hc : D.grade c = 1
    · have ht := SourceCode.outgoing (fun d : D.below (D.cell c) => D.grade d.1)
        (fun d => p d.1) 1 S (fun d => d.2.2.trans hc.le) (fun d => hS d.1) (hv c)
      simpa only [Profile.rows, hc, ↓reduceIte, ofLabels] using ht
    · simpa only [hMute c hc, min_bot_right] using
        (TransformsTo.to_bot (grade := fun d : D.below (D.cell c) => D.grade d.1)
          ((ofLabels S p hv hS hm).rows.E c))
  availability d e hs hg := by
    refine ⟨e, rfl, ?_⟩
    by_cases hd : D.grade d = 1
    · exact hm d e hs hd (hg.symm.trans hd)
    · rw [hMute d hd]
      exact bot_le

/-- The structural construction supplies a genuine legal domain when the
given carrier is complete and index-injective. -/
noncomputable def domain {n : ℕ} {D : CellScheme (ι := Fin n) Finset.univ}
    (hinj : Function.Injective D.cell) (hcomplete : D.IsComplete)
    (p : Cell D → ExtOrd) (hv : ∀ d, SelfVis 1 (p d))
    (hm : ∀ d e, D.scope d ⊆ D.scope e → D.grade d = 1 → D.grade e = 1 → p d ≤ p e) :
    SemScheme n where
  scheme := D
  rows := (ofLabels (primRange p) p hv (SourceCode.supported_primRange p) hm).rows
  rows_coded := ofLabels_coded _ _ _ _ _
  consistent := Profile.consistent _
  bountiful := Profile.bountiful _ hinj hcomplete
  complete := hcomplete

end VaughtConjecture.Knight.SeparatedGradeOne

end

end _Consolidated_018
