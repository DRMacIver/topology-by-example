/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Knight.Part04
public import VaughtConjecture.Knight.Part12
public import VaughtConjecture.Knight.Part15
public import VaughtConjecture.Knight.Part16
public import VaughtConjecture.Knight.Part17
public import VaughtConjecture.Knight.Part22

/-!
# `VaughtConjecture.Knight.Part23`

Consolidated from 26 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: VaughtConjecture.Knight.GradeCutPairRows
section _Consolidated_001

/-! # Literal row splice around two lower controller layers

Higher proper owners keep their entire original rows. Both lower controller
layers keep their already constructed rows, on exactly the same lower domains.
The overlap equation concerns existing inherited rows, not future locality.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.GradeCutPairRows
open Transform Value ExtOrd GradeCutPairCarrier
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι}
variable (D : CellScheme A) (Q R : Type*) [Fintype Q] [Fintype R]
variable (j k : ℕ) (hj : 0 < j) (hjA : j ≤ A.card) (hk : 0 < k) (hkA : k ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (hjk : j ≤ k)
variable (sem : Semantics D) (low : Semantics (small D Q R j k hj hjA hk hkA))

def ownerEquiv (c : Cell D) :=
  properEquiv D Q R j k hj hjA hk hkA (D.cell c) (GradeCutLayerRows.proper_scope D hp c)

def liftedRow (c : Cell (small D Q R j k hj hjA hk hkA)) :
    (enlarged D Q R j k hj hjA hk hkA).below
      ((small D Q R j k hj hjA hk hkA).cell c) → ExtOrd :=
  low.E c ∘ (belowEquiv D Q R j k hj hjA hk hkA _
    (small_grade D Q R j k hj hjA hk hkA hjk c)).symm

theorem liftedRow_orderly (c : Cell (small D Q R j k hj hjA hk hkA))
    (d : (enlarged D Q R j k hj hjA hk hkA).below
      ((small D Q R j k hj hjA hk hkA).cell c)) :
    SelfVis ((enlarged D Q R j k hj hjA hk hkA).grade d.1)
      (liftedRow D Q R j k hj hjA hk hkA hjk low c d) := by
  let e := belowEquiv D Q R j k hj hjA hk hkA _
    (small_grade D Q R j k hj hjA hk hkA hjk c)
  have he := congrArg Subtype.val (e.apply_symm_apply d)
  change embed D Q R j k hj hjA hk hkA (e.symm d).1 = d.1 at he
  have hg := congrArg Prod.snd (embed_index D Q R j k hj hjA hk hkA (e.symm d).1)
  rw [he] at hg
  change (enlarged D Q R j k hj hjA hk hkA).grade d.1 =
    (small D Q R j k hj hjA hk hkA).grade (e.symm d).1 at hg
  rw [hg]
  exact (low.orderly c (e.symm d)).symm

def rowAt (x : (Cell D ⊕ Q) ⊕ R) :
    (enlarged D Q R j k hj hjA hk hkA).below (GradeCutPairCarrier.idx D Q R j k x) → ExtOrd :=
  match x with
  | .inl (.inl c) => sem.E c ∘ (ownerEquiv D Q R j k hj hjA hk hkA hp c).symm
  | .inl (.inr q) => fun d =>
      liftedRow D Q R j k hj hjA hk hkA hjk low
        (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inr q)))
        ⟨d.1, by simpa only [cell_idx, GradeCutPairCarrier.idx] using d.2⟩
  | .inr r => fun d =>
      liftedRow D Q R j k hj hjA hk hkA hjk low
        (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inr r))
        ⟨d.1, by simpa only [cell_idx, GradeCutPairCarrier.idx] using d.2⟩

theorem rowAt_orderly (x : (Cell D ⊕ Q) ⊕ R)
    (d : (enlarged D Q R j k hj hjA hk hkA).below (GradeCutPairCarrier.idx D Q R j k x)) :
    SelfVis ((enlarged D Q R j k hj hjA hk hkA).grade d.1)
      (rowAt D Q R j k hj hjA hk hkA hp hjk sem low x d) := by
  rcases x with (c | q) | r
  · let e := ownerEquiv D Q R j k hj hjA hk hkA hp c
    have he := congrArg Subtype.val (e.apply_symm_apply d)
    change old D Q R j k hj hjA hk hkA (e.symm d).1 = d.1 at he
    have hg := congrArg Prod.snd (cell_idx D Q R j k hj hjA hk hkA (.inl (.inl (e.symm d).1)))
    change (enlarged D Q R j k hj hjA hk hkA).grade
      (old D Q R j k hj hjA hk hkA (e.symm d).1) = D.grade (e.symm d).1 at hg
    rw [he] at hg
    rw [hg]
    exact (sem.orderly c (e.symm d)).symm
  · dsimp only [rowAt]
    exact liftedRow_orderly D Q R j k hj hjA hk hkA hjk low
      (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inr q))) _
  · dsimp only [rowAt]
    exact liftedRow_orderly D Q R j k hj hjA hk hkA hjk low
      (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inr r)) _

def rows : Semantics (enlarged D Q R j k hj hjA hk hkA) where
  E c d := rowAt D Q R j k hj hjA hk hkA hp hjk sem low
    ((occEquiv D Q R j k hj hjA hk hkA).symm c)
    ⟨d.1, by
      have he := cell_idx D Q R j k hj hjA hk hkA ((occEquiv D Q R j k hj hjA hk hkA).symm c)
      change (enlarged D Q R j k hj hjA hk hkA).cell
        ((occEquiv D Q R j k hj hjA hk hkA) ((occEquiv D Q R j k hj hjA hk hkA).symm c)) = _ at he
      rw [Equiv.apply_symm_apply] at he
      rw [← he]
      exact d.2⟩
  orderly c d := (rowAt_orderly D Q R j k hj hjA hk hkA hp hjk sem low _ _).symm

theorem rowAt_congr {x y : (Cell D ⊕ Q) ⊕ R} (hxy : x = y)
    {d : (enlarged D Q R j k hj hjA hk hkA).below (GradeCutPairCarrier.idx D Q R j k x)}
    {e : (enlarged D Q R j k hj hjA hk hkA).below (GradeCutPairCarrier.idx D Q R j k y)}
    (hde : d.1 = e.1) :
    rowAt D Q R j k hj hjA hk hkA hp hjk sem low x d =
      rowAt D Q R j k hj hjA hk hkA hp hjk sem low y e := by
  subst y
  rw [Subtype.ext hde]

theorem rows_cell (x : (Cell D ⊕ Q) ⊕ R)
    (d : (enlarged D Q R j k hj hjA hk hkA).below
      ((enlarged D Q R j k hj hjA hk hkA).cell (cell D Q R j k hj hjA hk hkA x))) :
    (rows D Q R j k hj hjA hk hkA hp hjk sem low).E (cell D Q R j k hj hjA hk hkA x) d =
      rowAt D Q R j k hj hjA hk hkA hp hjk sem low x
        ⟨d.1, by simpa only [cell_idx] using d.2⟩ :=
  rowAt_congr D Q R j k hj hjA hk hkA hp hjk sem low
    ((occEquiv D Q R j k hj hjA hk hkA).symm_apply_apply x) rfl

theorem old_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows D Q R j k hj hjA hk hkA hp hjk sem low).E
      (old D Q R j k hj hjA hk hkA c)
      ⟨(ownerEquiv D Q R j k hj hjA hk hkA hp c d).1, by
        simpa only [old, cell_idx, GradeCutPairCarrier.idx] using
          (ownerEquiv D Q R j k hj hjA hk hkA hp c d).2⟩ =
    sem.E c d := by
  exact (rows_cell D Q R j k hj hjA hk hkA hp hjk sem low (.inl (.inl c)) _).trans
    (congrArg (sem.E c) ((ownerEquiv D Q R j k hj hjA hk hkA hp c).symm_apply_apply d))

