/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Cover
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Preserving predensity on mixed tuples

A tuple in the enlarged forest can contain both old conditions and restrictions of
the new trees. A new tree can occur repeatedly. We impose a requirement at fusion
level `k` for tuples whose repeated occurrences have already separated by height `k`.
They necessarily use distinct leaves, so the simultaneous narrowing lemma applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J D l m n a p q r T U : ZFSet.{u}}
  {b k s : ℕ}

/-- The two trees have no common node of length at least `n`. -/
def Apart (n T U : ZFSet.{u}) : Prop := ∀ t ∈ T, t ∈ U → dom t ∈ n

/-- Bounded intersection of trees is definable. -/
theorem definable_apart : Definable3 V Apart := by
  unfold Apart
  zfdef

/-- Trees separated at a given level remain separated at every later level. -/
theorem Apart.mono {n' : ZFSet.{u}} (h : Apart n T U) (h' : n ⊆ n') : Apart n' T U :=
  fun _ ht hu ↦ h' (h _ ht hu)

/-- The tuple `r` gives perfect subtrees for the coordinates assigned by `a` to new trees.
Any repeated occurrences of a new tree must be separated at level `n`. -/
def Fits (l m n a p r : ZFSet.{u}) : Prop :=
  ∀ i ∈ m, apply a i ∈ l → apply r i ⊆ apply p (apply a i) ∧
    ∀ j ∈ m, i ≠ j → apply a i = apply a j → Apart n (apply r i) (apply r j)

/-- An old tuple `d` compatible with the old coordinates in `q`, with cylinder refinements
of the new coordinates in `r`. -/
def Serves (J l m a q r d : ZFSet.{u}) : Prop :=
  ∀ i ∈ m, (apply a i ∉ l → Common J (apply q i) (apply d i)) ∧
    (apply a i ∈ l → Cuts (apply r i) (apply d i))

/-- Every mixed tuple as above can be refined to meet `D`. -/
def Handles (V : Set ZFSet.{u}) [TransitiveModel V] (J l m D q a n p : ZFSet.{u}) : Prop :=
  ∀ r ∈ V, ZFSet.IsFunc m (sacksP V) r → Fits l m n a p r → ∃ d ∈ D, Serves J l m a q r d

/-- Refining the new coordinates preserves a mixed-tuple requirement. -/
theorem Handles.below (h : Handles V J l m D q a n p) (hle : Below l r p) :
    Handles V J l m D q a n r := by
  intro f hfv hf hfit
  exact h f hfv hf fun i hi hnew ↦
    ⟨fun _ h ↦ hle _ hnew ((hfit i hi hnew).1 h), (hfit i hi hnew).2⟩

/-- The requirements for larger levels imply those for earlier levels. -/
theorem Handles.earlier {n' : ZFSet.{u}} (h : Handles V J l m D q a n p) (hle : n' ⊆ n) :
    Handles V J l m D q a n' p := by
  intro f hfv hf hfit
  exact h f hfv hf fun i hi hnew ↦ ⟨(hfit i hi hnew).1,
    fun _ hj he h ↦ ((hfit i hi hnew).2 _ hj he h).mono hle⟩

open Classical in
private def tag (s : ℕ) (x : ZFSet.{u}) : Option (Fin s) :=
  if h : x ∈ zfNat s then some (index_cases h).choose else none

private theorem tag_some {i : Fin s} {x : ZFSet.{u}} (h : tag s x = some i) :
    x = zfNat i.val := by
  unfold tag at h
  split at h
  next hx => exact Option.some.inj h ▸ (index_cases hx).choose_spec
  contradiction

private theorem tag_some_of_mem {x : ZFSet.{u}} (h : x ∈ zfNat s) :
    ∃ i, tag s x = some i := by
  exact ⟨(index_cases h).choose, dite_eq_left h⟩

private def pick (s : ℕ) (a : ZFSet.{u}) (w : Fin b → Fin k → Bool) (i : Fin b) :
    Option (Leaf s k) := (tag s (apply a (zfNat i.val))).map fun j ↦ (j, w i)

private theorem pick_eq {w : Fin b → Fin k → Bool} {i : Fin b} {e : Leaf s k}
    (h : pick s a w i = some e) : apply a (zfNat i.val) = zfNat e.1.val ∧ w i = e.2 := by
  unfold pick at h
  cases he : tag s (apply a (zfNat i.val)) with
  | none => rw [he] at h; contradiction
  | some j =>
    rw [he] at h
    obtain rfl : (j, w i) = e := Option.some.inj h
    exact ⟨tag_some he, rfl⟩

private theorem paths {f : Fin s → ZFSet.{u}} {B : Leaf s k → ZFSet.{u}}
    (h : Pieces V f B) (hr : ZFSet.IsFunc (zfNat b) (sacksP V) r)
    (hfit : Fits (zfNat s) (zfNat b) (zfNat k) a (zfFinSeq s (glue B)) r) :
    ∃ w : Fin b → Fin k → Bool, ∀ i : Fin b, ∀ j : Fin s,
      apply a (zfNat i.val) = zfNat j.val →
      sacksBranch (f j) k (w i) ∈ apply r (zfNat i.val) ∧
      subtreeAt (apply r (zfNat i.val)) (sacksBranch (f j) k (w i)) ⊆ B (j, w i) := by
  have aux (i : Fin b) : ∃ w : Fin k → Bool, ∀ j : Fin s,
      apply a (zfNat i.val) = zfNat j.val →
      sacksBranch (f j) k w ∈ apply r (zfNat i.val) ∧
      subtreeAt (apply r (zfNat i.val)) (sacksBranch (f j) k w) ⊆ B (j, w) := by
    by_cases hi : apply a (zfNat i.val) ∈ zfNat s
    · obtain ⟨j, he⟩ := index_cases hi
      have hsub := (hfit _ (index_mem i) hi).1
      rw [he, tuple_apply] at hsub
      obtain ⟨w, hw⟩ := h.cone (mem_sacksP.mp (apply_mem_codomain hr (index_mem i))) hsub
      refine ⟨w, fun j' he' ↦ ?_⟩
      obtain rfl : j = j' := Fin.ext (zfNat_injective (he.symm.trans he'))
      exact hw
    exact ⟨fun _ ↦ false, fun j he ↦ (hi (he.symm ▸ index_mem j)).elim⟩
  choose w hw using aux
  exact ⟨w, hw⟩

