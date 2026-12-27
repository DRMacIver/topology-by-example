/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.ParameterQueries

/-!
# Uniform descriptions of arguments at a successor level

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr Record

variable {L A B : Type} [LinearOrder L]

/-- The parameter coordinates of a top record can be read off from earlier
markers. Its tag is fixed as the assignment varies. -/
structure AtLevel (a : A → L) (k : Tag) (p : List (A → Record L)) (x : A → Record L) :
    Prop where
  level : ∀ i, (x i).level = a i
  tag : ∀ i, (x i).tag = k
  args : ∀ i, values p i = (x i).args.map mark

/-- A variable is either an earlier individual or a record on the current
level with assigned tag and coordinates. -/
inductive Described (a : A → L) (v : List (A → Record L)) (x : A → Record L) : Prop
  | earlier (mem : x ∈ v) (lt : ∀ i, x i < mark (a i))
  | top {k p} (sub : p ⊆ v) (data : AtLevel a k p x)

variable {a : A → L} {v p : List (A → Record L)} {x y : A → Record L} {k : Tag}

theorem AtLevel.reindex (h : AtLevel a k p x) (g : B → A) :
    AtLevel (a ∘ g) k (p.map (· ∘ g)) (x ∘ g) :=
  ⟨fun _ ↦ h.level _, fun _ ↦ h.tag _, fun _ ↦ (values_map _ _ _).trans (h.args _)⟩

theorem Described.lift (h : Described a v x) {g : B → A} {u} (e : Extends v g u) :
    Described (a ∘ g) u (x ∘ g) := by
  cases h with
  | earlier hx ht => exact .earlier (e.mem hx) fun _ ↦ ht _
  | top hp hd => exact .top (e.sub hp) (hd.reindex _)

theorem AtLevel.shape (h : AtLevel a k p x) (i : A) :
    Inside (Iio (a i)) (x i).args :=
  fun j hj ↦ WithBot.coe_lt_coe.mp (((x i).valid j hj).trans_eq (h.level _))

theorem AtLevel.eq_make (h : AtLevel a k p x) (i : A) :
    x i = make (a i) k (x i).args (h.shape i) := Record.ext (h.level _) (h.tag _) rfl

theorem AtLevel.not_lt (h : AtLevel a k p x) (i : A) : ¬ x i < mark (a i) :=
  fun he ↦ (lt_mark_iff.mp he).ne (h.level i)

theorem AtLevel.above (h : AtLevel a k p x) (i : A) {y} (hy : y < mark (a i)) :
    y < x i := hy.trans_le (le_of_not_gt (h.not_lt i))

theorem AtLevel.points (h : AtLevel a k p x) (i : A) :
    (x i).points = mark (a i) :: values p i := by
  rw [h.args, Record.points, coords, h.level]
  rfl

theorem AtLevel.arity (h : AtLevel a k p x) (i : A) : (x i).args.length = p.length := by
  simpa [values] using congrArg List.length (h.args i).symm

theorem AtLevel.staged (h : AtLevel a k p x) (i : A) : Staged (x i) :=
  fun he ↦ WithBot.coe_ne_bot ((h.level i).symm.trans he)

theorem atLevel_mark (a : A → L) : AtLevel a firstTag [] (mark ∘ a) :=
  ⟨fun _ ↦ rfl, fun _ ↦ rfl, fun _ ↦ rfl⟩

variable [WellFoundedLT L] {f : Table L}

theorem AtLevel.value (h : AtLevel a k p x) (hf : Complete f) (i : A) :
    (f (x i)).value = meaning f (a i) k (x i).args :=
  congrArg (fun t ↦ (f t).value) (h.eq_make i) |>.trans
    (congrArg Cell.value (hf.row _ _ _ _))

theorem AtLevel.answer (h : AtLevel a k p x) (hf : Complete f) (i : A) :
    (f (x i)).answer = test (prior f (a i)) k (x i).args :=
  congrArg (fun t ↦ (f t).answer) (h.eq_make i) |>.trans
    (congrArg Cell.answer (hf.row _ _ _ _))

end TopologyByExample.Approachability