variable (hmatch : ∀ (c : Cell (GradeCutBoundary.scheme D k))
    (d : (GradeCutBoundary.scheme D k).below ((GradeCutBoundary.scheme D k).cell c)),
    low.E (old (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA c)
      ⟨old (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA d.1, by
        simpa only [old, cell_idx, GradeCutPairCarrier.idx] using d.2⟩ =
      (GradeCutBoundary.rows D k sem).E c d)

include hmatch in
theorem embedded_row (c : Cell (small D Q R j k hj hjA hk hkA))
    (d : (small D Q R j k hj hjA hk hkA).below
      ((small D Q R j k hj hjA hk hkA).cell c)) :
    (rows D Q R j k hj hjA hk hkA hp hjk sem low).E (embed D Q R j k hj hjA hk hkA c)
      ⟨embed D Q R j k hj hjA hk hkA d.1, by simpa only [embed_index] using d.2⟩ = low.E c d := by
  obtain ⟨x, rfl⟩ := (occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).surjective c
  change (rows D Q R j k hj hjA hk hkA hp hjk sem low).E
    (embed D Q R j k hj hjA hk hkA (cell _ _ _ _ _ _ _ _ _ x)) _ = _
  have helper (a : Cell (small D Q R j k hj hjA hk hkA))
      (e : (small D Q R j k hj hjA hk hkA).below ((small D Q R j k hj hjA hk hkA).cell a)) :
      liftedRow D Q R j k hj hjA hk hkA hjk low a
        ⟨embed D Q R j k hj hjA hk hkA e.1, by simpa only [embed_index] using e.2⟩ = low.E a e :=
    congrArg (low.E a) ((belowEquiv D Q R j k hj hjA hk hkA _
      (small_grade D Q R j k hj hjA hk hkA hjk a)).symm_apply_apply e)
  rcases x with (c | q) | r
  · let ep := properEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA
      ((GradeCutBoundary.scheme D k).cell c)
      (GradeCutLayerRows.proper_scope D hp (GradeCutBoundary.toCell D k c))
    let d' : (small D Q R j k hj hjA hk hkA).below ((GradeCutBoundary.scheme D k).cell c) :=
      ⟨d.1, by
        have hd := d.2
        change GradedLe _ ((small D Q R j k hj hjA hk hkA).cell
          (cell _ _ _ _ _ _ _ _ _ (.inl (.inl c)))) at hd
        simpa only [cell_idx, GradeCutPairCarrier.idx] using hd⟩
    obtain ⟨e, he⟩ := ep.surjective d'
    have hev := congrArg Subtype.val he
    change old (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA e.1 = d.1 at hev
    have hr := old_row D Q R j k hj hjA hk hkA hp hjk sem low
      (GradeCutBoundary.toCell D k c)
      (GradeCutBoundary.belowEquiv D k _ (GradeCutBoundary.grade_bound D k c) e)
    have hc := embed_cell D Q R j k hj hjA hk hkA (.inl (.inl c))
    refine (Semantics.E_congr' _ hc ?_).trans (hr.trans ?_)
    · exact (congrArg (embed D Q R j k hj hjA hk hkA) hev).symm.trans
        (embed_cell D Q R j k hj hjA hk hkA (.inl (.inl e.1)))
    · exact (hmatch c e).symm.trans (low.E_congr' rfl hev)
  · have hc := embed_cell D Q R j k hj hjA hk hkA (.inl (.inr q))
    refine (Semantics.E_congr' _ hc
      (d' := ⟨embed D Q R j k hj hjA hk hkA d.1, by
        rw [embed_index, cell_idx]
        have hd := d.2
        change GradedLe _ ((small D Q R j k hj hjA hk hkA).cell
          (cell _ _ _ _ _ _ _ _ _ (.inl (.inr q)))) at hd
        rw [cell_idx] at hd
        exact hd⟩) rfl).trans ?_
    exact (rows_cell D Q R j k hj hjA hk hkA hp hjk sem low (.inl (.inr q)) _).trans
      (helper _ d)
  · have hc := embed_cell D Q R j k hj hjA hk hkA (.inr r)
    refine (Semantics.E_congr' _ hc
      (d' := ⟨embed D Q R j k hj hjA hk hkA d.1, by
        rw [embed_index, cell_idx]
        have hd := d.2
        change GradedLe _ ((small D Q R j k hj hjA hk hkA).cell
          (cell _ _ _ _ _ _ _ _ _ (.inr r))) at hd
        rw [cell_idx] at hd
        exact hd⟩) rfl).trans ?_
    exact (rows_cell D Q R j k hj hjA hk hkA hp hjk sem low (.inr r) _).trans
      (helper _ d)

theorem proper_respects_iff (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1)
    (p : D.below BJ → ExtOrd) :
    RespectsSemanticsBelow sem BJ p ↔
      RespectsSemanticsBelow (rows D Q R j k hj hjA hk hkA hp hjk sem low) BJ
        (p ∘ (properEquiv D Q R j k hj hjA hk hkA BJ hB).symm) := by
  apply respects_iff_of_equiv (properEquiv D Q R j k hj hjA hk hkA BJ hB)
    (fun d => ?_) (fun d e => ?_) (fun b d _ => ?_) p
  · exact (congrArg Prod.snd (cell_idx D Q R j k hj hjA hk hkA (.inl (.inl d.1)))).symm
  · change (D.cell d.1).1 ⊆ (D.cell e.1).1 ↔
      ((enlarged D Q R j k hj hjA hk hkA).cell (old D Q R j k hj hjA hk hkA d.1)).1 ⊆
      ((enlarged D Q R j k hj hjA hk hkA).cell (old D Q R j k hj hjA hk hkA e.1)).1
    simp only [old, cell_idx, GradeCutPairCarrier.idx]
  · exact (old_row D Q R j k hj hjA hk hkA hp hjk sem low b.1 d).symm

include hmatch in
theorem lower_respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ k)
    (p : (small D Q R j k hj hjA hk hkA).below BJ → ExtOrd) :
    RespectsSemanticsBelow low BJ p ↔
      RespectsSemanticsBelow (rows D Q R j k hj hjA hk hkA hp hjk sem low) BJ
        (p ∘ (belowEquiv D Q R j k hj hjA hk hkA BJ hBJ).symm) := by
  apply respects_iff_of_equiv (belowEquiv D Q R j k hj hjA hk hkA BJ hBJ)
    (fun d => (congrArg Prod.snd (embed_index D Q R j k hj hjA hk hkA d.1)).symm)
    (fun d e => ?_)
    (fun b d _ => (embedded_row D Q R j k hj hjA hk hkA hp hjk sem low hmatch b.1 d).symm) p
  change ((small D Q R j k hj hjA hk hkA).cell d.1).1 ⊆
      ((small D Q R j k hj hjA hk hkA).cell e.1).1 ↔
    ((enlarged D Q R j k hj hjA hk hkA).cell (embed D Q R j k hj hjA hk hkA d.1)).1 ⊆
      ((enlarged D Q R j k hj hjA hk hkA).cell (embed D Q R j k hj hjA hk hkA e.1)).1
  simp only [embed_index]

include hmatch in
theorem consistent (hs : sem.IsConsistent) (hl : low.IsConsistent) :
    (rows D Q R j k hj hjA hk hkA hp hjk sem low).IsConsistent := by
  have hold (c : Cell D) :
      RespectsSemanticsBelow (rows D Q R j k hj hjA hk hkA hp hjk sem low)
        ((enlarged D Q R j k hj hjA hk hkA).cell (old D Q R j k hj hjA hk hkA c))
        ((rows D Q R j k hj hjA hk hkA hp hjk sem low).E (old D Q R j k hj hjA hk hkA c)) := by
    have ht := (proper_respects_iff D Q R j k hj hjA hk hkA hp hjk sem low (D.cell c)
      (GradeCutLayerRows.proper_scope D hp c) _).mp (hs c)
    have hu := GradeCutLayerRows.cast_respects _ _
      (cell_idx D Q R j k hj hjA hk hkA (.inl (.inl c))).symm ht
    convert hu using 1
    funext d
    let e := ownerEquiv D Q R j k hj hjA hk hkA hp c
    let d' : (enlarged D Q R j k hj hjA hk hkA).below (D.cell c) :=
      ⟨d.1, by simpa only [old, cell_idx, GradeCutPairCarrier.idx] using d.2⟩
    have he : (e (e.symm d')).1 = d.1 :=
      congrArg (fun z : (enlarged D Q R j k hj hjA hk hkA).below (D.cell c) => z.1)
        (e.apply_symm_apply d')
    exact (Semantics.E_congr' _ rfl he).symm.trans
      (old_row D Q R j k hj hjA hk hkA hp hjk sem low c (e.symm d'))
  have hlow (c : Cell (small D Q R j k hj hjA hk hkA)) :
      RespectsSemanticsBelow (rows D Q R j k hj hjA hk hkA hp hjk sem low)
        ((enlarged D Q R j k hj hjA hk hkA).cell (embed D Q R j k hj hjA hk hkA c))
        ((rows D Q R j k hj hjA hk hkA hp hjk sem low).E (embed D Q R j k hj hjA hk hkA c)) := by
    have ht := (lower_respects_iff D Q R j k hj hjA hk hkA hp hjk sem low hmatch _
      (small_grade D Q R j k hj hjA hk hkA hjk c) _).mp (hl c)
    have hu := GradeCutLayerRows.cast_respects _ _ (embed_index D Q R j k hj hjA hk hkA c).symm ht
    convert hu using 1
    funext d
    let e := belowEquiv D Q R j k hj hjA hk hkA _ (small_grade D Q R j k hj hjA hk hkA hjk c)
    let d' : (enlarged D Q R j k hj hjA hk hkA).below
        ((small D Q R j k hj hjA hk hkA).cell c) :=
      ⟨d.1, by simpa only [embed_index] using d.2⟩
    have he : (e (e.symm d')).1 = d.1 :=
      congrArg (fun z : (enlarged D Q R j k hj hjA hk hkA).below
        ((small D Q R j k hj hjA hk hkA).cell c) => z.1) (e.apply_symm_apply d')
    exact (Semantics.E_congr' _ rfl he).symm.trans
      (embedded_row D Q R j k hj hjA hk hkA hp hjk sem low hmatch c (e.symm d'))
  intro c
  obtain ⟨x, rfl⟩ := (occEquiv D Q R j k hj hjA hk hkA).surjective c
  rcases x with (d | q) | r
  · exact hold d
  · have h := hlow (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inr q)))
    exact (congrArg (fun a => RespectsSemanticsBelow
      (rows D Q R j k hj hjA hk hkA hp hjk sem low)
      ((enlarged D Q R j k hj hjA hk hkA).cell a)
      ((rows D Q R j k hj hjA hk hkA hp hjk sem low).E a))
      (embed_cell D Q R j k hj hjA hk hkA (.inl (.inr q)))).mp h
  · have h := hlow (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inr r))
    exact (congrArg (fun a => RespectsSemanticsBelow
      (rows D Q R j k hj hjA hk hkA hp hjk sem low)
      ((enlarged D Q R j k hj hjA hk hkA).cell a)
      ((rows D Q R j k hj hjA hk hkA hp hjk sem low).E a))
      (embed_cell D Q R j k hj hjA hk hkA (.inr r))).mp h

def glue (p : Cell D → ExtOrd) (r : Cell (small D Q R j k hj hjA hk hkA) → ExtOrd)
    (d : Cell (enlarged D Q R j k hj hjA hk hkA)) : ExtOrd :=
  match (occEquiv D Q R j k hj hjA hk hkA).symm d with
  | .inl (.inl a) => p a
  | .inl (.inr q) => r (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inl (.inr q)))
  | .inr q => r (cell (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA (.inr q))

theorem glue_old (p : Cell D → ExtOrd) (r : Cell (small D Q R j k hj hjA hk hkA) → ExtOrd)
    (d : Cell D) : glue D Q R j k hj hjA hk hkA p r (old D Q R j k hj hjA hk hkA d) = p d := by
  simp only [glue, old, cell, Equiv.symm_apply_apply]

theorem glue_embed (p : Cell D → ExtOrd) (r : Cell (small D Q R j k hj hjA hk hkA) → ExtOrd)
    (hag : ∀ c, r (old (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA c) =
      p (GradeCutBoundary.toCell D k c)) (d : Cell (small D Q R j k hj hjA hk hkA)) :
    glue D Q R j k hj hjA hk hkA p r (embed D Q R j k hj hjA hk hkA d) = r d := by
  obtain ⟨x, rfl⟩ := (occEquiv (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA).surjective d
  change glue D Q R j k hj hjA hk hkA p r
    (embed D Q R j k hj hjA hk hkA (cell _ _ _ _ _ _ _ _ _ x)) = _
  rw [embed_cell]
  rcases x with (d | q) | q
  · exact (glue_old D Q R j k hj hjA hk hkA p r _).trans (hag d).symm
  · simp only [Sum.map_inl, Sum.map_inr, id_eq, glue, cell, Equiv.symm_apply_apply]
  · simp only [Sum.map_inr, id_eq, glue, cell, Equiv.symm_apply_apply]

include hmatch in
theorem glue_respects {p : Cell D → ExtOrd} {r : Cell (small D Q R j k hj hjA hk hkA) → ExtOrd}
    (hpr : RespectsSemantics sem p) (hr : RespectsSemantics low r)
    (hag : ∀ c, r (old (GradeCutBoundary.scheme D k) Q R j k hj hjA hk hkA c) =
      p (GradeCutBoundary.toCell D k c)) :
    RespectsSemantics (rows D Q R j k hj hjA hk hkA hp hjk sem low)
      (glue D Q R j k hj hjA hk hkA p r) := by
  apply GradeCutLayerRows.respects_of_lower
  intro c
  obtain ⟨x, rfl⟩ := (occEquiv D Q R j k hj hjA hk hkA).surjective c
  change RespectsSemanticsBelow _
    ((enlarged D Q R j k hj hjA hk hkA).cell (cell D Q R j k hj hjA hk hkA x)) _
  have hlow (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ k) :
      RespectsSemanticsBelow (rows D Q R j k hj hjA hk hkA hp hjk sem low) BJ
        (fun d => glue D Q R j k hj hjA hk hkA p r d.1) := by
    have ht := (lower_respects_iff D Q R j k hj hjA hk hkA hp hjk sem low hmatch BJ hBJ _).mp
      (hr.toBelow BJ)
    convert ht using 1
    funext d
    let e := belowEquiv D Q R j k hj hjA hk hkA BJ hBJ
    exact (congrArg (glue D Q R j k hj hjA hk hkA p r)
      (congrArg Subtype.val (e.apply_symm_apply d))).symm.trans
        (glue_embed D Q R j k hj hjA hk hkA p r hag _)
  rcases x with (a | q) | q
  · have ht := (proper_respects_iff D Q R j k hj hjA hk hkA hp hjk sem low (D.cell a)
      (GradeCutLayerRows.proper_scope D hp a) _).mp (hpr.toBelow (D.cell a))
    have hu := GradeCutLayerRows.cast_respects _ _
      (cell_idx D Q R j k hj hjA hk hkA (.inl (.inl a))).symm ht
    let e := ownerEquiv D Q R j k hj hjA hk hkA hp a
    have heq : (fun d : (enlarged D Q R j k hj hjA hk hkA).below
        ((enlarged D Q R j k hj hjA hk hkA).cell (cell D Q R j k hj hjA hk hkA (.inl (.inl a)))) =>
        glue D Q R j k hj hjA hk hkA p r d.1) =
      (fun d => p (e.symm ⟨d.1, by
        simpa only [cell_idx, GradeCutPairCarrier.idx] using d.2⟩).1) := by
      funext d
      let d' : (enlarged D Q R j k hj hjA hk hkA).below (D.cell a) :=
        ⟨d.1, by simpa only [cell_idx, GradeCutPairCarrier.idx] using d.2⟩
      exact (congrArg (glue D Q R j k hj hjA hk hkA p r)
        (congrArg Subtype.val (e.apply_symm_apply d'))).symm.trans
          (glue_old D Q R j k hj hjA hk hkA p r _)
    exact heq.symm ▸ hu
  · exact hlow _ (by rw [cell_idx]; exact hjk)
  · exact hlow _ (by rw [cell_idx]; exact le_rfl)

end
end VaughtConjecture.Knight.GradeCutPairRows

end

end _Consolidated_001

-- Source: VaughtConjecture.Knight.PairedCoupledSections
section _Consolidated_002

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

end _Consolidated_002

-- Source: VaughtConjecture.Knight.CanonicalFieldLayer
section _Consolidated_003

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

end _Consolidated_003

-- Source: VaughtConjecture.Knight.CanonicalFieldPrefix
section _Consolidated_004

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

end _Consolidated_004

-- Source: VaughtConjecture.Knight.CanonicalGradeCutSections
section _Consolidated_005

/-! # Constructed sections retaining higher proper owners

Normalize the complete old field inventory while constructing its grade-j layer, then splice back
the entire proper boundary. The boundary may have higher-grade active owners.
Their rows and labels remain literal. No overlap compatibility, future locality
or lower completion is supplied as an input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalGradeCutSections

open Transform Value ExtOrd SourcePrefixRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

abbrev boundary := GradeCutBoundary.scheme D j
abbrev boundaryRows := GradeCutBoundary.rows D j sem
abbrev Profiles := CanonicalFieldLayer.Profile (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j)
abbrev lower := CanonicalFieldLayer.scheme (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
abbrev lowerRows := CanonicalFieldLayer.rows (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
  (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
abbrev scheme := GradeCutLayerCarrier.enlarged D (Profiles sem j) j hj hA
abbrev rows := GradeCutLayerRows.rows D (Profiles sem j) j hj hA hproper sem
  (lowerRows sem j hj hA hproper)
abbrev old (c : Cell D) := SourceLayerCarrier.toCell D (Profiles sem j) j hj hA (.inl c)
abbrev lowerEmbed := GradeCutLayerCarrier.embed D (Profiles sem j) j hj hA

theorem overlap (c : Cell (boundary (D := D) j))
    (d : (boundary (D := D) j).below ((boundary (D := D) j).cell c)) :
    (lowerRows sem j hj hA hproper).E
      (SourceLayerCarrier.toCell (boundary (D := D) j) (Profiles sem j) j hj hA (.inl c))
      (GradeCutLayerCarrier.ownerEquiv (boundary (D := D) j) (Profiles sem j) j hj hA
        (GradeCutBoundary.proper D j hproper) c d) = (boundaryRows sem j).E c d :=
  CanonicalFieldLayer.inherited_row (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) c d

theorem consistent (hs : sem.IsConsistent) : (rows sem j hj hA hproper).IsConsistent :=
  GradeCutLayerRows.consistent D (Profiles sem j) j hj hA hproper sem
    (lowerRows sem j hj hA hproper) (overlap sem j hj hA hproper) hs
    (CanonicalFieldLayer.consistent (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.consistent D j sem hs))

theorem old_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hA hproper).E (old sem j hj hA c)
      (GradeCutLayerCarrier.ownerEquiv D (Profiles sem j) j hj hA hproper c d) = sem.E c d :=
  GradeCutLayerRows.old_row D (Profiles sem j) j hj hA hproper sem _ c d

theorem lower_row (c : Cell (lower sem j hj hA))
    (d : (lower sem j hj hA).below ((lower sem j hj hA).cell c)) :
    (rows sem j hj hA hproper).E (lowerEmbed sem j hj hA c)
      ⟨lowerEmbed sem j hj hA d.1, by
        simpa only [GradeCutLayerCarrier.embed_cell] using d.2⟩ =
      (lowerRows sem j hj hA hproper).E c d :=
  GradeCutLayerRows.embedded_row D (Profiles sem j) j hj hA hproper sem _
    (overlap sem j hj hA hproper) c d

variable {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
variable (ht : ∀ d : Cell D, p d ≠ ⊤)

def lowerSection (G : Finset ExtOrd) (C : ExtOrd) : Cell (lower sem j hj hA) → ExtOrd :=
  CanonicalFieldLayer.sectionOf (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
    (GradeCutBoundary.restrict_respects D j sem hp) ht G C

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) : Cell (scheme sem j hj hA) → ExtOrd :=
  GradeCutLayerRows.glue D (Profiles sem j) j hj hA p
    (lowerSection sem j hj hA hproper hp ht G C)

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem section_old (d : Cell D) :
    sectionOf sem j hj hA hproper hp ht G C (old sem j hj hA d) = p d :=
  GradeCutLayerRows.glue_old D (Profiles sem j) j hj hA p _ d

theorem section_lower (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (d : Cell (lower sem j hj hA)) :
    sectionOf sem j hj hA hproper hp ht G C (lowerEmbed sem j hj hA d) =
      lowerSection sem j hj hA hproper hp ht G C d :=
  GradeCutLayerRows.glue_embed D (Profiles sem j) j hj hA p _
    (CanonicalFieldLayer.section_old (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC) d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    RespectsSemantics (rows sem j hj hA hproper) (sectionOf sem j hj hA hproper hp ht G C) :=
  GradeCutLayerRows.glue_respects D (Profiles sem j) j hj hA hproper sem _
    (overlap sem j hj hA hproper) hp
    (CanonicalFieldLayer.section_lawful (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC)
    (CanonicalFieldLayer.section_old (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC)

theorem section_bound (hC : SelfVis j C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hA)) : sectionOf sem j hj hA hproper hp ht G C d ≤ C := by
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact hb c
  | inr q =>
    exact CanonicalFieldLayer.section_bound (boundaryRows sem j) j
      (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hC
      hb _

private theorem boundary_supported {K : ℕ} {H : Set ExtOrd} (d : Cell D) :
    OrbitPrefixSupport.Supported K H p (p d) := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl hb
  · exact Or.inr (Or.inr ⟨d, K, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
  · by_cases hk : finitePart a < K
    · exact Or.inr (Or.inr ⟨d, finitePart a, hk.le, by
        rw [ha, extVisibilityReplace_of_finitePart_lt hk, limitPart_add_finitePart]⟩)
    · exact Or.inr (Or.inr ⟨d, K, le_rfl, by
        rw [ha, extVisibilityReplace_of_le_finitePart (not_lt.mp hk)]⟩)

theorem section_supported {K : ℕ} (hjK : j ≤ K) (hCG : C ∈ G)
    (d : Cell (scheme sem j hj hA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j hj hA hproper hp ht G C d) := by
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact boundary_supported c
  | inr q =>
    exact CanonicalFieldLayer.section_supported (boundaryRows sem j) j
      (Cell D) (GradeCutBoundary.toCell D j) hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hjK hCG _

theorem section_agreement {q : Cell D → ExtOrd} (hq : RespectsSemantics sem q)
    (htq : ∀ d : Cell D, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem j hj hA hproper hp ht G C)
      (sectionOf sem j hj hA hproper hq htq G C) h := by
  have hl := CanonicalFieldLayer.section_agreement (boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
    (GradeCutBoundary.restrict_respects D j sem hp) ht
    (GradeCutBoundary.restrict_respects D j sem hq) htq hG hC hh hhC hag
  intro d
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact hag c
  | inr q => exact hl _

include hp ht in
/-- The lower layer is constructed, not supplied. Higher proper owners may be
active above the agreement cap. The entire canonical inventory is proper-valued;
literal-top extension is a separate obligation. -/
theorem exists_supported_section {K : ℕ} (hjK : j ≤ K)
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hCG : C ∈ G) :
    ∃ r : Cell (scheme sem j hj hA) → ExtOrd,
      RespectsSemantics (rows sem j hj hA hproper) r ∧
      (∀ d, r (old sem j hj hA d) = p d) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (r d)) :=
  ⟨sectionOf sem j hj hA hproper hp ht G C,
    section_lawful sem j hj hA hproper hp ht hG hC,
    section_old sem j hj hA hproper hp ht,
    section_supported sem j hj hA hproper hp ht hjK hCG⟩

end
end VaughtConjecture.Knight.CanonicalGradeCutSections

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.CanonicalMixedGradeLayers
section _Consolidated_006

/-! # Canonical coupled controller rows over the full field inventory

Retained proper owners may have the upper grade. Separation uses their scope,
not an artificial strict grade bound. The lower full-scope controllers and all
proper owners are retained literally; their source readings are constructed by
the grade-cut section operator on the entire enlarged lower carrier.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalMixedGradeLayers

open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

abbrev lowerScheme := CanonicalGradeCutSections.scheme sem j hj hjA
abbrev lowerSem := CanonicalGradeCutSections.rows sem j hj hjA hproper
abbrev lowerOld := CanonicalGradeCutSections.old sem j hj hjA

variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

include hg hjk in
theorem lower_grade (d : Cell (lowerScheme sem j hj hjA)) :
    (lowerScheme sem j hj hjA).grade d ≤ k := by
  rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
  cases SourceLayerCarrier.toOcc D (CanonicalGradeCutSections.Profiles sem j) j hj hjA d with
  | inl c => exact hg c
  | inr q => exact hjk.le

include hproper hjk in
theorem lower_separated (d : Cell (lowerScheme sem j hj hjA)) :
    ¬ GradedLe (A, k) ((lowerScheme sem j hj hjA).cell d) := by
  rw [SourceLayerCarrier.cell_eq]
  cases SourceLayerCarrier.toOcc D (CanonicalGradeCutSections.Profiles sem j) j hj hjA d with
  | inl c =>
    intro hc
    exact hproper c (Finset.Subset.antisymm
      (D.isPlan.subset_of_mem (D.scope_mem_plan c)) hc.1)
  | inr q => exact fun hc => (not_le_of_gt hjk) hc.2

abbrev upperGrid := sourceGrid k (Fintype.card (Cell D))
abbrev upperCeiling := PairedBoundarySections.ceiling (D := D) k

abbrev lowerSection (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :
    Cell (lowerScheme sem j hj hjA) → ExtOrd :=
  CanonicalGradeCutSections.sectionOf sem j hj hjA hproper q.property.1
    q.property.2.2
    (upperGrid (D := D) k) (upperCeiling (D := D) k)

include hjk in
theorem grid_lower_visible {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) :
    SelfVis j h := selfVis_mono (sourceGrid_visible hh) hjk.le

include hjk in
theorem lowerSection_lawful (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :
    RespectsSemantics (lowerSem sem j hj hjA hproper)
      (lowerSection sem j hj hjA hproper k q) :=
  CanonicalGradeCutSections.section_lawful sem j hj hjA hproper q.property.1 _
    (fun _ hh => grid_lower_visible j k hjk hh)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))

theorem lowerSection_old (q : CanonicalFieldLayer.Profile sem k (Cell D) id) (d : Cell D) :
    lowerSection sem j hj hjA hproper k q (lowerOld sem j hj hjA d) = q.val d :=
  CanonicalGradeCutSections.section_old sem j hj hjA hproper q.property.1 _ d

include hjk in
theorem lowerSection_bound (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lowerSection sem j hj hjA hproper k q d ≤ upperCeiling (D := D) k :=
  CanonicalGradeCutSections.section_bound sem j hj hjA hproper q.property.1 _
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))
    (CanonicalFieldLayer.profile_bound sem k (Cell D) id q) d

include hjk in
theorem lowerSection_supported (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    OrbitPrefixSupport.Supported k (upperGrid (D := D) k : Set ExtOrd) q.val
      (lowerSection sem j hj hjA hproper k q d) :=
  CanonicalGradeCutSections.section_supported sem j hj hjA hproper q.property.1 _ hjk.le
    (sourceGrid_endpoint le_rfl) d

include hjk in
theorem lowerSection_short (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    Short k (lowerSection sem j hj hjA hproper k q d) :=
  PairedCoupledSections.supported_short (fun _ hh => PairedBoundarySections.grid_short k hh)
    (CanonicalFieldLayer.profile_short sem k (Cell D) id q)
    (lowerSection_supported sem j hj hjA hproper k hjk q d)

include hjk in
theorem lowerSection_agreement (p q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (lowerSection sem j hj hjA hproper k p)
      (lowerSection sem j hj hjA hproper k q) h :=
  CanonicalGradeCutSections.section_agreement sem j hj hjA hproper p.property.1 _ q.property.1 _
    (fun _ hz => grid_lower_visible j k hjk hz)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl)) hh
    (PairedBoundarySections.grid_bound k hh) hag

abbrev scheme := SourceLayerCarrier.scheme (lowerScheme sem j hj hjA)
  (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA

abbrev oldCell (d : Cell (lowerScheme sem j hj hjA)) : Cell (scheme sem j hj hjA k hk hkA) :=
  SourceLayerCarrier.toCell (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA (.inl d)

abbrev controller (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :=
  SourceLayerCarrier.controller (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA q

def member (c : SourcePrefixLayer.Controller (scheme sem j hj hjA k hk hkA) k) :
    CanonicalFieldLayer.Profile sem k (Cell D) id :=
  (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk)).symm c

theorem member_controller (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :
    member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q) = q :=
  (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk)).symm_apply_apply q

abbrev ownerEquiv (c : Cell (lowerScheme sem j hj hjA)) :=
  SeparatedSourceLayerCarrier.ownerEquiv (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) c

def lower (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (scheme sem j hj hjA k hk hkA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d with
  | .inl x => lowerSection sem j hj hjA hproper k q x
  | .inr _ => ⊥

theorem lower_old (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lower sem j hj hjA hproper k hk hkA q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper k q d := by
  simp only [lower, oldCell, SourceLayerCarrier.toOcc_toCell]

def data : SourcePrefixLayer.Data (scheme sem j hj hjA k hk hkA) k (Cell D) where
  base := SeparatedSourceLayerCarrier.base (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper)
  max_grade d := by
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
        (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d with
    | inl x => exact lower_grade sem j hj hjA k hg hjk x
    | inr q => exact le_rfl
  grid := upperGrid (D := D) k
  bot_mem := sourceGrid_bot _ _
  ceiling := upperCeiling (D := D) k
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := PairedBoundarySections.grid_bound k hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem j hj hjA hproper k hk hkA hjk c).val
  lower c := lower sem j hj hjA hproper k hk hkA
    (member sem j hj hjA hproper k hk hkA hjk c)
  lower_bound c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d hd
    rw [lower_old]
    exact lowerSection_bound sem j hj hjA hproper k hjk _ x
  lower_lawful c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
    change RespectsSemanticsBelow (lowerSem sem j hj hjA hproper) _ (fun d =>
      lower sem j hj hjA hproper k hk hkA _ (oldCell sem j hj hjA k hk hkA d.1))
    simpa only [lower_old] using
      (lowerSection_lawful sem j hj hjA hproper k hjk _).toBelow _
  grid_agreement p q h hh hag d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d hd
    simpa only [lower_old] using
      lowerSection_agreement sem j hj hjA hproper k hjk _ _ hh hag x

abbrev rows := (data sem j hj hjA hproper k hg hk hkA hjk).rows
abbrev source (q : CanonicalFieldLayer.Profile sem k (Cell D) id) :=
  (data sem j hj hjA hproper k hg hk hkA hjk).profile (controller sem j hj hjA k hk hkA q)

theorem source_lower (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (lowerScheme sem j hj hjA)) :
    source sem j hj hjA hproper k hg hk hkA hjk q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper k q d := by
  rw [source, SourcePrefixLayer.Data.profile_old _ _ (SeparatedSourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) d)]
  change lower sem j hj hjA hproper k hk hkA
    (member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : CanonicalFieldLayer.Profile sem k (Cell D) id) (d : Cell D) :
    source sem j hj hjA hproper k hg hk hkA hjk q
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q.val d := by
  rw [source_lower, lowerSection_old sem j hj hjA hproper k]

theorem inherited_row (c : Cell (lowerScheme sem j hj hjA))
    (d : (lowerScheme sem j hj hjA).below ((lowerScheme sem j hj hjA).cell c)) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).E (oldCell sem j hj hjA k hk hkA c)
      (ownerEquiv sem j hj hjA hproper k hk hkA hjk c d) =
      (lowerSem sem j hj hjA hproper).E c d := by
  rw [SourcePrefixLayer.Data.row_old _ (SeparatedSourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem inherited_order : StrictMono (oldCell sem j hj hjA k hk hkA) :=
  SourceLayerCarrier.old_order _ _ _ _ _

theorem original_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).E
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA c))
      (ownerEquiv sem j hj hjA hproper k hk hkA hjk (lowerOld sem j hj hjA c)
        (GradeCutLayerCarrier.ownerEquiv D (CanonicalGradeCutSections.Profiles sem j)
          j hj hjA hproper c d)) = sem.E c d := by
  rw [inherited_row]
  exact CanonicalGradeCutSections.old_row sem j hj hjA hproper c d

theorem consistent (hs : sem.IsConsistent) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).IsConsistent := by
  apply SourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
  have he : (data sem j hj hjA hproper k hg hk hkA hjk).base.E
      (oldCell sem j hj hjA k hk hkA x) ∘ ownerEquiv sem j hj hjA hproper k hk hkA hjk x =
      (lowerSem sem j hj hjA hproper).E x := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact CanonicalGradeCutSections.consistent sem j hj hjA hproper hs x

theorem source_agreement (p q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (source sem j hj hjA hproper k hg hk hkA hjk p)
      (source sem j hj hjA hproper k hg hk hkA hjk q) h := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).profile_prefix hh
  change Agree (member sem j hj hjA hproper k hk hkA hjk
      (controller sem j hj hjA k hk hkA p)).val
    (member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q)).val h
  simpa only [member_controller] using hag

theorem source_supported (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    OrbitPrefixSupport.Supported k (upperGrid (D := D) k : Set ExtOrd) q.val
      (source sem j hj hjA hproper k hg hk hkA hjk q d) := by
  by_cases hd : (scheme sem j hj hjA k hk hkA).cell d = (A, k)
  · have he := (data sem j hj hjA hproper k hg hk hkA hjk).profile_new
      (controller sem j hj hjA k hk hkA q) ⟨d, hd⟩
    apply Or.inr
    apply Or.inl
    change (data sem j hj hjA hproper k hg hk hkA hjk).profile
      (controller sem j hj hjA k hk hkA q) d ∈ upperGrid (D := D) k
    rw [he]
    exact cut_mem (sourceGrid_bot _ _) _ _
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d hd
    rw [source_lower]
    exact lowerSection_supported sem j hj hjA hproper k hjk q x

theorem source_short (q : CanonicalFieldLayer.Profile sem k (Cell D) id)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    Short k (source sem j hj hjA hproper k hg hk hkA hjk q d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => PairedBoundarySections.grid_short k hh)
    (CanonicalFieldLayer.profile_short sem k (Cell D) id q)
    (source_supported sem j hj hjA hproper k hg hk hkA hjk q d)

theorem lower_full_short (c : Cell (lowerScheme sem j hj hjA))
    (hc : (lowerScheme sem j hj hjA).scope c = A)
    (d : (lowerScheme sem j hj hjA).below ((lowerScheme sem j hj hjA).cell c)) :
    Short ((lowerScheme sem j hj hjA).grade c)
      ((lowerSem sem j hj hjA hproper).E c d) := by
  have hjc : (lowerScheme sem j hj hjA).grade c ≤ j := by
    have hs := hc
    rw [CellScheme.scope, SourceLayerCarrier.cell_eq] at hs
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases he : SourceLayerCarrier.toOcc D (CanonicalGradeCutSections.Profiles sem j) j hj hjA c with
    | inl a =>
      rw [he] at hs
      exact (hproper a hs).elim
    | inr q => exact le_rfl
  obtain ⟨a, rfl⟩ := GradeCutLayerCarrier.exhaustive D
    (CanonicalGradeCutSections.Profiles sem j) j hj hjA c hjc
  obtain ⟨e, rfl⟩ := (GradeCutLayerCarrier.belowEquiv D
    (CanonicalGradeCutSections.Profiles sem j) j hj hjA _ hjc).surjective d
  have he := CanonicalGradeCutSections.lower_row sem j hj hjA hproper a
    ⟨e.1, by simpa only [GradeCutLayerCarrier.embed_cell] using e.2⟩
  have hv := CanonicalFieldLayer.full_source_short
    (CanonicalGradeCutSections.boundaryRows sem j) j
    (Cell D) (GradeCutBoundary.toCell D j) hj hjA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) a
    (by simpa only [CellScheme.scope, GradeCutLayerCarrier.embed_cell] using hc)
    ⟨e.1, by simpa only [GradeCutLayerCarrier.embed_cell] using e.2⟩
  rw [← he] at hv
  exact (congrArg (fun i => Short i _) (congrArg Prod.snd
    (GradeCutLayerCarrier.embed_cell D (CanonicalGradeCutSections.Profiles sem j)
      j hj hjA a))).mpr hv

theorem lower_proper_respects {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    {r : Cell (lowerScheme sem j hj hjA) → ExtOrd}
    (hread : ∀ d, r (lowerOld sem j hj hjA d) = p d)
    (c : Cell (lowerScheme sem j hj hjA)) (hc : (lowerScheme sem j hj hjA).scope c ≠ A) :
    RespectsSemanticsBelow (lowerSem sem j hj hjA hproper)
      ((lowerScheme sem j hj hjA).cell c) (fun d => r d.1) := by
  have hc' : (lowerScheme sem j hj hjA).cell c ≠ (A, j) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D
    (CanonicalGradeCutSections.Profiles sem j) j hj hjA c hc'
  apply (GradeCutLayerRows.old_respects_iff D (CanonicalGradeCutSections.Profiles sem j) j hj hjA
    hproper sem (CanonicalGradeCutSections.lowerRows sem j hj hjA hproper) x _).mpr
  change RespectsSemanticsBelow sem (D.cell x) (fun d => r (lowerOld sem j hj hjA d.1))
  simpa only [hread] using hp.toBelow (D.cell x)

theorem full_source_short (c : Cell (scheme sem j hj hjA k hk hkA))
    (hc : (scheme sem j hj hjA k hk hkA).scope c = A)
    (d : (scheme sem j hj hjA k hk hkA).below ((scheme sem j hj hjA k hk hkA).cell c)) :
    Short ((scheme sem j hj hjA k hk hkA).grade c)
      ((rows sem j hj hjA hproper k hg hk hkA hjk).E c d) := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).full_source_short
    (fun _ hh => PairedBoundarySections.grid_short k hh) _ _ c hc d
  · intro q x hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA x hx
    change Short k (lower sem j hj hjA hproper k hk hkA _
      (oldCell sem j hj hjA k hk hkA y))
    rw [lower_old]
    exact lowerSection_short sem j hj hjA hproper k hjk _ y
  · intro x hs hx e
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA x hx
    obtain ⟨z, rfl⟩ := (ownerEquiv sem j hj hjA hproper k hk hkA hjk y).surjective e
    have he := SeparatedSourceLayerCarrier.base_old (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) y z
    change (data sem j hj hjA hproper k hg hk hkA hjk).base.E _ _ = _ at he
    rw [he]
    have hi := SourceLayerCarrier.cell_toCell (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA (.inl y)
    change Short ((scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y)) _
    rw [show (scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y) =
      (lowerScheme sem j hj hjA).grade y from congrArg Prod.snd hi]
    exact lower_full_short sem j hj hjA hproper y
      ((congrArg Prod.fst hi).symm.trans hs) z

abbrev normalized {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) : CanonicalFieldLayer.Profile sem k (Cell D) id :=
  CanonicalFieldLayer.encode sem k (Cell D) id hg hp ht

variable {G : Finset ExtOrd} {C : ExtOrd}

/-- The new selected section decodes the complete coupled source, including
all retained lower controllers. Lower sections are not supplied as parameters. -/
def sectionOf {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (G : Finset ExtOrd) (C : ExtOrd)
    (d : Cell (scheme sem j hj hjA k hk hkA)) : ExtOrd :=
  PairedSlotDecoder.decode k (values p) G C
    (source sem j hj hjA hproper k hg hk hkA hjk (normalized sem k hg hp ht) d)

theorem section_boundary {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) (d : Cell D) :
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d := by
  rw [sectionOf, source_boundary]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_lawful {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) :
    RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk)
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C) := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).decoded_respects
    (controller sem j hj hjA k hk hkA (normalized sem k hg hp ht)) le_rfl
    (PairedSlotDecoder.decode_witness hG hC) _
    (full_source_short sem j hj hjA hproper k hg hk hkA hjk)
  intro c hc
  have hc' : (scheme sem j hj hjA k hk hkA).cell c ≠ (A, k) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA c hc'
  apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
  change RespectsSemanticsBelow (lowerSem sem j hj hjA hproper) _ (fun d =>
    PairedSlotDecoder.decode k (values p) G C
      (lower sem j hj hjA hproper k hk hkA
        (member sem j hj hjA hproper k hk hkA hjk
          (controller sem j hj hjA k hk hkA (normalized sem k hg hp ht)))
        (oldCell sem j hj hjA k hk hkA d.1)))
  simp only [member_controller, lower_old]
  apply lower_proper_respects sem j hj hjA hproper hp
    (r := fun y => PairedSlotDecoder.decode k (values p) G C
      (lowerSection sem j hj hjA hproper k (normalized sem k hg hp ht) y)) _ x
    (by simpa only [CellScheme.scope, oldCell, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index] using hc)
  intro d
  rw [lowerSection_old sem j hj hjA hproper k]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_bound {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis k C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨x, hx⟩ := mem_values.mp ha
  simpa only [hx] using hb x

theorem section_supported {K : ℕ} (hkK : k ≤ K) (hCG : C ∈ G)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C d) :=
  PairedSlotDecoder.decode_supported hkK hCG _

theorem section_diagonal {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis k C) (hb : ∀ d, p d ≤ C) :
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C
      (controller sem j hj hjA k hk hkA (normalized sem k hg hp ht)).1 = C := by
  unfold sectionOf source
  rw [SourcePrefixLayer.Data.profile_diagonal]
  exact decode_reserved_ceiling hC hb

theorem section_agreement {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hh : h ∈ G)
    (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp htp G C)
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hq htq G C) h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC hh hhC hhC htp htq hag
  have hs := source_agreement sem j hj hjA hproper k hg hk hkA hjk
    (normalized sem k hg hp htp) (normalized sem k hg hq htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC).mono hpReach hqReach (fun d _ => hcompare _)

/-- The constructed two-layer operator with independent owner grade k and
support grade K. The selected whole section is a conclusion, not an input. -/
theorem exists_supported_section {K : ℕ} (hkK : k ≤ K)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (hG : ∀ z ∈ G, SelfVis K z) (hCG : C ∈ G) (hCt : C ≠ ⊤)
    (hb : ∀ d, p d ≤ C) :
    ∃ r : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) r ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, r d ≤ C) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (r d)) := by
  have ht : ∀ d, p d ≠ ⊤ := by
    intro d hd
    exact hCt (top_le_iff.mp (hd ▸ hb d))
  have hv : ∀ z ∈ G, SelfVis k z := fun z hz => selfVis_mono (hG z hz) hkK
  exact ⟨sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C,
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hp ht hv (hv C hCG),
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hp ht hv (hv C hCG),
    section_bound sem j hj hjA hproper k hg hk hkA hjk hp ht (hv C hCG) hb,
    section_supported sem j hj hjA hproper k hg hk hkA hjk hkK hCG hp ht⟩

/-- Both coupled sections are constructed. All auxiliary capped values agree,
but no arbitrary lawful ambient on the coupled carrier is quantified here. -/
theorem exists_agreeing_sections {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hh : h ∈ G)
    (hhC : h ≤ C) (hag : Agree p q h) :
    ∃ r s : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) r ∧
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) s ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, s (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q d) ∧
      Agree r s h :=
  ⟨sectionOf sem j hj hjA hproper k hg hk hkA hjk hp htp G C,
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hq htq G C,
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hp htp hG hC,
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hq htq hG hC,
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hp htp hG hC,
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hq htq hG hC,
    section_agreement sem j hj hjA hproper k hg hk hkA hjk hp hq htp htq
      hG hC hh hhC hag⟩

end
end VaughtConjecture.Knight.CanonicalMixedGradeLayers

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.CanonicalLowerDomain
section _Consolidated_007

/-! # The actual lower domain of the canonical two-layer output

Adding the upper layer does not alter the lower-grade domain, its rows, or
availability. These are literal occurrence equivalences, not an assumption
that an arbitrary lower ambient extends to the whole output.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalLowerDomain
open Transform Value ExtOrd CanonicalMixedGradeLayers
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

def upperEquiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j) :
    (lowerScheme sem j hj hjA).below BJ ≃ (scheme sem j hj hjA k hk hkA).below BJ :=
  Equiv.ofBijective (fun d => ⟨oldCell sem j hj hjA k hk hkA d.1, by
    simpa only [oldCell, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using d.2⟩)
    ⟨by
      intro d e he
      exact Subtype.ext ((inherited_order sem j hj hjA k hk hkA).injective
        (congrArg Subtype.val he)), by
      intro d
      have hd : (scheme sem j hj hjA k hk hkA).cell d.1 ≠ (A, k) := by
        intro he
        have hg := d.2.2
        rw [he] at hg
        exact (not_le_of_gt hjk) (hg.trans hBJ)
      obtain ⟨e, he⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
        (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA d.1 hd
      have hem : GradedLe ((lowerScheme sem j hj hjA).cell e) BJ := by
        have hm := d.2
        rw [he, SourceLayerCarrier.cell_toCell] at hm
        exact hm
      exact ⟨⟨e, hem⟩, Subtype.ext he.symm⟩⟩

theorem upperEquiv_cell (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (d : (lowerScheme sem j hj hjA).below BJ) :
    (scheme sem j hj hjA k hk hkA).cell
      (upperEquiv sem j hj hjA k hk hkA hjk BJ hBJ d).1 =
      (lowerScheme sem j hj hjA).cell d.1 :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ (.inl d.1)

theorem upper_respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (p : (lowerScheme sem j hj hjA).below BJ → ExtOrd) :
    RespectsSemanticsBelow (lowerSem sem j hj hjA hproper) BJ p ↔
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ
        (p ∘ (upperEquiv sem j hj hjA k hk hkA hjk BJ hBJ).symm) := by
  apply respects_iff_of_equiv (upperEquiv sem j hj hjA k hk hkA hjk BJ hBJ)
    (fun d => ?_) (fun d e => ?_) (fun b d _ => ?_) p
  · exact (congrArg Prod.snd (upperEquiv_cell sem j hj hjA k hk hkA hjk BJ hBJ d)).symm
  · change ((lowerScheme sem j hj hjA).cell d.1).1 ⊆
        ((lowerScheme sem j hj hjA).cell e.1).1 ↔ _
    simp only [CellScheme.scope, upperEquiv_cell]
  · exact (inherited_row sem j hj hjA hproper k hg hk hkA hjk b.1 d).symm

def equiv (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j) :
    (CanonicalGradeCutSections.lower sem j hj hjA).below BJ ≃
      (scheme sem j hj hjA k hk hkA).below BJ :=
  (GradeCutLayerCarrier.belowEquiv D (CanonicalGradeCutSections.Profiles sem j)
    j hj hjA BJ hBJ).trans (upperEquiv sem j hj hjA k hk hkA hjk BJ hBJ)

theorem respects_iff (BJ : Finset ι × ℕ) (hBJ : BJ.2 ≤ j)
    (p : (CanonicalGradeCutSections.lower sem j hj hjA).below BJ → ExtOrd) :
    RespectsSemanticsBelow (CanonicalGradeCutSections.lowerRows sem j hj hjA hproper) BJ p ↔
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ
        (p ∘ (equiv sem j hj hjA k hk hkA hjk BJ hBJ).symm) := by
  exact (GradeCutLayerRows.lower_respects_iff D (CanonicalGradeCutSections.Profiles sem j)
    j hj hjA hproper sem (CanonicalGradeCutSections.lowerRows sem j hj hjA hproper)
    (CanonicalGradeCutSections.overlap sem j hj hjA hproper) BJ hBJ p).trans
    (upper_respects_iff sem j hj hjA hproper k hg hk hkA hjk BJ hBJ _)

theorem pullback_respects {BJ : Finset ι × ℕ} (hBJ : BJ.2 ≤ j)
    {q : (scheme sem j hj hjA k hk hkA).below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ q) :
    RespectsSemanticsBelow (CanonicalGradeCutSections.lowerRows sem j hj hjA hproper) BJ
      (q ∘ equiv sem j hj hjA k hk hkA hjk BJ hBJ) := by
  apply (respects_iff sem j hj hjA hproper k hg hk hkA hjk BJ hBJ _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq

end
end VaughtConjecture.Knight.CanonicalLowerDomain

end

end _Consolidated_007

-- Source: VaughtConjecture.Knight.CanonicalMixedAmbient
section _Consolidated_008

/-! # Arbitrary ambients on the constructed two-grade carrier

Availability on the new canonical rows chooses an actual canonical upper source
profile. Its clipped locality
witness reads the complete ambient cap vector, including both controller
layers. No hypothesis identifies the ambient with a constructed section.
The first reaching grid cut is produced, but prescribed-owner retuning at
that cut is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.CanonicalMixedAmbient

open Transform Value ExtOrd SourcePrefixRows CanonicalMixedGradeLayers
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

private def seed : CanonicalFieldLayer.Profile sem k (Cell D) id :=
  CanonicalFieldLayer.encode sem k (Cell D) id hg (p := fun _ => ⊥)
    (RespectsSemantics.bot sem) (fun _ => bot_ne_top)

abbrev target := (scheme sem j hj hjA k hk hkA).below (A, k)

/-- An arbitrary active ambient has a genuine source-family representation
at the original cap, with a constructed first reaching grid cut. -/
theorem exists_capped_source {q : target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    (d : target sem j hj hjA k hk hkA)
    (hd : (scheme sem j hj hjA k hk hkA).grade d.1 = k)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hb : γ ≠ ⊥) (hactive : γ ≤ q d) :
    ∃ (a : CanonicalFieldLayer.Profile sem k (Cell D) id) (τ : ExtOrd → ExtOrd) (h : ExtOrd),
      Witness (gTop k) τ ∧ (∀ x, τ x ≤ γ) ∧
      τ (upperCeiling (D := D) k) = γ ∧
      h ∈ upperGrid (D := D) k ∧ SelfVis k h ∧ ⊥ < h ∧
      h ≤ upperCeiling (D := D) k ∧ τ h = γ ∧
      (∀ z ∈ upperGrid (D := D) k, z < h → τ z < γ) ∧
      (∀ x : target sem j hj hjA k hk hkA,
        τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (q x) γ) ∧
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k)
        (fun x => τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1)) := by
  let F := data sem j hj hjA hproper k hg hk hkA hjk
  obtain ⟨c, τ, _, hτ, hbound, hC, hread⟩ := SourcePrefixAmbient.exists_active_source F
    (controller sem j hj hjA k hk hkA (seed sem k hg)) hq d hd hγ hactive
  let a := member sem j hj hjA hproper k hk hkA hjk c
  have ha : controller sem j hj hjA k hk hkA a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk)).apply_symm_apply c
  have hr (x : target sem j hj hjA k hk hkA) :
      τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (q x) γ := by
    change τ (F.profile (controller sem j hj hjA k hk hkA a) x.1) = _
    rw [ha]
    exact hread x
  obtain ⟨h, hh, hv, hp, hc, he, hm⟩ :=
    SourcePrefixAmbient.exists_first_cut F hτ hb hbound hC
  refine ⟨a, τ, h, hτ, hbound, hC, hh, hv, hp, hc, he, hm, hr, ?_⟩
  have hf : (fun x : target sem j hj hjA k hk hkA =>
      τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1)) =
      (fun x => min (q x) γ) := funext hr
  rw [hf]
  exact hq.cap hγ

/-- Cap agreement with a prescribed owner above the cap supplies activation.
This uses the actual inclusion of the prescribed lower domain. -/
theorem prescribed_owner_active {CI : Finset ι × ℕ} (hCI : GradedLe CI (A, k))
    {p : (scheme sem j hj hjA k hk hkA).below CI → ExtOrd}
    {q : target sem j hj hjA k hk hkA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ x : (scheme sem j hj hjA k hk hkA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (scheme sem j hj hjA k hk hkA).below CI) (hp : γ < p d) :
    γ ≤ q ⟨d.1, d.2.trans hCI⟩ :=
  (AmbientGradeCharts.cap_reaches_iff (hag d)).mp hp.le

/-- The active prescribed-high branch of Plan 29 supplies its capped ambient
normal form without a chosen controller, chosen witness, or ambient completion.
Only the CAPPED prescription is recovered; literal restoration above the cap
is the separate alignment problem. -/
theorem exists_source_of_prescribed_owner {CI : Finset ι × ℕ}
    (hCI : GradedLe CI (A, k))
    {p : (scheme sem j hj hjA k hk hkA).below CI → ExtOrd}
    {q : target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hb : γ ≠ ⊥)
    (hag : ∀ x : (scheme sem j hj hjA k hk hkA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (scheme sem j hj hjA k hk hkA).below CI)
    (hd : (scheme sem j hj hjA k hk hkA).grade d.1 = k) (hp : γ < p d) :
    ∃ (a : CanonicalFieldLayer.Profile sem k (Cell D) id) (τ : ExtOrd → ExtOrd),
      Witness (gTop k) τ ∧ (∀ x, τ x ≤ γ) ∧
      (∀ x : target sem j hj hjA k hk hkA,
        τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (q x) γ) ∧
      (∀ x : (scheme sem j hj hjA k hk hkA).below CI,
        τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (p x) γ) ∧
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k)
        (fun x => τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1)) := by
  have hactive := prescribed_owner_active sem j hj hjA k hk hkA hCI hag d hp
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hr, hl⟩ :=
    exists_capped_source sem j hj hjA hproper k hg hk hkA hjk hq
      ⟨d.1, d.2.trans hCI⟩ hd hγ hb hactive
  refine ⟨a, τ, hτ, hbound, hr, ?_, hl⟩
  intro x
  exact (hr ⟨x.1, x.2.trans hCI⟩).trans (hag x).symm

end
end VaughtConjecture.Knight.CanonicalMixedAmbient

end

end _Consolidated_008

-- Source: VaughtConjecture.Knight.CanonicalMixedPrefix
section _Consolidated_009

/-! # Constructed source-prefix sections on the canonical two-grade carrier

A lawful proper old-boundary repair agreeing with a canonical source at a
positive source-grid cut extends over both controller layers. Normalization,
the supported inverse, output lawfulness and every auxiliary source cap are
constructed here. This is source-prefix completion, not yet decoding against
an arbitrary ambient at an unrelated external cap.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalMixedPrefix
open Transform Value ExtOrd SourcePrefixRows CanonicalMixedGradeLayers
open CanonicalPairedInverse PairedSlotEncoding
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

/-- No supported inverse, coded completion, or output lawfulness is assumed.
The proper repaired old boundary is the input produced by ordinary old-face
amalgamation. Every actual controller coordinate retains its source cap. -/
theorem exists_section
    (a : CanonicalFieldLayer.Profile sem k (Cell D) id)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    {B : ℕ} (hB : B ≤ 2 * Fintype.card (Cell D) + 1)
    (hag : ∀ d, min (a.val d) (grid k B) = min (p d) (grid k B)) :
    ∃ r : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) r ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, min (r d) (grid k B) =
        min (source sem j hj hjA hproper k hg hk hkA hjk a d) (grid k B)) := by
  let F := data sem j hj hjA hproper k hg hk hkA hjk
  let b := normalized sem k hg hp ht
  have hb : ∀ d, min (b.val d) (grid k B) = min (a.val d) (grid k B) :=
    CanonicalPairedProfiles.normalize_cap (Cell D) k a.property.2 hag
  have hgrid : grid k B ∈ upperGrid (D := D) k :=
    PairedSlotComparison.sourceGrid_endpoint hB
  have hsource := source_agreement sem j hj hjA hproper k hg hk hkA hjk
    b a hgrid hb
  obtain ⟨κ, hw, hread, hfix, hreach, _⟩ :=
    CanonicalPairedInverse.exists_supported_inverse a.property.2 ht hag
  have hfixGrid : ∀ z ∈ upperGrid (D := D) k, z < grid k B → κ z = z := by
    classical
    intro z hz hzB
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hw.bot
    · obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hz
      apply hfix n
      by_contra hn
      have hBn : B ≤ n := Nat.le_of_not_gt hn
      have he : grid k B ≤ grid k n := ofOrd_le_ofOrd.mpr
        (add_le_add (by gcongr) le_rfl)
      exact (not_le_of_gt hzB) he
  have hfixBoundary : ∀ d, a.val d < grid k B → κ (a.val d) = a.val d := by
    intro d hd
    have hba : a.val d = b.val d := eq_of_cap_eq_lt (hb d).symm hd
    have hpa : a.val d = p d := eq_of_cap_eq_lt (hag d) hd
    calc
      κ (a.val d) = κ (b.val d) := congrArg κ hba
      _ = p d := hread d
      _ = a.val d := hpa.symm
  have hguard : grid k B ≤ gTop k k := by rw [gTop_of_le le_rfl]; exact le_top
  have hcaps := OrbitPrefixSupport.decode_agree hw (grid_visible k B) hguard hreach
    hfixGrid hfixBoundary (source_supported sem j hj hjA hproper k hg hk hkA hjk a)
    hsource
  have hpos : grid k B ≠ ⊥ := ofOrd_ne_bot _
  have hwhole := SharpWitnessComposition.map_respects_of_positive_cap_agreement
    ((F.profile_respects (controller sem j hj hjA k hk hkA b)).toBelow (A, k))
    ((F.profile_respects (controller sem j hj hjA k hk hkA a)).toBelow (A, k))
    (fun d => F.max_grade d.1) (SharpWitnessComposition.boundedMap_of_witness hw)
    hpos (fun d => hcaps d.1)
  refine ⟨fun d => κ (source sem j hj hjA hproper k hg hk hkA hjk b d),
    hwhole.toRespects (fun d => ⟨(scheme sem j hj hjA k hk hkA).isPlan.subset_of_mem
      ((scheme sem j hj hjA k hk hkA).scope_mem_plan d), F.max_grade d⟩), ?_, hcaps⟩
  intro d
  dsimp only
  rw [source_boundary]
  exact hread d

end
end VaughtConjecture.Knight.CanonicalMixedPrefix

end

end _Consolidated_009

-- Source: VaughtConjecture.Knight.PairedGradeCutSections
section _Consolidated_010

/-! # Constructed sections retaining higher proper owners

Construct the paired grade-j layer on the actual grade cut, then splice back
the entire proper boundary. The boundary may have higher-grade active owners.
Their rows and labels remain literal. No overlap compatibility, future locality
or lower completion is supplied as an input.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PairedGradeCutSections

open Transform Value ExtOrd SourcePrefixRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

abbrev boundary := GradeCutBoundary.scheme D j
abbrev boundaryRows := GradeCutBoundary.rows D j sem
abbrev Profiles := PairedBoundarySections.Profile (boundaryRows sem j) j
abbrev lower := PairedBoundarySections.scheme (boundaryRows sem j) j hj hA
abbrev lowerRows := PairedBoundarySections.rows (boundaryRows sem j) j hj hA
  (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
abbrev scheme := GradeCutLayerCarrier.enlarged D (Profiles sem j) j hj hA
abbrev rows := GradeCutLayerRows.rows D (Profiles sem j) j hj hA hproper sem
  (lowerRows sem j hj hA hproper)
abbrev old (c : Cell D) := SourceLayerCarrier.toCell D (Profiles sem j) j hj hA (.inl c)
abbrev lowerEmbed := GradeCutLayerCarrier.embed D (Profiles sem j) j hj hA

theorem overlap (c : Cell (boundary (D := D) j))
    (d : (boundary (D := D) j).below ((boundary (D := D) j).cell c)) :
    (lowerRows sem j hj hA hproper).E
      (SourceLayerCarrier.toCell (boundary (D := D) j) (Profiles sem j) j hj hA (.inl c))
      (GradeCutLayerCarrier.ownerEquiv (boundary (D := D) j) (Profiles sem j) j hj hA
        (GradeCutBoundary.proper D j hproper) c d) = (boundaryRows sem j).E c d :=
  PairedBoundarySections.inherited_row (boundaryRows sem j) j hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) c d

theorem consistent (hs : sem.IsConsistent) : (rows sem j hj hA hproper).IsConsistent :=
  GradeCutLayerRows.consistent D (Profiles sem j) j hj hA hproper sem
    (lowerRows sem j hj hA hproper) (overlap sem j hj hA hproper) hs
    (PairedBoundarySections.consistent (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.consistent D j sem hs))

theorem old_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hA hproper).E (old sem j hj hA c)
      (GradeCutLayerCarrier.ownerEquiv D (Profiles sem j) j hj hA hproper c d) = sem.E c d :=
  GradeCutLayerRows.old_row D (Profiles sem j) j hj hA hproper sem _ c d

theorem lower_row (c : Cell (lower sem j hj hA))
    (d : (lower sem j hj hA).below ((lower sem j hj hA).cell c)) :
    (rows sem j hj hA hproper).E (lowerEmbed sem j hj hA c)
      ⟨lowerEmbed sem j hj hA d.1, by
        simpa only [GradeCutLayerCarrier.embed_cell] using d.2⟩ =
      (lowerRows sem j hj hA hproper).E c d :=
  GradeCutLayerRows.embedded_row D (Profiles sem j) j hj hA hproper sem _
    (overlap sem j hj hA hproper) c d

variable {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
variable (ht : ∀ d : Cell (boundary (D := D) j), p (GradeCutBoundary.toCell D j d) ≠ ⊤)

def lowerSection (G : Finset ExtOrd) (C : ExtOrd) : Cell (lower sem j hj hA) → ExtOrd :=
  PairedBoundarySections.sectionOf (boundaryRows sem j) j hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
    (GradeCutBoundary.restrict_respects D j sem hp) ht G C

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) : Cell (scheme sem j hj hA) → ExtOrd :=
  GradeCutLayerRows.glue D (Profiles sem j) j hj hA p
    (lowerSection sem j hj hA hproper hp ht G C)

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem section_old (d : Cell D) :
    sectionOf sem j hj hA hproper hp ht G C (old sem j hj hA d) = p d :=
  GradeCutLayerRows.glue_old D (Profiles sem j) j hj hA p _ d

theorem section_lower (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C)
    (d : Cell (lower sem j hj hA)) :
    sectionOf sem j hj hA hproper hp ht G C (lowerEmbed sem j hj hA d) =
      lowerSection sem j hj hA hproper hp ht G C d :=
  GradeCutLayerRows.glue_embed D (Profiles sem j) j hj hA p _
    (PairedBoundarySections.section_old (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC) d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) :
    RespectsSemantics (rows sem j hj hA hproper) (sectionOf sem j hj hA hproper hp ht G C) :=
  GradeCutLayerRows.glue_respects D (Profiles sem j) j hj hA hproper sem _
    (overlap sem j hj hA hproper) hp
    (PairedBoundarySections.section_lawful (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC)
    (PairedBoundarySections.section_old (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hG hC)

theorem section_bound (hC : SelfVis j C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hA)) : sectionOf sem j hj hA hproper hp ht G C d ≤ C := by
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact hb c
  | inr q =>
    exact PairedBoundarySections.section_bound (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
      (GradeCutBoundary.restrict_respects D j sem hp) ht hC
      (fun c => hb (GradeCutBoundary.toCell D j c)) _

private theorem boundary_supported {K : ℕ} {H : Set ExtOrd} (d : Cell D) :
    OrbitPrefixSupport.Supported K H p (p d) := by
  rcases ExtOrd.cases (p d) with hb | ht | ⟨a, ha⟩
  · exact Or.inl hb
  · exact Or.inr (Or.inr ⟨d, K, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
  · by_cases hk : finitePart a < K
    · exact Or.inr (Or.inr ⟨d, finitePart a, hk.le, by
        rw [ha, extVisibilityReplace_of_finitePart_lt hk, limitPart_add_finitePart]⟩)
    · exact Or.inr (Or.inr ⟨d, K, le_rfl, by
        rw [ha, extVisibilityReplace_of_le_finitePart (not_lt.mp hk)]⟩)

theorem section_supported {K : ℕ} (hjK : j ≤ K) (hCG : C ∈ G)
    (d : Cell (scheme sem j hj hA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j hj hA hproper hp ht G C d) := by
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact boundary_supported c
  | inr q =>
    have hs := PairedBoundarySections.section_supported (boundaryRows sem j) j hj hA
      (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) hjK hCG
      (GradeCutBoundary.restrict_respects D j sem hp) ht
      (SourceLayerCarrier.toCell (boundary (D := D) j) (Profiles sem j) j hj hA (.inr q))
    rcases hs with hz | hg | ⟨c, i, hi, hc⟩
    · exact Or.inl hz
    · exact Or.inr (Or.inl hg)
    · exact Or.inr (Or.inr ⟨GradeCutBoundary.toCell D j c, i, hi, hc⟩)

theorem section_agreement {q : Cell D → ExtOrd} (hq : RespectsSemantics sem q)
    (htq : ∀ d : Cell (boundary (D := D) j), q (GradeCutBoundary.toCell D j d) ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hC' : SelfVis j C')
    (hh : h ∈ G) (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    Agree (sectionOf sem j hj hA hproper hp ht G C)
      (sectionOf sem j hj hA hproper hq htq G C') h := by
  have hl := PairedBoundarySections.section_agreement (boundaryRows sem j) j hj hA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j)
    (GradeCutBoundary.restrict_respects D j sem hp) (GradeCutBoundary.restrict_respects D j sem hq)
    ht htq hG hC hC' hh hhC hhC' (fun d => hag (GradeCutBoundary.toCell D j d))
  intro d
  unfold sectionOf GradeCutLayerRows.glue
  cases SourceLayerCarrier.toOcc D (Profiles sem j) j hj hA d with
  | inl c => exact hag c
  | inr q => exact hl _

include hp ht in
/-- The lower layer is constructed, not supplied. Higher proper owners may be
active above the agreement cap, and even top; only the decoded grade cut is
required to be bottom/proper-valued. -/
theorem exists_supported_section {K : ℕ} (hjK : j ≤ K)
    (hG : ∀ z ∈ G, SelfVis j z) (hC : SelfVis j C) (hCG : C ∈ G) :
    ∃ r : Cell (scheme sem j hj hA) → ExtOrd,
      RespectsSemantics (rows sem j hj hA hproper) r ∧
      (∀ d, r (old sem j hj hA d) = p d) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (r d)) :=
  ⟨sectionOf sem j hj hA hproper hp ht G C,
    section_lawful sem j hj hA hproper hp ht hG hC,
    section_old sem j hj hA hproper hp ht,
    section_supported sem j hj hA hproper hp ht hjK hCG⟩

end
end VaughtConjecture.Knight.PairedGradeCutSections

end

end _Consolidated_010

-- Source: VaughtConjecture.Knight.PairedMixedGradeLayers
section _Consolidated_011

/-! # Upper controller rows over the actual grade-cut splice

Retained proper owners may have the upper grade. Separation uses their scope,
not an artificial strict grade bound. The lower full-scope controllers and all
proper owners are retained literally; their source readings are constructed by
the grade-cut section operator on the entire enlarged lower carrier.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PairedMixedGradeLayers

open Transform Value ExtOrd SourcePrefixRows SharpWitnessComposition
open PairedSlotEncoding PairedSlotComparison
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)

abbrev lowerScheme := PairedGradeCutSections.scheme sem j hj hjA
abbrev lowerSem := PairedGradeCutSections.rows sem j hj hjA hproper
abbrev lowerOld := PairedGradeCutSections.old sem j hj hjA

variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

include hg hjk in
theorem lower_grade (d : Cell (lowerScheme sem j hj hjA)) :
    (lowerScheme sem j hj hjA).grade d ≤ k := by
  rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
  cases SourceLayerCarrier.toOcc D (PairedGradeCutSections.Profiles sem j) j hj hjA d with
  | inl c => exact hg c
  | inr q => exact hjk.le

include hproper hjk in
theorem lower_separated (d : Cell (lowerScheme sem j hj hjA)) :
    ¬ GradedLe (A, k) ((lowerScheme sem j hj hjA).cell d) := by
  rw [SourceLayerCarrier.cell_eq]
  cases SourceLayerCarrier.toOcc D (PairedGradeCutSections.Profiles sem j) j hj hjA d with
  | inl c =>
    intro hc
    exact hproper c (Finset.Subset.antisymm
      (D.isPlan.subset_of_mem (D.scope_mem_plan c)) hc.1)
  | inr q => exact fun hc => (not_le_of_gt hjk) hc.2

abbrev upperGrid := sourceGrid k (Fintype.card (Cell D))
abbrev upperCeiling := PairedBoundarySections.ceiling (D := D) k

abbrev lowerSection (q : PairedBoundarySections.Profile sem k) :
    Cell (lowerScheme sem j hj hjA) → ExtOrd :=
  PairedGradeCutSections.sectionOf sem j hj hjA hproper q.property.1
    (fun d => PairedCoupledSections.profile_proper sem k q (GradeCutBoundary.toCell D j d))
    (upperGrid (D := D) k) (upperCeiling (D := D) k)

include hjk in
theorem grid_lower_visible {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) :
    SelfVis j h := selfVis_mono (sourceGrid_visible hh) hjk.le

include hjk in
theorem lowerSection_lawful (q : PairedBoundarySections.Profile sem k) :
    RespectsSemantics (lowerSem sem j hj hjA hproper)
      (lowerSection sem j hj hjA hproper k q) :=
  PairedGradeCutSections.section_lawful sem j hj hjA hproper q.property.1 _
    (fun _ hh => grid_lower_visible j k hjk hh)
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))

theorem lowerSection_old (q : PairedBoundarySections.Profile sem k) (d : Cell D) :
    lowerSection sem j hj hjA hproper k q (lowerOld sem j hj hjA d) = q.val d :=
  PairedGradeCutSections.section_old sem j hj hjA hproper q.property.1 _ d

include hjk in
theorem lowerSection_bound (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lowerSection sem j hj hjA hproper k q d ≤ upperCeiling (D := D) k :=
  PairedGradeCutSections.section_bound sem j hj hjA hproper q.property.1 _
    (grid_lower_visible j k hjk (sourceGrid_endpoint le_rfl))
    (PairedBoundarySections.profile_bound sem k q) d

include hjk in
theorem lowerSection_supported (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    OrbitPrefixSupport.Supported k (upperGrid (D := D) k : Set ExtOrd) q.val
      (lowerSection sem j hj hjA hproper k q d) :=
  PairedGradeCutSections.section_supported sem j hj hjA hproper q.property.1 _ hjk.le
    (sourceGrid_endpoint le_rfl) d

include hjk in
theorem lowerSection_short (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    Short k (lowerSection sem j hj hjA hproper k q d) :=
  PairedCoupledSections.supported_short (fun _ hh => PairedBoundarySections.grid_short k hh)
    q.property.2.2 (lowerSection_supported sem j hj hjA hproper k hjk q d)

include hjk in
theorem lowerSection_agreement (p q : PairedBoundarySections.Profile sem k)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (lowerSection sem j hj hjA hproper k p)
      (lowerSection sem j hj hjA hproper k q) h :=
  PairedGradeCutSections.section_agreement sem j hj hjA hproper p.property.1 _ q.property.1 _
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
  (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk)).symm c

theorem member_controller (q : PairedBoundarySections.Profile sem k) :
    member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q) = q :=
  (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk)).symm_apply_apply q

abbrev ownerEquiv (c : Cell (lowerScheme sem j hj hjA)) :=
  SeparatedSourceLayerCarrier.ownerEquiv (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) c

def lower (q : PairedBoundarySections.Profile sem k)
    (d : Cell (scheme sem j hj hjA k hk hkA)) : ExtOrd :=
  match SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d with
  | .inl x => lowerSection sem j hj hjA hproper k q x
  | .inr _ => ⊥

theorem lower_old (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    lower sem j hj hjA hproper k hk hkA q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper k q d := by
  simp only [lower, oldCell, SourceLayerCarrier.toOcc_toCell]

def data : SourcePrefixLayer.Data (scheme sem j hj hjA k hk hkA) k (Cell D) where
  base := SeparatedSourceLayerCarrier.base (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper)
  max_grade d := by
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases SourceLayerCarrier.toOcc (lowerScheme sem j hj hjA)
        (PairedBoundarySections.Profile sem k) k hk hkA d with
    | inl x => exact lower_grade sem j hj hjA k hg hjk x
    | inr q => exact le_rfl
  grid := upperGrid (D := D) k
  bot_mem := sourceGrid_bot _ _
  ceiling := upperCeiling (D := D) k
  ceiling_mem := sourceGrid_endpoint le_rfl
  grid_bound _ hh := PairedBoundarySections.grid_bound k hh
  grid_visible _ hh := sourceGrid_visible hh
  boundary c := (member sem j hj hjA hproper k hk hkA hjk c).val
  lower c := lower sem j hj hjA hproper k hk hkA
    (member sem j hj hjA hproper k hk hkA hjk c)
  lower_bound c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    rw [lower_old]
    exact lowerSection_bound sem j hj hjA hproper k hjk _ x
  lower_lawful c d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
    change RespectsSemanticsBelow (lowerSem sem j hj hjA hproper) _ (fun d =>
      lower sem j hj hjA hproper k hk hkA _ (oldCell sem j hj hjA k hk hkA d.1))
    simpa only [lower_old] using
      (lowerSection_lawful sem j hj hjA hproper k hjk _).toBelow _
  grid_agreement p q h hh hag d hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    simpa only [lower_old] using
      lowerSection_agreement sem j hj hjA hproper k hjk _ _ hh hag x

abbrev rows := (data sem j hj hjA hproper k hg hk hkA hjk).rows
abbrev source (q : PairedBoundarySections.Profile sem k) :=
  (data sem j hj hjA hproper k hg hk hkA hjk).profile (controller sem j hj hjA k hk hkA q)

theorem source_lower (q : PairedBoundarySections.Profile sem k)
    (d : Cell (lowerScheme sem j hj hjA)) :
    source sem j hj hjA hproper k hg hk hkA hjk q (oldCell sem j hj hjA k hk hkA d) =
      lowerSection sem j hj hjA hproper k q d := by
  rw [source, SourcePrefixLayer.Data.profile_old _ _ (SeparatedSourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) d)]
  change lower sem j hj hjA hproper k hk hkA
    (member sem j hj hjA hproper k hk hkA hjk (controller sem j hj hjA k hk hkA q)) _ = _
  rw [member_controller, lower_old]

theorem source_boundary (q : PairedBoundarySections.Profile sem k) (d : Cell D) :
    source sem j hj hjA hproper k hg hk hkA hjk q
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q.val d := by
  rw [source_lower, lowerSection_old sem j hj hjA hproper k]

theorem inherited_row (c : Cell (lowerScheme sem j hj hjA))
    (d : (lowerScheme sem j hj hjA).below ((lowerScheme sem j hj hjA).cell c)) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).E (oldCell sem j hj hjA k hk hkA c)
      (ownerEquiv sem j hj hjA hproper k hk hkA hjk c d) =
      (lowerSem sem j hj hjA hproper).E c d := by
  rw [SourcePrefixLayer.Data.row_old _ (SeparatedSourceLayerCarrier.old_not_full
    (lowerScheme sem j hj hjA) (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ c d

theorem inherited_order : StrictMono (oldCell sem j hj hjA k hk hkA) :=
  SourceLayerCarrier.old_order _ _ _ _ _

theorem original_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).E
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA c))
      (ownerEquiv sem j hj hjA hproper k hk hkA hjk (lowerOld sem j hj hjA c)
        (GradeCutLayerCarrier.ownerEquiv D (PairedGradeCutSections.Profiles sem j)
          j hj hjA hproper c d)) = sem.E c d := by
  rw [inherited_row]
  exact PairedGradeCutSections.old_row sem j hj hjA hproper c d

theorem consistent (hs : sem.IsConsistent) :
    (rows sem j hj hjA hproper k hg hk hkA hjk).IsConsistent := by
  apply SourcePrefixLayer.Data.consistent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
  have he : (data sem j hj hjA hproper k hg hk hkA hjk).base.E
      (oldCell sem j hj hjA k hk hkA x) ∘ ownerEquiv sem j hj hjA hproper k hk hkA hjk x =
      (lowerSem sem j hj hjA hproper).E x := by
    funext d
    exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ _ _ x d
  rw [he]
  exact PairedGradeCutSections.consistent sem j hj hjA hproper hs x

theorem source_agreement (p q : PairedBoundarySections.Profile sem k)
    {h : ExtOrd} (hh : h ∈ upperGrid (D := D) k) (hag : Agree p.val q.val h) :
    Agree (source sem j hj hjA hproper k hg hk hkA hjk p)
      (source sem j hj hjA hproper k hg hk hkA hjk q) h := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).profile_prefix hh
  simpa only [data, member_controller] using hag

theorem source_supported (q : PairedBoundarySections.Profile sem k)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    OrbitPrefixSupport.Supported k (upperGrid (D := D) k : Set ExtOrd) q.val
      (source sem j hj hjA hproper k hg hk hkA hjk q d) := by
  by_cases hd : (scheme sem j hj hjA k hk hkA).cell d = (A, k)
  · have he := (data sem j hj hjA hproper k hg hk hkA hjk).profile_new
      (controller sem j hj hjA k hk hkA q) ⟨d, hd⟩
    apply Or.inr
    apply Or.inl
    change (data sem j hj hjA hproper k hg hk hkA hjk).profile
      (controller sem j hj hjA k hk hkA q) d ∈ upperGrid (D := D) k
    rw [he]
    exact cut_mem (sourceGrid_bot _ _) _ _
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA d hd
    rw [source_lower]
    exact lowerSection_supported sem j hj hjA hproper k hjk q x

theorem source_short (q : PairedBoundarySections.Profile sem k)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    Short k (source sem j hj hjA hproper k hg hk hkA hjk q d) :=
  PairedCoupledSections.supported_short
    (fun _ hh => PairedBoundarySections.grid_short k hh) q.property.2.2
    (source_supported sem j hj hjA hproper k hg hk hkA hjk q d)

theorem lower_full_short (c : Cell (lowerScheme sem j hj hjA))
    (hc : (lowerScheme sem j hj hjA).scope c = A)
    (d : (lowerScheme sem j hj hjA).below ((lowerScheme sem j hj hjA).cell c)) :
    Short ((lowerScheme sem j hj hjA).grade c)
      ((lowerSem sem j hj hjA hproper).E c d) := by
  have hjc : (lowerScheme sem j hj hjA).grade c ≤ j := by
    have hs := hc
    rw [CellScheme.scope, SourceLayerCarrier.cell_eq] at hs
    rw [CellScheme.grade, SourceLayerCarrier.cell_eq]
    cases he : SourceLayerCarrier.toOcc D (PairedGradeCutSections.Profiles sem j) j hj hjA c with
    | inl a =>
      rw [he] at hs
      exact (hproper a hs).elim
    | inr q => exact le_rfl
  obtain ⟨a, rfl⟩ := GradeCutLayerCarrier.exhaustive D
    (PairedGradeCutSections.Profiles sem j) j hj hjA c hjc
  obtain ⟨e, rfl⟩ := (GradeCutLayerCarrier.belowEquiv D
    (PairedGradeCutSections.Profiles sem j) j hj hjA _ hjc).surjective d
  have he := PairedGradeCutSections.lower_row sem j hj hjA hproper a
    ⟨e.1, by simpa only [GradeCutLayerCarrier.embed_cell] using e.2⟩
  have hv := PairedBoundarySections.full_source_short
    (PairedGradeCutSections.boundaryRows sem j) j hj hjA
    (GradeCutBoundary.proper D j hproper) (GradeCutBoundary.grade_bound D j) a
    (by simpa only [CellScheme.scope, GradeCutLayerCarrier.embed_cell] using hc)
    ⟨e.1, by simpa only [GradeCutLayerCarrier.embed_cell] using e.2⟩
  rw [← he] at hv
  exact (congrArg (fun i => Short i _) (congrArg Prod.snd
    (GradeCutLayerCarrier.embed_cell D (PairedGradeCutSections.Profiles sem j) j hj hjA a))).mpr hv

theorem lower_proper_respects {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    {r : Cell (lowerScheme sem j hj hjA) → ExtOrd}
    (hread : ∀ d, r (lowerOld sem j hj hjA d) = p d)
    (c : Cell (lowerScheme sem j hj hjA)) (hc : (lowerScheme sem j hj hjA).scope c ≠ A) :
    RespectsSemanticsBelow (lowerSem sem j hj hjA hproper)
      ((lowerScheme sem j hj hjA).cell c) (fun d => r d.1) := by
  have hc' : (lowerScheme sem j hj hjA).cell c ≠ (A, j) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D
    (PairedGradeCutSections.Profiles sem j) j hj hjA c hc'
  apply (GradeCutLayerRows.old_respects_iff D (PairedGradeCutSections.Profiles sem j) j hj hjA
    hproper sem (PairedGradeCutSections.lowerRows sem j hj hjA hproper) x _).mpr
  change RespectsSemanticsBelow sem (D.cell x) (fun d => r (lowerOld sem j hj hjA d.1))
  simpa only [hread] using hp.toBelow (D.cell x)

theorem full_source_short (c : Cell (scheme sem j hj hjA k hk hkA))
    (hc : (scheme sem j hj hjA k hk hkA).scope c = A)
    (d : (scheme sem j hj hjA k hk hkA).below ((scheme sem j hj hjA k hk hkA).cell c)) :
    Short ((scheme sem j hj hjA k hk hkA).grade c)
      ((rows sem j hj hjA hproper k hg hk hkA hjk).E c d) := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).full_source_short
    (fun _ hh => PairedBoundarySections.grid_short k hh) _ _ c hc d
  · intro q x hx
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA x hx
    change Short k (lower sem j hj hjA hproper k hk hkA _
      (oldCell sem j hj hjA k hk hkA y))
    rw [lower_old]
    exact lowerSection_short sem j hj hjA hproper k hjk _ y
  · intro x hs hx e
    obtain ⟨y, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA x hx
    obtain ⟨z, rfl⟩ := (ownerEquiv sem j hj hjA hproper k hk hkA hjk y).surjective e
    have he := SeparatedSourceLayerCarrier.base_old (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) y z
    change (data sem j hj hjA hproper k hg hk hkA hjk).base.E _ _ = _ at he
    rw [he]
    have hi := SourceLayerCarrier.cell_toCell (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA (.inl y)
    change Short ((scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y)) _
    rw [show (scheme sem j hj hjA k hk hkA).grade (oldCell sem j hj hjA k hk hkA y) =
      (lowerScheme sem j hj hjA).grade y from congrArg Prod.snd hi]
    exact lower_full_short sem j hj hjA hproper y
      ((congrArg Prod.fst hi).symm.trans hs) z

abbrev normalized {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) : PairedBoundarySections.Profile sem k :=
  PairedBoundarySections.encode sem k hg hp ht

variable {G : Finset ExtOrd} {C : ExtOrd}

/-- The new selected section decodes the complete coupled source, including
all retained lower controllers. Lower sections are not supplied as parameters. -/
def sectionOf {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (G : Finset ExtOrd) (C : ExtOrd)
    (d : Cell (scheme sem j hj hjA k hk hkA)) : ExtOrd :=
  PairedSlotDecoder.decode k (values p) G C
    (source sem j hj hjA hproper k hg hk hkA hjk (normalized sem k hg hp ht) d)

theorem section_boundary {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) (d : Cell D) :
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C
      (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d := by
  rw [sectionOf, source_boundary]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_lawful {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) :
    RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk)
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C) := by
  apply (data sem j hj hjA hproper k hg hk hkA hjk).decoded_respects
    (controller sem j hj hjA k hk hkA (normalized sem k hg hp ht)) le_rfl
    (PairedSlotDecoder.decode_witness hG hC) _
    (full_source_short sem j hj hjA hproper k hg hk hkA hjk)
  intro c hc
  have hc' : (scheme sem j hj hjA k hk hkA).cell c ≠ (A, k) :=
    fun he => hc (congrArg Prod.fst he)
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA c hc'
  apply (SeparatedSourceLayerCarrier.base_respects_iff (lowerScheme sem j hj hjA)
    (PairedBoundarySections.Profile sem k) k hk hkA
    (lower_separated sem j hj hjA hproper k hjk) (lowerSem sem j hj hjA hproper) x _).mpr
  change RespectsSemanticsBelow (lowerSem sem j hj hjA hproper) _ (fun d =>
    PairedSlotDecoder.decode k (values p) G C
      (lower sem j hj hjA hproper k hk hkA
        (member sem j hj hjA hproper k hk hkA hjk
          (controller sem j hj hjA k hk hkA (normalized sem k hg hp ht)))
        (oldCell sem j hj hjA k hk hkA d.1)))
  simp only [member_controller, lower_old]
  apply lower_proper_respects sem j hj hjA hproper hp
    (r := fun y => PairedSlotDecoder.decode k (values p) G C
      (lowerSection sem j hj hjA hproper k (normalized sem k hg hp ht) y)) _ x
    (by simpa only [CellScheme.scope, oldCell, SourceLayerCarrier.cell_toCell,
      SourceLayerCarrier.index] using hc)
  intro d
  rw [lowerSection_old sem j hj hjA hproper k]
  exact PairedSlotDecoder.decode_normalize hG hC ht d

theorem section_bound {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis k C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C d ≤ C := by
  apply PairedSlotDecoder.decode_le hC
  intro a ha
  obtain ⟨x, hx⟩ := mem_values.mp ha
  simpa only [hx] using hb x

theorem section_supported {K : ℕ} (hkK : k ≤ K) (hCG : C ∈ G)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)
    (d : Cell (scheme sem j hj hjA k hk hkA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C d) :=
  PairedSlotDecoder.decode_supported hkK hCG _

theorem section_diagonal {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (ht : ∀ d, p d ≠ ⊤) (hC : SelfVis k C) (hb : ∀ d, p d ≤ C) :
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C
      (controller sem j hj hjA k hk hkA (normalized sem k hg hp ht)).1 = C := by
  unfold sectionOf source
  rw [SourcePrefixLayer.Data.profile_diagonal]
  exact decode_reserved_ceiling hC hb

theorem section_agreement {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hC' : SelfVis k C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    Agree (sectionOf sem j hj hjA hproper k hg hk hkA hjk hp htp G C)
      (sectionOf sem j hj hjA hproper k hg hk hkA hjk hq htq G C') h := by
  obtain ⟨heG, _, heAgree, hpReach, hqReach, hcompare⟩ :=
    largestCommonCut_spec hG hC hC' hh hhC hhC' htp htq hag
  have hs := source_agreement sem j hj hjA hproper k hg hk hkA hjk
    (normalized sem k hg hp htp) (normalized sem k hg hq htq) heG heAgree
  exact hs.decode (PairedSlotDecoder.decode_witness hG hC).mono
    (PairedSlotDecoder.decode_witness hG hC').mono hpReach hqReach (fun d _ => hcompare _)

/-- The constructed two-layer operator with independent owner grade k and
support grade K. The selected whole section is a conclusion, not an input. -/
theorem exists_supported_section {K : ℕ} (hkK : k ≤ K)
    {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p)
    (hG : ∀ z ∈ G, SelfVis K z) (hCG : C ∈ G) (hCt : C ≠ ⊤)
    (hb : ∀ d, p d ≤ C) :
    ∃ r : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) r ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, r d ≤ C) ∧
      (∀ d, OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (r d)) := by
  have ht : ∀ d, p d ≠ ⊤ := by
    intro d hd
    exact hCt (top_le_iff.mp (hd ▸ hb d))
  have hv : ∀ z ∈ G, SelfVis k z := fun z hz => selfVis_mono (hG z hz) hkK
  exact ⟨sectionOf sem j hj hjA hproper k hg hk hkA hjk hp ht G C,
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hp ht hv (hv C hCG),
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hp ht hv (hv C hCG),
    section_bound sem j hj hjA hproper k hg hk hkA hjk hp ht (hv C hCG) hb,
    section_supported sem j hj hjA hproper k hg hk hkA hjk hkK hCG hp ht⟩

/-- Both coupled sections are constructed. All auxiliary capped values agree,
but no arbitrary lawful ambient on the coupled carrier is quantified here. -/
theorem exists_agreeing_sections {p q : Cell D → ExtOrd}
    (hp : RespectsSemantics sem p) (hq : RespectsSemantics sem q)
    (htp : ∀ d, p d ≠ ⊤) (htq : ∀ d, q d ≠ ⊤)
    {C' h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z)
    (hC : SelfVis k C) (hC' : SelfVis k C') (hh : h ∈ G)
    (hhC : h ≤ C) (hhC' : h ≤ C') (hag : Agree p q h) :
    ∃ r s : Cell (scheme sem j hj hjA k hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) r ∧
      RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) s ∧
      (∀ d, r (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = p d) ∧
      (∀ d, s (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d)) = q d) ∧
      Agree r s h :=
  ⟨sectionOf sem j hj hjA hproper k hg hk hkA hjk hp htp G C,
    sectionOf sem j hj hjA hproper k hg hk hkA hjk hq htq G C',
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hp htp hG hC,
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hq htq hG hC',
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hp htp hG hC,
    section_boundary sem j hj hjA hproper k hg hk hkA hjk hq htq hG hC',
    section_agreement sem j hj hjA hproper k hg hk hkA hjk hp hq htp htq
      hG hC hC' hh hhC hhC' hag⟩

end
end VaughtConjecture.Knight.PairedMixedGradeLayers

end

end _Consolidated_011

-- Source: VaughtConjecture.Knight.PairedMixedAmbient
section _Consolidated_012

/-! # Arbitrary ambients on the constructed two-grade carrier

Availability chooses an actual upper source profile. Its clipped locality
witness reads the complete ambient cap vector, including both controller
layers. No hypothesis identifies the ambient with a constructed section.
The first reaching grid cut is produced, but prescribed-owner retuning at
that cut is not asserted here.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.PairedMixedAmbient

open Transform Value ExtOrd SourcePrefixRows PairedMixedGradeLayers
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

private def seed : PairedBoundarySections.Profile sem k :=
  PairedBoundarySections.encode sem k hg (RespectsSemantics.bot sem) (fun _ => bot_ne_top)

abbrev target := (scheme sem j hj hjA k hk hkA).below (A, k)

/-- An arbitrary active ambient has a genuine source-family representation
at the original cap, with a constructed first reaching grid cut. -/
theorem exists_capped_source {q : target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    (d : target sem j hj hjA k hk hkA)
    (hd : (scheme sem j hj hjA k hk hkA).grade d.1 = k)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hb : γ ≠ ⊥) (hactive : γ ≤ q d) :
    ∃ (a : PairedBoundarySections.Profile sem k) (τ : ExtOrd → ExtOrd) (h : ExtOrd),
      Witness (gTop k) τ ∧ (∀ x, τ x ≤ γ) ∧
      τ (upperCeiling (D := D) k) = γ ∧
      h ∈ upperGrid (D := D) k ∧ SelfVis k h ∧ ⊥ < h ∧
      h ≤ upperCeiling (D := D) k ∧ τ h = γ ∧
      (∀ z ∈ upperGrid (D := D) k, z < h → τ z < γ) ∧
      (∀ x : target sem j hj hjA k hk hkA,
        τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (q x) γ) ∧
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k)
        (fun x => τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1)) := by
  let F := data sem j hj hjA hproper k hg hk hkA hjk
  obtain ⟨c, τ, _, hτ, hbound, hC, hread⟩ := SourcePrefixAmbient.exists_active_source F
    (controller sem j hj hjA k hk hkA (seed sem k hg)) hq d hd hγ hactive
  let a := member sem j hj hjA hproper k hk hkA hjk c
  have ha : controller sem j hj hjA k hk hkA a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv (lowerScheme sem j hj hjA)
      (PairedBoundarySections.Profile sem k) k hk hkA
      (lower_separated sem j hj hjA hproper k hjk)).apply_symm_apply c
  have hr (x : target sem j hj hjA k hk hkA) :
      τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (q x) γ := by
    change τ (F.profile (controller sem j hj hjA k hk hkA a) x.1) = _
    rw [ha]
    exact hread x
  obtain ⟨h, hh, hv, hp, hc, he, hm⟩ :=
    SourcePrefixAmbient.exists_first_cut F hτ hb hbound hC
  refine ⟨a, τ, h, hτ, hbound, hC, hh, hv, hp, hc, he, hm, hr, ?_⟩
  have hf : (fun x : target sem j hj hjA k hk hkA =>
      τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1)) =
      (fun x => min (q x) γ) := funext hr
  rw [hf]
  exact hq.cap hγ

/-- Cap agreement with a prescribed owner above the cap supplies activation.
This uses the actual inclusion of the prescribed lower domain. -/
theorem prescribed_owner_active {CI : Finset ι × ℕ} (hCI : GradedLe CI (A, k))
    {p : (scheme sem j hj hjA k hk hkA).below CI → ExtOrd}
    {q : target sem j hj hjA k hk hkA → ExtOrd} {γ : ExtOrd}
    (hag : ∀ x : (scheme sem j hj hjA k hk hkA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (scheme sem j hj hjA k hk hkA).below CI) (hp : γ < p d) :
    γ ≤ q ⟨d.1, d.2.trans hCI⟩ :=
  (AmbientGradeCharts.cap_reaches_iff (hag d)).mp hp.le

/-- The active prescribed-high branch of Plan 29 supplies its capped ambient
normal form without a chosen controller, chosen witness, or ambient completion.
Only the CAPPED prescription is recovered; literal restoration above the cap
is the separate alignment problem. -/
theorem exists_source_of_prescribed_owner {CI : Finset ι × ℕ}
    (hCI : GradedLe CI (A, k))
    {p : (scheme sem j hj hjA k hk hkA).below CI → ExtOrd}
    {q : target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hb : γ ≠ ⊥)
    (hag : ∀ x : (scheme sem j hj hjA k hk hkA).below CI,
      min (p x) γ = min (q ⟨x.1, x.2.trans hCI⟩) γ)
    (d : (scheme sem j hj hjA k hk hkA).below CI)
    (hd : (scheme sem j hj hjA k hk hkA).grade d.1 = k) (hp : γ < p d) :
    ∃ (a : PairedBoundarySections.Profile sem k) (τ : ExtOrd → ExtOrd),
      Witness (gTop k) τ ∧ (∀ x, τ x ≤ γ) ∧
      (∀ x : target sem j hj hjA k hk hkA,
        τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (q x) γ) ∧
      (∀ x : (scheme sem j hj hjA k hk hkA).below CI,
        τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1) = min (p x) γ) ∧
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k)
        (fun x => τ (source sem j hj hjA hproper k hg hk hkA hjk a x.1)) := by
  have hactive := prescribed_owner_active sem j hj hjA k hk hkA hCI hag d hp
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hr, hl⟩ :=
    exists_capped_source sem j hj hjA hproper k hg hk hkA hjk hq
      ⟨d.1, d.2.trans hCI⟩ hd hγ hb hactive
  refine ⟨a, τ, hτ, hbound, hr, ?_, hl⟩
  intro x
  exact (hr ⟨x.1, x.2.trans hCI⟩).trans (hag x).symm

end
end VaughtConjecture.Knight.PairedMixedAmbient

end

end _Consolidated_012

-- Source: VaughtConjecture.Knight.OwnerStripRetuning
section _Consolidated_013

/-! # Retuning a saturated strip from its owner's actual witness

An invisible image determines the source offset and the entire affine source
strip by clause 5. The prescribed witness on that strip produces a retuned
witness, rather than an assumed alignment map. Repaired composition is used
only on grade-short constructed sources; no composition principle for arbitrary
faithful transformations is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OwnerStripRetuning

open Transform Value ExtOrd SharpWitnessComposition

theorem invisible_preimage {K i : ℕ} {α : ExtOrd → ExtOrd}
    (hα : Witness (gTop K) α) {x : ExtOrd} {u : Ordinal.{0}} (hi : i < K)
    (hx : α x = ofOrd (limitPart u + i)) :
    ∃ v : Ordinal.{0}, x = ofOrd (limitPart v + i) ∧
      ∀ n ≤ K, α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n) := by
  have hinvis : ¬ SelfVis K (α x) := by
    rw [hx, selfVis_ofOrd_iff, finitePart_limitPart_add_nat]
    exact not_le_of_gt hi
  have hxinvis : ¬ SelfVis K x := by
    intro hv
    have he := hα.clause5 x K (by rw [gTop_of_le le_rfl]; exact le_top) K le_rfl
    rw [hv] at he
    exact hinvis he.symm
  rcases ExtOrd.cases x with rfl | rfl | ⟨v, rfl⟩
  · exact (hxinvis (selfVis_bot K)).elim
  · exact (hxinvis (extVisibilityReplace_top K K)).elim
  have hv : finitePart v < K := by
    exact not_le.mp (fun h => hxinvis (selfVis_ofOrd_iff.mpr h))
  have orbit (n : ℕ) (hn : n ≤ K) :
      α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n) := by
    have he := hα.clause5 (ofOrd v) K
      (by rw [gTop_of_le le_rfl]; exact le_top) n hn
    rw [hx, extVisibilityReplace_ofOrd, visibilityReplace, ite_eq_left hv,
      ordinalReplace, extVisibilityReplace_ofOrd, visibilityReplace,
      ite_eq_left (by rw [finitePart_limitPart_add_nat]; exact hi),
      ordinalReplace, limitPart_limitPart_add_nat] at he
    exact he
  have hoff : finitePart v = i := by
    have he := orbit (finitePart v) hv.le
    rw [decomposition, hx, ofOrd_inj] at he
    exact (Nat.cast_inj.mp ((add_right_inj (limitPart u)).mp he)).symm
  exact ⟨v, by rw [← hoff, decomposition], orbit⟩

/-- A visible lower bound at an invisible source already holds at its floor.
This includes a plateau whose interior output equals the agreement cap. -/
theorem floor_bound {K i : ℕ} {β : ExtOrd → ExtOrd}
    (hβ : Witness (gTop K) β) {v : Ordinal.{0}} (hi : i < K)
    {γ : ExtOrd} (hγ : SelfVis K γ)
    (hb : γ ≤ β (ofOrd (limitPart v + i))) : γ ≤ β (ofOrd (limitPart v)) := by
  have he := hβ.clause5 (ofOrd (limitPart v + i)) K
    (by rw [gTop_of_le le_rfl]; exact le_top) 0 (Nat.zero_le _)
  rw [extVisibilityReplace_ofOrd, visibilityReplace,
    ite_eq_left (by rw [finitePart_limitPart_add_nat]; exact hi),
    ordinalReplace, limitPart_limitPart_add_nat, Nat.cast_zero, add_zero] at he
  rw [he, ← evr_eq_self_of_selfVis hγ 0]
  exact evr_mono hb (Nat.zero_le _)

/-- Distinct original strips cannot both map affinely onto the same strip.
This is proved from the actual monotone witness, not a source-order record. -/
theorem strip_unique {K : ℕ} {α : ExtOrd → ExtOrd} (hα : Witness (gTop K) α)
    (hK : 0 < K) {u v w : Ordinal.{0}}
    (hv : ∀ n ≤ K, α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n))
    (hw : ∀ n ≤ K, α (ofOrd (limitPart w + n)) = ofOrd (limitPart u + n)) :
    limitPart v = limitPart w := by
  have no_lt (v w : Ordinal.{0})
      (hv : ∀ n ≤ K, α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n))
      (hw : ∀ n ≤ K, α (ofOrd (limitPart w + n)) = ofOrd (limitPart u + n)) :
      ¬ limitPart v < limitPart w := by
    intro hlt
    have he := hα.mono (ofOrd_le_ofOrd.mpr (limitPart_add_nat_le_of_lt hlt K))
    have hz := hw 0 (Nat.zero_le K)
    simp only [Nat.cast_zero, add_zero] at hz
    rw [hv K le_rfl, hz, ofOrd_le_ofOrd] at he
    have hh : limitPart u < limitPart u + K := by
      have hk : (0 : Ordinal.{0}) < (K : Ordinal.{0}) := Nat.cast_lt.mpr hK
      simpa only [add_zero] using add_lt_add_right hk (limitPart u)
    exact not_lt_of_ge he hh
  exact le_antisymm (not_lt.mp (no_lt w v hw hv)) (not_lt.mp (no_lt v w hv hw))

/-- The affine endpoint reflects order even though the witness need not be
injective elsewhere. -/
theorem endpoint_reflects {K : ℕ} {α : ExtOrd → ExtOrd} (hα : Witness (gTop K) α)
    (hK : 0 < K) {u v : Ordinal.{0}}
    (hv : ∀ n ≤ K, α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n))
    {z : ExtOrd} (hz : ofOrd (limitPart u + K) ≤ α z) :
    ofOrd (limitPart v + K) ≤ z := by
  by_contra hn
  have hlt := not_le.mp hn
  rcases ExtOrd.cases z with rfl | rfl | ⟨w, rfl⟩
  · exact not_ofOrd_le_bot _ (hα.bot ▸ hz)
  · exact (not_lt_of_ge le_top hlt).elim
  · have hKn : (K : Ordinal.{0}) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hK)
    obtain ⟨t, ht, hwt⟩ := Ordinal.lt_add_iff hKn |>.mp (ofOrd_lt_ofOrd.mp hlt)
    obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.mp (ht.trans (Ordinal.natCast_lt_omega0 K))
    have hnK : n < K := Nat.cast_lt.mp ht
    have he := hz.trans (hα.mono (ofOrd_le_ofOrd.mpr hwt))
    rw [hv n hnK.le, ofOrd_le_ofOrd] at he
    exact not_lt_of_ge he (add_lt_add_right ht (limitPart u))

theorem invisible_readback {K n : ℕ} {α : ExtOrd → ExtOrd}
    (hα : Witness (gTop K) α) {u v : Ordinal.{0}}
    (hv : ∀ m ≤ K, α (ofOrd (limitPart v + m)) = ofOrd (limitPart u + m))
    {z : ExtOrd} (hn : n < K) (hz : α z = ofOrd (limitPart u + n)) :
    z = ofOrd (limitPart v + n) := by
  obtain ⟨w, hw, hwo⟩ := invisible_preimage hα hn hz
  have he := strip_unique hα (Nat.zero_le n |>.trans_lt hn) hv hwo
  simpa only [he] using hw

private theorem ray_cases (K : ℕ) (u v : Ordinal.{0}) (x : ExtOrd) :
    FiniteOrbitEmbedding.ray K (limitPart u) (limitPart v) x = ⊥ ∨
      ofOrd (limitPart u) ≤ x ∧ ofOrd (limitPart v) ≤
        FiniteOrbitEmbedding.ray K (limitPart u) (limitPart v) x := by
  classical
  rcases ExtOrd.cases x with rfl | rfl | ⟨w, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨le_top, ofOrd_le_ofOrd.mpr le_self_add⟩
  · rw [FiniteOrbitEmbedding.ray_ofOrd]
    by_cases hw : limitPart w < limitPart u
    · exact Or.inl (ite_eq_left hw)
    · rw [ite_eq_right hw]
      refine Or.inr ⟨ofOrd_le_ofOrd.mpr ((not_lt.mp hw).trans (limitPart_le w)), ?_⟩
      split_ifs <;> exact ofOrd_le_ofOrd.mpr le_self_add

/-- Construct the replacement strip directly from two owner witnesses and a
saturated invisible incidence. Every short source retains its ORIGINAL cap,
including unused strip points and all supported controller coordinates. -/
theorem exists_retuning {K i : ℕ} {α β τ : ExtOrd → ExtOrd}
    (hα : Witness (gTop K) α) (hβ : Witness (gTop K) β) (hτ : Witness (gTop K) τ)
    {x γ M : ExtOrd} {u : Ordinal.{0}} (hi : i < K)
    (hx : α x = ofOrd (limitPart u + i))
    (hγ : SelfVis K γ) (hτbound : ∀ z, τ z ≤ γ) (hsat : τ (α x) = γ)
    (hp : γ ≤ β x) (hβbound : ∀ z, β z ≤ M) :
    ∃ (v : Ordinal.{0}) (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      x = ofOrd (limitPart v + i) ∧ Witness (gTop K) ρ ∧
      γ ≤ δ ∧ δ ≤ M ∧ SelfVis K δ ∧
      ρ (ofOrd (limitPart u + K)) = δ ∧
      ρ (α x) = β x ∧
      (∀ n ≤ K, ρ (ofOrd (limitPart u + n)) = β (ofOrd (limitPart v + n))) ∧
      (∀ z, Short K z → min (ρ z) γ = min (τ z) γ) ∧
      ∀ z, ρ z ≤ M := by
  obtain ⟨v, hv, _⟩ := invisible_preimage hα hi hx
  have hbf : γ ≤ β (ofOrd (limitPart v)) := floor_bound hβ hi hγ (hv ▸ hp)
  have htf : τ (ofOrd (limitPart u)) = γ := le_antisymm (hτbound _)
    (floor_bound hτ hi hγ (by rw [← hx, hsat]))
  let η := FiniteOrbitEmbedding.ray K (limitPart u) (limitPart v)
  have hη : Witness (gTop K) η :=
    (FiniteOrbitEmbedding.ray_step K (limitPart_idem v)).normalizedWitness
  let κ := (β ∘ η) ∘ trim K
  have hκ : Witness (gTop K) κ := (bounded_comp hη hβ le_rfl).witness
  have hκread (z : ExtOrd) (hz : Short K z) : κ z = β (η z) := by
    simp only [κ, Function.comp_apply, trim_of_short hz]
  let ρ := fun z => max (τ z) (κ z)
  let δ := β (ofOrd (limitPart v + K))
  have hδ : γ ≤ δ := hbf.trans (hβ.mono (ofOrd_le_ofOrd.mpr le_self_add))
  have hδvis : SelfVis K δ := by
    have he := hβ.clause5 (ofOrd (limitPart v + K)) K
      (by rw [gTop_of_le le_rfl]; exact le_top) K le_rfl
    have hvv : SelfVis K (ofOrd (limitPart v + K)) := by
      rw [selfVis_ofOrd_iff, finitePart_limitPart_add_nat]
    rw [hvv] at he
    exact he.symm
  have hstrip (n : ℕ) (hn : n ≤ K) :
      ρ (ofOrd (limitPart u + n)) = β (ofOrd (limitPart v + n)) := by
    have hshort : Short K (ofOrd (limitPart u + n)) :=
      Or.inr (Or.inr ⟨_, rfl, by rw [finitePart_limitPart_add_nat]; exact hn⟩)
    have he : η (ofOrd (limitPart u + n)) = ofOrd (limitPart v + n) := by
      simp only [η, FiniteOrbitEmbedding.ray_ofOrd, limitPart_limitPart_add_nat,
        lt_self_iff_false, ite_false, ite_true, finitePart_limitPart_add_nat, min_eq_left hn]
    change max _ _ = _
    rw [hκread _ hshort, he, max_eq_right]
    exact (hτbound _).trans (hbf.trans (hβ.mono (ofOrd_le_ofOrd.mpr le_self_add)))
  have hcap (z : ExtOrd) (hz : Short K z) : min (ρ z) γ = min (τ z) γ := by
    change min (max _ _) γ = _
    rw [hκread _ hz]
    rcases ray_cases K u v z with he | ⟨hzu, hzv⟩
    · change η z = ⊥ at he
      rw [he, hβ.bot, max_bot_right]
    · have htz : τ z = γ := le_antisymm (hτbound _) (htf ▸ hτ.mono hzu)
      have hbz : γ ≤ β (η z) := hbf.trans (hβ.mono hzv)
      rw [htz, max_eq_right hbz, min_eq_right hbz, min_self]
  refine ⟨v, ρ, δ, hv, hτ.max hκ, hδ, hβbound _, hδvis, hstrip K le_rfl,
    ?_, hstrip, hcap, ?_⟩
  · rw [hx, hstrip i hi.le, ← hv]
  · intro z
    apply max_le ((hτbound z).trans (hδ.trans (hβbound _)))
    -- The repaired composite has its bounded range even off the short grid.
    exact hβbound _

/-- The same constructed retuning reads EVERY occurrence from the saturated
strip, not just the occurrence used to choose it. Values beyond the endpoint
have the required prescribed-witness lower bound, derived from source order. -/
theorem exists_retuning_with_transfer {K i : ℕ} {α β τ : ExtOrd → ExtOrd}
    (hα : Witness (gTop K) α) (hβ : Witness (gTop K) β) (hτ : Witness (gTop K) τ)
    {x γ M : ExtOrd} {u : Ordinal.{0}} (hi : i < K)
    (hx : α x = ofOrd (limitPart u + i))
    (hγ : SelfVis K γ) (hτbound : ∀ z, τ z ≤ γ) (hsat : τ (α x) = γ)
    (hp : γ ≤ β x) (hβbound : ∀ z, β z ≤ M) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd), Witness (gTop K) ρ ∧
      γ ≤ δ ∧ δ ≤ M ∧ SelfVis K δ ∧ ρ (ofOrd (limitPart u + K)) = δ ∧
      (∀ z n, n < K → α z = ofOrd (limitPart u + n) → ρ (α z) = β z) ∧
      (∀ z, ofOrd (limitPart u + K) ≤ α z → δ ≤ β z) ∧
      (∀ z, Short K z → min (ρ z) γ = min (τ z) γ) ∧ ∀ z, ρ z ≤ M := by
  obtain ⟨v, ρ, δ, hv, hρ, hγδ, hδM, hδvis, hend, _, hstrip, hcap, hbound⟩ :=
    exists_retuning hα hβ hτ hi hx hγ hτbound hsat hp hβbound
  obtain ⟨w, hw, hwo⟩ := invisible_preimage hα hi hx
  have he : limitPart w = limitPart v := by
    have heq := congrArg limitPart (ofOrd_inj.mp (hw.symm.trans hv))
    simpa only [limitPart_limitPart_add_nat] using heq
  have horbit (n : ℕ) (hn : n ≤ K) :
      α (ofOrd (limitPart v + n)) = ofOrd (limitPart u + n) := by
    simpa only [he] using hwo n hn
  refine ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hend, ?_, ?_, hcap, hbound⟩
  · intro z n hn hz
    have hread := invisible_readback hα horbit hn hz
    exact (congrArg ρ hz).trans ((hstrip n hn.le).trans (congrArg β hread).symm)
  · intro z hz
    have hlow := endpoint_reflects hα (Nat.zero_le i |>.trans_lt hi) horbit hz
    exact (hend.symm.trans (hstrip K le_rfl)).le.trans (hβ.mono hlow)

/-- The two witnesses consumed above are obtained from the actual locality
clauses at the prescribed owner. The source subcut bound is stated explicitly;
the arbitrary-face theorem must derive it from the grid geometry. -/
theorem exists_retuning_of_locality
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} (c : Cell D)
    {s p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (d : D.below (D.cell c)) {i : ℕ} {u : Ordinal.{0}}
    (hi : i < D.grade c) (hsd : s d = ofOrd (limitPart u + i))
    (hunder : s d ≤ s ⟨c, GradedLe.refl _⟩)
    {γ : ExtOrd} {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hτbound : ∀ z, τ z ≤ γ)
    (hsat : τ (s d) = γ) (hpd : γ ≤ p d) (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ (ofOrd (limitPart u + D.grade c)) = δ ∧
      ρ (s d) = min (p d) (p ⟨c, GradedLe.refl _⟩) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  obtain ⟨α, hα, _, hαread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := s) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hs.orderly self).symm (hs.locality self)
  obtain ⟨β, hβ, hβbound, hβread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := p) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hp.orderly self).symm (hp.locality self)
  have ha : α (sem.E c d) = s d := (hαread d).trans (min_eq_left hunder)
  have hb : β (sem.E c d) = min (p d) (p self) := hβread d
  obtain ⟨_, ρ, δ, _, hρ, hγδ, hδM, hδvis, hend, hread, _, hcap, _⟩ :=
    exists_retuning hα hβ hτ hi (ha.trans hsd) hγ hτbound (ha ▸ hsat)
      (hb ▸ le_min hpd hpc.le) hβbound
  exact ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hend, by rwa [ha, hb] at hread, hcap⟩

/-- A proper owner at the upper grade has a source in the actual paired grid.
Coding alone would not suffice; its lawful grade and shortness fix the offset. -/
theorem profile_owner_grid {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {D : CellScheme A} {sem : Semantics D} {K : ℕ}
    (a : PairedBoundarySections.Profile sem K) (c : Cell D) (hc : D.grade c = K) :
    a.val c ∈ PairedSlotComparison.sourceGrid K (Fintype.card (Cell D)) := by
  rcases ExtOrd.mem_codedAlphabet_iff.mp (a.property.2.1 c) with hb | ⟨b, n, hb, _, he⟩
  · rw [hb]
    exact PairedSlotComparison.sourceGrid_bot _ _
  · have hv : SelfVis K (a.val c) := hc ▸ (a.property.1.orderly c).symm
    have hlo : K ≤ n := by
      rwa [he, selfVis_ofOrd_iff, finitePart_mul_add] at hv
    have hhi : n ≤ K := by
      rcases a.property.2.2 c with hz | hz | ⟨w, hw, hshort⟩
      · exact (ofOrd_ne_bot _ (he.symm.trans hz)).elim
      · exact (ofOrd_ne_top _ (he.symm.trans hz)).elim
      · have heq := ofOrd_inj.mp (he.symm.trans hw)
        simpa only [← heq, finitePart_mul_add] using hshort
    have hn : n = K := Nat.le_antisymm hhi hlo
    rw [he, hn]
    exact PairedSlotComparison.sourceGrid_endpoint (hb.trans (Nat.le_succ _))

/-- First-cut minimality gives the source-under-owner bound on every actual
subcut occurrence. It makes no assertion about unused off-grid decodings. -/
theorem source_under_owner {ι : Type*} [DecidableEq ι] {A : Finset ι}
    {D : CellScheme A} {sem : Semantics D} {K : ℕ}
    (a : PairedBoundarySections.Profile sem K) (c : Cell D) (hc : D.grade c = K)
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid K (Fintype.card (Cell D)),
      z < h → τ z < γ) (hactive : γ ≤ τ (a.val c))
    (d : Cell D) (hd : a.val d < h) : a.val d ≤ a.val c := by
  have hh : h ≤ a.val c := by
    by_contra hn
    exact not_lt_of_ge hactive (hfirst _ (profile_owner_grid a c hc) (not_le.mp hn))
  exact hd.le.trans hh

/-- In the saturated-invisible branch, all retuning inputs come from the
lawful prescription, the actual source profile and its extracted cap receipt.
Neither a retuning map nor the source-under-owner bound is supplied. This
constructs the strip operator, not the subsequent coded whole completion. -/
theorem exists_retuning_from_prescription
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} (c : Cell D)
    (a : PairedBoundarySections.Profile sem (D.grade c))
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ) (hγ : SelfVis (D.grade c) γ)
    (hτbound : ∀ z, τ z ≤ γ)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card (Cell D)),
      z < h → τ z < γ)
    (hface : ∀ e : D.below (D.cell c), τ (a.val e.1) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    (d : D.below (D.cell c)) {i : ℕ} {u : Ordinal.{0}}
    (hi : i < D.grade c) (hsd : a.val d.1 = ofOrd (limitPart u + i))
    (hsub : a.val d.1 < h) (hpd : γ ≤ p d) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ (ofOrd (limitPart u + D.grade c)) = δ ∧
      ρ (a.val d.1) = min (p d) (p ⟨c, GradedLe.refl _⟩) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  have hactive : γ ≤ τ (a.val c) := by
    rw [hface ⟨c, GradedLe.refl _⟩, min_eq_right hpc.le]
  have hunder := source_under_owner a c rfl hfirst hactive d.1 hsub
  exact exists_retuning_of_locality c (a.property.1.toBelow (D.cell c)) hp d hi hsd
    hunder hτ hγ hτbound (by rw [hface d, min_eq_right hpd]) hpd hpc

end VaughtConjecture.Knight.OwnerStripRetuning

end

end _Consolidated_013

-- Source: VaughtConjecture.Knight.OwnerFaceAlignment
section _Consolidated_014

/-! # Complete owner-face alignment at a constructed retuned cap

First-cut minimality is used only at actual grid endpoints. Saturated unused
offsets are handled by the owner's affine strip, not excluded. The result
aligns the prescription capped at its owner; restoring larger lower-grade
labels and constructing a whole coded extension remain separate operations.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.OwnerFaceAlignment

open Transform Value ExtOrd SharpWitnessComposition OwnerStripRetuning

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D} {K : ℕ}

