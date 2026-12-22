/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import VaughtConjecture.Layer023
public import VaughtConjecture.Layer034
public import VaughtConjecture.Layer039
public import VaughtConjecture.Layer041
public import VaughtConjecture.Layer080
public import VaughtConjecture.Layer083
public import VaughtConjecture.Layer107

/-!
# `VaughtConjecture.Layer113`

DAG-level consolidated bundle of 7 module(s) for parallel build speed.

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

-- Source: VaughtConjecture.Knight.ScopedSourcePrefixLayer
section _Consolidated_002

/-! # Prefix rows on their actual lower domain

Unlike `SourcePrefixLayer.Data`, this installer allows retained proper owners
above the new full-scope grade. The selected lower profiles need be lawful only
at owners belonging to the new row's lower domain. Separation protects all
other old rows. Construction of the selected profiles is a separate producer.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.ScopedSourcePrefixLayer
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section

variable {ι X : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}

theorem respects_below_of_lower (sem : Semantics D) (J : Finset ι × ℕ)
    (p : Cell D → ExtOrd)
    (hl : ∀ c : D.below J, RespectsSemanticsBelow sem (D.cell c.1) (fun d => p d.1)) :
    RespectsSemanticsBelow sem J (fun d => p d.1) where
  orderly d := (hl d).orderly ⟨d.1, GradedLe.refl _⟩
  locality c := (hl c).locality ⟨c.1, GradedLe.refl _⟩
  availability c t hs hg := by
    obtain ⟨w, hw, hle⟩ := (hl t).availability
      ⟨c.1, hs, hg.le⟩ ⟨t.1, GradedLe.refl _⟩ hs hg
    exact ⟨⟨w.1, w.2.trans t.2⟩, hw, hle⟩

structure Data (D : CellScheme A) (k : ℕ) (X : Type*) where
  base : Semantics D
  separated : ∀ c : Cell D, D.cell c ≠ (A, k) → ¬ GradedLe (A, k) (D.cell c)
  grid : Finset ExtOrd
  bot_mem : ⊥ ∈ grid
  ceiling : ExtOrd
  ceiling_mem : ceiling ∈ grid
  grid_bound : ∀ h ∈ grid, h ≤ ceiling
  grid_visible : ∀ h ∈ grid, SelfVis k h
  boundary : Controller D k → X → ExtOrd
  lower : Controller D k → Cell D → ExtOrd
  lower_bound : ∀ q d, D.grade d ≤ k → D.cell d ≠ (A, k) → lower q d ≤ ceiling
  lower_lawful : ∀ q c, D.grade c ≤ k → D.cell c ≠ (A, k) →
    RespectsSemanticsBelow base (D.cell c) (fun d => lower q d.1)
  grid_agreement : ∀ p q h, h ∈ grid → Agree (boundary p) (boundary q) h →
    ∀ d, D.grade d ≤ k → D.cell d ≠ (A, k) → min (lower p d) h = min (lower q d) h

namespace Data
variable (F : Data D k X)

include F in
theorem below_old {c : Cell D} (hc : D.cell c ≠ (A, k)) (d : D.below (D.cell c)) :
    D.cell d.1 ≠ (A, k) := fun hd => F.separated c hc (hd ▸ d.2)

def profile (q : Controller D k) (d : Cell D) : ExtOrd :=
  if hd : D.cell d = (A, k) then cut F.grid (F.boundary q) (F.boundary ⟨d, hd⟩)
  else F.lower q d

theorem profile_old (q : Controller D k) {d : Cell D} (hd : D.cell d ≠ (A, k)) :
    F.profile q d = F.lower q d := by simp only [profile, hd, ↓reduceDIte]

theorem profile_new (q p : Controller D k) :
    F.profile q p.1 = cut F.grid (F.boundary q) (F.boundary p) := by
  simp only [profile, p.2, ↓reduceDIte]

theorem profile_diagonal (q : Controller D k) : F.profile q q.1 = F.ceiling := by
  rw [F.profile_new]
  exact cut_refl F.ceiling_mem F.grid_bound _

