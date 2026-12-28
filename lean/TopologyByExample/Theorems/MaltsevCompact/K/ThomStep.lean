/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.SmashLift
public import TopologyByExample.Theorems.MaltsevCompact.K.BottCap

/-!
# Adjoining a line to a compactified scalar representation

If the compactifying vector space is split as a direct sum of another
representation and one character line, its reduced group is obtained by
one application of line Bott.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {G : Type} [Group G] {X Y Z : Base G}

variable {V W U : Type}
  [NormedAddCommGroup U] [NormedSpace ℂ U] [FiniteDimensional ℂ U]
  [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]
  [NormedAddCommGroup W] [NormedSpace ℂ W] [FiniteDimensional ℂ W]
  {χ : G →* Circle}

/-- Collapse the axes involving one new character line. -/
def step (X : Base G) (χ : G →* Circle) (e : (V × U) ≃L[ℂ] W) :
    Base.Map ((X.prod (cap χ V)).prod (cap χ U)) (X.prod (cap χ W)) :=
  Smash.collapse X χ e

namespace Step

variable (e : (V × U) ≃L[ℂ] W)
  {b b' : K₀ (X.prod (cap χ W))} {c : K₀ (X.prod (cap χ V))}

theorem unique (h : pull (step X χ e) b = pull (step X χ e) b') : b = b' :=
  (Smash.axes X χ e).injective h

variable (j : U ≃L[ℂ] ℂ)

theorem at_infinity (h : pull (step X χ e) b = bottCap χ j c) :
    pull (infinity X χ W) b = 0 := by
  have hr := Smash.pull_right e b
  unfold step at h
  rw [h, Smash.right, infinity_bottCap] at hr
  have hq := congrArg (pull (origin X χ V)) hr.symm
  rw [map_zero, ← pull_comp, show ((X.fst (cap χ V)).comp
    (origin X χ V)) = Base.ident X from rfl, pull_ident] at hq
  exact hq

theorem at_origin (h : pull (step X χ e) b = bottCap χ j c) :
    pull (origin X χ W) b = pull (origin X χ V) c - twist χ (pull (origin X χ V) c) := by
  unfold step at h
  rw [← Smash.pull_zero e, h, origin_bottCap, map_sub, pull_twist]

theorem exists_class [Finite G] (h : pull (infinity X χ V) c = 0) :
    ∃ b, pull (step X χ e) b = bottCap χ j c := by
  have hl : pull (Smash.left X χ V U) (bottCap χ j c) = 0 := by
    rw [Smash.left, pull_bottCap, h, map_zero]
  have hr : pull (Smash.right X χ V U) (bottCap χ j c) = 0 := by
    rw [Smash.right, infinity_bottCap]
  obtain ⟨b,he,-⟩ := Smash.lift e hl hr
  exact ⟨b,he⟩

theorem range (hb : pull (infinity X χ W) b = 0) :
    ∃ c, pull (step X χ e) b = bottCap χ j c ∧ pull (infinity X χ V) c = 0 := by
  let q := pull (step X χ e) b
  have hr : pull (infinity (X.prod (cap χ V)) χ U) q = 0 := by
    exact (Smash.pull_right e b).trans (by rw [hb, map_zero])
  obtain ⟨c,hc⟩ := bottCap_range χ j q hr
  have hl : pull (Smash.left X χ V U) q = 0 :=
    (Smash.pull_left e b).trans (by rw [hb, map_zero])
  rw [hc, Smash.left, pull_bottCap] at hl
  exact ⟨c,hc,bottCap_injective χ j X (hl.trans (map_zero _).symm)⟩

theorem pull_base (h : pull (step X χ e) b = bottCap χ j c) (f : Base.Map Y X) :
    pull (step Y χ e) (pull (f.across (cap χ W)) b) =
      bottCap χ j (pull (f.across (cap χ V)) c) := by
  have q := congrArg (pull ((f.across (cap χ V)).across (cap χ U))) h
  rw [← pull_comp, pull_bottCap] at q
  rw [← pull_comp]
  exact q

end Step

end TopologyByExample.MaltsevCompact.K