theorem profile_code (a : PairedBoundarySections.Profile sem K) (d : Cell D) :
    a.val d = ⊥ ∨ ∃ b n : ℕ, b ≤ 2 * Fintype.card (Cell D) ∧ n ≤ K ∧
      a.val d = ofOrd (Ordinal.omega0 * b + n) := by
  rcases mem_codedAlphabet_iff.mp (a.property.2.1 d) with hb | ⟨b, n, hb, _, he⟩
  · exact Or.inl hb
  · refine Or.inr ⟨b, n, hb, ?_, he⟩
    rcases a.property.2.2 d with hz | hz | ⟨w, hw, hshort⟩
    · exact (ofOrd_ne_bot _ (he.symm.trans hz)).elim
    · exact (ofOrd_ne_top _ (he.symm.trans hz)).elim
    · have heq := ofOrd_inj.mp (he.symm.trans hw)
      simpa only [← heq, finitePart_mul_add] using hshort

/-- Every saturated subcut occurrence lies in the strip ending at the first
reaching grid point. This includes sources at unused offsets of that strip. -/
theorem saturated_subcut (a : PairedBoundarySections.Profile sem K)
    {τ : ExtOrd → ExtOrd} (hτ : Monotone τ) {h γ : ExtOrd}
    (hvis : SelfVis K h)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid K (Fintype.card (Cell D)),
      z < h → τ z < γ)
    (d : Cell D) (hd : a.val d < h) (hsat : γ ≤ τ (a.val d)) :
    ∃ (u : Ordinal.{0}) (n : ℕ), n < K ∧
      a.val d = ofOrd (limitPart u + n) ∧ h = ofOrd (limitPart u + K) := by
  rcases profile_code a d with hb | ⟨b, n, hb, hn, he⟩
  · rw [hb] at hd hsat
    exact (not_lt_of_ge hsat
      (hfirst ⊥ (PairedSlotComparison.sourceGrid_bot _ _) hd)).elim
  have hgrid := PairedSlotComparison.sourceGrid_endpoint (j := K)
    (hb.trans (Nat.le_succ _))
  have hnlt : n < K := by
    by_contra hnot
    have hnK : n = K := le_antisymm hn (not_lt.mp hnot)
    rw [he, hnK] at hd hsat
    exact not_lt_of_ge hsat (hfirst _ hgrid hd)
  have hround : extVisibilityReplace (a.val d) K K =
      ofOrd (Ordinal.omega0 * b + K) := by
    rw [he, extVisibilityReplace_ofOrd, visibilityReplace,
      ite_eq_left (by rw [finitePart_mul_add]; exact hnlt), ordinalReplace,
      limitPart_mul_add]
  have hle : ofOrd (Ordinal.omega0 * b + K) ≤ h := by
    rw [← hround, ← hvis]
    exact evr_mono hd.le le_rfl
  have hge : h ≤ ofOrd (Ordinal.omega0 * b + K) := by
    by_contra hnot
    have hs : a.val d ≤ ofOrd (Ordinal.omega0 * b + K) := by
      rw [← hround]
      exact le_extVisibilityReplace_self _ _
    exact not_lt_of_ge (hsat.trans (hτ hs)) (hfirst _ hgrid (not_le.mp hnot))
  refine ⟨Ordinal.omega0 * b, n, hnlt, ?_, ?_⟩
  · simpa only [limitPart_mul] using he
  · simpa only [limitPart_mul] using le_antisymm hge hle

