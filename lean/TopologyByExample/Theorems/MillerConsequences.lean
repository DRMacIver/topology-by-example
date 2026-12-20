/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerProduct
public import TopologyByExample.Theorems.MengerProduct
import TopologyByExample.Theorems.LeafBundle006
import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Data.Fintype.EquivFin

/-!
# Menger productivity and finite products under the Miller principles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

open TopologicalSpace

namespace SelectionPrinciples

/-- The three principles imply Menger productivity for separable
metrizable spaces. -/
theorem mengerProductive_of_miller
    (h : MillerPrinciples) : CoverGames.MengerProductive := by
  intro X Y _ _ _ _ _ _ hx hy
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  exact menger_product_of_miller h.1 h.2.1 h.2.2 hx hy

end SelectionPrinciples

namespace CoverGames.MengerProductive

private theorem pi_fin (hp : MengerProductive) (n : ℕ)
    (X : Fin n → Type) [∀ i, TopologicalSpace (X i)] [∀ i, MetrizableSpace (X i)]
    (h : ∀ i, Wins .point .fin .sequence (X i)) :
    Wins .point .fin .sequence (∀ i, X i) := by
  induction n with
  | zero => exact SatX3.wins_of_countable
  | succ n ih =>
    have ht := ih (fun i ↦ X i.succ) (fun i ↦ h i.succ)
    refine SatX3.wins_of_surjective
      (f := fun p : X 0 × (∀ j : Fin n, X j.succ) ↦ Fin.cons (α := X) p.1 p.2)
      ?_ ?_ (hp.product (h 0) ht)
    · exact Continuous.finCons (A := X) continuous_fst continuous_snd
    exact fun v ↦ ⟨(v 0, Fin.tail v), Fin.cons_self_tail v⟩

/-- Under binary productivity, every finite product of metrizable
Menger spaces is Menger. -/
theorem pi (hp : MengerProductive) {ι : Type} [Finite ι] {X : ι → Type}
    [∀ i, TopologicalSpace (X i)] [∀ i, MetrizableSpace (X i)]
    (h : ∀ i, Wins .point .fin .sequence (X i)) :
    Wins .point .fin .sequence (∀ i, X i) := by
  let _ : Fintype ι := Fintype.ofFinite _
  let e := (Fintype.equivFin ι).symm
  let f := Homeomorph.piCongrLeft (Y := X) e
  exact SatX3.wins_of_surjective f.continuous f.surjective
    (pi_fin hp _ (fun i ↦ X (e i)) (fun i ↦ h (e i)))

end CoverGames.MengerProductive

end TopologyByExample
