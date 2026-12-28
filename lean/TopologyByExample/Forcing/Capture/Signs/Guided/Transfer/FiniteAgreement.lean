/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.RationalSeries
public import TopologyByExample.Forcing.Capture.Signs.Projections.Oscillation

/-!
# Comparing two readings with a common rational approximation

Only finitely many labels need to agree. On these labels carry the
approximation to the common alphabet and compare each polynomial
with it there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

variable {α ι κ : Type*} {u v : ι ↪ κ} {f g : Series ι} {d : ℕ} {C ε : ℝ}

theorem carry_sub (u : ι ↪ κ) (f g : Series ι) :
    carry u (fun a ↦ f a - g a) = fun a ↦ carry u f a - carry u g a := by
  funext a
  by_cases h : a ∈ Set.range (Finset.map u)
  · obtain ⟨a, rfl⟩ := h
    simp only [carry_map]
  simp only [carry_zero u _ h, sub_self]

/-- Agreement on variables occurring with nonzero coefficient suffices. -/
theorem carry_of_agree (h : ∀ a, f a ≠ 0 → ∀ i ∈ a, u i = v i) : carry u f = carry v f := by
  have e (a) (ha : f a ≠ 0) : Finset.map u a = Finset.map v a := by
    ext i
    simp only [Finset.mem_map]
    exact exists_congr fun b ↦ and_congr_right fun hb ↦ by rw [h a ha b hb]
  refine carry_ext ?_ (fun a ha ↦ ⟨a, e a ha⟩) (fun a ha ↦ ⟨a, e a ha⟩)
  intro a b hab
  by_cases ha : f a = 0
  · by_cases hb : f b = 0
    · exact ha.trans hb.symm
    exact congrArg f (Finset.map_injective u (hab.trans (e b hb).symm))
  exact congrArg f (Finset.map_injective v ((e a ha).symm.trans hab))

/-- The absolute error remains bounded on the common alphabet. -/
theorem Trims.carry_error (h : Trims f g ε) (hw : Weight f d C) (u : ι ↪ κ) :
    Weight (fun a ↦ carry u f a - carry u g a) d ε := by
  rw [← carry_sub]
  exact Weight.carry u ⟨(hw.sub (h.weight hw)).degree, h.error⟩

variable [DecidableEq ι]

/-- The labels used in the approximation agree with the fixed reference list. -/
def Approximates (p : RationalCode ι) (u : ι ↪ κ) (ε : ℝ)
    (v : ι ↪ κ) (f : Series ι) :=
  Trims f (coefficients p) ε ∧ ∀ i ∈ p.biUnion Prod.fst, v i = u i

namespace Approximates

variable {p : RationalCode ι}

theorem close (h : Approximates p u ε v f) (hw : Weight f d C) :
    Weight (fun a ↦ carry v f a - carry u (coefficients p) a) d ε := by
  have he : carry v (coefficients p) = carry u (coefficients p) := by
    apply carry_of_agree
    intro a ha i hi
    apply h.2
    obtain ⟨b, hb, he⟩ := Finset.exists_ne_zero_of_sum_ne_zero ha
    have hba : b.1 = a := by_contra fun hn ↦ he (ite_eq_right hn)
    exact Finset.mem_biUnion.mpr ⟨b, hb, hba.symm ▸ hi⟩
  rw [← he]
  exact h.1.carry_error hw v

/-- The diameter is at most twice the approximation error. -/
theorem oscillation {v : α → ι ↪ κ} {F : α → Series ι} (hw : ∀ a, Weight (F a) d C)
    (p : RationalCode ι) (u : ι ↪ κ) :
    Oscillation (fun a ↦ carry (v a) (F a)) d (ε + ε)
      (fun a ↦ Approximates p u ε (v a) (F a)) := by
  intro x hx y hy
  simpa only [sub_sub_sub_cancel_right] using (hy.close (hw y)).sub (hx.close (hw x))

end Approximates

end TopologyByExample.Forcing.CaptureSmall.Walsh