/-- Construct both branches of complete face alignment from actual owner
localities. No alignment or retuning is an input. The raised-output alignment
is for the owner-capped prescription, not for arbitrary larger lower labels. -/
theorem exists_face_alignment (c : Cell D)
    (a : PairedBoundarySections.Profile sem (D.grade c))
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hτbound : ∀ z, τ z ≤ γ)
    (hvis : SelfVis (D.grade c) h) (hreach : τ h = γ)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card (Cell D)),
      z < h → τ z < γ)
    (hface : ∀ e : D.below (D.cell c), τ (a.val e.1) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      (∀ e : D.below (D.cell c), min (p e) δ = min (ρ (a.val e.1)) δ) ∧
      (∀ e : D.below (D.cell c),
        δ < min (p e) (p ⟨c, GradedLe.refl _⟩) → h ≤ a.val e.1) ∧
      (∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ) ∧
      ∀ z, ρ z ≤ p ⟨c, GradedLe.refl _⟩ := by
  classical
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  let s : D.below (D.cell c) → ExtOrd := fun e => a.val e.1
  let M := p self
  by_cases halign : ∀ e : D.below (D.cell c), γ < min (p e) M → h ≤ s e
  · refine ⟨τ, γ, hτ, le_rfl, hpc.le, hγ, hreach, ?_, halign,
      fun _ _ => rfl, fun z => (hτbound z).trans hpc.le⟩
    intro e
    rw [min_eq_left (hτbound _), hface]
  push Not at halign
  obtain ⟨d, hpd, hsub⟩ := halign
  have hsd : s d < h := hsub
  have hsat : γ ≤ τ (a.val d.1) := by
    rw [hface d, min_eq_right (lt_of_lt_of_le hpd (min_le_left _ _)).le]
  obtain ⟨u, i, hi, hdi, hendpoint⟩ := saturated_subcut a hτ.mono hvis hfirst d.1 hsd hsat
  have howner : h ≤ a.val c := by
    by_contra hn
    have hb := hfirst _ (profile_owner_grid a c rfl) (not_le.mp hn)
    rw [hface self, min_eq_right hpc.le] at hb
    exact lt_irrefl _ hb
  have hs : RespectsSemanticsBelow sem (D.cell c) s := a.property.1.toBelow (D.cell c)
  obtain ⟨α, hα, _, hαread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := s) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hs.orderly self).symm (hs.locality self)
  obtain ⟨β, hβ, hβbound, hβread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := p) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hp.orderly self).symm (hp.locality self)
  have ha (e : D.below (D.cell c)) (he : s e < h) : α (sem.E c e) = s e :=
    (hαread e).trans (min_eq_left (he.le.trans howner))
  obtain ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hend, hstrip, habove, hcap, hbound⟩ :=
    exists_retuning_with_transfer hα hβ hτ hi ((ha d hsd).trans hdi) hγ hτbound
      (by rw [ha d hsd]; exact le_antisymm (hτbound _) hsat)
      (by rw [hβread d]; exact hpd.le) hβbound
  have hρh : ρ h = δ := hendpoint ▸ hend
  have subread (e : D.below (D.cell c)) (he : s e < h) :
      min (p e) M = ρ (s e) := by
    by_cases hlo : τ (s e) < γ
    · have hpread : p e = τ (s e) := AmbientGradeCharts.eq_of_cap_below
        (by rw [min_eq_left (hτbound _)]; exact (hface e).symm) hlo
      have hρread : ρ (s e) = τ (s e) :=
        AmbientGradeCharts.eq_of_cap_below (hcap _ (a.property.2.2 e.1)) hlo
      rw [hpread, hρread, min_eq_left (hlo.le.trans hpc.le)]
    · obtain ⟨w, n, hn, heq, hwe⟩ :=
        saturated_subcut a hτ.mono hvis hfirst e.1 he (not_lt.mp hlo)
      have hfloor : limitPart w = limitPart u := by
        have heq := congrArg limitPart (ofOrd_inj.mp (hwe.symm.trans hendpoint))
        simpa only [limitPart_limitPart_add_nat] using heq
      rw [hfloor] at heq
      exact (hβread e).symm.trans
        ((hstrip (sem.E c e) n hn ((ha e he).trans heq)).symm.trans
          (congrArg ρ (ha e he)))
  refine ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hρh, ?_, ?_, hcap, hbound⟩
  · intro e
    by_cases he : s e < h
    · have hc : min (min (p e) M) δ = min (p e) δ := by
        rw [min_assoc, min_eq_right hδM]
      rw [← hc, subread e he]
    · have has : ofOrd (limitPart u + D.grade c) ≤ α (sem.E c e) := by
        rw [hαread e, ← hendpoint]
        exact le_min (not_lt.mp he) howner
      have hpe : δ ≤ p e := (habove _ has).trans
        ((hβread e).le.trans (min_le_left _ _))
      rw [min_eq_right hpe, min_eq_right (hρh ▸ hρ.mono (not_lt.mp he))]
  · intro e hhigh
    by_contra hn
    have he := not_le.mp hn
    have hle : min (p e) M ≤ δ := by
      rw [subread e he, ← hρh]
      exact hρ.mono he.le
    exact not_lt_of_ge hle hhigh

