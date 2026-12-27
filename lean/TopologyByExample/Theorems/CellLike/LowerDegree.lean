/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Descent

/-!
# Degree and normalization of a descended primitive

The cochain formula for descent has exactly the degree one less
than the output degree. This includes words containing a top square,
where the formula used a product with a coboundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Iterated

variable {X : SSet.{0}} {a : Co X} {p : ℕ} {w : List ℕ}

theorem lower_normal (hw : Valid (p + 1) w) (ha : Normal p a) :
    Normal (degree (p + 1) w - 1) (lower w a) := by
  induction w with
  | nil => exact ha
  | cons i w ih =>
    rw [Valid] at hw
    have hv := hw.1.lower
    have h := ih hw.1
    cases i with
    | zero =>
      have h' := h.cup h.diff
      rw [lower, degree, show degree (p + 1) w + degree (p + 1) w - 0 - 1 =
        (degree (p + 1) w - 1) + (degree (p + 1) w - 1 + 1) by omega]
      exact ⟨h'.pure.on_normCo, nrm_normCo _⟩
    | succ i =>
      rw [lower, degree, show degree (p + 1) w + degree (p + 1) w - (i + 1) - 1 =
        (degree (p + 1) w - 1) + (degree (p + 1) w - 1) - i by omega]
      exact ⟨(h.pure.transgress i).on_normCo, nrm_normCo _⟩

theorem lower_trace {B E : SSet.{0}} {f : E ⟶ B} {C : Charts f X} {b : Co E}
    (h : Trace C b a) (w : List ℕ) : Trace C (lower w b) (lower w a) := by
  intro p y i
  rw [← lower_pull, h]

end Iterated

end TopologyByExample.CellLike
