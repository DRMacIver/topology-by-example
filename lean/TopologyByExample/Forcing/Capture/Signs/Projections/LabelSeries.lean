/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.LabelSubstitution
public import TopologyByExample.Forcing.Capture.Signs.Projections.PolynomialProjection

/-!
# Projection on the common set of labels

Extend both polynomials by zero outside their respective lists of
variables. Tightness shows coefficientwise convergence even at a
monomial not represented in the output. In the same substitution a
fixed series on the old alphabet converges to itself. In particular
the distance in total weight to any such series cannot increase.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter Topology ForcingPoset

/-- Every label occurring with nonzero coefficient belongs to the given alphabet. -/
def OnAlphabet (S : ZFSet.{u}) (g : Series ZFSet.{u}) :=
  ∀ a, g a ≠ 0 → ∀ z ∈ a, z ∈ S

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {S T : ZFSet.{u}}
  {f : BoundedLatticeHom Q.completion P.completion}
  {A : GermMap f S T} {x : P.Generics} {v : Q.Generics → ℕ ↪ ZFSet.{u}}
  {σ : Q.Generics → ℕ → ℕ} {u : ℕ ↪ ZFSet.{u}} {g : Series ZFSet.{u}}
  {F : Q.Generics → ℕ → Series ℕ} {G : ℕ → Series ℕ} {d e n : ℕ} {C ε : ℝ}

theorem OnAlphabet.carry_of_mem {w : ℕ ↪ ZFSet.{u}} (hw : ∀ i, w i ∈ S) (F : Series ℕ) :
    OnAlphabet S (carry w F) := by
  intro a ha z hz
  by_cases h : a ∈ Set.range (Finset.map w)
  · obtain ⟨a, rfl⟩ := h
    obtain ⟨i, -, rfl⟩ := Finset.mem_map.mp hz
    exact hw _
  exact (ha (carry_zero _ _ h)).elim

/-- A constant series on old labels is its own limit under the full substitution. -/
theorem Representatives.projects_fixed (h : Representatives A x v σ u) (hs : S ∈ M.carrier)
    (hg : Weight g d C) (ho : OnAlphabet S g) :
    Projects (germFilter f x) h.substitute (fun _ ↦ g) g := by
  intro a
  by_cases ha : g a = 0
  · rw [ha, Metric.tendsto_nhds]
    intro ε he
    have hl := hg.large_finite he
    have hh := hl.eventually_all.mpr fun b hb ↦
      have hn : g b ≠ 0 := abs_pos.mp (he.trans_le hb)
      have hne : a ≠ b := fun e ↦ hn (e ▸ ha)
      ((h.separates hs).ne _ _ hne).and (h.substitute_fixed hs (ho b hn))
    filter_upwards [hh] with y hy
    rw [Real.dist_eq, sub_zero]
    refine lt_of_not_ge fun hle ↦ ?_
    obtain ⟨hn, heq⟩ := hy _ hle
    exact hn heq.symm
  exact tendsto_const_nhds.congr' <|
    (h.substitute_fixed hs (ho _ ha)).mono fun _ he ↦ congrArg g he.symm

namespace Projection

variable (h : Projection A x v F u G)

/-- Coefficients transported to the actual labels converge on every monomial. -/
theorem projects_carry (hs : S ∈ M.carrier) (n : ℕ) :
    Projects (germFilter f x) h.reps.substitute
      (fun y ↦ carry (v y) (F y n)) (carry u (G n)) := by
  intro a
  by_cases ha : a ∈ Set.range (Finset.map u)
  · obtain ⟨a, rfl⟩ := ha
    simp only [h.reps.substitute_map, carry_map]
    exact h.projects n a
  rw [carry_zero u _ ha, Metric.tendsto_nhds]
  intro ε he
  obtain ⟨s, ht⟩ := h.tight n ε he
  have hh := s.finite_toSet.eventually_all.mpr fun b _ ↦
    h.reps.avoids hs (a := b) (b := a) fun e ↦ ha ⟨_, e⟩
  filter_upwards [ht, hh] with y hy hne
  rw [Real.dist_eq, sub_zero, h.reps.substitute_other y ha]
  by_cases e : a ∈ Set.range (Finset.map (v y))
  · obtain ⟨a, rfl⟩ := e
    rw [carry_map]
    refine lt_of_not_ge fun hle ↦ ?_
    obtain ⟨b, hb, he'⟩ := hy a hle
    exact hne b hb (congrArg (Finset.map (v y)) he')
  rwa [carry_zero _ _ e, abs_zero]

include h in
/-- Distance in total weight to an old series cannot increase. -/
theorem close (hs : S ∈ M.carrier) (hg : Weight g d C) (ho : OnAlphabet S g)
    (he : ∀ᶠ y in germFilter f x,
      Weight (fun a ↦ carry (v y) (F y n) a - g a) e ε) :
    Weight (fun a ↦ carry u (G n) a - g a) e ε := by
  have hp : Projects (germFilter f x) h.reps.substitute
      (fun y a ↦ carry (v y) (F y n) a - g a) (fun a ↦ carry u (G n) a - g a) :=
    fun a ↦ (h.projects_carry hs n a).sub (h.reps.projects_fixed hs hg ho a)
  exact hp.weight (h.reps.separates hs) he

end Projection

end TopologyByExample.Forcing.CaptureSmall.Walsh