/-- A finite tail strictly beyond the actual source grid is constructed;
this does not claim that appending that tail fits the frozen profile alphabet. -/
theorem grid_tail_room {h : ExtOrd}
    (hh : h ∈ PairedSlotComparison.sourceGrid K (Fintype.card (Cell D))) :
    h < ofOrd (Ordinal.omega0 * (2 * Fintype.card (Cell D) + 2 : ℕ)) := by
  apply (PairedBoundarySections.grid_bound K hh).trans_lt
  change ofOrd (Ordinal.omega0 * (2 * Fintype.card (Cell D) + 1 : ℕ) + K) < _
  apply ofOrd_lt_ofOrd.mpr
  have he : (2 * Fintype.card (Cell D) + 2 : ℕ) =
      (2 * Fintype.card (Cell D) + 1) + 1 := by omega
  conv_rhs => rw [he, Nat.cast_add, Nat.cast_one, mul_add, mul_one]
  exact add_lt_add_right (Ordinal.natCast_lt_omega0 K) _

/-- Construct a lawful aligned coded face and its literal owner-capped
readback. Its complete source prefix is preserved at the original grid cut.
Neither the retuning nor the aligned prescription is supplied. -/
theorem exists_coded_face (c : Cell D)
    [Fintype (D.below (D.cell c))]
    (a : PairedBoundarySections.Profile sem (D.grade c))
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hτbound : ∀ z, τ z ≤ γ)
    (hh : h ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card (Cell D)))
    (hpos : h ≠ ⊥) (hreach : τ h = γ)
    (hfirst : ∀ z ∈ PairedSlotComparison.sourceGrid (D.grade c) (Fintype.card (Cell D)),
      z < h → τ z < γ)
    (hface : ∀ e : D.below (D.cell c), τ (a.val e.1) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd) (f : D.below (D.cell c) → ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      RespectsSemanticsBelow sem (D.cell c) f ∧
      (∀ e, min (f e) h = min (a.val e.1) h) ∧
      f = AlignedCutEncoding.encode (fun e => a.val e.1)
        (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩))
        (D.grade c) (2 * Fintype.card (Cell D) + 2) h δ ∧
      (∀ e, PaddedSourceDecoder.extend
        (RelativePrefixEncoding.inventory (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)) δ)
        (D.grade c) (2 * Fintype.card (Cell D) + 2) ρ δ (f e) =
          min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      (∀ e, min (p e) δ = min (ρ (a.val e.1)) δ) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  have hvis := PairedSlotComparison.sourceGrid_visible hh
  obtain ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hρh, hread, halign, hcap, _⟩ :=
    exists_face_alignment c a hp hτ hγ hτbound hvis hreach hfirst hface hpc
  let p₀ := fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)
  let s := fun e : D.below (D.cell c) => a.val e.1
  let b := 2 * Fintype.card (Cell D) + 2
  let f := AlignedCutEncoding.encode s p₀ (D.grade c) b h δ
  have hroom := grid_tail_room hh
  have hp₀ : RespectsSemanticsBelow sem (D.cell c) p₀ :=
    hp.cap (hp.orderly ⟨c, GradedLe.refl _⟩).symm
  refine ⟨ρ, δ, f, hρ, hγδ, hδM, hδvis, hρh, ?_, ?_, rfl, ?_, hread, hcap⟩
  · exact AlignedCutEncoding.encode_respects (a.property.1.toBelow (D.cell c)) hp₀
      (fun e => e.2.2) hvis hpos hδvis hroom halign
  · exact AlignedCutEncoding.encode_cap s p₀ hroom halign
  · intro e
    apply AlignedCutEncoding.decode_encode s p₀ hρ.mono hroom hρh.ge
    intro d
    change min (ρ (a.val d.1)) δ = min (min (p d) (p ⟨c, GradedLe.refl _⟩)) δ
    rw [min_assoc, min_eq_right hδM]
    exact (hread d).symm

end VaughtConjecture.Knight.OwnerFaceAlignment

end

end _Consolidated_014

-- Source: VaughtConjecture.Knight.OwnerLocalAlignment
section _Consolidated_015

/-! # Owner alignment without a fixed source grid

The source is an actual lawful section on the owner's lower domain. V-C's
owner-local endpoint collects precisely its saturated observations. The original
owner-locality retuning then applies without a profile-cardinality grid or an
assumed alignment conclusion. Long semantic source rows remain unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.OwnerLocalAlignment
open Transform Value ExtOrd SharpWitnessComposition OwnerStripRetuning OwnerLocalEndpoint
noncomputable section

theorem saturated_subcut {X : Type*} {j : ℕ} {s p : X → ExtOrd} {c : X}
    {τ : ExtOrd → ExtOrd} {γ h : ExtOrd} (sat : Saturation j s p c τ γ)
    (H : IsEndpoint j s τ γ h) (d : X) (hd : s d < h) (hsat : τ (s d) = γ) :
    ∃ (u : Ordinal.{0}) (n : ℕ), n < j ∧
      s d = ofOrd (limitPart u + n) ∧ h = ofOrd (limitPart u + j) := by
  have hnv := H.not_selfVis_of_lt hd hsat
  rcases ExtOrd.cases (s d) with hb | ht | ⟨u, hu⟩
  · exact (hnv (hb ▸ selfVis_bot j)).elim
  · exact (sat.proper d ht).elim
  · have hn : finitePart u < j := by
      by_contra hn
      exact hnv (hu ▸ selfVis_ofOrd_iff.mpr (not_lt.mp hn))
    refine ⟨u, finitePart u, hn, ?_, ?_⟩
    · simpa only [limitPart_add_finitePart] using hu
    · have he := H.strip hd hsat
      rw [endpoint, hu, extVisibilityReplace_of_finitePart_lt hn] at he
      exact he.symm

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable {sem : Semantics D}

