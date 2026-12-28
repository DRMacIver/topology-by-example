/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Cap
public import TopologyByExample.Theorems.MaltsevCompact.K.BottRange
public import TopologyByExample.Theorems.MaltsevCompact.K.BottInjective

/-!
# Bott classes in scalar line coordinates

Any complex line identified with the complex numbers has an equivariant
one-point compactification isomorphic to the Bott sphere. We transport
the line Bott calculation along these coordinate identifications.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {G : Type} [Group G] {X Y Z : Base G}

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V] [FiniteDimensional ℂ V]

/-- Identify a compactified scalar line with the Bott sphere. -/
def lineUp (X : Base G) (χ : G →* Circle) (e : V ≃L[ℂ] ℂ) :
    Base.Map (X.prod (cap χ V)) (X.prod (sphere χ)) where
  toFun t := (t.1, e.toHomeomorph.onePointCongr t.2)
  cont := continuous_id.prodMap e.toHomeomorph.onePointCongr.continuous
  equiv := by
    rintro g ⟨x,v⟩
    refine Prod.ext rfl ?_
    induction (show OnePoint V from v) using OnePoint.rec with
    | infty => rfl
    | coe v => exact congrArg OnePoint.some (map_smul e (χ g : ℂ) v)

/-- Inverse to the coordinate identification. -/
def lineDown (X : Base G) (χ : G →* Circle) (e : V ≃L[ℂ] ℂ) :
    Base.Map (X.prod (sphere χ)) (X.prod (cap χ V)) where
  toFun t := (t.1, e.toHomeomorph.onePointCongr.symm t.2)
  cont := continuous_id.prodMap e.toHomeomorph.onePointCongr.symm.continuous
  equiv := by
    rintro g ⟨x,v⟩
    refine Prod.ext rfl ?_
    induction (show OnePoint ℂ from v) using OnePoint.rec with
    | infty => rfl
    | coe v => exact congrArg OnePoint.some (map_smul e.symm (χ g : ℂ) v)

/-- The line Bott class on a compactified scalar representation. -/
def bottCap (χ : G →* Circle) (e : V ≃L[ℂ] ℂ) : K₀ X →+ K₀ (X.prod (cap χ V)) :=
  (pull (lineUp X χ e)).comp (bott χ)

variable (χ : G →* Circle) (e : V ≃L[ℂ] ℂ)

theorem pull_bottCap (f : Base.Map Y X) (a : K₀ X) :
    pull (f.across (cap χ V)) (bottCap χ e a) = bottCap χ e (pull f a) := by
  rw [bottCap, bottCap, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, ← pull_comp,
    ← pull_bott, ← pull_comp]
  rfl

theorem lineUp_infinity :
    (lineUp X χ e).comp (infinity X χ V) = north X χ :=
  Base.Map.ext fun x ↦ (north_apply x).symm

theorem lineUp_origin :
    (lineUp X χ e).comp (origin X χ V) = south X χ :=
  Base.Map.ext fun x ↦ by
    rw [south_apply]
    exact Prod.ext rfl (congrArg OnePoint.some (map_zero e))

theorem lineDown_up : (lineDown X χ e).comp (lineUp X χ e) = Base.ident _ :=
  Base.Map.ext fun t ↦ Prod.ext rfl (e.toHomeomorph.onePointCongr.symm_apply_apply t.2)

theorem lineUp_down : (lineUp X χ e).comp (lineDown X χ e) = Base.ident _ :=
  Base.Map.ext fun t ↦ Prod.ext rfl (e.toHomeomorph.onePointCongr.apply_symm_apply t.2)

theorem infinity_bottCap (a : K₀ X) : pull (infinity X χ V) (bottCap χ e a) = 0 := by
  rw [bottCap, AddMonoidHom.comp_apply, ← pull_comp, lineUp_infinity, north_bott]

theorem origin_bottCap (a : K₀ X) :
    pull (origin X χ V) (bottCap χ e a) = a - twist χ a := by
  rw [bottCap, AddMonoidHom.comp_apply, ← pull_comp, lineUp_origin, south_bott]

theorem bottCap_injective (X : Base G) : Injective (bottCap χ e (X := X)) := by
  intro a b h
  have q := congrArg (pull (lineDown X χ e)) h
  rw [bottCap, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, ← pull_comp, ← pull_comp,
    lineUp_down, pull_ident, pull_ident] at q
  exact bott_injective χ X q

theorem bottCap_range (q : K₀ (X.prod (cap χ V))) (h : pull (infinity X χ V) q = 0) :
    ∃ a, q = bottCap χ e a := by
  have hq : pull (north X χ) (pull (lineDown X χ e) q) = 0 := by
    rw [← lineUp_infinity χ e, pull_comp, ← pull_comp (lineDown X χ e), lineDown_up, pull_ident]
    exact h
  obtain ⟨a,ha⟩ := (bott_range _).mpr hq
  refine ⟨a, ?_⟩
  rw [bottCap, AddMonoidHom.comp_apply, ← ha, ← pull_comp, lineDown_up, pull_ident]

end TopologyByExample.MaltsevCompact.K
