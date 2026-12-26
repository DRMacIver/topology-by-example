/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.FilterLimits
public import TopologyByExample.Forcing.Capture.Signs.Small.RatioLimit

/-!
# Projecting a bounded coefficient by its rational cuts

Each comparison with a rational has a Boolean value. Its image tells
whether the comparison holds eventually. The resulting real coefficient
is canonical, and composition of the Boolean maps gives the same real
as taking two successive limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Walsh

open Filter Topology Language ForcingPoset

/-- Eventual lower cuts determine any existing limit, even if the
comparison at the limiting value is undecided. -/
theorem ratioLimit_of_tendsto {α : Type*} {D : Filter α} [D.NeBot] {F : α → ℝ} {r : ℝ}
    (h : Tendsto F D (𝓝 r)) : ratioLimit D F = r := by
  obtain ⟨s, -, hs⟩ := between.mp (sub_one_lt r)
  obtain ⟨t, ht, -⟩ := between.mp (lt_add_one r)
  have hb : Bounded (fun q ↦ ∀ᶠ x in D, fraction q < F x) :=
    ⟨⟨s, h.eventually_const_lt hs⟩, t, fun _ hq ↦
      (ge_of_tendsto h (hq.mono fun _ he ↦ he.le)).trans_lt ht⟩
  refine le_antisymm (le_of_not_gt fun hl ↦ ?_) (le_of_not_gt fun hl ↦ ?_)
  · obtain ⟨q, hq, hq'⟩ := between.mp hl
    obtain ⟨-, p, hp, hp'⟩ := ((amount_lt _ q).mp hq').resolve_right fun h ↦ h.1 hb
    exact (hq.trans hp').not_ge (ge_of_tendsto h (hp.mono fun _ he ↦ he.le))
  obtain ⟨q, hq, hq'⟩ := between.mp hl
  obtain ⟨p, hp, hp'⟩ := between.mp hq'
  exact hq.not_ge ((amount_lt _ q).mpr
    (.inl ⟨hb, p, h.eventually_const_lt hp', hp⟩)).le

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier}
  {f : BoundedLatticeHom Q.completion P.completion}
  {g : BoundedLatticeHom R.completion Q.completion} {C : ℝ}

/-- Each rational cut of the function has a Boolean value. -/
def HasCuts (F : Q.Generics → ℝ) : Prop :=
  ∀ q, ∃ a : Q.completion, ∀ y : Q.Generics, y.property.point a ↔ fraction q < F y

/-- Read the coefficient through a finite Boolean homomorphism. -/
def scalar (f : BoundedLatticeHom Q.completion P.completion) (F : Q.Generics → ℝ)
    (x : P.Generics) : ℝ :=
  ratioLimit (Q.truthFilter (x.property.point.comp f)) F

theorem HasCuts.tendsto {F : Q.Generics → ℝ} (h : HasCuts F) (x : P.Generics)
    (hb : ∀ᶠ y in Q.truthFilter (x.property.point.comp f), |F y| ≤ C) :
    Tendsto F (Q.truthFilter (x.property.point.comp f)) (𝓝 (scalar f F x)) := by
  apply ratioLimit_spec hb
  intro q
  obtain ⟨_, ha⟩ := h q
  exact truthFilter_decides ha

/-- The comparison events give an absolute bound on the resulting coefficient. -/
theorem HasCuts.bound {F : Q.Generics → ℝ} (h : HasCuts F) (x : P.Generics)
    (hb : ∀ᶠ y in Q.truthFilter (x.property.point.comp f), |F y| ≤ C) :
    |scalar f F x| ≤ C :=
  le_of_tendsto (h.tendsto x hb).abs hb

/-- A second projection needs no new measurability assumption on the
intermediate real. -/
theorem HasCuts.comp {F : R.Generics → ℝ} (h : HasCuts F) (x : P.Generics)
    (hb : ∀ᶠ z in R.truthFilter (x.property.point.comp (f.comp g)), |F z| ≤ C) :
    scalar f (scalar g F) x = scalar (f.comp g) F x := by
  have he := h.tendsto (f := f.comp g) x hb
  rw [← BoundedLatticeHom.comp_assoc] at hb he
  have hk := eventually_comp (b := x.property.point.comp f) (f := g)
    (R := fun z ↦ |F z| ≤ C) hb
  have ht := tendsto_truthFilter_comp (F := F) (G := scalar g F)
    (b := x.property.point.comp f) (f := g) he
    (hk.mono fun y hy ↦ h.tendsto (f := g) y hy)
  exact ratioLimit_of_tendsto ht

end TopologyByExample.Forcing.CaptureSmall.Walsh
