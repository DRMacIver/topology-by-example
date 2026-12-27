/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Forward
public import TopologyByExample.Theorems.CellLike.FiniteFamily
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.SetTheory.Cardinal.Order

/-!
# Transgression comparison in both directions

The forward direction computes a basis for the total space. When the
total space is acyclic and all simple generators of the fibre are
transgressive, the converse proves that their transgressions freely
generate the cohomology of the base as a polynomial algebra. The choice
of a tie-breaking order disappears from both conclusions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J K : Type*} {V : Family X I} {L : Lifts C V}

theorem order_for_degree (g : K → ℕ) : ∃ _ : LinearOrder K, Monotone g := by
  obtain ⟨o, _⟩ := exists_wellFoundedLT K
  let t : K → ℕ ×ₗ K := fun i ↦ toLex (g i, i)
  have ht : Injective t := fun _ _ h ↦ congrArg (fun x ↦ (ofLex x).2) h
  refine ⟨LinearOrder.lift' t ht, ?_⟩
  exact fun i j e ↦ Prod.Lex.monotone_fst (t i) (t j) e

namespace Transgressive

variable (T : Transgressive C K) (U : Family B J)

/-- Classes of base factors times classes of surviving extensions give a basis. -/
theorem total_basis (hL : L.Closed) (hF : (T.attached V).LocallyFinite)
    (hV : (T.attached V).Basis) (hU : (T.extended U).Basis) :
    ((U.pull f).times L.classes).Basis := by
  obtain ⟨o, hT⟩ := order_for_degree T.deg
  exact T.forward U hT hL hF hV hU

theorem fibre_unit_degree :
    (T.attached (Family.unit X)).deg (∅, ()) = 0 := by
  change T.fibre.simple.deg ∅ + 0 = 0
  rw [Family.simple_deg_empty, add_zero]

theorem base_unit_degree :
    (T.extended (Family.unit B)).deg ((), 0) = 0 := by
  change 0 + T.base.powers.deg 0 = 0
  rw [Family.powers_deg_zero, add_zero]

theorem all_targets [LinearOrder K] (hT : Monotone T.deg) (n : ℕ) :
    (T.compatible (Family.unit B) (Lifts.unit C) hT (Lifts.unit_closed C)).resolution.AllTargets
      (n + 1) := by
  rintro ⟨⟨⟨⟩, m⟩, s, ⟨⟩⟩ hd hw
  by_contra hn
  have he := (T.free_iff (Family.unit B) (Family.unit X)
    (z := (((), m), s, ()))).mp ⟨Resolution.no_last_source _ hd hw, hn⟩
  obtain ⟨rfl, rfl⟩ := he
  exact Nat.succ_ne_zero n (hw.symm.trans T.base_unit_degree)

/-- The converse comparison. Every monomial in the transgressions occurs
exactly once in a homogeneous vector-space basis of the base. -/
theorem polynomial (hs : ScalarZero B) (hc : PositiveAcyclic E) (hF : T.fibre.LocallyFinite)
    (hV : T.fibre.simple.Basis) : T.base.powers.Basis := by
  obtain ⟨o, hT⟩ := order_for_degree T.deg
  let g := T.compatible (Family.unit B) (Lifts.unit C) hT (Lifts.unit_closed C)
  have hi : (T.lifts (Lifts.unit C)).b (∅, ()) = unitCo E := T.lifts_empty (Lifts.unit C) ()
  apply Family.unit_times
  exact g.adapted.base_basis hV.times_unit (hF.simple.times (Family.unit_finite X))
    (i := ⟨_, T.fibre_unit_degree⟩) hi hc (T.all_targets hT)
    (Family.powers_basis_zero hs fun k ↦ Nat.succ_pos (T.deg k))

end Transgressive

end TopologyByExample.CellLike
