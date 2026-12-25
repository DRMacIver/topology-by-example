/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.Boolean.Tower.Labels
public import TopologyByExample.Forcing.Boolean.ChangeGround.Truth

/-!
# Comparing columns by inclusion

Give the distinguished label and any inactive label a full column.
Inclusion always orders the columns. When the names denote a forcing
preorder the columns are its principal downsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace OrderNames

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (A : OrderNames P)
  {G : Set ZFSet.{u}} (hg : IsGeneric P G)

/-- The column is full for the weakest and inactive conditions. -/
def column (X R o x q : ZFSet.{u}) : Prop :=
  x = o ∨ x ∉ X ∨ ZFSet.pair q x ∈ R

/-- The two columns are compared over the candidate carrier. -/
def included (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∀ q ∈ ρ 2, column (ρ 2) (ρ 3) (ρ 4) (ρ 0) q → column (ρ 2) (ρ 3) (ρ 4) (ρ 1) q

theorem pure_included : PureDelta0 included.{u} :=
  PureDelta0.ball 2 (((PureDelta0.eq 1 5).or
    ((PureDelta0.mem 1 3).not.or (PureDelta0.pair_mem 0 1 4))).imp
    ((PureDelta0.eq 2 5).or ((PureDelta0.mem 2 3).not.or (PureDelta0.pair_mem 0 2 4))))

/-- One fixed formula for all comparisons. -/
def test := pure_included.{u}.exists_formula.choose

/-- Boolean value of a comparison, independent of the eventual generic. -/
def value (x y : A.labels.Label) : P.completion :=
  P.truthValue test.{u} (A.env_mem x y)

theorem mem_value {p : ZFSet.{u}} (x y : A.labels.Label) :
    p ∈ P.openCode (A.value x y).val ↔
      Forces P test.{u} p (A.env (A.labels.val x) (A.labels.val y)) := by
  rw [value, P.openCode_truthValue, P.mem_truthCode]

/-- The column read at the given generic filter. -/
def read (G : Set ZFSet.{u}) (a q : ZFSet.{u}) : Prop :=
  column (val G A.X) (val G A.R) (val G A.o) (val G a) q

theorem point_value (x y : A.labels.Label) :
    hg.point (A.value x y) ↔
      ∀ q ∈ val G A.X, A.read G (A.labels.val x) q → A.read G (A.labels.val y) q := by
  rw [value, P.point_truthValue test.{u} _ (A.env_name x y) hg]
  exact pure_included.{u}.exists_formula.choose_spec.2 (M.extend P hg).carrier trans
    (val G ∘ A.env (A.labels.val x) (A.labels.val y))
    fun i => ⟨_, A.env_mem x y i, A.env_name x y i, rfl⟩

/-- The Boolean-valued preorder from the columns. -/
def step : Preparation.Step A.labels.Label P.completion where
  rel := A.value
  refl x := ForcingPoset.eq_of_point fun G h => by rw [A.point_value h, map_top]; simp
  weakest x := ForcingPoset.eq_of_point fun G h => by
    rw [A.point_value h, map_top]
    exact iff_of_true (fun _ _ _ => .inl rfl) trivial
  trans x y z := ForcingPoset.le_iff_point.mpr fun G h => by
    rw [map_inf, A.point_value h, A.point_value h, A.point_value h]
    exact fun k q hq t => k.2 q hq (k.1 q hq t)

end OrderNames

end TopologyByExample.Forcing