/-- Internal alignment at the constructed owner-local endpoint. -/
theorem alignment_at_endpoint (c : Cell D)
    {s p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hshort : ∀ e, Short (D.grade c) (s e))
    {τ : ExtOrd → ExtOrd} {h γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ)
    (sat : Saturation (D.grade c) s p ⟨c, GradedLe.refl _⟩ τ γ)
    (H : IsEndpoint (D.grade c) s τ γ h) :
    ∃ (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      (∀ e, min (p e) δ = min (ρ (s e)) δ) ∧
      (∀ e, δ < min (p e) (p ⟨c, GradedLe.refl _⟩) → h ≤ s e) ∧
      (∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ) ∧
      ∀ z, ρ z ≤ p ⟨c, GradedLe.refl _⟩ := by
  have hτbound := sat.bound
  have hpc := sat.cap
  have hface := sat.face
  have hreach := H.reach sat
  classical
  let self : D.below (D.cell c) := ⟨c, GradedLe.refl _⟩
  let M := p self
  by_cases halign : ∀ e : D.below (D.cell c), γ < min (p e) M → h ≤ s e
  · refine ⟨τ, γ, hτ, le_rfl, hpc.le, hγ, hreach, ?_, halign,
      fun _ _ => rfl, fun z => (hτbound z).trans hpc.le⟩
    intro e
    rw [min_eq_left (hτbound _), hface]
  push Not at halign
  obtain ⟨d, hpd, hsub⟩ := halign
  have hsd : s d < h := hsub
  have hsat : γ ≤ τ (s d) := by
    rw [hface d, min_eq_right (lt_of_lt_of_le hpd (min_le_left _ _)).le]
  obtain ⟨u, i, hi, hdi, hendpoint⟩ := saturated_subcut sat H d hsd (le_antisymm (hτbound _) hsat)
  have howner : h ≤ s self := H.le_owner sat
  obtain ⟨α, hα, _, hαread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := s) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hs.orderly self).symm (hs.locality self)
  obtain ⟨β, hβ, hβbound, hβread⟩ := exists_bounded_exact_capped_witness
    (grade := fun x : D.below (D.cell c) => D.grade x.1) (p := p) (c := self)
    (fun x : D.below (D.cell c) => x.2.2) (hp.orderly self).symm (hp.locality self)
  have ha (e : D.below (D.cell c)) (he : s e < h) : α (sem.E c e) = s e :=
    (hαread e).trans (min_eq_left (he.le.trans howner))
  obtain ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hend, hstrip, habove, hcap, hbound⟩ :=
    exists_retuning_with_transfer hα hβ hτ hi ((ha d hsd).trans hdi) hγ hτbound
      (by rw [ha d hsd]; exact le_antisymm (hτbound _) hsat)
      (by rw [hβread d]; exact hpd.le) hβbound
  have hρh : ρ h = δ := hendpoint ▸ hend
  have subread (e : D.below (D.cell c)) (he : s e < h) :
      min (p e) M = ρ (s e) := by
    by_cases hlo : τ (s e) < γ
    · have hpread : p e = τ (s e) := AmbientGradeCharts.eq_of_cap_below
        (by rw [min_eq_left (hτbound _)]; exact (hface e).symm) hlo
      have hρread : ρ (s e) = τ (s e) :=
        AmbientGradeCharts.eq_of_cap_below (hcap _ (hshort e)) hlo
      rw [hpread, hρread, min_eq_left (hlo.le.trans hpc.le)]
    · obtain ⟨w, n, hn, heq, hwe⟩ :=
        saturated_subcut sat H e he (le_antisymm (hτbound _) (not_lt.mp hlo))
      have hfloor : limitPart w = limitPart u := by
        have heq := congrArg limitPart (ofOrd_inj.mp (hwe.symm.trans hendpoint))
        simpa only [limitPart_limitPart_add_nat] using heq
      rw [hfloor] at heq
      exact (hβread e).symm.trans
        ((hstrip (sem.E c e) n hn ((ha e he).trans heq)).symm.trans
          (congrArg ρ (ha e he)))
  refine ⟨ρ, δ, hρ, hγδ, hδM, hδvis, hρh, ?_, ?_, hcap, hbound⟩
  · intro e
    by_cases he : s e < h
    · have hc : min (min (p e) M) δ = min (p e) δ := by
        rw [min_assoc, min_eq_right hδM]
      rw [← hc, subread e he]
    · have has : ofOrd (limitPart u + D.grade c) ≤ α (sem.E c e) := by
        rw [hαread e, ← hendpoint]
        exact le_min (not_lt.mp he) howner
      have hpe : δ ≤ p e := (habove _ has).trans
        ((hβread e).le.trans (min_le_left _ _))
      rw [min_eq_right hpe, min_eq_right (hρh ▸ hρ.mono (not_lt.mp he))]
  · intro e hhigh
    by_contra hn
    have he := not_le.mp hn
    have hle : min (p e) M ≤ δ := by
      rw [subread e he, ← hρh]
      exact hρ.mono he.le
    exact not_lt_of_ge hle hhigh

/-- The endpoint and retuning are constructed from lawful owner data. No source
grid, first-reaching-grid assertion, or alignment conclusion is an input. -/
theorem exists_alignment (c : Cell D)
    {s p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hproper : ∀ e, s e ≠ ⊤) (hshort : ∀ e, Short (D.grade c) (s e))
    {τ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hpos : ⊥ < γ) (hτbound : ∀ z, τ z ≤ γ)
    (hface : ∀ e, τ (s e) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (h : ExtOrd) (ρ : ExtOrd → ExtOrd) (δ : ExtOrd),
      IsEndpoint (D.grade c) s τ γ h ∧
      ⊥ < h ∧ h ≠ ⊤ ∧ SelfVis (D.grade c) h ∧ h ≤ s ⟨c, GradedLe.refl _⟩ ∧
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      (∀ e, min (p e) δ = min (ρ (s e)) δ) ∧
      (∀ e, δ < min (p e) (p ⟨c, GradedLe.refl _⟩) → h ≤ s e) ∧
      (∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ) ∧
      ∀ z, ρ z ≤ p ⟨c, GradedLe.refl _⟩ := by
  let sat : Saturation (D.grade c) s p ⟨c, GradedLe.refl _⟩ τ γ :=
    Saturation.of_witness hτ hτbound hpos hpc hface hproper
      (hs.orderly ⟨c, GradedLe.refl _⟩).symm
  obtain ⟨h, H, hhpos, hhtop, hvis, _, howner, _⟩ := exists_isEndpoint sat
  exact ⟨h, by
    obtain ⟨ρ, δ, hrest⟩ := alignment_at_endpoint c hs hp hshort hτ hγ sat H
    exact ⟨ρ, δ, H, hhpos, hhtop, hvis, howner, hrest⟩⟩

/-- A finite tail budget follows from an explicit complete-inventory bound.
The number `m` is not tied to the cardinality of the prescribed owner face. -/
theorem tail_room {j m : ℕ} {x : ExtOrd}
    (hx : x ≤ ofOrd (Ordinal.omega0 * (2 * m : ℕ) + j)) :
    x < ofOrd (Ordinal.omega0 * (2 * m + 1 : ℕ)) :=
  hx.trans_lt (ofOrd_lt_ofOrd.mpr (code_add_lt_mul (Nat.cast_lt.mpr (by omega)) j))

/-- Construct the lawful encoded owner face and exact owner-capped readback.
The complete source inventory controls the tail budget; the local endpoint is
produced from the actual owner observations, not a separately assumed grid. -/
theorem exists_coded_face (c : Cell D) [Fintype (D.below (D.cell c))]
    {s p : D.below (D.cell c) → ExtOrd}
    (hs : RespectsSemanticsBelow sem (D.cell c) s)
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hproper : ∀ e, s e ≠ ⊤) (hshort : ∀ e, Short (D.grade c) (s e))
    (m : ℕ)
    (hbudget : s ⟨c, GradedLe.refl _⟩ ≤ ofOrd (Ordinal.omega0 * (2 * m : ℕ) + D.grade c))
    {τ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hpos : ⊥ < γ) (hτbound : ∀ z, τ z ≤ γ)
    (hface : ∀ e, τ (s e) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (h : ExtOrd) (ρ : ExtOrd → ExtOrd) (δ : ExtOrd)
        (f : D.below (D.cell c) → ExtOrd),
      IsEndpoint (D.grade c) s τ γ h ∧
      ⊥ < h ∧ SelfVis (D.grade c) h ∧ h ≤ s ⟨c, GradedLe.refl _⟩ ∧
      h < ofOrd (Ordinal.omega0 * (2 * m + 1 : ℕ)) ∧
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧
      RespectsSemanticsBelow sem (D.cell c) f ∧
      (∀ e, min (f e) h = min (s e) h) ∧
      f = AlignedCutEncoding.encode s (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩))
        (D.grade c) (2 * m + 1) h δ ∧
      (∀ e, PaddedSourceDecoder.extend
        (RelativePrefixEncoding.inventory (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)) δ)
        (D.grade c) (2 * m + 1) ρ δ (f e) = min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      (∀ e, min (p e) δ = min (ρ (s e)) δ) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  obtain ⟨h, ρ, δ, H, hhpos, _, hvis, howner, hρ, hγδ, hδM, hδvis, hρh,
      hread, halign, hcap, _⟩ :=
    exists_alignment c hs hp hproper hshort hτ hγ hpos hτbound hface hpc
  let p₀ := fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)
  let f := AlignedCutEncoding.encode s p₀ (D.grade c) (2 * m + 1) h δ
  have hroom := tail_room (howner.trans hbudget)
  have hp₀ : RespectsSemanticsBelow sem (D.cell c) p₀ :=
    hp.cap (hp.orderly ⟨c, GradedLe.refl _⟩).symm
  refine ⟨h, ρ, δ, f, H, hhpos, hvis, howner, hroom,
    hρ, hγδ, hδM, hδvis, hρh, ?_, ?_, rfl, ?_, hread, hcap⟩
  · exact AlignedCutEncoding.encode_respects hs hp₀ (fun e => e.2.2)
      hvis hhpos.ne' hδvis hroom halign
  · exact AlignedCutEncoding.encode_cap s p₀ hroom halign
  · intro e
    apply AlignedCutEncoding.decode_encode s p₀ hρ.mono hroom hρh.ge
    intro d
    change min (ρ (s d)) δ = min (min (p d) (p ⟨c, GradedLe.refl _⟩)) δ
    rw [min_assoc, min_eq_right hδM]
    exact (hread d).symm

end
end VaughtConjecture.Knight.OwnerLocalAlignment

end

end _Consolidated_015

-- Source: VaughtConjecture.Knight.CanonicalOwnerBoundary
section _Consolidated_016

/-! # Canonical owner alignment and ordinary old-boundary completion

The complete field inventory supplies shortness, properness and the tail budget.
V-C's endpoint is a grid endpoint in that inventory, proved from the actual
owner observations. Two old lifting clauses construct the lawful old-boundary
completion. No prospective new controller or new-domain lifting is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalOwnerBoundary
open Transform Value ExtOrd SharpWitnessComposition OwnerLocalEndpoint
open CanonicalPairedProfiles CoatomBoundaryExtension
noncomputable section

theorem endpoint_grid {X : Type*} [Fintype X] {j : ℕ} {a : X → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory X j) (d : X) (hd : a d ≠ ⊥) :
    ∃ b : ℕ, b ≤ 2 * Fintype.card X ∧
      endpoint j (a d) = CanonicalPairedInverse.grid j b := by
  rcases mem_codedAlphabet_iff.mp (inventory_coded X j ha d) with hb | ⟨b, n, hb, _, he⟩
  · exact (hd hb).elim
  have hn : n ≤ j := by
    rcases inventory_short X j ha d with hz | ht | ⟨v, hv, hshort⟩
    · exact (hd hz).elim
    · exact (ha.2 d ht).elim
    · have heq := ofOrd_inj.mp (he.symm.trans hv)
      simpa only [← heq, finitePart_mul_add] using hshort
  refine ⟨b, hb, ?_⟩
  rcases lt_or_eq_of_le hn with hn | hn
  · rw [endpoint, he, extVisibilityReplace_ofOrd, visibilityReplace,
      ite_eq_left (by rwa [finitePart_mul_add]), ordinalReplace, limitPart_mul_add]
    rfl
  · rw [endpoint, he, hn, extVisibilityReplace_of_le_finitePart
      (by simp only [finitePart_mul_add, le_refl])]
    rfl

theorem local_endpoint_grid {X Y : Type*} [Fintype X] {j : ℕ} {a : X → ExtOrd}
    (ha : a ∈ CanonicalPairedProfiles.inventory X j) (occ : Y → X)
    {τ : ExtOrd → ExtOrd} {γ h : ExtOrd}
    (H : IsEndpoint j (a ∘ occ) τ γ h) (hpos : ⊥ < h) :
    ∃ b : ℕ, b ≤ 2 * Fintype.card X ∧ h = CanonicalPairedInverse.grid j b := by
  obtain ⟨d, _, hd⟩ := H.exists_witness
  have hbot : a (occ d) ≠ ⊥ := by
    intro hb
    have he : h = ⊥ := hd.symm.trans (by rw [Function.comp_apply, hb]; rfl)
    exact hpos.ne he.symm
  obtain ⟨b, hb, he⟩ := endpoint_grid ha (occ d) hbot
  exact ⟨b, hb, hd.symm.trans he⟩

/-- An ordinary matching-face completion with all old coordinate caps retained.
The only lifting inputs are two actual old graded-pair clauses. They can be
obtained from the respective old faces by `lift_of_restrictFace`; no new
full-scope bountifulness is an input. -/
theorem exists_completion
    {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
    {sem : Semantics D} {X : Type*} [Fintype X]
    (c : Cell D) [Fintype (D.below (D.cell c))]
    {a : X → ExtOrd} (ha : a ∈ CanonicalPairedProfiles.inventory X (D.grade c))
    (occ : Cell D → X) (hs : RespectsSemantics sem (a ∘ occ))
    {p : D.below (D.cell c) → ExtOrd} (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ D.grade c) (hV : V.2 ≤ D.grade c)
    {τ : ExtOrd → ExtOrd} {γ : ExtOrd}
    (hτ : Witness (gTop (D.grade c)) τ)
    (hγ : SelfVis (D.grade c) γ) (hpos : ⊥ < γ) (hτbound : ∀ z, τ z ≤ γ)
    (hface : ∀ e : D.below (D.cell c), τ (a (occ e.1)) = min (p e) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩) :
    ∃ (h : ExtOrd) (ρ : ExtOrd → ExtOrd) (δ : ExtOrd) (r : Cell D → ExtOrd),
      ⊥ < h ∧ SelfVis (D.grade c) h ∧
      (∃ b : ℕ, b ≤ 2 * Fintype.card X ∧ h = CanonicalPairedInverse.grid (D.grade c) b) ∧
      Witness (gTop (D.grade c)) ρ ∧ γ ≤ δ ∧ δ ≤ p ⟨c, GradedLe.refl _⟩ ∧
      SelfVis (D.grade c) δ ∧ ρ h = δ ∧ RespectsSemantics sem r ∧
      (∀ d, min (r d) h = min (a (occ d)) h) ∧
      (∀ e : D.below (D.cell c), r e.1 = AlignedCutEncoding.encode
        (fun e => a (occ e.1)) (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩))
        (D.grade c) (2 * Fintype.card X + 1) h δ e) ∧
      (∀ e : D.below (D.cell c), PaddedSourceDecoder.extend
        (RelativePrefixEncoding.inventory (fun e => min (p e) (p ⟨c, GradedLe.refl _⟩)) δ)
        (D.grade c) (2 * Fintype.card X + 1) ρ δ (r e.1) =
          min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      (∀ e, min (p e) δ = min (ρ (a (occ e.1))) δ) ∧
      ∀ z, Short (D.grade c) z → min (ρ z) γ = min (τ z) γ := by
  obtain ⟨h, ρ, δ, f, H, hhpos, hvis, _, _, hρ, hγδ, hδM, hδvis,
      hρh, hf, hfcap, hfeq, hfread, hread, hcap⟩ :=
    OwnerLocalAlignment.exists_coded_face c (hs.toBelow (D.cell c)) hp
      (fun e => ha.2 (occ e.1)) (fun e => inventory_short X (D.grade c) ha (occ e.1))
      (Fintype.card X) (inventory_bound X (D.grade c) ha (occ c))
      hτ hγ hpos hτbound hface hpc
  have hgrid := local_endpoint_grid ha (fun e : D.below (D.cell c) => occ e.1) H hhpos
  let old : Section sem U V := {
    onLeft := fun d => a (occ d.1)
    onRight := fun d => a (occ d.1)
    left_lawful := hs.toBelow U
    right_lawful := hs.toBelow V
    overlap := fun _ _ _ => rfl }
  obtain ⟨r, hr, hrcap, hrread⟩ := extend_boundary hcover hcU hOU hOV hinter hleft hright
    old f h hf (selfVis_mono hvis hU) (selfVis_mono hvis hV) (fun d => (hfcap d).symm)
  refine ⟨h, ρ, δ, r, hhpos, hvis, hgrid, hρ, hγδ, hδM, hδvis, hρh, hr,
    ?_, ?_, ?_, hread, hcap⟩
  · intro d
    have hold : old.whole hcover d = a (occ d) := by
      rcases hcover d with hu | hv
      · exact old.whole_left hcover ⟨d, hu⟩
      · exact old.whole_right hcover ⟨d, hv⟩
    exact (hrcap d).trans (congrArg (fun z => min z h) hold)
  · intro e
    rw [hrread, hfeq]
    rfl
  · intro e
    rw [hrread]
    exact hfread e

end
end VaughtConjecture.Knight.CanonicalOwnerBoundary

end

end _Consolidated_016

-- Source: VaughtConjecture.Knight.CanonicalFieldOwnerLift
section _Consolidated_017

/-! # Arbitrary-ambient owner lifting on the complete-field lower catalogue

Only the two old faces supply lifting. Unrepresented fields are retained by
`CanonicalFieldPrefix`, so every lower controller's cap survives. The result
initially reads the prescription capped at its owner; grade one will choose
a maximal prescribed owner to obtain literal readback.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalFieldOwnerLift
open Transform Value ExtOrd SharpWitnessComposition CanonicalFieldLayer
open CoatomBoundaryExtension SourcePrefixRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (X : Type*) [Fintype X] (occ : Cell D → X)
variable (hj : 0 < j) (hA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ j)

abbrev target := (scheme sem j X occ hj hA).below (A, j)

abbrev oldTarget (d : Cell D) : target sem j X occ hj hA :=
  SourcePrefixAmbient.occurrence (data sem j X occ hj hA hproper hg)
    (old sem j X occ hj hA d)

theorem oldTarget_grade (d : Cell D) :
    (scheme sem j X occ hj hA).grade (oldTarget sem j X occ hj hA hproper hg d).1 =
      D.grade d := by
  simp only [oldTarget, SourcePrefixAmbient.occurrence, old, CellScheme.grade,
    SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]

theorem source_short (a : Profile sem j X occ)
    (d : Cell (scheme sem j X occ hj hA)) :
    Short j (source sem j X occ hj hA hproper hg a d) := by
  let F := data sem j X occ hj hA hproper hg
  by_cases he : (scheme sem j X occ hj hA).cell d = (A, j)
  · have hh : source sem j X occ hj hA hproper hg a d ∈ F.grid := by
      change F.profile (controller sem j X occ hj hA a) d ∈ F.grid
      rw [show d = (⟨d, he⟩ : SourcePrefixLayer.Controller _ j).1 from rfl, F.profile_new]
      exact cut_mem F.bot_mem _ _
    exact grid_short j X hh
  · obtain ⟨e, rfl⟩ := SourceLayerCarrier.old_occurrence D (Profile sem j X occ)
      j hj hA d he
    rw [source_old]
    exact profile_short sem j X occ a (occ e)

private def seed : Profile sem j X occ := encode sem j X occ hg
  (p := fun _ => ⊥) (RespectsSemantics.bot sem) (fun _ => bot_ne_top)

theorem exists_capped_source {q : target sem j X occ hj hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j X occ hj hA hproper hg) (A, j) q)
    (d : target sem j X occ hj hA) (hd : (scheme sem j X occ hj hA).grade d.1 = j)
    {γ : ExtOrd} (hγ : SelfVis j γ) (hactive : γ ≤ q d) :
    ∃ (a : Profile sem j X occ) (τ : ExtOrd → ExtOrd),
      Witness (gTop j) τ ∧ (∀ x, τ x ≤ γ) ∧
      ∀ x : target sem j X occ hj hA,
        τ (source sem j X occ hj hA hproper hg a x.1) = min (q x) γ := by
  let F := data sem j X occ hj hA hproper hg
  obtain ⟨c, τ, _, hτ, hb, _, hr⟩ := SourcePrefixAmbient.exists_active_source F
    (controller sem j X occ hj hA (seed sem j X occ hg)) hq d hd hγ hactive
  let a := member sem j X occ hj hA hproper c
  have ha : controller sem j X occ hj hA a = c :=
    (SeparatedSourceLayerCarrier.controllerEquiv D (Profile sem j X occ) j hj hA
      (SeparatedSourceLayerCarrier.separated_of_proper D j hproper)).apply_symm_apply c
  refine ⟨a, τ, hτ, hb, ?_⟩
  intro x
  change τ (F.profile (controller sem j X occ hj hA a) x.1) = _
  rw [ha]
  exact hr x

