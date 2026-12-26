/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Maximal

/-!
# Maximal families of closed tests on one level

Fix one reference cone. A finite collection has to admit a common
tuple densely above the reference node. The reference prefix will
be substituted when consulting the family at other nodes.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

variable {F H J C d e v w : ZFSet.{u}}

/-- The fibre at a node, restricted to legal tuples. -/
def fibre (W F t : ZFSet.{u}) :=
  ZFSet.sep (fun z ↦ ZFSet.pair t z ∈ F) (D.tuples W)

/-- A fibre in the model. -/
theorem fibre_mem (hw : W ∈ V) (hf : F ∈ V) (ht : t ∈ V) : D.fibre W F t ∈ V :=
  sep_mem_of_definable (by zfdef) (funsIn_mem hw D.names)

/-- Persistence of positive answers above the reference node. -/
def Increasing (W b F : ZFSet.{u}) :=
  ∀ t ∈ D.T, b ⊆ t → ∀ s ∈ D.T, t ⊆ s →
    ∀ x ∈ D.tuples W, ZFSet.pair t x ∈ F → ZFSet.pair s x ∈ F

/-- Closure of the fibres above the reference node. -/
def Sealed (W b F : ZFSet.{u}) :=
  ∀ t ∈ D.T, b ⊆ t → D.Closed W (D.tuples W) (D.fibre W F t)

/-- All admissible tests. -/
def tests (W b : ZFSet.{u}) :=
  ZFSet.sep (fun F ↦ D.Increasing W b F ∧ D.Sealed W b F)
    (powersetIn V (ZFSet.prod D.T (D.tuples W)))

/-- A tuple passes all tests in J. -/
def Passes (J t z : ZFSet.{u}) := ∀ F ∈ J, ZFSet.pair t z ∈ F

/-- Densely there is a common tuple. -/
def Frequent (W b J : ZFSet.{u}) :=
  ∀ t ∈ D.T, b ⊆ t → ∃ d ∈ D.T, t ⊆ d ∧ ∃ z ∈ D.tuples W, Passes J d z

/-- The maximality required at one level. -/
structure Full (W b H : ZFSet.{u}) : Prop where
  /-- The family lies in the model. -/
  mem : H ∈ V
  /-- All members are closed tests. -/
  sub : H ⊆ D.tests W b
  /-- Finite subfamilies admit tuples densely. -/
  safe : Centered.Safe V (D.tests W b) (D.Frequent W b) H
  /-- Maximality among these families. -/
  max : ∀ F ∈ D.tests W b, Centered.Safe V (D.tests W b) (D.Frequent W b) (insert F H) → F ∈ H

/-- Testing sequential closure fibre by fibre. -/
theorem sealed_def (hw : W ∈ V) (hb : b ∈ V) : Definable1 V (D.Sealed W b) := by
  have ht := D.tree
  have hy := funsIn_mem hw D.names
  have hf : D.strings W ∈ V := funsIn_mem omega_mem hy
  have hi : Indices.pool V ∈ V := Indices.pool_mem
  unfold Sealed Closed EventuallyIn fibre
  simp only [ZFSet.mem_sep]
  zfdef [D.def_joint hw, Deck.def_apply (V := V)]
  all_goals exact fun _ ha _ hb ↦ apply_mem ha hb

/-- The space of admissible tests is internal. -/
theorem tests_mem (hw : W ∈ V) (hb : b ∈ V) : D.tests W b ∈ V := by
  have ht := D.tree
  have hy : D.tuples W ∈ V := funsIn_mem hw D.names
  exact sep_mem_of_definable (by unfold Increasing; zfdef [D.sealed_def hw hb])
    (powersetIn_mem (prod_mem ht hy))

/-- A centred family extends to a maximal one. -/
theorem full_exists (hw : W ∈ V) (hb : b ∈ V) (hx : X ∈ V) (hs : X ⊆ D.tests W b)
    (hc : Centered.Safe V (D.tests W b) (D.Frequent W b) X) :
    ∃ H, X ⊆ H ∧ D.Full W b H := by
  have ht := D.tree
  have hy : D.tuples W ∈ V := funsIn_mem hw D.names
  have hd : Definable1 V (D.Frequent W b) := by unfold Frequent Passes; zfdef
  obtain ⟨H, hh, hxh, hsub, hsafe, hmax⟩ := Centered.extend (D.tests_mem hw hb) hx hs hd hc
  exact ⟨H, hxh, hh, hsub, hsafe, hmax⟩

/-- Joint membership in a family also persists. -/
theorem passes_up (hh : H ⊆ D.tests W b) (ht : t ∈ D.T) (hbt : b ⊆ t)
    (hs : s ∈ D.T) (hts : t ⊆ s) (hx : x ∈ D.tuples W) (hp : Passes H t x) :
    Passes H s x := fun F hf ↦
  (ZFSet.mem_sep.mp (hh hf)).2.1 t ht hbt s hs hts x hx (hp F hf)

/-- The same persistence stated for fibres. -/
theorem fibre_up (hi : D.Increasing W b F) (ht : t ∈ D.T) (hbt : b ⊆ t)
    (hs : s ∈ D.T) (hts : t ⊆ s) : D.fibre W F t ⊆ D.fibre W F s := by
  intro x hx
  obtain ⟨hx, h⟩ := ZFSet.mem_sep.mp hx
  exact ZFSet.mem_sep.mpr ⟨hx, hi t ht hbt s hs hts x hx h⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
