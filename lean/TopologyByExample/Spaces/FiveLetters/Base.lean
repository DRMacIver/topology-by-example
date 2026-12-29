/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Image
public import TopologyByExample.Spaces.FiveLetters.Natural
public import TopologyByExample.Spaces.Octagon.Rotation
public import Mathlib.Algebra.Group.Equiv.Opposite

/-!
# Pulling the five letters back to the octagon

The double is a retract of the octagon, even after imposing invariance
under its half-turn on the retraction. The representation pulled back
through the retraction still realises the two required permutations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Equiv Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWOctagon CWOctagon.Bridge

/-- Remember the second coordinate and forget copy numbers in the book. -/
def project : C(Octagon, Double) :=
  desc (collect inner) (family outer) (forget.comp .snd) (collect fun _ ↦ .snd)
    ((collect fun _ ↦ (ContinuousMap.snd : C(Surface × Double, Double))).comp .snd)
    (fun a ↦ (forget_side a.1 a.2.2).symm) (fun _ ↦ rfl)

/-- A section of the projection onto the double. -/
def includeDouble : C(Double, Octagon) :=
  (first _ _).comp ((ContinuousMap.const _ polePoint).prodMk (side (false, false)))

theorem project_include (x : Double) : project (includeDouble x) = x :=
  forget_side (false, false) x

theorem forget_other (z : Book) : forget (bookOther z) = forget z := by
  rcases z with x | ⟨i, x⟩ | ⟨t, i, x⟩
  · rfl
  · rfl
  rw [bookOther_mid]
  unfold forget
  erw [Hub.reindex_mid]

theorem project_turn (z : Octagon) : project (Octagon.turn z) = project z := by
  rcases z with ⟨x, y⟩ | ⟨i, w⟩ | ⟨t, i, x, w⟩
  · exact forget_other y
  · rfl
  rw [Octagon.turn_mid]
  rfl

/-- Basepoint of the octagon. -/
def base : Octagon := includeDouble origin

theorem project_base : project base = origin := rfl

/-- Join the two basepoints inside one fibre of the projection. -/
def joining : Path base (Octagon.turn base) :=
  (PathConnectedSpace.somePath polePoint (Surface.tau polePoint)).map
    ((first (collect inner) (family outer)).comp
      ((ContinuousMap.id Surface).prodMk (.const _ (left polePoint)))).continuous

theorem project_joining (t : I) : project (joining t) = origin := rfl

/-- The group acting on the path cover of the octagon. -/
abbrev BaseGroup := Loops base

/-- The induced homomorphism of deck groups. -/
def remember : BaseGroup →* Loops origin := (FundamentalGroup.map project base).op

theorem remember_onto : Surjective remember := by
  rintro ⟨⟨z⟩⟩
  refine Quotient.inductionOn z fun p ↦ ?_
  have h : (p.map includeDouble.continuous).map project.continuous = p :=
    Path.ext (funext fun t ↦ project_include (p t))
  refine ⟨MulOpposite.op (FundamentalGroup.fromPath ⟦p.map includeDouble.continuous⟧), ?_⟩
  exact congrArg (fun q : Path origin origin ↦
    MulOpposite.op (FundamentalGroup.fromPath ⟦q⟧)) h

/-- The five-letter representation on the deck group of the octagon. -/
def action : BaseGroup →* Perm Letter :=
  representation.comp ((MulEquiv.inv' _).symm.toMonoidHom.comp remember)

theorem action_rich : Rich action := by
  have h (g : FundamentalGroup Double origin) : ∃ k, action k = representation g := by
    obtain ⟨k, hk⟩ := remember_onto (MulEquiv.inv' _ g)
    exact ⟨k, by
      simp only [action, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, hk,
        MulEquiv.symm_apply_apply]⟩
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩⟩ := rich
  rw [Rich, ← ha, ← hb]
  exact ⟨h _, h _⟩

end TopologyByExample.FiveLetters
