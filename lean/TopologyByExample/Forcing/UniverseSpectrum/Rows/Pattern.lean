/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Basic
public import TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Rows

/-!
# Separating the variable indices of a profile

Seven truth values determine a cell in the classification of universes. Two additional
indices select the cardinal arithmetic and Souslin's hypothesis. When we code a Q-set
we need only the latter index. The lemmas below assemble the thirteen properties directly
in a specified extension, so the caller can quantify over all generics afterwards.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- The seven entries that a change of power or of Souslin's hypothesis can preserve. -/
structure Pattern where
  /-- Small splitting number. -/
  splitting : Bool
  /-- Large bounding number. -/
  bounding : Bool
  /-- Large dominating number. -/
  dominating : Bool
  /-- Large covering number of the meagre ideal. -/
  covering : Bool
  /-- Large uniformity of the meagre ideal. -/
  uniformity : Bool
  /-- Borel's conjecture. -/
  borel : Bool
  /-- Partition into `ℵ₁` closed sets. -/
  partition : Bool

namespace Pattern

/-- A profile with no uncountable Q-set. -/
def ordinary (x : Pattern) (power sh : Bool) : UniverseProfile :=
  { withTree power x.splitting x.bounding x.dominating x.covering x.uniformity x.borel
      x.partition with souslinHypothesis := sh }

/-- A profile with an uncountable Q-set. -/
def coding (x : Pattern) (sh : Bool) : UniverseProfile :=
  withQSet x.splitting x.bounding x.dominating x.covering x.uniformity x.borel x.partition sh

/-- Only the seven properties peculiar to this cell. -/
def Fits (x : Pattern) (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  (x.splitting ↔ SplittingNumberEqAleph1In M) ∧
  (x.bounding ↔ ¬ BoundingNumberEqAleph1In M) ∧
  (x.dominating ↔ ¬ DominatingNumberEqAleph1In M) ∧
  (x.covering ↔ ¬ MeagreCoveringEqAleph1In M) ∧
  (x.uniformity ↔ ¬ MeagreUniformityEqAleph1In M) ∧
  (x.borel ↔ BorelIn M) ∧ (x.partition ↔ ClosedPartitionIn M)

/-- The strict extension forces the ordinary profile with `𝔠 = ℵ₂ < 2^ℵ₁`. -/
def Raised (x : Pattern) (sh : Bool) : Prop :=
  CTM.Builds CommonGround fun N : CTM.{u} ↦
    ContinuumEqAleph2In N.carrier ∧ (x.ordinary true sh).Holds N.carrier

variable {x : Pattern} {sh power : Bool} {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The ordinary profile is automatic from the cell and the two selected indices in
the absence of uncountable Q-sets. -/
theorem Fits.ordinary (h : x.Fits V) (h0 : ¬ CHIn V)
    (hp : power ↔ ¬ PowerAleph1EqContinuumIn V) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn V)
    (hQ : ¬ ExistsQSetIn V) : (x.ordinary power sh).Holds V := by
  obtain ⟨hs, hb, hd, hc, hn, hB, hP⟩ := h
  have ht : TowerNumberEqAleph1In V := by
    by_contra h
    exact hQ (existsQSetIn_of_not_towerNumberEqAleph1In h)
  exact holds_of_cell ⟨iff_of_false Bool.false_ne_true h0, hp, hs, hb, hd, hc, hn, hB, hP⟩ hT
    (iff_of_true rfl hQ) ht rfl rfl

/-- Large power rules out an uncountable Q-set. -/
theorem Fits.raised (h : x.Fits V) (hc : ContinuumEqAleph2In V)
    (hp : ¬ PowerAleph1EqContinuumIn V) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn V) :
    (x.ordinary true sh).Holds V :=
  h.ordinary (continuumEqAleph2In_implies_not_chIn hc) (iff_of_true rfl hp) hT
    fun hQ ↦ hp hQ.powerAleph1EqContinuumIn

/-- Coding an uncountable Q-set gives both the failure of CH and `2^ℵ₁ = 𝔠`. -/
theorem Fits.coding (h : x.Fits V) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn V)
    (hQ : ExistsQSetIn V) (ht : TowerNumberEqAleph1In V) : (x.coding sh).Holds V := by
  obtain ⟨hs, hb, hd, hc, hn, hB, hP⟩ := h
  have hp := hQ.powerAleph1EqContinuumIn
  have h0 := powerAleph1EqContinuumIn_implies_not_chIn hp
  exact holds_of_cell ⟨iff_of_false Bool.false_ne_true h0,
    iff_of_false Bool.false_ne_true (not_not_intro hp), hs, hb, hd, hc, hn, hB, hP⟩ hT
    (iff_of_false Bool.false_ne_true (not_not_intro hQ)) ht rfl rfl

/-- A construction over CH that makes the continuum `ℵ₂` is a strict extension. -/
theorem Raised.of_ch (M : CTM.{u}) (P : ForcingPoset M.carrier) (hCH : CHIn M.carrier)
    (h : ∀ G (hG : IsGeneric P G), ContinuumEqAleph2In (M.extend P hG).carrier ∧
      ¬ PowerAleph1EqContinuumIn (M.extend P hG).carrier ∧
      (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) ∧
      x.Fits (M.extend P hG).carrier) :
    M.Next (fun N => ContinuumEqAleph2In N.carrier ∧ (x.ordinary true sh).Holds N.carrier) := by
  refine CTM.Next.of_change M P (fun hp ↦ continuumEqAleph2In_implies_not_chIn hp.1 hCH) ?_
  intro G hG
  obtain ⟨hc, hp, hT, hfit⟩ := h G hG
  exact ⟨hc, hfit.raised hc hp hT⟩

/-- Force a coding profile over CH. -/
theorem coding_of_ch (M : CTM.{u}) (P : ForcingPoset M.carrier) (hCH : CHIn M.carrier)
    (h : ∀ G (hG : IsGeneric P G), (sh ↔ ¬ ExistsBinarySouslinTreeIn (M.extend P hG).carrier) ∧
      ExistsQSetIn (M.extend P hG).carrier ∧ TowerNumberEqAleph1In (M.extend P hG).carrier ∧
      x.Fits (M.extend P hG).carrier) : (x.coding sh).Next M := by
  refine CTM.Next.of_change M P (fun hp ↦ Bool.false_ne_true (hp.ch.mpr hCH)) ?_
  intro G hG
  obtain ⟨hT, hQ, ht, hfit⟩ := h G hG
  exact hfit.coding hT hQ ht

end Pattern

end TopologyByExample.Forcing.UniverseProfile