theorem exists_owner_capped_lift (hinj : Function.Injective occ)
    (c : Cell D) (hc : D.grade c = j)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {q : target sem j X occ hj hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j X occ hj hA hproper hg) (A, j) q)
    {γ : ExtOrd} (hγ : SelfVis j γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (D.cell c), min (p e) γ =
      min (q (oldTarget sem j X occ hj hA hproper hg e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ j) (hV : V.2 ≤ j) :
    ∃ r : target sem j X occ hj hA → ExtOrd,
      RespectsSemanticsBelow (rows sem j X occ hj hA hproper hg) (A, j) r ∧
      (∀ e : D.below (D.cell c), r (oldTarget sem j X occ hj hA hproper hg e.1) =
        min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  classical
  let _ := Fintype.ofFinite (D.below (D.cell c))
  subst j
  let F := data sem (D.grade c) X occ hj hA hproper hg
  let M := p ⟨c, GradedLe.refl _⟩
  let pp : D.below (D.cell c) → ExtOrd := fun e => min (p e) M
  have hactive : γ ≤ q (oldTarget sem (D.grade c) X occ hj hA hproper hg c) :=
    (AmbientGradeCharts.cap_reaches_iff (hag ⟨c, GradedLe.refl _⟩)).mp hpc.le
  obtain ⟨a, τ, hτ, hb, ha⟩ := exists_capped_source sem (D.grade c) X occ hj hA hproper hg
    hq (oldTarget sem (D.grade c) X occ hj hA hproper hg c)
    (oldTarget_grade sem (D.grade c) X occ hj hA hproper hg c) hγ hactive
  have hface (e : D.below (D.cell c)) : τ (a.val (occ e.1)) = min (p e) γ := by
    have he := ha (oldTarget sem (D.grade c) X occ hj hA hproper hg e.1)
    change τ (source sem (D.grade c) X occ hj hA hproper hg a
      (old sem (D.grade c) X occ hj hA e.1)) = _ at he
    rw [source_old] at he
    exact he.trans (hag e).symm
  obtain ⟨h, ρ, δ, u, _, _, ⟨B, hB, hBeq⟩, hρ, hγδ, hδM, hδvis,
      hρh, hu, hucap, huface, _, hread, hretune⟩ :=
    CanonicalOwnerBoundary.exists_completion c a.property.2 occ a.property.1 hp
      hcover hcU hOU hOV hinter hleft hright hU hV hτ hγ
      (bot_lt_iff_ne_bot.mpr hγb) hb hface hpc
  let tail := 2 * Fintype.card X + 1
  have hroom : h < ofOrd (Ordinal.omega0 * tail) := by
    rw [hBeq]
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul
      (Nat.cast_lt.mpr (by dsimp [tail]; omega)) _)
  let S := RelativePrefixEncoding.inventory pp δ
  let T := S.card + tail
  let C := ofOrd (Ordinal.omega0 * (T + 1 : ℕ) + D.grade c)
  have hC : SelfVis (D.grade c) C := CanonicalPairedInverse.grid_visible _ _
  have hhC : h ≤ C := hroom.le.trans (ofOrd_le_ofOrd.mpr (le_trans
    (by gcongr; dsimp [T]; omega) le_self_add))
  have hfC (e : D.below (D.cell c)) : u e.1 ≤ C := by
    rw [huface]
    change AlignedCutEncoding.encode (fun e => a.val (occ e.1)) pp
      (D.grade c) tail h δ e ≤ C
    by_cases he : pp e ≤ δ
    · rw [AlignedCutEncoding.encode_of_le _ _ _ _ _ _ e he]
      exact (min_le_right _ _).trans hhC
    · rw [AlignedCutEncoding.encode_of_gt _ _ hroom e (not_le.mp he)]
      rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem S (D.grade c) tail
          (pp e)) with hb | ⟨b, n, hb, _, he⟩
      · rw [hb]; exact bot_le
      · rw [he]
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (by dsimp [T]; omega)) n).le.trans le_self_add)
  let v : Cell D → ExtOrd := fun d => min (u d) C
  have hv : RespectsSemantics sem v :=
    ((hu.toBelow (A, D.grade c)).cap hC).toRespects
      (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩)
  have hvt : ∀ d, v d ≠ ⊤ := by
    intro d hd
    change min (u d) C = ⊤ at hd
    exact ofOrd_ne_top _ (top_le_iff.mp (hd ▸ min_le_right (u d) C))
  have hvcap (d : Cell D) : min (v d) h = min (a.val (occ d)) h := by
    dsimp only [v]
    rw [min_assoc, min_eq_right hhC]
    exact hucap d
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalFieldPrefix.exists_boundary_section
    sem (D.grade c) X occ hj hA hproper hg hinj a hv hvt (hB.trans (Nat.le_succ _))
    (fun d => by rw [← hBeq]; exact (hvcap d).symm)
  have hwcap' (d) : min (w d) h =
      min (source sem (D.grade c) X occ hj hA hproper hg a d) h := by
    rw [hBeq]; exact hwcap d
  apply RetunedCutDecoding.decode_lift
    (fun d => source sem (D.grade c) X occ hj hA hproper hg a d.1)
    pp (fun e => oldTarget sem (D.grade c) X occ hj hA hproper hg e.1)
    ((F.profile_respects (controller sem (D.grade c) X occ hj hA a)).toBelow _)
    (hw.toBelow _) hq (fun d => F.max_grade d.1) hρ hδvis hγb hγδ hroom hρh.ge
    (fun d => hwcap' d.1)
  · intro d
    exact (hretune _ (source_short sem (D.grade c) X occ hj hA hproper hg a d.1)).trans
      ((min_eq_left (hb _)).trans (ha d))
  · intro e
    change min (pp e) δ = min (ρ (source sem (D.grade c) X occ hj hA hproper hg a
      (old sem (D.grade c) X occ hj hA e.1))) δ
    rw [source_old]
    dsimp only [pp]
    rw [min_assoc, min_eq_right hδM]
    exact hread e
  · intro e
    have hs : ((fun d => source sem (D.grade c) X occ hj hA hproper hg a d.1) ∘
        fun e : D.below (D.cell c) => oldTarget sem (D.grade c) X occ hj hA hproper hg e.1) =
        fun e => a.val (occ e.1) := by
      funext e
      exact source_old sem (D.grade c) X occ hj hA hproper hg a e.1
    rw [hs]
    change w (old sem (D.grade c) X occ hj hA e.1) = _
    rw [hwold, show v e.1 = u e.1 from min_eq_left (hfC e), huface]

end
end VaughtConjecture.Knight.CanonicalFieldOwnerLift

end

end _Consolidated_017

-- Source: VaughtConjecture.Knight.CanonicalGradeOneLift
section _Consolidated_018

/-! # Literal grade-one lifting on the canonical complete-field catalogue

The maximizing owner is constructed from actual prescribed availability.
Arbitrary distinct prescribed values and literal top are allowed. Every new
controller's original cap is retained, including controllers distinguished by
fields outside the physical grade-one boundary.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalGradeOneLift
open Transform Value ExtOrd CanonicalFieldLayer CanonicalFieldOwnerLift
open CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (X : Type*) [Fintype X] (occ : Cell D → X)
variable (hA : 1 ≤ A.card) (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (hg : ∀ d : Cell D, D.grade d ≤ 1) (hinj : Function.Injective occ)

include hinj

/-- Positive original-cap lifting from an actual proper grade-one face. The
ambient is arbitrary on the actual full grade-one target; only OLD face
lifting clauses are consumed. The inactive branch also covers literal top cap. -/
theorem exists_positive_lift {C : Finset ι}
    (hfull : ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, 1) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, 1) p)
    {q : target sem 1 X occ (by decide) hA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem 1 X occ (by decide) hA hproper hg) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (C, 1), min (p e) γ =
      min (q (oldTarget sem 1 X occ (by decide) hA hproper hg e.1)) γ)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 1) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ 1) (hV : V.2 ≤ 1) :
    ∃ r : target sem 1 X occ (by decide) hA → ExtOrd,
      RespectsSemanticsBelow (rows sem 1 X occ (by decide) hA hproper hg) (A, 1) r ∧
      (∀ e : D.below (C, 1), r (oldTarget sem 1 X occ (by decide) hA hproper hg e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨c, hci, hmax⟩ := AmbientGradeCharts.exists_maximizer hp hfull
  have hdom (e : D.below (C, 1)) : p e ≤ p c :=
    hmax e (Nat.le_antisymm (hg e.1) (D.grade_pos e.1))
  by_cases hactive : γ < p c
  · have hc : D.grade c.1 = 1 := congrArg Prod.snd hci
    have hcle : GradedLe (D.cell c.1) (C, 1) := by rw [hci]; exact GradedLe.refl _
    let pc : D.below (D.cell c.1) → ExtOrd := fun e => p ⟨e.1, e.2.trans hcle⟩
    have hpc : RespectsSemanticsBelow sem (D.cell c.1) pc := hp.mono hcle
    have hcU : GradedLe (D.cell c.1) U := hcle.trans hCU
    have hleftc : CappedLift sem hcU := by simpa only [hci] using hleft
    obtain ⟨r, hr, hread, hcap⟩ := exists_owner_capped_lift sem 1 X occ (by decide) hA
      hproper hg hinj c.1 hc hpc hq hγ hγb (fun e => hag ⟨e.1, e.2.trans hcle⟩)
      hactive hcover hcU hOU hOV hinter hleftc hright hU hV
    refine ⟨r, hr, ?_, hcap⟩
    intro e
    have he : GradedLe (D.cell e.1) (D.cell c.1) := by rw [hci]; exact e.2
    exact (hread ⟨e.1, he⟩).trans (min_eq_left (hdom e))
  · refine ⟨fun d => min (q d) γ, hq.cap hγ, ?_, ?_⟩
    · intro e
      exact (hag e).symm.trans (min_eq_left ((hdom e).trans (not_lt.mp hactive)))
    · intro d
      rw [min_assoc, min_self]

end
end VaughtConjecture.Knight.CanonicalGradeOneLift

end

end _Consolidated_018

-- Source: VaughtConjecture.Knight.CanonicalLowerLift
section _Consolidated_019

/-! # Grade-one lifting inside the actual canonical two-grade output

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalLowerLift
open Transform Value ExtOrd CanonicalMixedGradeLayers CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}

/-- The old graded-pair clause transports exactly to the grade cut, retaining
every old occurrence and its original cap. -/
theorem cut_lift {sem : Semantics D} {I U : Finset ι × ℕ} {j : ℕ}
    (h : GradedLe I U) (hU : U.2 ≤ j) (hlift : CappedLift sem h) :
    CappedLift (GradeCutBoundary.rows D j sem) h := by
  intro p q γ hp hq hγ hag
  let eI := GradeCutBoundary.belowEquiv D j I (h.2.trans hU)
  let eU := GradeCutBoundary.belowEquiv D j U hU
  have hp' := (GradeCutBoundary.respects_iff D j sem I (h.2.trans hU) p).mp hp
  have hq' := (GradeCutBoundary.respects_iff D j sem U hU q).mp hq
  have hm (d : (GradeCutBoundary.scheme D j).below I) :
      eU (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  have hms (d : D.below I) :
      eU.symm (CellScheme.below.mono h d) = CellScheme.below.mono h (eI.symm d) := by
    apply eU.injective
    rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
  obtain ⟨r, hr, hcap, hread⟩ := hlift (p ∘ eI.symm) (q ∘ eU.symm) γ hp' hq' hγ
    (fun d => by simpa only [Function.comp_apply, hms] using hag (eI.symm d))
  refine ⟨r ∘ eU, GradeCutBoundary.pullback_respects D j sem hU hr, ?_, ?_⟩
  · intro d
    simpa only [Function.comp_apply, Equiv.symm_apply_apply] using hcap (eU d)
  · intro d
    simpa only [Function.comp_apply, hm, Equiv.symm_apply_apply] using hread (eI d)

variable (sem : Semantics D) (hA : 1 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (h1k : 1 < k)

def oldLow (d : Cell D) (hd : D.grade d ≤ 1) :
    (scheme sem 1 (by decide) hA k hk hkA).below (A, 1) :=
  ⟨oldCell sem 1 (by decide) hA k hk hkA (lowerOld sem 1 (by decide) hA d), by
    simpa only [oldCell, lowerOld, CanonicalGradeCutSections.old,
      SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index] using
      (show GradedLe (D.cell d) (A, 1) from
        ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hd⟩)⟩

theorem equiv_old (d : Cell (GradeCutBoundary.scheme D 1)) :
    CanonicalLowerDomain.equiv sem 1 (by decide) hA k hk hkA h1k (A, 1) le_rfl
      (CanonicalFieldOwnerLift.oldTarget (GradeCutBoundary.rows D 1 sem) 1 (Cell D)
        (GradeCutBoundary.toCell D 1) (by decide) hA (GradeCutBoundary.proper D 1 hproper)
        (GradeCutBoundary.grade_bound D 1) d) =
      oldLow sem hA k hk hkA (GradeCutBoundary.toCell D 1 d)
        (GradeCutBoundary.grade_bound D 1 d) := by
  apply Subtype.ext
  change oldCell sem 1 (by decide) hA k hk hkA
    (GradeCutLayerCarrier.embed D (CanonicalGradeCutSections.Profiles sem 1) 1 (by decide) hA
      (SourceLayerCarrier.toCell (GradeCutBoundary.scheme D 1)
        (CanonicalGradeCutSections.Profiles sem 1) 1 (by decide) hA (.inl d))) = _
  rw [GradeCutLayerCarrier.embed_toCell]
  rfl

/-- The actual lower-layer lift, from arbitrary lawful local inputs. It
restores distinct values and top, with no bound by an upper-grade owner.
The only section-supply inputs are the two OLD face lifting clauses. -/
theorem exists_positive_lift {C : Finset ι}
    (hfull : ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, 1) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, 1) p)
    {q : (scheme sem 1 (by decide) hA k hk hkA).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem 1 (by decide) hA hproper k hg hk hkA h1k) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (C, 1),
      min (p e) γ = min (q (oldLow sem hA k hk hkA e.1 e.2.2)) γ)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, D.grade d ≤ 1 →
      GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 1) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ 1) (hV : V.2 ≤ 1) :
    ∃ r : (scheme sem 1 (by decide) hA k hk hkA).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow (rows sem 1 (by decide) hA hproper k hg hk hkA h1k) (A, 1) r ∧
      (∀ e : D.below (C, 1), r (oldLow sem hA k hk hkA e.1 e.2.2) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  let eC := GradeCutBoundary.belowEquiv D 1 (C, 1) le_rfl
  let eA := CanonicalLowerDomain.equiv sem 1 (by decide) hA k hk hkA h1k (A, 1) le_rfl
  have hp' := GradeCutBoundary.pullback_respects D 1 sem le_rfl hp
  have hq' := CanonicalLowerDomain.pullback_respects sem 1 (by decide) hA hproper k hg hk hkA
    h1k le_rfl hq
  have hf : ∃ c : (GradeCutBoundary.scheme D 1).below (C, 1),
      (GradeCutBoundary.scheme D 1).cell c.1 = (C, 1) := by
    obtain ⟨c, hc⟩ := hfull
    refine ⟨eC.symm c, ?_⟩
    have he := congrArg (fun z : D.below (C, 1) => D.cell z.1) (eC.apply_symm_apply c)
    exact he.trans hc
  have hmap (e : (GradeCutBoundary.scheme D 1).below (C, 1)) :
      eA (CanonicalFieldOwnerLift.oldTarget (GradeCutBoundary.rows D 1 sem) 1 (Cell D)
        (GradeCutBoundary.toCell D 1) (by decide) hA (GradeCutBoundary.proper D 1 hproper)
        (GradeCutBoundary.grade_bound D 1) e.1) =
      oldLow sem hA k hk hkA (eC e).1 (eC e).2.2 :=
    equiv_old sem hA hproper k hk hkA h1k e.1
  obtain ⟨r, hr, hread, hcap⟩ := CanonicalGradeOneLift.exists_positive_lift
    (GradeCutBoundary.rows D 1 sem) (Cell D) (GradeCutBoundary.toCell D 1) hA
    (GradeCutBoundary.proper D 1 hproper) (GradeCutBoundary.grade_bound D 1)
    (GradeCutBoundary.toCell D 1).injective hf hp' hq' hγ hγb
    (fun e => by
      change min (p (eC e)) γ = min (q (eA _)) γ
      rw [hmap]
      exact hag (eC e))
    (fun d => hcover (GradeCutBoundary.toCell D 1 d) (GradeCutBoundary.grade_bound D 1 d))
    hCU hOU hOV (fun d => hinter (GradeCutBoundary.toCell D 1 d))
    (cut_lift hCU hU hleft) (cut_lift hOV hV hright) hU hV
  refine ⟨r ∘ eA.symm,
    (CanonicalLowerDomain.respects_iff sem 1 (by decide) hA hproper k hg hk hkA h1k
      (A, 1) le_rfl r).mp hr, ?_, ?_⟩
  · intro e
    have he := hread (eC.symm e)
    have hm := hmap (eC.symm e)
    rw [eC.apply_symm_apply] at hm
    rw [← hm, Function.comp_apply, eA.symm_apply_apply, he]
    exact congrArg p (eC.apply_symm_apply e)
  · intro d
    have he := hcap (eA.symm d)
    change min (r (eA.symm d)) γ = min (q (eA (eA.symm d))) γ at he
    simpa only [Function.comp_apply, eA.apply_symm_apply] using he

end
end VaughtConjecture.Knight.CanonicalLowerLift

end

end _Consolidated_019

-- Source: VaughtConjecture.Knight.CanonicalMixedOwnerLift
section _Consolidated_020

/-! # An arbitrary-ambient active-owner lift on the canonical carrier

Availability constructs the ambient source; owner locality constructs alignment;
the two old faces construct a boundary completion. A finite clipping ceiling
makes that coded boundary proper without changing its prescription or source
caps. The canonical supported-prefix operator extends it over BOTH controller
layers, then retuned decoding preserves every original ambient cap.

The conclusion reads the prescribed face capped at its owner. Literal readback
therefore follows when that owner dominates the face. Larger prescribed lower-
grade values remain a separate restoration obligation.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalMixedOwnerLift
open Transform Value ExtOrd SharpWitnessComposition CanonicalMixedGradeLayers
open CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

abbrev oldTarget (d : Cell D) : CanonicalMixedAmbient.target sem j hj hjA k hk hkA :=
  SourcePrefixAmbient.occurrence (data sem j hj hjA hproper k hg hk hkA hjk)
    (oldCell sem j hj hjA k hk hkA (lowerOld sem j hj hjA d))

theorem oldTarget_grade (d : Cell D) :
    (scheme sem j hj hjA k hk hkA).grade
      (oldTarget sem j hj hjA hproper k hg hk hkA hjk d).1 = D.grade d := by
  change (SourceLayerCarrier.scheme _ _ _ _ _).grade
    (SourceLayerCarrier.toCell _ _ _ _ _ (.inl
      (SourceLayerCarrier.toCell _ _ _ _ _ (.inl d)))) = _
  simp only [CellScheme.grade, SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]

theorem exists_owner_capped_lift (c : Cell D) (hc : D.grade c = k)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    {q : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (D.cell c), min (p e) γ =
      min (q (oldTarget sem j hj hjA hproper k hg hk hkA hjk e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ k) (hV : V.2 ≤ k) :
    ∃ r : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) r ∧
      (∀ e : D.below (D.cell c),
        r (oldTarget sem j hj hjA hproper k hg hk hkA hjk e.1) =
          min (p e) (p ⟨c, GradedLe.refl _⟩)) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  classical
  let _ := Fintype.ofFinite (D.below (D.cell c))
  subst k
  let F := data sem j hj hjA hproper (D.grade c) hg hk hkA hjk
  let M := p ⟨c, GradedLe.refl _⟩
  let pp : D.below (D.cell c) → ExtOrd := fun e => min (p e) M
  have hactive : γ ≤ q (oldTarget sem j hj hjA hproper (D.grade c) hg hk hkA hjk c) :=
    (AmbientGradeCharts.cap_reaches_iff (hag ⟨c, GradedLe.refl _⟩)).mp hpc.le
  obtain ⟨a, τ, _, hτ, hbound, _, _, _, _, _, _, _, hambient, _⟩ :=
    CanonicalMixedAmbient.exists_capped_source sem j hj hjA hproper (D.grade c) hg hk hkA
      hjk hq (oldTarget sem j hj hjA hproper (D.grade c) hg hk hkA hjk c)
      (oldTarget_grade sem j hj hjA hproper (D.grade c) hg hk hkA hjk c) hγ hγb hactive
  have hface (e : D.below (D.cell c)) : τ (a.val e.1) = min (p e) γ := by
    have he := hambient (oldTarget sem j hj hjA hproper (D.grade c) hg hk hkA hjk e.1)
    change τ (source sem j hj hjA hproper (D.grade c) hg hk hkA hjk a
      (oldCell sem j hj hjA (D.grade c) hk hkA (lowerOld sem j hj hjA e.1))) = _ at he
    rw [source_boundary] at he
    exact he.trans (hag e).symm
  obtain ⟨h, ρ, δ, u, hhpos, hvis, ⟨B, hB, hBeq⟩, hρ, hγδ, hδM, hδvis,
      hρh, hu, hucap, huface, _, hread, hretune⟩ :=
    CanonicalOwnerBoundary.exists_completion c a.property.2 id a.property.1 hp
      hcover hcU hOU hOV hinter hleft hright hU hV hτ hγ
      (bot_lt_iff_ne_bot.mpr hγb) hbound hface hpc
  let tail := 2 * Fintype.card (Cell D) + 1
  have hroom : h < ofOrd (Ordinal.omega0 * tail) := by
    rw [hBeq]
    exact ofOrd_lt_ofOrd.mpr (code_add_lt_mul
      (Nat.cast_lt.mpr (by dsimp [tail]; omega)) _)
  let S := RelativePrefixEncoding.inventory pp δ
  let T := S.card + tail
  let C := ofOrd (Ordinal.omega0 * (T + 1 : ℕ) + D.grade c)
  have hC : SelfVis (D.grade c) C := CanonicalPairedInverse.grid_visible _ _
  have hhC : h ≤ C := hroom.le.trans (ofOrd_le_ofOrd.mpr (le_trans
    (by gcongr; dsimp [T]; omega) le_self_add))
  have hfC (e : D.below (D.cell c)) : u e.1 ≤ C := by
    rw [huface]
    change AlignedCutEncoding.encode (fun e => a.val e.1) pp (D.grade c) tail h δ e ≤ C
    by_cases he : pp e ≤ δ
    · rw [AlignedCutEncoding.encode_of_le _ _ _ _ _ _ e he]
      exact (min_le_right _ _).trans hhC
    · rw [AlignedCutEncoding.encode_of_gt _ _ hroom e (not_le.mp he)]
      rcases mem_codedAlphabet_iff.mp (PaddedSourceDecoder.encode_mem S (D.grade c) tail
          (pp e)) with hb | ⟨b, n, hb, _, he⟩
      · rw [hb]; exact bot_le
      · rw [he]
        exact ofOrd_le_ofOrd.mpr ((code_add_lt_mul
          (Nat.cast_lt.mpr (by dsimp [T]; omega)) n).le.trans le_self_add)
  let v : Cell D → ExtOrd := fun d => min (u d) C
  have hv : RespectsSemantics sem v :=
    ((hu.toBelow (A, D.grade c)).cap hC).toRespects
      (fun d => ⟨D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩)
  have hvt : ∀ d, v d ≠ ⊤ := by
    intro d hd
    change min (u d) C = ⊤ at hd
    exact ofOrd_ne_top _ (top_le_iff.mp (hd ▸ min_le_right (u d) C))
  have hvcap (d : Cell D) : min (v d) h = min (a.val d) h := by
    dsimp only [v]
    rw [min_assoc, min_eq_right hhC]
    exact hucap d
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalMixedPrefix.exists_section sem j hj hjA hproper
    (D.grade c) hg hk hkA hjk a hv hvt (hB.trans (Nat.le_succ _))
    (fun d => by rw [← hBeq]; exact (hvcap d).symm)
  have hwcap' (d) : min (w d) h = min (source sem j hj hjA hproper
      (D.grade c) hg hk hkA hjk a d) h := by rw [hBeq]; exact hwcap d
  apply RetunedCutDecoding.decode_lift
    (fun d => source sem j hj hjA hproper (D.grade c) hg hk hkA hjk a d.1)
    pp (fun e => oldTarget sem j hj hjA hproper (D.grade c) hg hk hkA hjk e.1)
    ((F.profile_respects (controller sem j hj hjA (D.grade c) hk hkA a)).toBelow _)
    (hw.toBelow _) hq (fun d => F.max_grade d.1) hρ hδvis hγb hγδ hroom hρh.ge
    (fun d => hwcap' d.1)
  · intro d
    exact (hretune _ (source_short sem j hj hjA hproper (D.grade c) hg hk hkA hjk a d.1)).trans
      ((min_eq_left (hbound _)).trans (hambient d))
  · intro e
    change min (pp e) δ = min (ρ (source sem j hj hjA hproper (D.grade c) hg hk hkA hjk a
      (oldCell sem j hj hjA (D.grade c) hk hkA (lowerOld sem j hj hjA e.1)))) δ
    rw [source_boundary]
    dsimp only [pp]
    rw [min_assoc, min_eq_right hδM]
    exact hread e
  · intro e
    have hs : ((fun d => source sem j hj hjA hproper (D.grade c) hg hk hkA hjk a d.1) ∘
        fun e : D.below (D.cell c) => oldTarget sem j hj hjA hproper
          (D.grade c) hg hk hkA hjk e.1) = fun e => a.val e.1 := by
      funext e
      exact source_boundary sem j hj hjA hproper (D.grade c) hg hk hkA hjk a e.1
    rw [hs]
    change w (oldCell sem j hj hjA (D.grade c) hk hkA (lowerOld sem j hj hjA e.1)) = _
    rw [hwold, show v e.1 = u e.1 from min_eq_left (hfC e), huface]
    rfl

/-- A genuine original-cap lift for arbitrary lawful ambients, when the
prescribed owner dominates its face. The domination is explicit, not claimed
to follow from arbitrary lower-grade legality. No alignment or completion is
an input. Literal top on the prescribed face is allowed. -/
theorem exists_lift (c : Cell D) (hc : D.grade c = k)
    {p : D.below (D.cell c) → ExtOrd}
    (hp : RespectsSemanticsBelow sem (D.cell c) p)
    (hdom : ∀ e, p e ≤ p ⟨c, GradedLe.refl _⟩)
    {q : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) q)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (D.cell c), min (p e) γ =
      min (q (oldTarget sem j hj hjA hproper k hg hk hkA hjk e.1)) γ)
    (hpc : γ < p ⟨c, GradedLe.refl _⟩)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hcU : GradedLe (D.cell c) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hcU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ k) (hV : V.2 ≤ k) :
    ∃ r : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) r ∧
      (∀ e : D.below (D.cell c),
        r (oldTarget sem j hj hjA hproper k hg hk hkA hjk e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨r, hr, hread, hcap⟩ := exists_owner_capped_lift sem j hj hjA hproper k hg hk hkA
    hjk c hc hp hq hγ hγb hag hpc hcover hcU hOU hOV hinter hleft hright hU hV
  exact ⟨r, hr, fun e => (hread e).trans (min_eq_left (hdom e)), hcap⟩

end
end VaughtConjecture.Knight.CanonicalMixedOwnerLift

end

end _Consolidated_020

-- Source: VaughtConjecture.Knight.CanonicalProperDomain
section _Consolidated_021

/-! # Exact proper-domain transport through both canonical layers

Neither new layer adds an occurrence to a proper scope. The equivalences below
transport all rows and lawful target-local ambients, not only chosen sections.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalProperDomain
open Transform Value ExtOrd CanonicalMixedGradeLayers CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

def equiv (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) :
    D.below BJ ≃ (scheme sem j hj hjA k hk hkA).below BJ :=
  (GradeCutLayerCarrier.properEquiv D (CanonicalGradeCutSections.Profiles sem j)
    j hj hjA BJ hB).trans
    (GradeCutLayerCarrier.properEquiv (lowerScheme sem j hj hjA)
      (CanonicalFieldLayer.Profile sem k (Cell D) id) k hk hkA BJ hB)

theorem equiv_cell (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) (d : D.below BJ) :
    (scheme sem j hj hjA k hk hkA).cell (equiv sem j hj hjA k hk hkA BJ hB d).1 =
      D.cell d.1 := by
  change (SourceLayerCarrier.scheme _ _ _ _ _).cell
    (SourceLayerCarrier.toCell _ _ _ _ _ (.inl
      (SourceLayerCarrier.toCell _ _ _ _ _ (.inl d.1)))) = _
  simp only [SourceLayerCarrier.cell_toCell, SourceLayerCarrier.index]

theorem respects_iff (BJ : Finset ι × ℕ) (hB : ¬ A ⊆ BJ.1) (p : D.below BJ → ExtOrd) :
    RespectsSemanticsBelow sem BJ p ↔
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ
        (p ∘ (equiv sem j hj hjA k hk hkA BJ hB).symm) := by
  apply respects_iff_of_equiv (equiv sem j hj hjA k hk hkA BJ hB)
    (fun d => ?_) (fun d e => ?_) (fun b d _ => ?_) p
  · exact (congrArg Prod.snd (equiv_cell sem j hj hjA k hk hkA BJ hB d)).symm
  · change (D.cell d.1).1 ⊆ (D.cell e.1).1 ↔ _
    simp only [CellScheme.scope, equiv_cell]
  · exact (original_row sem j hj hjA hproper k hg hk hkA hjk b.1 d).symm

theorem pullback_respects {BJ : Finset ι × ℕ} (hB : ¬ A ⊆ BJ.1)
    {q : (scheme sem j hj hjA k hk hkA).below BJ → ExtOrd}
    (hq : RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) BJ q) :
    RespectsSemanticsBelow sem BJ (q ∘ equiv sem j hj hjA k hk hkA BJ hB) := by
  apply (respects_iff sem j hj hjA hproper k hg hk hkA hjk BJ hB _).mpr
  simpa only [Function.comp_def, Equiv.apply_symm_apply] using hq

/-- Every proper-target lifting clause is exactly an old clause. -/
theorem lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hB : ¬ A ⊆ J.1)
    (hlift : CappedLift sem h) :
    CappedLift (rows sem j hj hjA hproper k hg hk hkA hjk) h := by
  intro p q γ hp hq hγ hag
  have hC : ¬ A ⊆ I.1 := fun hc => hB (hc.trans h.1)
  let eI := equiv sem j hj hjA k hk hkA I hC
  let eJ := equiv sem j hj hjA k hk hkA J hB
  have hm (d : D.below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  obtain ⟨r, hr, hcap, hread⟩ := hlift (p ∘ eI) (q ∘ eJ) γ
    (pullback_respects sem j hj hjA hproper k hg hk hkA hjk hC hp)
    (pullback_respects sem j hj hjA hproper k hg hk hkA hjk hB hq) hγ
    (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, (respects_iff sem j hj hjA hproper k hg hk hkA hjk J hB r).mp hr,
    fun d => ?_, fun d => ?_⟩
  · simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcap (eJ.symm d)
  · have hd : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, hd, hread]
    exact congrArg p (eI.apply_symm_apply d)

end
end VaughtConjecture.Knight.CanonicalProperDomain

end

end _Consolidated_021

-- Source: VaughtConjecture.Knight.CanonicalSections
section _Consolidated_022

/-! # Independent section supply on the canonical two-layer carrier

First glue the two old faces at bottom cap. Normalize the resulting lawful
boundary with a bottom-reflecting finite encoder, construct its proper-profile
section, and decode. Literal top is restored by the outer decoder; it is not
inserted into the fixed proper-profile catalogue. No output lift is used.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalSections
open Transform Value ExtOrd CanonicalMixedGradeLayers CanonicalMixedOwnerLift
open CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j : ℕ) (hj : 0 < j) (hjA : j ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A)
variable (k : ℕ) (hg : ∀ d : Cell D, D.grade d ≤ k)
variable (hk : 0 < k) (hkA : k ≤ A.card) (hjk : j < k)

/-- Every lawful whole OLD boundary extends, with arbitrary proper values
and literal top. This supplies sections, not agreement with an ambient. -/
theorem exists_whole {p : Cell D → ExtOrd} (hp : RespectsSemantics sem p) :
    ∃ r : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) r ∧
      ∀ d, r (oldTarget sem j hj hjA hproper k hg hk hkA hjk d) = p d := by
  classical
  let all (d : Cell D) : D.below (A, k) :=
    ⟨d, D.isPlan.subset_of_mem (D.scope_mem_plan d), hg d⟩
  obtain ⟨S, u, hu, _, hcode, hdecode⟩ :=
    (hp.toBelow (A, k)).exists_coded_representative (fun d => hg d.1)
      (le_refl (Nat.card (D.below (A, k))))
  let v : Cell D → ExtOrd := fun d => u (all d)
  have hv : RespectsSemantics sem v := hu.toRespects (fun d => (all d).2)
  have ht (d : Cell D) : v d ≠ ⊤ := by
    rcases mem_codedAlphabet_iff.mp (hcode (all d)) with hb | ⟨b, i, _, _, he⟩
    · exact hb.trans_ne bot_ne_top
    · exact he.trans_ne (ofOrd_ne_top _)
  let s := sectionOf sem j hj hjA hproper k hg hk hkA hjk hv ht ∅ ⊤
  have hs : RespectsSemantics (rows sem j hj hjA hproper k hg hk hkA hjk) s :=
    section_lawful sem j hj hjA hproper k hg hk hkA hjk hv ht
      (by simp) (extVisibilityReplace_top k k)
  have hsread := section_boundary sem j hj hjA hproper k hg hk hkA hjk hv ht
    (G := ∅) (by simp) (extVisibilityReplace_top k k)
  refine ⟨fun d => canonicalDecoder S k (s d.1),
    (hs.toBelow (A, k)).decoded S (fun d => d.2.2), ?_⟩
  intro d
  exact (congrArg (canonicalDecoder S k) (hsread d)).trans (hdecode (all d))

/-- Bottom-cap supply from a proper prescribed face uses only the two old
face clauses. Empty prescribed domains require no owner or positive label. -/
theorem exists_section {I U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hIU : GradedLe I U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hIU) (hright : CappedLift sem hOV)
    {p : D.below I → ExtOrd} (hp : RespectsSemanticsBelow sem I p) :
    ∃ r : CanonicalMixedAmbient.target sem j hj hjA k hk hkA → ExtOrd,
      RespectsSemanticsBelow (rows sem j hj hjA hproper k hg hk hkA hjk) (A, k) r ∧
      ∀ d : D.below I, r (oldTarget sem j hj hjA hproper k hg hk hkA hjk d.1) = p d := by
  obtain ⟨b, hread⟩ := section_left hIU hOU hOV hinter hleft hright p hp
  obtain ⟨r, hr, hold⟩ := exists_whole sem j hj hjA hproper k hg hk hkA hjk
    (b.whole_respects hcover)
  exact ⟨r, hr, fun d => (hold d.1).trans (hread d)⟩

end
end VaughtConjecture.Knight.CanonicalSections

end

end _Consolidated_022

-- Source: VaughtConjecture.Knight.CanonicalLowerAllCaps
section _Consolidated_023

/-! # Original grade-one faces: bottom and positive caps on the actual lower target

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalLowerAllCaps
open Transform Value ExtOrd CanonicalMixedGradeLayers CoatomBoundaryExtension
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 2)

