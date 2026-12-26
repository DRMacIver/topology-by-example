/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Models.RawProjection

/-!
# The exam after deleting repeated labels

Take the first occurrences in the projected list. Use the induced
map on finite sets of positions for the output coefficients. This
restores injectivity and realizes the polynomial projection at every
parameter where the upper weight bounds hold eventually.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.ExamCodes

open TransitiveModel Capture.Trace CaptureEvents CaptureFrame CaptureTraces
open ForcingPoset Filter Germ Program Language Walsh

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
  {X S T R A F U V A' F' : ZFSet.{u}} {r : ℕ}
  {g : BoundedLatticeHom Q.completion P.completion}
  {p : GermMap g T R} {c : ExamCodes Q X S T A F}

/-- The two stages of coding a projection. The raw codes are kept to
compare the labels themselves between cuts. -/
structure Projected (c : ExamCodes Q X S T A F) (p : GermMap g T R) (r : ℕ)
    (U V A' F' : ZFSet.{u}) : Prop extends c.RawProjection p r U V where
  /-- A Borel family of exams with injective bases. -/
  output : ExamCodes P X S R A' F'
  /-- Its variables are the first occurrences on the projected lists. -/
  index : ∀ x : P.Generics, ∀ t ∈ S, ∀ i,
    seq (eval S A' x.val) t i = seq (eval S U x.val) t (retain (seq (eval S U x.val) t) i)
  /-- The positions in the monomials are changed accordingly. -/
  coeff : ∀ x : P.Generics, ∀ t ∈ S, ∀ n s, examRow P S F' t r x n s =
    examRow P S V t r x n (s.image (retain (seq (eval S U x.val) t)))

/-- Deleting repetitions gives the required projected exam. -/
theorem RawProjection.first (h : c.RawProjection p r U V)
    (b : Base M.carrier X S) (hs : Sections M.carrier X)
    (hsec : ∀ y : P.Generics, Sections (M.extend _ y.property).carrier X)
    (hc : Changed P S (tests M.carrier X S) chooseFirst r U V A' F') :
    c.Projected p r U V A' F' := by
  have he := hc.result b hs hsec h.labels h.table
  refine ⟨h, ⟨hc.array b hs hsec h.labels h.table, ?_, hc.named b hs hsec h.labels h.table⟩,
    fun x ↦ (he x).index, fun x _ ht n s ↦ (he x).coeff ht r n s⟩
  intro x t ht i j hij
  apply (h.selected _ ht x).indices.1
  exact ((he x).index _ ht i).symm.trans (hij.trans ((he x).index _ ht j))

/-- The interpreted output has the projected coefficients on actual variable labels. -/
theorem Projected.projection (h : c.Projected p r U V A' F') {t} (ht : t ∈ S)
    (x : P.Generics) {d : ℕ} {C : ℝ}
    (hw : ∀ n, ∀ᶠ y in germFilter g x, Weight (examRow Q S F t r y n) d C) :
    Nonempty (Projection p x (c.list ht) (examRow Q S F t r)
      (h.output.list ht x) (examRow P S F' t r x)) :=
  (h.selected _ ht x).projection (h.index x _ ht) (h.coeff x _ ht) hw

end TopologyByExample.Forcing.CaptureSmall.ExamCodes
