/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Effects
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Demanding the effects after the tree

A single first-order statement in the extension by the candidate
order says that the marked tree stays Souslin and forces the effect.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel TreePoset StageChoice ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K N α β θ x y z A B f : ZFSet.{u}}
  {t s r w : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}


variable {T L g : ZFSet.{u}} {φ ψ : ZFFormula}

/-- Exactly one tree tag. -/
def Marked (x T : ZFSet.{u}) := ∀ U, ZFSet.pair ∅ U ∈ x ↔ U = T

/-- The order relation of the tree. -/
def TreeOrderAt (V : Set ZFSet.{u}) (T L : ZFSet.{u}) :=
  ∀ z ∈ V, z ∈ L ↔ ∃ s ∈ T, ∃ t ∈ T, z = ZFSet.pair s t ∧ t ⊆ s

/-- The demand made of each candidate order. -/
def Action (ψ : ZFFormula) (V : Set ZFSet.{u}) [TransitiveModel V] (_g x : ZFSet.{u}) :=
  ∀ T ∈ V, ZFSet.pair ∅ T ∈ x → IsBinarySouslinTreeIn V T ∧
    ∃ L ∈ V, TreeOrderAt V T L ∧ Mandate ψ V T L x

/-- The demand has one formula in all transitive models. -/
theorem action_formula (ψ : ZFFormula) : ∃ φ, Interprets.{u} φ (Action ψ) := by
  apply interprets
  unfold Action TreeOrderAt
  udef [mandate ψ]
  exact uniform_tree

/-- The prescribed relation is the actual tree order. -/
theorem order_iff (ht : T ∈ V) (hs : IsBinarySouslinTreeIn V T) (hl : L ∈ V) :
    TreeOrderAt V T L ↔ L = (b3SouslinTreePoset T ht hs).le := by
  let A := b3SouslinTreePoset T ht hs
  have h (z) : z ∈ A.le ↔ ∃ s ∈ T, ∃ t ∈ T, z = ZFSet.pair s t ∧ t ⊆ s := by
    simp only [A, b3SouslinTreePoset]
    rw [ZFSet.mem_sep]
    refine ⟨And.right, ?_⟩
    rintro ⟨s, hs, t, ht, rfl, h⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, s, hs, t, ht, rfl, h⟩
  refine ⟨fun hh ↦ ZFSet.ext fun z ↦ ⟨fun hz ↦ (h z).mpr ((hh _ (trans hl hz)).mp hz),
    fun hz ↦ (hh _ (trans A.le_mem hz)).mpr ((h z).mp hz)⟩, ?_⟩
  rintro rfl z _
  exact h z

/-- Mathematical interpretation of the response in the intermediate model. -/
theorem action_iff (M : CTM.{u}) (hψ : Interprets.{u} ψ Effect) (ht : T ∈ M.carrier)
    (hx : x ∈ M.carrier) (hm : Marked x T) :
    Action ψ M.carrier g x ↔ ∃ hs : IsBinarySouslinTreeIn M.carrier T,
      ∀ H, ∀ hh : IsGeneric (b3SouslinTreePoset T ht hs) H,
        Effect (M.extend _ hh).carrier (genericSet (b3SouslinTreePoset T ht hs) H) x := by
  constructor
  · intro ha
    obtain ⟨hs, L, hl, ho, hd⟩ := ha T ht ((hm T).mpr rfl)
    obtain rfl := (order_iff ht hs hl).mp ho
    exact ⟨hs, (mandate_iff (b3SouslinTreePoset T ht hs) rfl hψ hx).mp hd⟩
  rintro ⟨hs, h⟩ U _ hu
  obtain rfl := (hm U).mp hu
  let Q := b3SouslinTreePoset U ht hs
  exact ⟨hs, _, Q.le_mem, (order_iff ht hs Q.le_mem).mpr rfl,
    (mandate_iff Q rfl hψ hx).mpr h⟩

/-- For a marked argument, it suffices to check the one designated effect. -/
theorem effect_of (hm : Marked x T) (h : flag x → Positive V g x T)
    (h' : ¬ flag x → Scattered V g x T) : Effect V g x := by
  intro U _ hu
  rw [(hm U).mp hu]
  exact ⟨h, h'⟩

end TopologyByExample.Forcing.TightIteration