private theorem handles_glue {f : Fin s → ZFSet.{u}} {B : Leaf s k → ZFSet.{u}}
    (h : Pieces V f B)
    (hd : ∀ w : Fin b → Fin k → Bool, Separate (pick s a w) →
      ∃ d ∈ D, Meets J (fun i : Fin b ↦ apply q (zfNat i.val)) (pick s a w) B d) :
    Handles V J (zfNat s) (zfNat b) D q a (zfNat k) (zfFinSeq s (glue B)) := by
  intro r _ hr hfit
  obtain ⟨w, hw⟩ := paths h hr hfit
  have hsep : Separate (pick s a w) := by
    intro i j e hi hj
    obtain ⟨hi, hwi⟩ := pick_eq hi
    obtain ⟨hj, hwj⟩ := pick_eq hj
    by_contra hij
    have hne : zfNat.{u} i.val ≠ zfNat j.val := fun h ↦ hij (Fin.ext (zfNat_injective h))
    have hh := (hfit _ (index_mem i) (hi.symm ▸ index_mem e.1)).2 _ (index_mem j) hne
      (hi.trans hj.symm)
    have hm := (hw i e.1 hi).1
    have hm' := (hw j e.1 hj).1
    rw [hwi] at hm
    rw [hwj] at hm'
    exact ZFSet.mem_irrefl _ (branch_length (h.tree e.1) e.2 (hh _ hm hm'))
  obtain ⟨d, hd, hm⟩ := hd w hsep
  refine ⟨d, hd, fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  constructor
  · intro h'
    apply (hm i).1
    simp only [pick, tag, dite_eq_right h', Option.map_none]
  intro h'
  obtain ⟨j, hj⟩ := tag_some_of_mem h'
  obtain ⟨he, hsub⟩ := hw i j (tag_some hj)
  have hp : pick s a w i = some (j, w i) := by simp [pick, hj]
  exact ⟨_, he, fun _ hx ↦ (hm i).2 _ hp (hsub hx)⟩

/-- A single mixed request can be satisfied at any fusion level. -/
theorem Predense.handle (h : Predense J m D) (hJ : Forest V J)
    (hl : l ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega) (hq : ZFSet.IsFunc m J q)
    (a : ZFSet.{u}) (hp : ZFSet.IsFunc l J p) (k : ℕ) :
    ∃ r, ZFSet.IsFunc l J r ∧ Keep V l (zfNat k) r p ∧ Handles V J l m D q a (zfNat k) r := by
  obtain ⟨s, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨f, hf, rfl⟩ := tuple_cases hp
  obtain ⟨B, hb, hsub, h⟩ := h.narrow
    (fun i : Fin b ↦ apply_mem_codomain hq (index_mem i)) (pick s a (k := k) (b := b))
    (fun e ↦ hJ.leaf hf e)
  have pieces : Pieces V f B := ⟨fun _ ↦ hJ.tree (hf _), fun _ ↦ hJ.tree (hb _), hsub⟩
  exact ⟨_, tuple_func (hJ.glue hb), pieces.keep_tuple, handles_glue pieces h⟩

end TopologyByExample.Forcing.CaptureVertices
