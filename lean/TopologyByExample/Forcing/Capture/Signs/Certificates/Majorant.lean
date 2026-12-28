/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Cylinder
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Energy
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic.Positivity

/-!
# The energy of a prescribed sign pattern

Consider letters of a finite alphabet, each carrying a list of labels. The
energy controls all correlations of a sign pattern with multiplicative
observations of these letters. The energy polynomial has bounded norm and
degree. If individual labels occur rarely, its coefficients are small.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

variable {ι α β γ : Type*} [DecidableEq ι] [Fintype ι] [Fintype α] [DecidableEq γ]
  {r : ℕ} (s : Finset β) (x : α → β → ι) (e : β → Bool)
  (m : Mass α) (h : (Fin r → α) → γ)

/-- Whether two lists of labels have a common label. -/
def touches (s : Finset β) (x : α → β → ι) (a b : α) : Prop :=
  ∃ i : s, ∃ j : s, x a i = x b j

omit [Fintype ι] [Fintype α] in
theorem error_flip {a b : α} (hn : ¬ touches s x a b) (i : β) (hi : i ∈ s) (z : ι → Bool) :
    error s (x b) e (flip (x a i) z) = error s (x b) e z := by
  have hh (j : β) (hj : j ∈ s) : x b j ≠ x a i :=
    fun he ↦ hn ⟨⟨i, hi⟩, ⟨j, hj⟩, he.symm⟩
  rw [error, error, mask_unchanged hh]

omit [Fintype α] in
theorem vanishes (hx : ∀ a, Set.InjOn (x a) s) (r : ℕ) :
    Mass.Vanishes (fair ι) (fun z a ↦ error s (x a) e z) (touches s x) r := by
  intro a b ha hb
  obtain ⟨i, hi⟩ := not_forall.mp hb
  let f (z : ι → Bool) :=
    (∏ j ∈ Finset.univ.erase i, error s (x (a j)) e z) *
      ∏ j, error s (x (b j)) e z
  have he (z) : Mass.onSample (fun c ↦ error s (x c) e z) a *
      Mass.onSample (fun c ↦ error s (x c) e z) b = error s (x (a i)) e z * f z := by
    unfold f Mass.onSample
    rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i), mul_assoc]
  simp_rw [he]
  apply avg_error_mul e (hx (a i))
  intro k hk z
  unfold f
  refine congrArg₂ (· * ·) (Finset.prod_congr rfl ?_) (Finset.prod_congr rfl ?_)
  · exact fun j hj ↦ error_flip s x e
      (fun ht ↦ ha ⟨i, j, (Finset.mem_erase.mp hj).1.symm, ht⟩) _ hk _
  · exact fun j _ ↦ error_flip s x e (fun ht ↦ hi ⟨j, ht⟩) _ hk _

/-- Energy as a function of the assignment of signs. -/
def majorant (z : ι → Bool) :=
  m.energy h fun a ↦ error s (x a) e z

theorem limited_majorant :
    Limited (majorant s x e m h) (r * s.card + r * s.card) (2 ^ r * 2 ^ r) := by
  have hh (a : Fin r → α) : Limited
      (fun z ↦ Mass.onSample (fun c ↦ error s (x c) e z) a) (r * s.card) (2 ^ r) := by
    simpa only [Mass.onSample, Finset.card_univ, Fintype.card_fin] using
      Limited.prod Finset.univ (fun j z ↦ error s (x (a j)) e z) (fun _ _ ↦ limited_error _ _ _)
  exact Limited.avg ((m.sample r).couple h) (F := fun p z ↦
    Mass.onSample (fun c ↦ error s (x c) e z) p.1 *
      Mass.onSample (fun c ↦ error s (x c) e z) p.2)
    (fun p ↦ (hh p.1).mul (hh p.2))

omit [DecidableEq ι] [Fintype ι] in
theorem avg_touches {c : ℝ} (hb : ∀ i ∈ s, ∀ y, m.avg (fun a ↦ bit (x a i = y)) ≤ c)
    (b : α) :
    m.avg (fun a ↦ bit (touches s x a b)) ≤ s.card * (s.card * c) := by
  have hh (i : s) : m.avg (fun a ↦ bit (∃ j : s, x a i = x b j)) ≤ Fintype.card s * c :=
    m.avg_exists (fun a (j : s) ↦ x a i = x b j) (fun _ ↦ hb _ i.property _)
  simpa only [touches, Fintype.card_coe] using
    m.avg_exists (fun a (i : s) ↦ ∃ j : s, x a i = x b j) hh

theorem coeff_majorant [Fintype γ] {c : ℝ} (hx : ∀ a, Set.InjOn (x a) s) (hc : 0 ≤ c)
    (hb : ∀ i ∈ s, ∀ y, m.avg (fun a ↦ bit (x a i = y)) ≤ c) (a : Finset ι) :
    |coeff (majorant s x e m h) a| ≤
      r * (r * (s.card * (s.card * c))) + Fintype.card γ * (r * (s.card * (s.card * c))) ^ r := by
  refine (abs_coeff_le _ _).trans ?_
  have hpos (z) : 0 ≤ majorant s x e m h z := m.energy_nonneg _ _
  simp_rw [abs_of_nonneg (hpos _)]
  exact m.avg_energy_le h (fair ι) (fun z a ↦ error s (x a) e z)
    (by positivity) (avg_touches s x m hb)
    (fun z a ↦ abs_error s (x a) e z) (vanishes s x e hx r)

end Walsh

end TopologyByExample.Forcing.CaptureSmall