theorem profile_bound (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    F.profile q d ≤ F.ceiling := by
  by_cases he : D.cell d = (A, k)
  · rw [show d = (⟨d, he⟩ : Controller D k).1 from rfl, F.profile_new]
    exact cut_le F.grid_bound _ _
  · rw [F.profile_old q he]
    exact F.lower_bound q d hd he

theorem profile_visible (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    SelfVis (D.grade d) (F.profile q d) := by
  by_cases he : D.cell d = (A, k)
  · rw [show D.grade d = k from congrArg Prod.snd he,
      show d = (⟨d, he⟩ : Controller D k).1 from rfl, F.profile_new]
    exact F.grid_visible _ (cut_mem F.bot_mem _ _)
  · rw [F.profile_old q he]
    exact ((F.lower_lawful q d hd he).orderly ⟨d, GradedLe.refl _⟩).symm

theorem profile_agreement (p q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    min (F.profile p d) (cut F.grid (F.boundary p) (F.boundary q)) =
      min (F.profile q d) (cut F.grid (F.boundary p) (F.boundary q)) := by
  by_cases he : D.cell d = (A, k)
  · rw [show d = (⟨d, he⟩ : Controller D k).1 from rfl, F.profile_new, F.profile_new]
    exact cross_agreement F.bot_mem _ _ _
  · rw [F.profile_old p he, F.profile_old q he]
    exact F.grid_agreement p q _ (cut_mem F.bot_mem _ _) (agree_cut F.bot_mem _ _) d hd he

theorem profile_prefix {p q : Controller D k} {h : ExtOrd}
    (hh : h ∈ F.grid) (hpq : Agree (F.boundary p) (F.boundary q) h) :
    Agree (fun d : D.below (A, k) => F.profile p d.1)
      (fun d : D.below (A, k) => F.profile q d.1) h := by
  have ha : Agree (fun d : D.below (A, k) => F.profile p d.1)
      (fun d : D.below (A, k) => F.profile q d.1)
      (cut F.grid (F.boundary p) (F.boundary q)) :=
    fun d => F.profile_agreement p q d.1 d.2.2
  exact ha.mono (le_cut hh hpq)

def rows : Semantics D where
  E c d := if hc : D.cell c = (A, k) then F.profile ⟨c, hc⟩ d.1 else F.base.E c d
  orderly c d := by
    dsimp only
    split_ifs with hc
    · exact (F.profile_visible ⟨c, hc⟩ d.1
        (by simpa only [CellScheme.grade, hc] using d.2.2)).symm
    · exact F.base.orderly c d

theorem row_old {c : Cell D} (hc : D.cell c ≠ (A, k)) : F.rows.E c = F.base.E c := by
  funext d
  simp only [rows, hc, ↓reduceDIte]

theorem row_new (q : Controller D k) (d : D.below (D.cell q.1)) :
    F.rows.E q.1 d = F.profile q d.1 := by simp only [rows, q.2, ↓reduceDIte]

theorem old_respects_iff {c : Cell D} (hc : D.cell c ≠ (A, k))
    {r : D.below (D.cell c) → ExtOrd} :
    RespectsSemanticsBelow F.rows (D.cell c) r ↔
      RespectsSemanticsBelow F.base (D.cell c) r := by
  constructor <;> intro hr <;> refine ⟨hr.orderly, ?_, hr.availability⟩
  · intro d
    simpa only [F.row_old (F.below_old hc d)] using hr.locality d
  · intro d
    rw [F.row_old (F.below_old hc d)]
    exact hr.locality d

theorem new_locality (q p : Controller D k) :
    TransformsTo (fun d : D.below (D.cell p.1) => D.grade d.1)
      (F.rows.E p.1) (fun d => min (F.profile q d.1) (F.profile q p.1)) := by
  have hb (d : D.below (D.cell p.1)) : D.grade d.1 ≤ k := by
    simpa only [CellScheme.grade, p.2] using d.2.2
  have ht := (TransformsTo.refl
    (grade := fun d : D.below (D.cell p.1) => D.grade d.1) (F.rows.E p.1)).cap
    hb (F.grid_visible _ (cut_mem F.bot_mem (F.boundary q) (F.boundary p)))
  have he : (fun d : D.below (D.cell p.1) =>
      min (F.rows.E p.1 d) (cut F.grid (F.boundary q) (F.boundary p))) =
      (fun d => min (F.profile q d.1) (F.profile q p.1)) := by
    funext d
    rw [F.row_new, F.profile_new]
    exact (F.profile_agreement q p d.1 (hb d)).symm
  rwa [he] at ht

theorem profile_respects (q : Controller D k) :
    RespectsSemanticsBelow F.rows (A, k) (fun d => F.profile q d.1) where
  orderly d := (F.profile_visible q d.1 d.2.2).symm
  locality c := by
    by_cases hc : D.cell c.1 = (A, k)
    · exact F.new_locality q ⟨c.1, hc⟩
    · have ht := (F.lower_lawful q c.1 c.2.2 hc).locality ⟨c.1, GradedLe.refl _⟩
      simpa only [F.row_old hc, F.profile_old q hc,
        F.profile_old q (F.below_old hc _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    by_cases ht : D.cell t.1 = (A, k)
    · refine ⟨⟨q.1, by rw [q.2]; exact GradedLe.refl _⟩, q.2.trans ht.symm, ?_⟩
      rw [F.profile_diagonal]
      exact F.profile_bound q c.1 c.2.2
    · have hc : GradedLe (D.cell c.1) (D.cell t.1) := ⟨hs, hg.le⟩
      obtain ⟨w, hw, hle⟩ := (F.lower_lawful q t.1 t.2.2 ht).availability
        ⟨c.1, hc⟩ ⟨t.1, GradedLe.refl _⟩ hs hg
      refine ⟨⟨w.1, w.2.trans t.2⟩, hw, ?_⟩
      simpa only [F.profile_old q (F.below_old ht ⟨c.1, hc⟩),
        F.profile_old q (F.below_old ht w)] using hle

theorem decoded_respects (q : Controller D k) {K : ℕ} (hkK : k ≤ K)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop K) ν)
    (hproper : ∀ c : D.below (A, k), D.scope c.1 ≠ A →
      RespectsSemanticsBelow F.base (D.cell c.1) (fun d => ν (F.lower q d.1)))
    (hshort : ∀ c : D.below (A, k), D.scope c.1 = A → ∀ d : D.below (D.cell c.1),
      SharpWitnessComposition.Short (D.grade c.1) (F.rows.E c.1 d)) :
    RespectsSemanticsBelow F.rows (A, k) (fun d => ν (F.profile q d.1)) where
  orderly d := by
    have h := hν.clause5 (F.profile q d.1) (D.grade d.1)
      (by rw [gTop_of_le (show D.grade d.1 ≤ K from d.2.2.trans hkK)]; exact le_top)
      (D.grade d.1) le_rfl
    rwa [F.profile_visible q d.1 d.2.2] at h
  locality c := by
    by_cases hc : D.scope c.1 = A
    · exact SharpWitnessComposition.map_capped_locality
        (grade := fun d : D.below (D.cell c.1) => D.grade d.1)
        (c := (⟨c.1, GradedLe.refl _⟩ : D.below (D.cell c.1)))
        (p := fun d : D.below (D.cell c.1) => F.profile q d.1) (fun d => d.2.2)
        (c.2.2.trans hkK) (hshort c hc) (F.profile_visible q c.1 c.2.2)
        ((F.profile_respects q).locality c) hν
    · have hc' : D.cell c.1 ≠ (A, k) := fun he => hc (congrArg Prod.fst he)
      have ht := (hproper c hc).locality ⟨c.1, GradedLe.refl _⟩
      simpa only [F.row_old hc', F.profile_old q hc',
        F.profile_old q (F.below_old hc' _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    obtain ⟨w, hw, hle⟩ := (F.profile_respects q).availability c t hs hg
    exact ⟨w, hw, hν.mono hle⟩

theorem consistent (hbase : ∀ c : Cell D, D.cell c ≠ (A, k) →
    RespectsSemanticsBelow F.base (D.cell c) (F.base.E c)) : F.rows.IsConsistent := by
  intro c
  by_cases hc : D.cell c = (A, k)
  · have hr := GradeCutLayerRows.cast_respects D F.rows hc.symm
      (F.profile_respects ⟨c, hc⟩)
    convert hr using 1
    exact funext (F.row_new ⟨c, hc⟩)
  · rw [F.row_old hc]
    exact (F.old_respects_iff hc).mpr (hbase c hc)

end Data
end
end VaughtConjecture.Knight.ScopedSourcePrefixLayer

end

end _Consolidated_002

-- Source: VaughtConjecture.Knight.ScopedSourcePrefixAmbient
section _Consolidated_003

/-! # Arbitrary target-local ambients of a scoped prefix layer

Retained proper owners can have grades above the new controller. Extract one
active source row from an arbitrary lawful full-target ambient.
The existing grade-chart theorem supplies its actual locality witness; clipping
that witness reads every occurrence at the original cap, not merely the top
grade or the original boundary. This is Plan 29's ambient receipt, not a
replacement-section or prescribed-owner alignment theorem.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false

namespace VaughtConjecture.Knight.ScopedSourcePrefixAmbient

open Transform Value ExtOrd SourcePrefixLayer ScopedSourcePrefixLayer
noncomputable section

variable {ι X : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}
variable (F : ScopedSourcePrefixLayer.Data D k X)

def occurrence (a : Controller D k) : D.below (A, k) :=
  ⟨a.1, by rw [a.2]; exact GradedLe.refl _⟩

theorem exists_active_source (seed : Controller D k)
    {q : D.below (A, k) → ExtOrd} (hq : RespectsSemanticsBelow F.rows (A, k) q)
    (d : D.below (A, k)) (hd : D.grade d.1 = k)
    {γ : ExtOrd} (hγ : SelfVis k γ) (hactive : γ ≤ q d) :
    ∃ (a : Controller D k) (τ : ExtOrd → ExtOrd),
      γ ≤ q (occurrence a) ∧ Witness (gTop k) τ ∧
      (∀ x, τ x ≤ γ) ∧ τ F.ceiling = γ ∧
      (∀ x : D.below (A, k), τ (F.profile a x.1) = min (q x) γ) := by
  obtain ⟨C⟩ := AmbientGradeCharts.exists_chart hq
    ⟨occurrence seed, seed.2⟩
  have hc : γ ≤ q C.owner := hactive.trans (C.dominates d hd)
  let a : Controller D k := ⟨C.owner.1, C.index⟩
  let τ : ExtOrd → ExtOrd := fun x => min (C.shift x) γ
  have hread (x : D.below (A, k)) : τ (F.profile a x.1) = min (q x) γ := by
    have he := F.row_new a (C.occurrence x x.2.2)
    change min (C.shift (F.profile a x.1)) γ = _
    exact (congrArg (fun z => min (C.shift z) γ) he.symm).trans
      (C.read_under_cap hc x x.2.2)
  refine ⟨a, τ, hc, FreeDiagonal.clip_witness C.witness hγ,
    fun _ => min_le_right _ _, ?_, hread⟩
  have he := hread C.owner
  rw [F.profile_diagonal a] at he
  exact he.trans (min_eq_right hc)

/-- The first grid cut reaching the output cap is constructed from the finite
grid. Minimality is only among GRID cuts; unused points inside a strip need not
lie strictly below the output cap. -/
theorem exists_first_cut {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop k) τ)
    {γ : ExtOrd} (hb : γ ≠ ⊥) (hbound : ∀ x, τ x ≤ γ) (hC : τ F.ceiling = γ) :
    ∃ h : ExtOrd, h ∈ F.grid ∧ SelfVis k h ∧ ⊥ < h ∧ h ≤ F.ceiling ∧
      τ h = γ ∧ ∀ z ∈ F.grid, z < h → τ z < γ := by
  classical
  let S := F.grid.filter (fun h => γ ≤ τ h)
  have hne : S.Nonempty := ⟨F.ceiling, Finset.mem_filter.mpr
    ⟨F.ceiling_mem, hC.ge⟩⟩
  let h := S.min' hne
  have hm : h ∈ S := Finset.min'_mem S hne
  have hG : h ∈ F.grid := (Finset.mem_filter.mp hm).1
  have he : τ h = γ := le_antisymm (hbound h) (Finset.mem_filter.mp hm).2
  refine ⟨h, hG, F.grid_visible h hG, ?_, F.grid_bound h hG, he, ?_⟩
  · apply bot_lt_iff_ne_bot.mpr
    intro hz
    exact hb (he.symm.trans (hz ▸ hτ.bot))
  · intro z hz hzh
    by_contra hn
    have hzS : z ∈ S := Finset.mem_filter.mpr ⟨hz, le_of_not_gt hn⟩
    exact (not_le_of_gt hzh) (Finset.min'_le S z hzS)

end
end VaughtConjecture.Knight.ScopedSourcePrefixAmbient

end

end _Consolidated_003

-- Source: VaughtConjecture.Knight.WeightedSourcePrefixLayer
section _Consolidated_004

/-! # Weighted owners on a source-prefix layer

Install weighted nodes and ceiling-height leaves at one actual index. A node's
diagonal is its weight, not the common source ceiling. Its row is the master
source capped at that weight; the master source includes the weighted columns
of *every* sibling. All inherited rows remain literal.

This proves the row-construction step, including cross-grade locality and
availability, from lawful predecessor sources. It does not construct receiving
predecessor sources or prove lifting. No shortness assumption is made on old
rows: in particular, their long ladder rows are retained unchanged.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.WeightedSourcePrefixLayer
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section

variable {ι X : Type*} [DecidableEq ι] {A : Finset ι} {D : CellScheme A} {k : ℕ}
variable (F : ScopedSourcePrefixLayer.Data D k X)
variable (weight : Controller D k → ExtOrd)

/-- The uncapped master has weighted new columns and literal old columns. -/
def master (q : Controller D k) (d : Cell D) : ExtOrd :=
  if hd : D.cell d = (A, k) then min (F.profile q d) (weight ⟨d, hd⟩)
  else F.profile q d

theorem master_old (q : Controller D k) {d : Cell D} (hd : D.cell d ≠ (A, k)) :
    master F weight q d = F.lower q d := by
  simp only [master, hd, ↓reduceDIte, F.profile_old q hd]

theorem master_new (q p : Controller D k) :
    master F weight q p.1 = min (cut F.grid (F.boundary q) (F.boundary p)) (weight p) := by
  simp only [master, p.2, ↓reduceDIte, F.profile_new]

theorem master_le_profile (q : Controller D k) (d : Cell D) :
    master F weight q d ≤ F.profile q d := by
  unfold master
  split_ifs
  · exact min_le_left _ _
  · exact le_rfl

theorem master_bound (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    master F weight q d ≤ F.ceiling :=
  (master_le_profile F weight q d).trans (F.profile_bound q d hd)

theorem master_agreement (p q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    min (master F weight p d) (cut F.grid (F.boundary p) (F.boundary q)) =
      min (master F weight q d) (cut F.grid (F.boundary p) (F.boundary q)) := by
  unfold master
  split_ifs with he
  · simpa only [min_right_comm] using
      congrArg (fun x => min x (weight ⟨d, he⟩)) (F.profile_agreement p q d hd)
  · exact F.profile_agreement p q d hd

theorem master_prefix {p q : Controller D k} {h : ExtOrd}
    (hh : h ∈ F.grid) (hpq : Agree (F.boundary p) (F.boundary q) h) :
    Agree (fun d : D.below (A, k) => master F weight p d.1)
      (fun d : D.below (A, k) => master F weight q d.1) h := by
  have ha : Agree (fun d : D.below (A, k) => master F weight p d.1)
      (fun d : D.below (A, k) => master F weight q d.1)
      (cut F.grid (F.boundary p) (F.boundary q)) :=
    fun d => master_agreement F weight p q d.1 d.2.2
  exact ha.mono (le_cut hh hpq)

/-- A field node reads the current source's field, not its own catalogue's field,
up to the common source cut. -/
theorem master_field (q p : Controller D k) (x : X)
    (hp : weight p = F.boundary p x) :
    master F weight q p.1 =
      min (F.boundary q x) (cut F.grid (F.boundary q) (F.boundary p)) := by
  rw [master_new, hp, min_comm]
  exact (agree_cut F.bot_mem (F.boundary q) (F.boundary p) x).symm

variable (hvis : ∀ q, SelfVis k (weight q))

include hvis in
theorem master_visible (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    SelfVis (D.grade d) (master F weight q d) := by
  unfold master
  split_ifs with he
  · exact selfVis_min (F.profile_visible q d hd) ((hvis ⟨d, he⟩).mono hd)
  · exact F.profile_visible q d hd

/-- Weighted installation only changes the new index. -/
def rows : Semantics D where
  E c d := if hc : D.cell c = (A, k) then
    min (master F weight ⟨c, hc⟩ d.1) (weight ⟨c, hc⟩) else F.base.E c d
  orderly c d := by
    dsimp only
    split_ifs with hc
    · have hd : D.grade d.1 ≤ k := by
        simpa only [CellScheme.grade, hc] using d.2.2
      exact (selfVis_min (master_visible F weight hvis ⟨c, hc⟩ d.1 hd)
        ((hvis ⟨c, hc⟩).mono hd)).symm
    · exact F.base.orderly c d

theorem row_old {c : Cell D} (hc : D.cell c ≠ (A, k)) :
    (rows F weight hvis).E c = F.base.E c := by
  funext d
  simp only [rows, hc, ↓reduceDIte]

theorem row_new (q : Controller D k) (d : D.below (D.cell q.1)) :
    (rows F weight hvis).E q.1 d = min (master F weight q d.1) (weight q) := by
  simp only [rows, q.2, ↓reduceDIte]

/-- A ceiling leaf retains the complete predecessor vector, without making its
lower values visible at the new grade. -/
theorem leaf_old (q : Controller D k) (hq : weight q = F.ceiling)
    (d : D.below (D.cell q.1)) (hd : D.cell d.1 ≠ (A, k)) :
    (rows F weight hvis).E q.1 d = F.lower q d.1 := by
  rw [row_new, master_old F weight q hd, hq, min_eq_left]
  exact F.lower_bound q d.1 (by simpa only [CellScheme.grade, q.2] using d.2.2) hd

theorem old_respects_iff {c : Cell D} (hc : D.cell c ≠ (A, k))
    {r : D.below (D.cell c) → ExtOrd} :
    RespectsSemanticsBelow (rows F weight hvis) (D.cell c) r ↔
      RespectsSemanticsBelow F.base (D.cell c) r := by
  constructor <;> intro hr <;> refine ⟨hr.orderly, ?_, hr.availability⟩
  · intro d
    simpa only [row_old F weight hvis (F.below_old hc d)] using hr.locality d
  · intro d
    rw [row_old F weight hvis (F.below_old hc d)]
    exact hr.locality d

theorem master_locality (q p : Controller D k) :
    TransformsTo (fun d : D.below (D.cell p.1) => D.grade d.1)
      ((rows F weight hvis).E p.1)
      (fun d => min (master F weight q d.1) (master F weight q p.1)) := by
  have hb (d : D.below (D.cell p.1)) : D.grade d.1 ≤ k := by
    simpa only [CellScheme.grade, p.2] using d.2.2
  have ht := (TransformsTo.refl
    (grade := fun d : D.below (D.cell p.1) => D.grade d.1)
    ((rows F weight hvis).E p.1)).cap
    hb (F.grid_visible _ (cut_mem F.bot_mem (F.boundary q) (F.boundary p)))
  have he : (fun d : D.below (D.cell p.1) =>
      min ((rows F weight hvis).E p.1 d) (cut F.grid (F.boundary q) (F.boundary p))) =
      (fun d => min (master F weight q d.1) (master F weight q p.1)) := by
    funext d
    rw [row_new, master_new, min_right_comm,
      ← master_agreement F weight q p d.1 (hb d)]
    exact min_assoc _ _ _
  rwa [he] at ht

variable (hbound : ∀ q, weight q ≤ F.ceiling)

include hbound in
theorem diagonal (q : Controller D k) :
    (rows F weight hvis).E q.1 ⟨q.1, GradedLe.refl _⟩ = weight q := by
  simp only [rows, q.2, ↓reduceDIte]
  rw [master_new, cut_refl F.ceiling_mem F.grid_bound,
    min_eq_right (hbound q), min_self]

include hbound in
theorem parent_read (q p : Controller D k)
    (hp : F.boundary p = F.boundary q) (hw : weight p = F.ceiling) :
    (rows F weight hvis).E q.1 ⟨p.1, by rw [p.2, q.2]; exact GradedLe.refl _⟩ =
      weight q := by
  simp only [rows, q.2, ↓reduceDIte]
  rw [master_new, hp, hw, cut_refl F.ceiling_mem F.grid_bound, min_self,
    min_eq_right (hbound q)]

include hbound in
/-- Actual locality promotes a top weighted node to its ceiling leaf; this is
about arbitrary lawful sections, not selected source displays. -/
theorem le_parent {BJ : Finset ι × ℕ} (hBJ : GradedLe (A, k) BJ)
    {v : D.below BJ → ExtOrd} (hv : RespectsSemanticsBelow (rows F weight hvis) BJ v)
    (q p : Controller D k) (hp : F.boundary p = F.boundary q)
    (hw : weight p = F.ceiling) :
    v ⟨q.1, q.2.symm ▸ hBJ⟩ ≤ v ⟨p.1, p.2.symm ▸ hBJ⟩ := by
  let c : D.below BJ := ⟨q.1, q.2.symm ▸ hBJ⟩
  let self : D.below (D.cell q.1) := ⟨q.1, GradedLe.refl _⟩
  let parent : D.below (D.cell q.1) :=
    ⟨p.1, by rw [p.2, q.2]; exact GradedLe.refl _⟩
  have he : (rows F weight hvis).E q.1 parent = (rows F weight hvis).E q.1 self :=
    (parent_read F weight hvis hbound q p hp hw).trans
      (diagonal F weight hvis hbound q).symm
  obtain ⟨g, σ, _, _, _, _, _, hr⟩ := hv.locality c
  have ha := hr parent
  have hb := hr self
  have hg : D.grade p.1 = D.grade q.1 :=
    (congrArg Prod.snd p.2).trans (congrArg Prod.snd q.2).symm
  change min (v ⟨p.1, p.2.symm ▸ hBJ⟩) (v c) =
    min (σ ((rows F weight hvis).E q.1 parent)) (g (D.grade p.1)) at ha
  change min (v c) (v c) =
    min (σ ((rows F weight hvis).E q.1 self)) (g (D.grade q.1)) at hb
  rw [he, hg, ← hb, min_self] at ha
  exact min_eq_right_iff.mp ha

include hvis in
/-- Weighted columns introduce no unhosted orbit: below a common cut a field
node's weight is represented by this source's own field vector. -/
theorem master_supported
    (hkind : ∀ p, weight p = F.ceiling ∨ ∃ x, weight p = F.boundary p x)
    (hlower : ∀ q d, D.grade d ≤ k → D.cell d ≠ (A, k) →
      OrbitPrefixSupport.Supported k (F.grid : Set ExtOrd) (F.boundary q) (F.lower q d))
    (q : Controller D k) (d : Cell D) (hd : D.grade d ≤ k) :
    OrbitPrefixSupport.Supported k (F.grid : Set ExtOrd) (F.boundary q)
      (master F weight q d) := by
  by_cases he : D.cell d = (A, k)
  · let p : Controller D k := ⟨d, he⟩
    change OrbitPrefixSupport.Supported k (F.grid : Set ExtOrd) (F.boundary q)
      (master F weight q p.1)
    rw [master_new]
    by_cases hc : cut F.grid (F.boundary q) (F.boundary p) ≤ weight p
    · rw [min_eq_left hc]
      exact Or.inr (Or.inl (cut_mem F.bot_mem _ _))
    · have hc' := lt_of_not_ge hc
      rw [min_eq_right hc'.le]
      rcases hkind p with hw | ⟨x, hw⟩
      · exact False.elim (hc ((cut_le F.grid_bound _ _).trans_eq hw.symm))
      · have ha := agree_cut F.bot_mem (F.boundary q) (F.boundary p) x
        rw [← hw, min_eq_left hc'.le] at ha
        have hx : F.boundary q x = weight p := by
          by_cases hb : F.boundary q x ≤ cut F.grid (F.boundary q) (F.boundary p)
          · rwa [min_eq_left hb] at ha
          · rw [min_eq_right (le_of_not_ge hb)] at ha
            exact False.elim (ne_of_lt hc' ha.symm)
        exact Or.inr (Or.inr ⟨x, 0, Nat.zero_le _, by
          rw [hx]; exact (evr_eq_self_of_selfVis (hvis p) 0).symm⟩)
  · rw [master_old F weight q he]
    exact hlower q d hd he

/-- A ceiling leaf with the same source supplies availability even for zero nodes. -/
theorem master_respects
    (hleaf : ∀ q, ∃ p, F.boundary p = F.boundary q ∧ weight p = F.ceiling)
    (q : Controller D k) :
    RespectsSemanticsBelow (rows F weight hvis) (A, k)
      (fun d => master F weight q d.1) where
  orderly d := (master_visible F weight hvis q d.1 d.2.2).symm
  locality c := by
    by_cases hc : D.cell c.1 = (A, k)
    · exact master_locality F weight hvis q ⟨c.1, hc⟩
    · have ht := (F.lower_lawful q c.1 c.2.2 hc).locality ⟨c.1, GradedLe.refl _⟩
      simpa only [row_old F weight hvis hc, master_old F weight q hc,
        master_old F weight q (F.below_old hc _), CellScheme.below.incl] using ht
  availability c t hs hg := by
    by_cases ht : D.cell t.1 = (A, k)
    · obtain ⟨p, hp, hw⟩ := hleaf q
      refine ⟨⟨p.1, by rw [p.2]; exact GradedLe.refl _⟩, p.2.trans ht.symm, ?_⟩
      rw [master_new, hp, hw, cut_refl F.ceiling_mem F.grid_bound, min_self]
      exact master_bound F weight q c.1 c.2.2
    · have hc : GradedLe (D.cell c.1) (D.cell t.1) := ⟨hs, hg.le⟩
      obtain ⟨w, hw, hle⟩ := (F.lower_lawful q t.1 t.2.2 ht).availability
        ⟨c.1, hc⟩ ⟨t.1, GradedLe.refl _⟩ hs hg
      refine ⟨⟨w.1, w.2.trans t.2⟩, hw, ?_⟩
      simpa only [master_old F weight q (F.below_old ht ⟨c.1, hc⟩),
        master_old F weight q (F.below_old ht w)] using hle

theorem consistent
    (hleaf : ∀ q, ∃ p, F.boundary p = F.boundary q ∧ weight p = F.ceiling)
    (hbase : ∀ c : Cell D, D.cell c ≠ (A, k) →
      RespectsSemanticsBelow F.base (D.cell c) (F.base.E c)) :
    (rows F weight hvis).IsConsistent := by
  intro c
  by_cases hc : D.cell c = (A, k)
  · have hr := (master_respects F weight hvis hleaf ⟨c, hc⟩).cap (hvis ⟨c, hc⟩)
    have ht := GradeCutLayerRows.cast_respects D (rows F weight hvis) hc.symm hr
    convert ht using 1
    exact funext (row_new F weight hvis ⟨c, hc⟩)
  · rw [row_old F weight hvis hc]
    exact (old_respects_iff F weight hvis hc).mpr (hbase c hc)

/-- The supported inverse repairs every actual weighted column as well as the
inherited lower vector. Positive-cap transport is used only after constructing
the two lawful masters and their full-coordinate prefix equation. -/
theorem decode_master
    (hleaf : ∀ q, ∃ p, F.boundary p = F.boundary q ∧ weight p = F.ceiling)
    (hkind : ∀ p, weight p = F.ceiling ∨ ∃ x, weight p = F.boundary p x)
    (hlower : ∀ q d, D.grade d ≤ k → D.cell d ≠ (A, k) →
      OrbitPrefixSupport.Supported k (F.grid : Set ExtOrd) (F.boundary q) (F.lower q d))
    (q p : Controller D k) {h : ExtOrd} (hh : h ∈ F.grid) (hpos : h ≠ ⊥)
    (hag : Agree (F.boundary p) (F.boundary q) h)
    {ν : ExtOrd → ExtOrd} (hν : Witness (gTop k) ν) (hreach : h ≤ ν h)
    (hgrid : ∀ z ∈ F.grid, z < h → ν z = z)
    (hfields : ∀ x, F.boundary q x < h → ν (F.boundary q x) = F.boundary q x) :
    RespectsSemanticsBelow (rows F weight hvis) (A, k)
      (fun d => ν (master F weight p d.1)) ∧
      ∀ d : D.below (A, k),
        min (ν (master F weight p d.1)) h = min (master F weight q d.1) h := by
  exact OrbitPrefixSupport.decode_respects_of_positive_cut hν
    (master_respects F weight hvis hleaf q) (master_respects F weight hvis hleaf p)
    (fun d => d.2.2) (F.grid_visible h hh) hpos hreach hgrid hfields
    (fun d => master_supported F weight hvis hkind hlower q d.1 d.2.2)
    (master_prefix F weight hh hag)

end
end VaughtConjecture.Knight.WeightedSourcePrefixLayer

end

end _Consolidated_004

-- Source: VaughtConjecture.Knight.FinalGateLayer
section _Consolidated_005

/-! # A physical final-grade gate layer

Install two distinct full-scope occurrences per source: a ceiling leaf and a
marked node weighted by the source's gate field. The gate field participates in
the comparison cut. Its value must be visible at the installed grade, not merely
at grade one. The parent exists even when the marked weight is bottom.

This is the weighted final layer of new31 / `uniform_upper_receiving`, built on
the actual ordered source-layer carrier using KVC's weighted installer. Lawful
predecessor sources and their common-grid agreement are inputs; this file does
not construct the ordinary scope recursion, an admitted catalogue, or lifting.
No shortness condition is imposed on inherited rows.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ}

/-- The predecessor data consumed by the actual weighted installation. -/
structure Input (D : CellScheme A) (N : ℕ) (X Q : Type*) where
  sem : Semantics D
  positive : 0 < N
  height : N ≤ A.card
  separated : ∀ d : Cell D, ¬ GradedLe (A, N) (D.cell d)
  fields : Q → X → ExtOrd
  gate : X
  grid : Finset ExtOrd
  bot_mem : ⊥ ∈ grid
  ceiling : ExtOrd
  ceiling_mem : ceiling ∈ grid
  grid_bound : ∀ h ∈ grid, h ≤ ceiling
  grid_visible : ∀ h ∈ grid, SelfVis N h
  lower : Q → Cell D → ExtOrd
  lower_lawful : ∀ a, RespectsSemanticsBelow sem (A, N) (fun d => lower a d.1)
  lower_bound : ∀ a d, D.grade d ≤ N → lower a d ≤ ceiling
  lower_prefix : ∀ a b h, h ∈ grid → Agree (fields a) (fields b) h →
    ∀ d, D.grade d ≤ N → min (lower a d) h = min (lower b d) h
  gate_visible : ∀ a, SelfVis N (fields a gate)
  gate_bound : ∀ a, fields a gate ≤ ceiling

namespace Input
variable (I : Input D N X Q)

abbrev Node := Q × Bool
abbrev carrier := SourceLayerCarrier.scheme D (Node (Q := Q)) N I.positive I.height
abbrev old (d : Cell D) : Cell I.carrier :=
  SourceLayerCarrier.toCell D (Node (Q := Q)) N I.positive I.height (.inl d)
abbrev added (a : Q) (marked : Bool) : Cell I.carrier :=
  SourceLayerCarrier.toCell D (Node (Q := Q)) N I.positive I.height (.inr (a, marked))
abbrev controller := SeparatedSourceLayerCarrier.controller D (Node (Q := Q))
  N I.positive I.height
abbrev member := (SeparatedSourceLayerCarrier.controllerEquiv D (Node (Q := Q))
  N I.positive I.height I.separated).symm

@[simp] theorem member_controller (a : Q) (marked : Bool) :
    I.member (I.controller (a, marked)) = (a, marked) := Equiv.symm_apply_apply _ _

@[simp] theorem old_index (d : Cell D) : I.carrier.cell (I.old d) = D.cell d :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

@[simp] theorem added_index (a : Q) (marked : Bool) :
    I.carrier.cell (I.added a marked) = (A, N) :=
  SourceLayerCarrier.cell_toCell _ _ _ _ _ _

theorem added_ne_old (a : Q) (marked : Bool) (d : Cell D) :
    I.added a marked ≠ I.old d := by
  intro he
  have hi := congrArg I.carrier.cell he
  rw [added_index, old_index] at hi
  exact I.separated d (hi ▸ GradedLe.refl (A, N))

theorem leaf_ne_marked (a : Q) : I.added a false ≠ I.added a true := by
  intro he
  have h := (SourceLayerCarrier.enumeration D (Node (Q := Q)) N I.positive I.height).injective he
  exact Bool.false_ne_true (congrArg Prod.snd (Sum.inr.inj h))

/-- Moving the physical gate to the full scope excludes it from every proper
face prescription, independently of that prescription's grade. -/
theorem added_not_below {S : Finset ι} {k : ℕ} (hS : S ⊆ A) (hne : S ≠ A)
    (a : Q) (marked : Bool) : ¬ GradedLe (I.carrier.cell (I.added a marked)) (S, k) := by
  rw [I.added_index]
  exact fun h => hne (Finset.Subset.antisymm hS h.1)

theorem old_strictMono : StrictMono I.old :=
  SourceLayerCarrier.old_order D (Node (Q := Q)) N I.positive I.height

/-- The old occurrence inventory is exhaustive on every proper scope. -/
theorem proper_occurrence {S : Finset ι} {k : ℕ} (hS : S ⊆ A) (hne : S ≠ A)
    (d : I.carrier.below (S, k)) :
    ∃ x : D.below (S, k), d.1 = I.old x.1 := by
  have hn : I.carrier.cell d.1 ≠ (A, N) := by
    intro he
    exact hne (Finset.Subset.antisymm hS (he ▸ d.2).1)
  obtain ⟨x, hx⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
    I.positive I.height d.1 hn
  refine ⟨⟨x, ?_⟩, hx⟩
  simpa only [hx, I.old_index] using d.2

def lowerVector (a : Q) (d : Cell I.carrier) : ExtOrd :=
  match SourceLayerCarrier.toOcc D (Node (Q := Q)) N I.positive I.height d with
  | .inl x => I.lower a x
  | .inr _ => ⊥

theorem lowerVector_old (a : Q) (d : Cell D) :
    I.lowerVector a (I.old d) = I.lower a d := by
  simp only [lowerVector, old, SourceLayerCarrier.toOcc_toCell]

def data : ScopedSourcePrefixLayer.Data I.carrier N X where
  base := SeparatedSourceLayerCarrier.base D (Node (Q := Q)) N
    I.positive I.height I.separated I.sem
  separated c hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height c hc
    rw [SourceLayerCarrier.cell_toCell]
    exact I.separated x
  grid := I.grid
  bot_mem := I.bot_mem
  ceiling := I.ceiling
  ceiling_mem := I.ceiling_mem
  grid_bound := I.grid_bound
  grid_visible := I.grid_visible
  boundary q := I.fields (I.member q).1
  lower q := I.lowerVector (I.member q).1
  lower_bound q d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height d hd
    rw [lowerVector_old]
    exact I.lower_bound _ x (by simpa only [CellScheme.grade, old_index] using hg)
  lower_lawful q c hg hc := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height c hc
    apply (SeparatedSourceLayerCarrier.base_respects_iff D (Node (Q := Q)) N
      I.positive I.height I.separated I.sem x _).mpr
    have hx : GradedLe (D.cell x) (A, N) :=
      ⟨D.isPlan.subset_of_mem (D.scope_mem_plan x), by
        simpa only [CellScheme.grade, SourceLayerCarrier.cell_toCell,
          SourceLayerCarrier.index] using hg⟩
    simpa only [Function.comp_def, SeparatedSourceLayerCarrier.ownerEquiv_val,
      lowerVector_old, CellScheme.below.mono] using (I.lower_lawful _).mono hx
  grid_agreement p q h hh hag d hg hd := by
    obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height d hd
    simpa only [lowerVector_old] using I.lower_prefix _ _ h hh hag x
      (by simpa only [CellScheme.grade, old_index] using hg)

def nodeWeight (v : Node (Q := Q)) : ExtOrd :=
  if v.2 then I.fields v.1 I.gate else I.ceiling
def weight (q : Controller I.carrier N) : ExtOrd := I.nodeWeight (I.member q)

theorem weight_visible (q : Controller I.carrier N) : SelfVis N (I.weight q) := by
  unfold weight nodeWeight
  split
  · exact I.gate_visible _
  · exact I.grid_visible _ I.ceiling_mem

theorem weight_bound (q : Controller I.carrier N) : I.weight q ≤ I.ceiling := by
  unfold weight nodeWeight
  split
  · exact I.gate_bound _
  · exact le_rfl

theorem weight_kind (q : Controller I.carrier N) :
    I.weight q = I.data.ceiling ∨ ∃ x, I.weight q = I.data.boundary q x := by
  unfold weight nodeWeight
  split
  · exact Or.inr ⟨I.gate, rfl⟩
  · exact Or.inl rfl

theorem parent (q : Controller I.carrier N) :
    ∃ p, I.data.boundary p = I.data.boundary q ∧ I.weight p = I.data.ceiling := by
  refine ⟨I.controller ((I.member q).1, false), ?_, ?_⟩
  · change I.fields (I.member (I.controller _)).1 = _
    rw [member_controller]
    rfl
  · simp only [weight, member_controller, nodeWeight, Bool.false_eq_true, ↓reduceIte]
    rfl

abbrev rows := WeightedSourcePrefixLayer.rows I.data I.weight I.weight_visible
abbrev source (a : Q) :=
  WeightedSourcePrefixLayer.master I.data I.weight (I.controller (a, false))

theorem source_lawful (a : Q) : RespectsSemanticsBelow I.rows (A, N)
    (fun d => I.source a d.1) :=
  WeightedSourcePrefixLayer.master_respects I.data I.weight I.weight_visible I.parent _

theorem source_old (a : Q) (d : Cell D) : I.source a (I.old d) = I.lower a d := by
  rw [source, WeightedSourcePrefixLayer.master_old _ _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separated d)]
  change I.lowerVector (I.member (I.controller (a, false))).1 (I.old d) = _
  rw [member_controller, lowerVector_old]

theorem source_added (a b : Q) (marked : Bool) :
    I.source a (I.added b marked) =
      min (cut I.grid (I.fields a) (I.fields b)) (I.nodeWeight (b, marked)) := by
  rw [source, show I.added b marked = (I.controller (b, marked)).1 from rfl,
    WeightedSourcePrefixLayer.master_new]
  simp only [data, weight, member_controller]

theorem source_marked (a b : Q) : I.source a (I.added b true) =
    min (I.fields a I.gate) (cut I.grid (I.fields a) (I.fields b)) := by
  rw [source_added]
  change min (cut I.grid (I.fields a) (I.fields b)) (I.fields b I.gate) = _
  rw [min_comm]
  exact (agree_cut I.bot_mem _ _ I.gate).symm

theorem source_marked_le (a b : Q) : I.source a (I.added b true) ≤ I.fields a I.gate := by
  rw [source_marked]
  exact min_le_left _ _

theorem source_own_marked (a : Q) : I.source a (I.added a true) = I.fields a I.gate := by
  rw [source_marked, cut_refl I.ceiling_mem I.grid_bound, min_eq_left (I.gate_bound a)]

theorem source_own_leaf (a : Q) : I.source a (I.added a false) = I.ceiling := by
  rw [source_added, cut_refl I.ceiling_mem I.grid_bound]
  exact min_self _

theorem source_bound (a : Q) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ N) :
    I.source a d ≤ I.ceiling :=
  WeightedSourcePrefixLayer.master_bound I.data I.weight _ d hd

theorem leaf_row (a : Q) (d : I.carrier.below (I.carrier.cell (I.added a false))) :
    I.rows.E (I.added a false) d = I.source a d.1 := by
  have hw : I.weight (I.controller (a, false)) = I.ceiling := by
    simp only [weight, member_controller, nodeWeight, Bool.false_eq_true, ↓reduceIte]
  exact (WeightedSourcePrefixLayer.row_new I.data I.weight I.weight_visible
    (I.controller (a, false)) d).trans (by
      rw [hw, min_eq_left]
      exact I.source_bound a d.1
        (by simpa only [CellScheme.grade, added_index] using d.2.2))

/-- Neither a zero weight nor equality of weights identifies the two cells. -/
theorem node_diagonal (a : Q) (marked : Bool) :
    I.rows.E (I.added a marked) ⟨I.added a marked, GradedLe.refl _⟩ =
      I.nodeWeight (a, marked) := by
  have h := WeightedSourcePrefixLayer.diagonal I.data I.weight I.weight_visible I.weight_bound
    (I.controller (a, marked))
  exact h.trans (congrArg I.nodeWeight (I.member_controller a marked))

theorem source_supported
    (hlower : ∀ a d, D.grade d ≤ N →
      OrbitPrefixSupport.Supported N (I.grid : Set ExtOrd) (I.fields a) (I.lower a d))
    (a : Q) (d : Cell I.carrier) (hd : I.carrier.grade d ≤ N) :
    OrbitPrefixSupport.Supported N (I.grid : Set ExtOrd) (I.fields a) (I.source a d) := by
  have h := WeightedSourcePrefixLayer.master_supported I.data I.weight I.weight_visible
    I.weight_kind (fun q d hg hn => ?_) (I.controller (a, false)) d hd
  · simpa only [source, data, member_controller] using h
  · obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      I.positive I.height d hn
    change OrbitPrefixSupport.Supported N (I.grid : Set ExtOrd)
      (I.fields (I.member q).1) (I.lowerVector _ (I.old x))
    rw [lowerVector_old]
    exact hlower _ x (by simpa only [CellScheme.grade, old_index] using hg)

theorem source_prefix (a b : Q) {h : ExtOrd} (hh : h ∈ I.grid)
    (hag : Agree (I.fields a) (I.fields b) h) :
    Agree (fun d : I.carrier.below (A, N) => I.source a d.1)
      (fun d => I.source b d.1) h := by
  apply WeightedSourcePrefixLayer.master_prefix I.data I.weight hh
  simpa only [data, member_controller] using hag

theorem inherited_row (c : Cell D) (d : D.below (D.cell c)) :
    I.rows.E (I.old c) (SeparatedSourceLayerCarrier.ownerEquiv D (Node (Q := Q))
      N I.positive I.height I.separated c d) = I.sem.E c d := by
  rw [WeightedSourcePrefixLayer.row_old _ _ _
    (SeparatedSourceLayerCarrier.old_not_full _ _ _ _ _ I.separated c)]
  exact SeparatedSourceLayerCarrier.base_old _ _ _ _ _ I.separated _ c d

theorem consistent (hs : I.sem.IsConsistent) : I.rows.IsConsistent := by
  apply WeightedSourcePrefixLayer.consistent I.data I.weight I.weight_visible I.parent
  intro c hc
  obtain ⟨x, rfl⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
    I.positive I.height c hc
  apply (SeparatedSourceLayerCarrier.base_respects_iff D (Node (Q := Q)) N
    I.positive I.height I.separated I.sem x _).mpr
  simpa only [Function.comp_def, data, SeparatedSourceLayerCarrier.base_old] using hs x

end Input
end
end VaughtConjecture.Knight.FinalGateLayer

end

end _Consolidated_005

-- Source: VaughtConjecture.Knight.FinalGateChart
section _Consolidated_006

/-! # Actual serving charts and activation at the final grade

Availability and the installed parent rows produce a ceiling-leaf chart from
any lawful section and any specified grade-N occurrence. A positive marked node
then forces the serving source's gate field positive. No admission or
synchronization of the arbitrary section is assumed. The one chart retains
every physical coordinate at any external cap below its height.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer.Input
open Transform Value ExtOrd SourcePrefixRows SourcePrefixLayer
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ} (I : Input D N X Q)

abbrev addedAt (a : Q) (marked : Bool) : I.carrier.below (A, N) :=
  ⟨I.added a marked, by rw [I.added_index]; exact GradedLe.refl _⟩

/-- The bound is forced by locality at the actual node, even at zero weight. -/
theorem node_le_leaf {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v) (a : Q) (marked : Bool) :
    v (I.addedAt a marked) ≤ v (I.addedAt a false) := by
  apply WeightedSourcePrefixLayer.le_parent I.data I.weight I.weight_visible I.weight_bound
    (GradedLe.refl _) hv (I.controller (a, marked)) (I.controller (a, false))
  · change I.fields (I.member (I.controller (a, false))).1 =
      I.fields (I.member (I.controller (a, marked))).1
    rw [I.member_controller, I.member_controller]
  · simp only [weight, member_controller, nodeWeight, Bool.false_eq_true, ↓reduceIte]
    rfl

/-- Normalize the locality of one actual ceiling leaf over its whole domain. -/
theorem leaf_chart {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v) (a : Q) :
    ∃ τ : ExtOrd → ExtOrd, Witness (gTop N) τ ∧
      (∀ x, τ x ≤ v (I.addedAt a false)) ∧
      ∀ d : I.carrier.below (A, N),
        τ (I.source a d.1) = min (v d) (v (I.addedAt a false)) := by
  let c := I.addedAt a false
  let self : I.carrier.below (I.carrier.cell c.1) := ⟨c.1, GradedLe.refl _⟩
  let qloc : I.carrier.below (I.carrier.cell c.1) → ExtOrd :=
    fun d => v (CellScheme.below.incl c d)
  have hm : ∀ d : I.carrier.below (I.carrier.cell c.1),
      I.carrier.grade d.1 ≤ I.carrier.grade self.1 := fun d => d.2.2
  have hv' : SelfVis (I.carrier.grade self.1) (qloc self) := (hv.orderly c).symm
  have hg : I.carrier.grade self.1 = N := congrArg Prod.snd (I.added_index a false)
  obtain ⟨τ, hτ, hb, hr⟩ := exists_bounded_exact_capped_witness hm hv' (hv.locality c)
  refine ⟨τ, hg ▸ hτ, hb, ?_⟩
  intro d
  let e : I.carrier.below (I.carrier.cell (I.added a false)) :=
    ⟨d.1, by rw [I.added_index]; exact d.2⟩
  exact (congrArg τ (I.leaf_row a e)).symm.trans (hr e)

/-- Serving one retained owner is sufficient; no global maximum is required. -/
theorem exists_serving_chart {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v)
    (c : I.carrier.below (A, N)) (hc : I.carrier.grade c.1 = N) (seed : Q) :
    ∃ a : Q, v c ≤ v (I.addedAt a false) ∧
      ∃ τ : ExtOrd → ExtOrd, Witness (gTop N) τ ∧
        (∀ x, τ x ≤ v (I.addedAt a false)) ∧
        ∀ d : I.carrier.below (A, N),
          τ (I.source a d.1) = min (v d) (v (I.addedAt a false)) := by
  obtain ⟨e, he, hce⟩ := hv.availability c (I.addedAt seed false)
    (by simpa only [CellScheme.scope, addedAt, I.added_index] using c.2.1)
    (by simpa only [CellScheme.grade, addedAt, I.added_index] using hc)
  have hei : I.carrier.cell e.1 = (A, N) := he.trans (I.added_index seed false)
  let q : Controller I.carrier N := ⟨e.1, hei⟩
  rcases hm : I.member q with ⟨a, marked⟩
  have heq : e = I.addedAt a marked := by
    apply Subtype.ext
    have hh := (congrArg Subtype.val
      ((SeparatedSourceLayerCarrier.controllerEquiv D (Node (Q := Q)) N
        I.positive I.height I.separated).apply_symm_apply q)).symm
    change e.1 = I.added (I.member q).1 (I.member q).2 at hh
    simpa only [hm] using hh
  refine ⟨a, hce.trans ?_, I.leaf_chart hv a⟩
  rw [heq]
  exact I.node_le_leaf hv a marked

/-- The marked reading detects source activation on every serving leaf. -/
theorem gate_pos_of_chart (a b : Q) {v : I.carrier.below (A, N) → ExtOrd}
    {τ : ExtOrd → ExtOrd} (hτ : Witness (gTop N) τ)
    (hr : ∀ d : I.carrier.below (A, N),
      τ (I.source a d.1) = min (v d) (v (I.addedAt a false)))
    (hh : v (I.addedAt a false) ≠ ⊥) (hz : v (I.addedAt b true) ≠ ⊥) :
    I.fields a I.gate ≠ ⊥ := by
  intro hzero
  have hs : I.source a (I.added b true) = ⊥ :=
    le_bot_iff.mp ((I.source_marked_le a b).trans_eq hzero)
  have he := hr (I.addedAt b true)
  rw [show I.source a (I.addedAt b true).1 = ⊥ from hs, hτ.bot] at he
  exact (min_ne_bot hz hh) he.symm

/-- One positive installed node activates a chart serving the retained cap. -/
theorem exists_active_chart {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v)
    (c : I.carrier.below (A, N)) (hc : I.carrier.grade c.1 = N)
    (hpos : v c ≠ ⊥) (b : Q) (hz : v (I.addedAt b true) ≠ ⊥) :
    ∃ a : Q, v c ≤ v (I.addedAt a false) ∧ I.fields a I.gate ≠ ⊥ ∧
      ∃ τ : ExtOrd → ExtOrd, Witness (gTop N) τ ∧
        (∀ x, τ x ≤ v (I.addedAt a false)) ∧
        ∀ d : I.carrier.below (A, N),
          τ (I.source a d.1) = min (v d) (v (I.addedAt a false)) := by
  obtain ⟨a, hca, τ, hτ, hb, hr⟩ := I.exists_serving_chart hv c hc b
  have hh : v (I.addedAt a false) ≠ ⊥ := fun he =>
    hpos (le_bot_iff.mp (hca.trans_eq he))
  exact ⟨a, hca, I.gate_pos_of_chart a b hτ hr hh hz, τ, hτ, hb, hr⟩

/-- External-cap representation includes all nodes and every predecessor auxiliary. -/
theorem exists_cap_chart {v : I.carrier.below (A, N) → ExtOrd}
    (hv : RespectsSemanticsBelow I.rows (A, N) v)
    (c : I.carrier.below (A, N)) (hc : I.carrier.grade c.1 = N) (seed : Q)
    {γ : ExtOrd} (hγ : SelfVis N γ) (hreach : γ ≤ v c) :
    ∃ a τ, Witness (gTop N) τ ∧ (∀ x, τ x ≤ γ) ∧
      ∀ d : I.carrier.below (A, N), τ (I.source a d.1) = min (v d) γ := by
  obtain ⟨a, hca, τ, hτ, -, hr⟩ := I.exists_serving_chart hv c hc seed
  refine ⟨a, fun x => min (τ x) γ, FreeDiagonal.clip_witness hτ hγ,
    fun _ => min_le_right _ _, ?_⟩
  intro d
  exact (congrArg (fun x => min x γ) (hr d)).trans (by
    rw [min_assoc, min_eq_right (hreach.trans hca)])

end
end VaughtConjecture.Knight.FinalGateLayer.Input

end

end _Consolidated_006

-- Source: VaughtConjecture.Knight.FinalGateTransport
section _Consolidated_007

/-! # Exact predecessor lifting transport past the final gate layer

Any graded target excluding the new full grade-N index has exactly its old
occurrences and rows. The actual lower-domain equivalence transports arbitrary
local sections and original-cap lifting, not just selected source vectors.
This includes every proper-scope target and every target of grade below N.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

set_option autoImplicit false
namespace VaughtConjecture.Knight.FinalGateLayer.Input
open Transform Value ExtOrd CoatomBoundaryExtension
noncomputable section

variable {ι X Q : Type*} [DecidableEq ι] [Fintype Q]
variable {A : Finset ι} {D : CellScheme A} {N : ℕ} (F : Input D N X Q)

/-- All occurrences below a target that excludes the added index are old. -/
def inheritedBelow (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, N) J) :
    D.below J ≃ F.carrier.below J :=
  Equiv.ofBijective (fun d => ⟨F.old d.1, by rw [F.old_index]; exact d.2⟩) ⟨by
    intro d e he
    exact Subtype.ext (F.old_strictMono.injective (congrArg Subtype.val he)), by
    intro d
    have hn : F.carrier.cell d.1 ≠ (A, N) := fun he => hJ (he ▸ d.2)
    obtain ⟨e, he⟩ := SourceLayerCarrier.old_occurrence D (Node (Q := Q)) N
      F.positive F.height d.1 hn
    have hd : GradedLe (D.cell e) J := by simpa only [he, F.old_index] using d.2
    exact ⟨⟨e, hd⟩, Subtype.ext he.symm⟩⟩

theorem inheritedBelow_respects_iff (J : Finset ι × ℕ) (hJ : ¬ GradedLe (A, N) J)
    (p : F.carrier.below J → ExtOrd) :
    RespectsSemanticsBelow F.rows J p ↔
      RespectsSemanticsBelow F.sem J (p ∘ F.inheritedBelow J hJ) := by
  have h := respects_iff_of_equiv (sem' := F.sem) (sem := F.rows)
    (F.inheritedBelow J hJ)
    (fun d => (congrArg Prod.snd (F.old_index d.1)).symm)
    (fun d e => ?_) (fun c d hd => ?_) (p ∘ F.inheritedBelow J hJ)
  · have he : (p ∘ F.inheritedBelow J hJ) ∘ (F.inheritedBelow J hJ).symm = p := by
      funext d
      simp only [Function.comp_apply, Equiv.apply_symm_apply]
    rw [he] at h
    exact h.symm
  · change D.scope d.1 ⊆ D.scope e.1 ↔
      (F.carrier.cell (F.old d.1)).1 ⊆ (F.carrier.cell (F.old e.1)).1
    rw [F.old_index, F.old_index]
    rfl
  · exact (F.inherited_row c.1 d).symm

/-- Old lifting clauses transport on their actual target-local domains.
No bountifulness of the extended output is assumed. -/
theorem inherited_lift {I J : Finset ι × ℕ} (h : GradedLe I J)
    (hJ : ¬ GradedLe (A, N) J) (hlift : CappedLift F.sem h) : CappedLift F.rows h := by
  let hI : ¬ GradedLe (A, N) I := fun he => hJ (he.trans h)
  let eI := F.inheritedBelow I hI
  let eJ := F.inheritedBelow J hJ
  have hm (d : D.below I) :
      eJ (CellScheme.below.mono h d) = CellScheme.below.mono h (eI d) := rfl
  intro p q γ hp hq hγ hag
  obtain ⟨r, hr, hcaps, hread⟩ := hlift (p ∘ eI) (q ∘ eJ) γ
    ((F.inheritedBelow_respects_iff I hI p).mp hp)
    ((F.inheritedBelow_respects_iff J hJ q).mp hq) hγ (fun d => hag (eI d))
  refine ⟨r ∘ eJ.symm, ?_, ?_, ?_⟩
  · apply (F.inheritedBelow_respects_iff J hJ _).mpr
    have he : (r ∘ eJ.symm) ∘ eJ = r := by
      funext d
      simp only [Function.comp_apply, Equiv.symm_apply_apply]
    exact he.symm ▸ hr
  · intro d
    simpa only [Function.comp_apply, Equiv.apply_symm_apply] using hcaps (eJ.symm d)
  · intro d
    have he : eJ.symm (CellScheme.below.mono h d) =
        CellScheme.below.mono h (eI.symm d) := by
      apply eJ.injective
      rw [Equiv.apply_symm_apply, hm, Equiv.apply_symm_apply]
    rw [Function.comp_apply, he, hread]
    exact congrArg p (eI.apply_symm_apply d)

/-- The predecessor's lower-grade lift is the restoration clause on the
installed carrier, even when old proper grade-N owners remain present. -/
theorem lower_lift {I J : Finset ι × ℕ} (h : GradedLe I J) (hJ : J.2 < N)
    (hlift : CappedLift F.sem h) : CappedLift F.rows h :=
  F.inherited_lift h (fun he => not_le_of_gt hJ he.2) hlift

/-- Literal restoration above an owner cap on the installed rows. Only the
predecessor's lower-grade lifting clause is consumed. -/
theorem restore {S : Finset ι} (hS : S ⊆ A)
    (hlift : CappedLift F.sem
      (show GradedLe (S, N - 1) (A, N - 1) from ⟨hS, le_rfl⟩))
    {p : F.carrier.below (S, N) → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows (S, N) p)
    {u : F.carrier.below (A, N) → ExtOrd}
    (hu : RespectsSemanticsBelow F.rows (A, N) u)
    {M : ExtOrd} (hM : SelfVis N M)
    (hread : ∀ e, u (CellScheme.below.mono
      (show GradedLe (S, N) (A, N) from ⟨hS, le_rfl⟩) e) = min (p e) M)
    (hhigh : ∀ e : F.carrier.below (S, N), F.carrier.grade e.1 = N → p e ≤ M) :
    ∃ r : F.carrier.below (A, N) → ExtOrd,
      RespectsSemanticsBelow F.rows (A, N) r ∧
      (∀ e, r (CellScheme.below.mono
        (show GradedLe (S, N) (A, N) from ⟨hS, le_rfl⟩) e) = p e) ∧
      (∀ d, min (r d) M = min (u d) M) ∧
      ∀ d, N - 1 < F.carrier.grade d.1 → r d ≤ M := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt F.positive)
  exact SingleFaceTailRestoration.exists_restore F.rows hS
    (F.lower_lift (show GradedLe (S, j) (A, j) from ⟨hS, le_rfl⟩)
      (Nat.lt_succ_self j) hlift) hp hu hM hread hhigh

/-- The complementary inactive branch needs no catalogue repair. -/
theorem lift_inactive {S : Finset ι} (hS : S ⊆ A)
    (hlift : CappedLift F.sem
      (show GradedLe (S, N - 1) (A, N - 1) from ⟨hS, le_rfl⟩))
    {p : F.carrier.below (S, N) → ExtOrd}
    (hp : RespectsSemanticsBelow F.rows (S, N) p)
    {q : F.carrier.below (A, N) → ExtOrd}
    (hq : RespectsSemanticsBelow F.rows (A, N) q)
    {γ : ExtOrd} (hγ : SelfVis N γ)
    (hag : ∀ e, min (q (CellScheme.below.mono
      (show GradedLe (S, N) (A, N) from ⟨hS, le_rfl⟩) e)) γ = min (p e) γ)
    (hhigh : ∀ e : F.carrier.below (S, N), F.carrier.grade e.1 = N → p e ≤ γ) :
    ∃ r : F.carrier.below (A, N) → ExtOrd,
      RespectsSemanticsBelow F.rows (A, N) r ∧
      (∀ d, min (r d) γ = min (q d) γ) ∧
      ∀ e, r (CellScheme.below.mono
        (show GradedLe (S, N) (A, N) from ⟨hS, le_rfl⟩) e) = p e := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt F.positive)
  exact SingleFaceTailRestoration.exists_inactive F.rows hS
    (F.lower_lift (show GradedLe (S, j) (A, j) from ⟨hS, le_rfl⟩)
      (Nat.lt_succ_self j) hlift) hp hq hγ hag hhigh

/-- A proper original semantic face stays occurrence-exact after the final
installation, with its full lower domains and long rows unchanged. -/
def inheritedFace {S : Finset ι} {D₀ : CellScheme S} {sem₀ : Semantics D₀}
    (hS : S ⊆ A) (hne : S ≠ A) (E : ExactSemanticFace sem₀ F.sem) :
    ExactSemanticFace sem₀ F.rows where
  map := ⟨F.old ∘ E.map, F.old_strictMono.injective.comp E.map.injective⟩
  index d := (F.old_index (E.map d)).trans (E.index d)
  exhaustive z hz := by
    obtain ⟨d, hd⟩ := F.proper_occurrence hS hne
      (⟨z, hz, le_rfl⟩ : F.carrier.below (S, F.carrier.grade z))
    obtain ⟨e, he⟩ := E.exhaustive d.1 d.2.1
    exact ⟨e, (congrArg F.old he).trans hd.symm⟩
  row c d := (F.inherited_row (E.map c) (E.belowMap c d)).trans (E.row c d)

theorem inheritedFace_order {S : Finset ι} {D₀ : CellScheme S} {sem₀ : Semantics D₀}
    (hS : S ⊆ A) (hne : S ≠ A) (E : ExactSemanticFace sem₀ F.sem)
    (hE : StrictMono E.map) : StrictMono (F.inheritedFace hS hne E).map :=
  F.old_strictMono.comp hE

end
end VaughtConjecture.Knight.FinalGateLayer.Input

end

end _Consolidated_007