theorem exists_lift {C : Finset ι}
    (hfull : C.Nonempty → ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, 1) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, 1) p)
    {q : (scheme sem 1 (by decide) (by omega) 2 (by decide) hA).below (A, 1) → ExtOrd}
    (hq : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) q)
    {γ : ExtOrd} (hγ : SelfVis 1 γ)
    (hag : ∀ e : D.below (C, 1), min (p e) γ =
      min (q (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2)) γ)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 1) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    {U₁ V₁ O₁ : Finset ι × ℕ}
    (hcover₁ : ∀ d : Cell D, D.grade d ≤ 1 →
      GradedLe (D.cell d) U₁ ∨ GradedLe (D.cell d) V₁)
    (hCU₁ : GradedLe (C, 1) U₁) (hOU₁ : GradedLe O₁ U₁) (hOV₁ : GradedLe O₁ V₁)
    (hinter₁ : ∀ d : Cell D, GradedLe (D.cell d) U₁ → GradedLe (D.cell d) V₁ →
      GradedLe (D.cell d) O₁)
    (hleft₁ : CappedLift sem hCU₁) (hright₁ : CappedLift sem hOV₁)
    (hU₁ : U₁.2 ≤ 1) (hV₁ : V₁.2 ≤ 1) :
    ∃ r : (scheme sem 1 (by decide) (by omega) 2 (by decide) hA).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow
        (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) r ∧
      (∀ e : D.below (C, 1),
        r (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  by_cases hne : C.Nonempty
  swap
  · refine ⟨q, hq, ?_, fun _ => rfl⟩
    intro e
    exact (hne (Finset.card_pos.mp ((D.grade_pos e.1).trans_le
      ((D.grade_le_card_scope e.1).trans (Finset.card_le_card e.2.1))))).elim
  by_cases hγb : γ = ⊥
  · obtain ⟨r, hr, hread⟩ := CanonicalSections.exists_section sem 1 (by decide) (by omega)
      hproper 2 hg (by decide) hA (by decide) hcover hCU hOU hOV hinter hleft hright hp
    let h12 : GradedLe (A, 1) (A, 2) := ⟨Finset.Subset.refl _, (by decide : 1 ≤ 2)⟩
    exact ⟨fun d => r (CellScheme.below.mono h12 d), hr.mono h12,
      hread, fun _ => by simp only [hγb, min_bot_right]⟩
  · exact CanonicalLowerLift.exists_positive_lift sem (by omega) hproper 2 hg (by decide)
      hA (by decide) (hfull hne) hp hq hγ hγb hag hcover₁ hCU₁ hOU₁ hOV₁ hinter₁
      hleft₁ hright₁ hU₁ hV₁

end
end VaughtConjecture.Knight.CanonicalLowerAllCaps

end

end _Consolidated_023

-- Source: VaughtConjecture.Knight.CanonicalPairBoundary
section _Consolidated_024

/-! # Two canonical lower layers retaining higher proper owners

Construct the canonical pair on the grade-k boundary cut, then retain every
higher proper owner with its literal original row and label. The selected
operator is lawful, orbit supported, and agrees on every lower auxiliary at
fixed outer parameters. The old boundary need not have grade at most k.

This constructs lower rows for the proper-grade-three problem; it does not
claim arbitrary cap-preserving extension of a joint boundary/controller history.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalPairBoundary
open Transform Value ExtOrd PairedSlotEncoding PairedSlotComparison SourcePrefixRows
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (j k : ℕ)
variable (hj : 0 < j) (hjA : j ≤ A.card) (hk : 0 < k) (hkA : k ≤ A.card)
variable (hp : ∀ d : Cell D, D.scope d ≠ A) (hjk : j < k)

abbrev boundary := GradeCutBoundary.scheme D k
abbrev boundaryRows := GradeCutBoundary.rows D k sem
abbrev firstProfiles := CanonicalGradeCutSections.Profiles (boundaryRows sem k) j
abbrev secondProfiles :=
  CanonicalFieldLayer.Profile (boundaryRows sem k) k (Cell (boundary (D := D) k)) id
abbrev lower := CanonicalMixedGradeLayers.scheme (boundaryRows sem k) j hj hjA k hk hkA
abbrev lowerRows := CanonicalMixedGradeLayers.rows (boundaryRows sem k) j hj hjA
  (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
abbrev scheme := GradeCutPairCarrier.enlarged D (firstProfiles sem j k) (secondProfiles sem k)
  j k hj hjA hk hkA
abbrev old := GradeCutPairCarrier.old D (firstProfiles sem j k) (secondProfiles sem k)
  j k hj hjA hk hkA
abbrev embed := GradeCutPairCarrier.embed D (firstProfiles sem j k) (secondProfiles sem k)
  j k hj hjA hk hkA
abbrev rows := GradeCutPairRows.rows D (firstProfiles sem j k) (secondProfiles sem k)
  j k hj hjA hk hkA hp hjk.le sem (lowerRows sem j k hj hjA hk hkA hp hjk)

theorem overlap (c : Cell (boundary (D := D) k))
    (d : (boundary (D := D) k).below ((boundary (D := D) k).cell c)) :
    (lowerRows sem j k hj hjA hk hkA hp hjk).E
      (GradeCutPairCarrier.old (boundary (D := D) k) (firstProfiles sem j k)
        (secondProfiles sem k) j k hj hjA hk hkA c)
      ⟨GradeCutPairCarrier.old (boundary (D := D) k) (firstProfiles sem j k)
        (secondProfiles sem k) j k hj hjA hk hkA d.1, by
          simpa only [GradeCutPairCarrier.old, GradeCutPairCarrier.cell_idx,
            GradeCutPairCarrier.idx] using d.2⟩ = (boundaryRows sem k).E c d :=
  CanonicalMixedGradeLayers.original_row (boundaryRows sem k) j hj hjA
    (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk c d

theorem consistent (hs : sem.IsConsistent) : (rows sem j k hj hjA hk hkA hp hjk).IsConsistent :=
  GradeCutPairRows.consistent D _ _ j k hj hjA hk hkA hp hjk.le sem _
    (overlap sem j k hj hjA hk hkA hp hjk) hs
    (CanonicalMixedGradeLayers.consistent (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.consistent D k sem hs))

theorem old_row (c : Cell D) (d : D.below (D.cell c)) :
    (rows sem j k hj hjA hk hkA hp hjk).E (old sem j k hj hjA hk hkA c)
      ⟨old sem j k hj hjA hk hkA d.1, by
        simpa only [old, GradeCutPairCarrier.old, GradeCutPairCarrier.cell_idx,
          GradeCutPairCarrier.idx] using d.2⟩ = sem.E c d :=
  GradeCutPairRows.old_row D _ _ j k hj hjA hk hkA hp hjk.le sem _ c d

theorem lower_row (c : Cell (lower sem j k hj hjA hk hkA))
    (d : (lower sem j k hj hjA hk hkA).below ((lower sem j k hj hjA hk hkA).cell c)) :
    (rows sem j k hj hjA hk hkA hp hjk).E (embed sem j k hj hjA hk hkA c)
      ⟨embed sem j k hj hjA hk hkA d.1, by
        simpa only [embed, GradeCutPairCarrier.embed_index] using d.2⟩ =
      (lowerRows sem j k hj hjA hk hkA hp hjk).E c d :=
  GradeCutPairRows.embedded_row D _ _ j k hj hjA hk hkA hp hjk.le sem _
    (overlap sem j k hj hjA hk hkA hp hjk) c d

variable {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p) (ht : ∀ d, p d ≠ ⊤)

def lowerSection (G : Finset ExtOrd) (C : ExtOrd) : Cell (lower sem j k hj hjA hk hkA) → ExtOrd :=
  CanonicalMixedGradeLayers.sectionOf (boundaryRows sem k) j hj hjA (GradeCutBoundary.proper D k hp)
    k (GradeCutBoundary.grade_bound D k) hk hkA hjk
    (GradeCutBoundary.restrict_respects D k sem hpr)
    (fun d => ht (GradeCutBoundary.toCell D k d)) G C

def sectionOf (G : Finset ExtOrd) (C : ExtOrd) : Cell (scheme sem j k hj hjA hk hkA) → ExtOrd :=
  GradeCutPairRows.glue D _ _ j k hj hjA hk hkA p
    (lowerSection sem j k hj hjA hk hkA hp hjk hpr ht G C)

variable {G : Finset ExtOrd} {C : ExtOrd}

theorem section_old (d : Cell D) :
    sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C (old sem j k hj hjA hk hkA d) = p d :=
  GradeCutPairRows.glue_old D _ _ j k hj hjA hk hkA p _ d

theorem section_lower (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C)
    (d : Cell (lower sem j k hj hjA hk hkA)) :
    sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C (embed sem j k hj hjA hk hkA d) =
      lowerSection sem j k hj hjA hk hkA hp hjk hpr ht G C d :=
  GradeCutPairRows.glue_embed D _ _ j k hj hjA hk hkA p _
    (CanonicalMixedGradeLayers.section_boundary (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.restrict_respects D k sem hpr) _ hG hC) d

theorem section_lawful (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C) :
    RespectsSemantics (rows sem j k hj hjA hk hkA hp hjk)
      (sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C) :=
  GradeCutPairRows.glue_respects D _ _ j k hj hjA hk hkA hp hjk.le sem _
    (overlap sem j k hj hjA hk hkA hp hjk) hpr
    (CanonicalMixedGradeLayers.section_lawful (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.restrict_respects D k sem hpr) _ hG hC)
    (CanonicalMixedGradeLayers.section_boundary (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.restrict_respects D k sem hpr) _ hG hC)

theorem section_bound (hC : SelfVis k C) (hb : ∀ d, p d ≤ C)
    (d : Cell (scheme sem j k hj hjA hk hkA)) :
    sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C d ≤ C := by
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ j k hj hjA hk hkA).symm d with (a | q) | q
  · exact hb a
  all_goals
    exact CanonicalMixedGradeLayers.section_bound (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      (GradeCutBoundary.restrict_respects D k sem hpr) _ hC
      (fun a => hb (GradeCutBoundary.toCell D k a)) _

theorem section_supported {K : ℕ} (hkK : k ≤ K)
    (hCG : C ∈ G) (d : Cell (scheme sem j k hj hjA hk hkA)) :
    OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
      (sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C d) := by
  have hl (a : Cell (lower sem j k hj hjA hk hkA)) :
      OrbitPrefixSupport.Supported K (G : Set ExtOrd) p
        (lowerSection sem j k hj hjA hk hkA hp hjk hpr ht G C a) := by
    rcases CanonicalMixedGradeLayers.section_supported (boundaryRows sem k) j hj hjA
      (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
      hkK hCG (GradeCutBoundary.restrict_respects D k sem hpr)
      (fun d => ht (GradeCutBoundary.toCell D k d)) a with hb | hm | ⟨e, i, hi, he⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inl hm)
    · exact Or.inr (Or.inr ⟨GradeCutBoundary.toCell D k e, i, hi, he⟩)
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ j k hj hjA hk hkA).symm d with (a | q) | q
  · change OrbitPrefixSupport.Supported K (G : Set ExtOrd) p (p a)
    rcases ExtOrd.cases (p a) with hb | ht | ⟨v, hv⟩
    · exact Or.inl hb
    · exact Or.inr (Or.inr ⟨a, K, le_rfl, by rw [ht, extVisibilityReplace_top]⟩)
    · by_cases hi : finitePart v < K
      · exact Or.inr (Or.inr ⟨a, finitePart v, hi.le, by
          rw [hv, extVisibilityReplace_of_finitePart_lt hi, limitPart_add_finitePart]⟩)
      · exact Or.inr (Or.inr ⟨a, K, le_rfl, by
          rw [hv, extVisibilityReplace_of_le_finitePart (not_lt.mp hi)]⟩)
  · exact hl _
  · exact hl _

theorem section_agreement {q : Cell D → ExtOrd}
    (hqr : RespectsSemantics sem q) (htq : ∀ d, q d ≠ ⊤)
    {h : ExtOrd} (hG : ∀ z ∈ G, SelfVis k z) (hC : SelfVis k C)
    (hh : h ∈ G) (hhC : h ≤ C) (hag : Agree p q h) :
    Agree (sectionOf sem j k hj hjA hk hkA hp hjk hpr ht G C)
      (sectionOf sem j k hj hjA hk hkA hp hjk hqr htq G C) h := by
  have hl := CanonicalMixedGradeLayers.section_agreement (boundaryRows sem k) j hj hjA
    (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
    (GradeCutBoundary.restrict_respects D k sem hpr)
    (GradeCutBoundary.restrict_respects D k sem hqr)
    (fun d => ht (GradeCutBoundary.toCell D k d)) (fun d => htq (GradeCutBoundary.toCell D k d))
    hG hC hh hhC (fun d => hag (GradeCutBoundary.toCell D k d))
  intro d
  unfold sectionOf GradeCutPairRows.glue
  rcases (GradeCutPairCarrier.occEquiv D _ _ j k hj hjA hk hkA).symm d with (a | r) | r
  · exact hag a
  · exact hl _
  · exact hl _

/-- Ordinary whole-boundary sections also allow literal top, independently
of the proper-profile selected operator. There is no ambient-cap conclusion. -/
theorem exists_whole {p : Cell D → ExtOrd} (hpr : RespectsSemantics sem p) :
    ∃ r : Cell (scheme sem j k hj hjA hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j k hj hjA hk hkA hp hjk) r ∧
      ∀ d, r (old sem j k hj hjA hk hkA d) = p d := by
  obtain ⟨u, hu, hread⟩ := CanonicalSections.exists_whole (boundaryRows sem k) j hj hjA
    (GradeCutBoundary.proper D k hp) k (GradeCutBoundary.grade_bound D k) hk hkA hjk
    (GradeCutBoundary.restrict_respects D k sem hpr)
  let all (d : Cell (lower sem j k hj hjA hk hkA)) :
      (lower sem j k hj hjA hk hkA).below (A, k) :=
    ⟨d, (lower sem j k hj hjA hk hkA).isPlan.subset_of_mem
        ((lower sem j k hj hjA hk hkA).scope_mem_plan d),
      GradeCutPairCarrier.small_grade D _ _ j k hj hjA hk hkA hjk.le d⟩
  let v := fun d => u (all d)
  have hv : RespectsSemantics (lowerRows sem j k hj hjA hk hkA hp hjk) v :=
    hu.toRespects (fun d => (all d).2)
  refine ⟨GradeCutPairRows.glue D _ _ j k hj hjA hk hkA p v,
    GradeCutPairRows.glue_respects D _ _ j k hj hjA hk hkA hp hjk.le sem _
      (overlap sem j k hj hjA hk hkA hp hjk) hpr hv ?_,
    GradeCutPairRows.glue_old D _ _ j k hj hjA hk hkA p v⟩
  exact hread

/-- Bottom-cap supply from one original proper face. Both boundary extension
calls are on the OLD semantics. In particular an active prescribed higher owner
is retained literally, not clipped away to make the lower completion possible. -/
theorem exists_section {I U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hIU : GradedLe I U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CoatomBoundaryExtension.CappedLift sem hIU)
    (hright : CoatomBoundaryExtension.CappedLift sem hOV)
    {p : D.below I → ExtOrd} (hpr : RespectsSemanticsBelow sem I p) :
    ∃ r : Cell (scheme sem j k hj hjA hk hkA) → ExtOrd,
      RespectsSemantics (rows sem j k hj hjA hk hkA hp hjk) r ∧
      ∀ d : D.below I, r (old sem j k hj hjA hk hkA d.1) = p d := by
  obtain ⟨b, hread⟩ := CoatomBoundaryExtension.section_left hIU hOU hOV hinter hleft hright p hpr
  obtain ⟨r, hr, hold⟩ := exists_whole sem j k hj hjA hk hkA hp hjk (b.whole_respects hcover)
  exact ⟨r, hr, fun d => (hold d.1).trans (hread d)⟩

end
end VaughtConjecture.Knight.CanonicalPairBoundary

end

end _Consolidated_024

-- Source: VaughtConjecture.Knight.CanonicalTwoGradeLift
section _Consolidated_025

/-! # Literal restoration without lower-value domination

Choose a maximal prescribed grade-two owner, construct the owner-capped lift,
clip its upper tail, lift the actual grade-one prescription at the owner cap,
then splice. Every lower value is restored, including distinct invisible
values and top. Only old-face lifting is supplied, never output bountifulness.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalTwoGradeLift
open Transform Value ExtOrd CanonicalMixedGradeLayers CanonicalMixedOwnerLift
open CoatomBoundaryExtension GradeTailRestoration
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 2)

/-- The active grade-two branch with arbitrary literal lower prescription.
Both pairs of lifting inputs concern the two OLD boundary faces. Their grade
one clauses are used at the newly chosen owner cap, not the external cap.
The low owner incidence is explicit and follows from old-face completeness.
No domination, lower output lift, alignment, or completed ambient is assumed. -/
theorem exists_lift {C : Finset ι}
    (hfull₂ : ∃ c : D.below (C, 2), D.cell c.1 = (C, 2))
    (hfull₁ : ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, 2) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, 2) p)
    {q : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd}
    (hq : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (C, 2), min (p e) γ =
      min (q (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1)) γ)
    (hactive : ∃ d : D.below (C, 2), D.grade d.1 = 2 ∧ γ < p d)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 2) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ 2) (hV : V.2 ≤ 2)
    {U₁ V₁ O₁ : Finset ι × ℕ}
    (hcover₁ : ∀ d : Cell D, D.grade d ≤ 1 →
      GradedLe (D.cell d) U₁ ∨ GradedLe (D.cell d) V₁)
    (hCU₁ : GradedLe (C, 1) U₁) (hOU₁ : GradedLe O₁ U₁) (hOV₁ : GradedLe O₁ V₁)
    (hinter₁ : ∀ d : Cell D, GradedLe (D.cell d) U₁ → GradedLe (D.cell d) V₁ →
      GradedLe (D.cell d) O₁)
    (hleft₁ : CappedLift sem hCU₁) (hright₁ : CappedLift sem hOV₁)
    (hU₁ : U₁.2 ≤ 1) (hV₁ : V₁.2 ≤ 1) :
    ∃ r : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd,
      RespectsSemanticsBelow
        (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) r ∧
      (∀ e : D.below (C, 2), r (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  obtain ⟨c, hci, hmax⟩ := AmbientGradeCharts.exists_maximizer hp hfull₂
  let M := p c
  have hpc : γ < M := by
    obtain ⟨d, hd, hpd⟩ := hactive
    exact hpd.trans_le (hmax d hd)
  have hc : D.grade c.1 = 2 := congrArg Prod.snd hci
  have hM : SelfVis 2 M := by simpa only [hc] using (hp.orderly c).symm
  have hMb : M ≠ ⊥ := (bot_le.trans_lt hpc).ne.symm
  have hcle : GradedLe (D.cell c.1) (C, 2) := by rw [hci]; exact GradedLe.refl _
  let pc : D.below (D.cell c.1) → ExtOrd := fun e => p ⟨e.1, e.2.trans hcle⟩
  have hpcLaw : RespectsSemanticsBelow sem (D.cell c.1) pc := hp.mono hcle
  have hcU : GradedLe (D.cell c.1) U := hcle.trans hCU
  have hleftc : CappedLift sem hcU := by simpa only [hci] using hleft
  obtain ⟨u, hu, hread, hcap⟩ := exists_owner_capped_lift sem 1 (by decide) (by omega)
    hproper 2 hg (by decide) hA (by decide) c.1 hc hpcLaw hq hγ hγb
    (fun e => hag ⟨e.1, e.2.trans hcle⟩) hpc hcover hcU hOU hOV hinter hleftc hright hU hV
  have huold (e : D.below (C, 2)) :
      u (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1) = min (p e) M := by
    have he : GradedLe (D.cell e.1) (D.cell c.1) := by rw [hci]; exact e.2
    exact hread ⟨e.1, he⟩
  let v := fun d => min (u d) M
  have hv : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) v :=
    hu.cap hM
  let p₁ : D.below (C, 1) → ExtOrd := fun e =>
    p ⟨e.1, e.2.1, e.2.2.trans (by decide : 1 ≤ 2)⟩
  have hp₁ : RespectsSemanticsBelow sem (C, 1) p₁ :=
    hp.mono (show GradedLe (C, 1) (C, 2) from
      ⟨Finset.Subset.refl _, (by decide : 1 ≤ 2)⟩)
  let q₁ := fun d => v (lowerIncl (by decide : 1 ≤ 2) d)
  have hq₁ : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) q₁ :=
    hv.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, (by decide : 1 ≤ 2)⟩)
  have hag₁ (e : D.below (C, 1)) : min (p₁ e) M =
      min (q₁ (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2)) M := by
    change min (p₁ e) M = min (min (u (oldTarget sem 1 (by decide) (by omega) hproper
      2 hg (by decide) hA (by decide) e.1)) M) M
    rw [huold ⟨e.1, e.2.1, e.2.2.trans (by decide : 1 ≤ 2)⟩,
      min_assoc, min_self, min_assoc, min_self]
  obtain ⟨w, hw, hwold, hwcap⟩ := CanonicalLowerLift.exists_positive_lift sem (by omega)
    hproper 2 hg (by decide) hA (by decide) hfull₁ hp₁ hq₁ (hM.mono (by decide)) hMb hag₁
    hcover₁ hCU₁ hOU₁ hOV₁ hinter₁ hleft₁ hright₁ hU₁ hV₁
  have hrest := splice_respects (by decide : 1 ≤ 2) hv hw
    (fun d _ => min_le_right _ _) hwcap
  refine ⟨splice v w, hrest, ?_, ?_⟩
  · intro e
    by_cases he : D.grade e.1 ≤ 1
    · rw [splice_low v w _ (by rw [oldTarget_grade]; exact he)]
      exact hwold ⟨e.1, e.2.1, he⟩
    · rw [splice_high v w _ (by rw [oldTarget_grade]; exact he)]
      change min (u (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1)) M = p e
      have he₂ : D.grade e.1 = 2 := by have := hg e.1; omega
      rw [huold, min_assoc, min_self, min_eq_left (hmax e he₂)]
  · intro d
    have he := cap_below (splice_cap (by decide : 1 ≤ 2) (u := v) (v := w) hwcap d) hpc.le
    exact he.trans (by
      change min (min (u d) M) γ = min (q d) γ
      rw [min_assoc, min_eq_right hpc.le]
      exact hcap d)

end
end VaughtConjecture.Knight.CanonicalTwoGradeLift

end

end _Consolidated_025

-- Source: VaughtConjecture.Knight.CanonicalInactiveLift
section _Consolidated_026

/-! # Inactive upper prescriptions at the original positive cap

The ambient is clipped at the external cap, its lower layer is lifted at that
same cap, and the results are spliced. No prescribed grade-two owner is needed.
In particular a grade-one face may retain arbitrary distinct values and top.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.CanonicalInactiveLift
open Transform Value ExtOrd CanonicalMixedGradeLayers CanonicalMixedOwnerLift
open CoatomBoundaryExtension GradeTailRestoration
noncomputable section

variable {ι : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A}
variable (sem : Semantics D) (hA : 2 ≤ A.card)
variable (hproper : ∀ d : Cell D, D.scope d ≠ A) (hg : ∀ d : Cell D, D.grade d ≤ 2)

/-- The inactive branch includes grade-one sources, empty lower domains,
and grade-two prescriptions with no active owner. Only old grade-one face
lifts are consumed; the ambient need not extend outside its actual target. -/
theorem exists_lift {C : Finset ι} {n : ℕ} (hn : 1 ≤ n)
    (hfull₁ : IsEmpty (D.below (C, 1)) ∨ ∃ c : D.below (C, 1), D.cell c.1 = (C, 1))
    {p : D.below (C, n) → ExtOrd} (hp : RespectsSemanticsBelow sem (C, n) p)
    {q : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd}
    (hq : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) q)
    {γ : ExtOrd} (hγ : SelfVis 2 γ) (hγb : γ ≠ ⊥)
    (hag : ∀ e : D.below (C, n), min (p e) γ =
      min (q (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1)) γ)
    (hinactive : ∀ e : D.below (C, n), D.grade e.1 = 2 → p e ≤ γ)
    {U V O : Finset ι × ℕ}
    (hcover : ∀ d : Cell D, D.grade d ≤ 1 →
      GradedLe (D.cell d) U ∨ GradedLe (D.cell d) V)
    (hCU : GradedLe (C, 1) U) (hOU : GradedLe O U) (hOV : GradedLe O V)
    (hinter : ∀ d : Cell D, GradedLe (D.cell d) U → GradedLe (D.cell d) V →
      GradedLe (D.cell d) O)
    (hleft : CappedLift sem hCU) (hright : CappedLift sem hOV)
    (hU : U.2 ≤ 1) (hV : V.2 ≤ 1) :
    ∃ r : CanonicalMixedAmbient.target sem 1 (by decide) (by omega) 2 (by decide) hA → ExtOrd,
      RespectsSemanticsBelow
        (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) r ∧
      (∀ e : D.below (C, n), r (oldTarget sem 1 (by decide) (by omega) hproper 2 hg
        (by decide) hA (by decide) e.1) = p e) ∧
      ∀ d, min (r d) γ = min (q d) γ := by
  let v := fun d => min (q d) γ
  have hv : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 2) v :=
    hq.cap hγ
  let p₁ : D.below (C, 1) → ExtOrd := fun e => p ⟨e.1, e.2.1, e.2.2.trans hn⟩
  have hp₁ : RespectsSemanticsBelow sem (C, 1) p₁ :=
    hp.mono (show GradedLe (C, 1) (C, n) from ⟨Finset.Subset.refl _, hn⟩)
  let q₁ := fun d => v (lowerIncl (by decide : 1 ≤ 2) d)
  have hq₁ : RespectsSemanticsBelow
      (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) q₁ :=
    hv.mono (show GradedLe (A, 1) (A, 2) from
      ⟨Finset.Subset.refl _, (by decide : 1 ≤ 2)⟩)
  have hag₁ (e : D.below (C, 1)) : min (p₁ e) γ =
      min (q₁ (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2)) γ := by
    change min (p₁ e) γ = min (min (q (oldTarget sem 1 (by decide) (by omega) hproper
      2 hg (by decide) hA (by decide) e.1)) γ) γ
    rw [min_assoc, min_self]
    exact hag ⟨e.1, e.2.1, e.2.2.trans hn⟩
  have hex : ∃ w : (scheme sem 1 (by decide) (by omega) 2 (by decide) hA).below (A, 1) → ExtOrd,
      RespectsSemanticsBelow
        (rows sem 1 (by decide) (by omega) hproper 2 hg (by decide) hA (by decide)) (A, 1) w ∧
      (∀ e : D.below (C, 1),
        w (CanonicalLowerLift.oldLow sem (by omega) 2 (by decide) hA e.1 e.2.2) = p₁ e) ∧
      ∀ d, min (w d) γ = min (q₁ d) γ := by
    rcases hfull₁ with he | hf
    · let := he
      exact ⟨q₁, hq₁, fun e => isEmptyElim e, fun _ => rfl⟩
    · exact CanonicalLowerLift.exists_positive_lift sem (by omega) hproper 2 hg
        (by decide) hA (by decide) hf hp₁ hq₁ (hγ.mono (by decide)) hγb hag₁
        hcover hCU hOU hOV hinter hleft hright hU hV
  obtain ⟨w, hw, hwread, hwcap⟩ := hex
  refine ⟨splice v w, splice_respects (by decide : 1 ≤ 2) hv hw
    (fun _ _ => min_le_right _ _) hwcap, ?_, ?_⟩
  · intro e
    by_cases he : D.grade e.1 ≤ 1
    · rw [splice_low v w _ (by rw [oldTarget_grade]; exact he)]
      exact hwread ⟨e.1, e.2.1, he⟩
    · rw [splice_high v w _ (by rw [oldTarget_grade]; exact he)]
      have he₂ : D.grade e.1 = 2 := by have := hg e.1; omega
      exact (hag e).symm.trans (min_eq_left (hinactive e he₂))
  · intro d
    exact (splice_cap (by decide : 1 ≤ 2) hwcap d).trans
      (show min (min (q d) γ) γ = min (q d) γ by rw [min_assoc, min_self])

end
end VaughtConjecture.Knight.CanonicalInactiveLift

end

end _Consolidated_026
