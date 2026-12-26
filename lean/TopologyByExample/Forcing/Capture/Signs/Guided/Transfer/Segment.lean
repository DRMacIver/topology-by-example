/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternGeneric
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Transfers

/-!
# Pure upper bounds on a segment

A property of values at two cuts can be tested by eventual inequalities
over the earlier prefix and the assigned tail. If the two inequalities
have open codes, this is equivalent to transfer of those codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel CaptureEvents ForcingPoset Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j k f s T t E F : ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j} {K : C.Iter f k}

/-- A segment with pure answers at a specified pattern. -/
structure Segment (I : C.Iter f i) (J : C.Iter f j) (s : ZFSet.{u}) : Prop where
  sub : i ⊆ j
  pattern : C.Pattern i s
  sound : C.Sound f j
  answers : Answers I J

namespace Segment

variable (a : Segment I J s)

/-- The initial augmented point with the given assignment. -/
abbrev point (x : I.poset.Generics) : I.augmented.Generics :=
  a.pattern.point (a.sound.cut a.sub) x

/-- The pure filter of possible upper points at one initial prefix. -/
abbrev filter (x : I.poset.Generics) := germFilter (a.answers.pureHom a.sub) (a.point x)

/-- Transfer of one specified upper bound. -/
def Upper (u : I.augmented.Generics → ℝ) (v : J.augmented.Generics → ℝ) (b : ℝ) :=
  ∀ x : I.poset.Generics, (∀ᶠ y in a.filter x, v y ≤ b) → u (a.point x) ≤ b

/-- Transfer at a fixed pattern is equivalent to an eventual inequality. -/
theorem upper_iff {u : I.augmented.Generics → ℝ} {v : J.augmented.Generics → ℝ} {b : ℝ}
    (hT : T ∈ M.carrier) (ht : t ∈ T)
    (he : Code I.augmented T E) (hf : Code J.augmented T F)
    (hu : ∀ x, Happens E x.val t ↔ u x ≤ b)
    (hv : ∀ y, Happens F y.val t ↔ v y ≤ b) :
    a.Upper u v b ↔ Transfers I J s E F t := by
  have hh (x : I.poset.Generics) :
      (∀ᶠ y in a.filter x, v y ≤ b) ↔ J.Witness i x.val s F t := by
    simp_rw [← hv]
    exact a.answers.eventually_pattern a.sub a.pattern (a.sound.cut a.sub) x hT ht hf
  have he' (x : I.poset.Generics) : I.Seen s E x.val t ↔ u (a.point x) ≤ b :=
    (I.seen_joint x.property a.pattern (a.sound.cut a.sub) (trans hT ht) he).trans
      (hu (a.point x))
  exact ⟨fun h G hg hw ↦ (he' ⟨G, hg⟩).mpr (h _ ((hh ⟨G, hg⟩).mpr hw)),
    fun h x hx ↦ (he' x).mp (h _ x.property ((hh x).mp hx))⟩

/-- The same assertion with an actual matching upper condition. -/
theorem of_matching {u : I.augmented.Generics → ℝ} {v : J.augmented.Generics → ℝ} {b : ℝ}
    (h : a.Upper u v b) (x : I.poset.Generics)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hf : Code J.augmented T F)
    (hv : ∀ y, Happens F y.val t → v y ≤ b) (hw : J.Witness i x.val s F t) :
    u (a.point x) ≤ b :=
  h x (((a.answers.eventually_pattern a.sub a.pattern (a.sound.cut a.sub) x hT ht hf).mpr hw).mono
    hv)

end Segment

end TopologyByExample.Forcing.CaptureIteration.Plan
