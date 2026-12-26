/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowReading
import TopologyByExample.Forcing.Boolean.Language
import TopologyByExample.Forcing.Boolean.Expressions

/-!
# A single condition bounding the whole tail of an exam

Quantify over the column index in the numerical language before
compiling the formula. A failure of a probe then gives one condition
and a strictly negative rational bound for all sufficiently late
columns, uniformly on the cone of that condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Capture.Trace CaptureIteration CaptureIteration.Plan ForcingPoset TreePoset
open CaptureSmall CaptureSmall.Language CaptureSmall.Walsh Filter

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Any true represented assertion holds throughout a cone at the point. -/
theorem ForcingPoset.HasValue.condition {R : P.Generics → Prop} (h : HasValue R)
    (x : P.Generics) (hx : R x) :
    ∃ p ∈ x.val, ∀ y : P.Generics, p ∈ y.val → R y := by
  obtain ⟨b, hb⟩ := h
  obtain ⟨p, hp, hv⟩ := (x.property.point_apply b).mp ((hb x).mpr hx)
  exact ⟨p, hp, fun y hy ↦ (hb y).mp ((y.property.point_apply b).mpr ⟨p, hy, hv⟩)⟩

namespace CaptureSmall.Program

variable {m : Language.{u}} [Numerical m] {t Z : ZFSet.{u}}

/-- The Boolean value of the assertion on the entire tail. -/
theorem tail_value (hs : Stored M.carrier m.space m.tests) (ht : t ∈ M.carrier)
    (hz : Z ∈ M.carrier) (v e : P.Name) (r k : ℕ) (q : Fraction) :
    HasValue fun x : P.Generics ↦ ∀ n, k ≤ n →
      score (v.eval x.property) (e.eval x.property) t Z r n ≤ fraction q := by
  have hv : m.Arith fun _ f i ↦ votes m f i = true := by
    simp_rw [votes_iff]
    aform
  have ha : m.Arith fun _ f (_ : ℕ) ↦ ∀ n, k ≤ n →
      value (matrix (m.realAt f 0) r n) (votes m f) ≤ fraction q := by
    apply Arith.all
    apply Arith.imp (Arith.le (Fn.const k) Simple.id.snd.fn)
    exact Scalar.le (((Scalar.realAt m 0).matrix (Fn.const r) Simple.id.snd.fn).eval
      (hv.pull Simple.id.snd)) (Scalar.of_fraction (Fn.const q))
  obtain ⟨A, hA, b, hb, he⟩ := uniform_arith hs lookup ha
  let ρ := Name.env [P.checkName hb, e, P.checkName ht, v, P.checkName hz]
  have h : Uniform.{u} fun _ _ a ↦ A (a 0) (input (a 1) (a 2) (a 3) (a 2) (a 4)) ∅ := by
    unfold input
    uform [hA.use]
  refine ⟨P.boolean ρ _ h, fun x ↦ ?_⟩
  rw [point_boolean]
  simp only [ρ, Name.env_zero, Name.env_succ, Name.eval_checkName]
  have hh := he _ (total m (input (e.eval x.property) t (v.eval x.property) t Z)) 0
  rw [exam_read, votes_input] at hh
  exact hh

namespace RowData

variable {wide : Bool} {C : Plan M.carrier wide} {i f Y : ZFSet.{u}}
  {T : RowData M} {I : C.Iter f i}

/-- The probe inequality on the given row, expressed using only scores. -/
def Passes (T : RowData M) (Z : ZFSet.{u}) (I : C.Iter f i) (x : I.augmented.Generics) :=
  ∀ ε > 0, ∃ᶠ n in atTop, -ε < T.scores Z n I x

/-- Failure of the inequality is witnessed by a single product condition. -/
theorem negative (h : T.BasisAt I Y) (hs : Stored M.carrier m.space m.tests)
    (hz : Z ∈ M.carrier) (x : I.augmented.Generics) (hx : ¬ T.Passes Z I x) :
    ∃ q, fraction q < 0 ∧ ∃ k, ∃ p ∈ x.val, ∀ y : I.augmented.Generics, p ∈ y.val →
      ∀ n, k ≤ n → T.scores Z n I y ≤ fraction q := by
  unfold Passes at hx
  obtain ⟨ε, hx⟩ := not_forall.mp hx
  obtain ⟨he, hx⟩ := not_imp.mp hx
  obtain ⟨q, hq, hq'⟩ := between.mp (neg_neg_of_pos he)
  obtain ⟨k, hk⟩ := eventually_atTop.1 (not_frequently.mp hx)
  have hv : HasValue fun y : I.augmented.Generics ↦
      ∀ n, k ≤ n → T.scores Z n I y ≤ fraction q := by
    refine (tail_value hs T.param_mem hz (h.basis.name T.space_mem)
      (h.exam.name T.space_mem) T.row k q).of_iff ?_
    intro y
    simp only [CaptureEvents.Code.eval_name]
    rfl
  exact ⟨q, hq', k, hv.condition x fun n hn ↦ (le_of_not_gt (hk n hn)).trans hq.le⟩

end RowData

end CaptureSmall.Program

end TopologyByExample.Forcing
