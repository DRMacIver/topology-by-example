/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.LiftedMap
public import TopologyByExample.Theorems.OrbitLefschetz.Number
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The Lefschetz formula from an equivariant free resolution

A chain map of a finite orbit model with the same twist as a lift
of a self-map computes its Lefschetz number. The cover need not be
compact. No cellular form of the self-map is required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

open Lefschetz (Simplex)
open CWComplexes CWComplexes.CyclicChains

variable {G X U : Type} [Group G] [TopologicalSpace X] [TopologicalSpace U]
  [MulAction G U] [ContinuousConstSMul G U] [ContractibleSpace U] {p : U → X}
  (hp : IsQuotientCoveringMap p G) {φ : G →* G} (L : C(U, U))
  (he : ∀ (g : G) z, L (g • z) = φ g • L z)
  (f : C(X, X)) (hf : ∀ z, p (L z) = f (p z))

variable [CompactSpace X] [CWComplexSpace X]

include hp he hf in
/-- Compute the Lefschetz number on any finite free orbit model of
the group acting on a contractible cover. -/
theorem formula (R : Resolution G) [∀ n, Finite (R.C n)] (T : Lift R R φ)
    (N : ℕ) (hb : ∀ n, N < n → IsEmpty (R.C n)) :
    Lefschetz.number f = alternating T.down N := by
  obtain ⟨i⟩ := Lift.exists_map R (singular hp)
  obtain ⟨q⟩ := Lift.exists_map (singular hp) R
  refine number_via_model (d := R.δ) i.down q.down ?_ ?_ ?_ f T.down ?_ N hb
  · intro n z
    exact (DFunLike.congr_fun (singular_boundary hp n) _).symm.trans (i.chain n z)
  · intro n z
    exact (q.chain n z).trans (congrArg (q.down n)
      (DFunLike.congr_fun (singular_boundary hp n) z))
  · have h := (i.comp q).related (Lift.identity (singular hp))
    have hd : (singular hp).δ = concreteBoundary ℚ X := funext (singular_boundary hp)
    have hi : (i.comp q).down = fun n ↦ (i.down n).comp (q.down n) :=
      funext (Lift.down_comp i q)
    have hj : (Lift.identity (singular hp)).down = fun _ ↦ LinearMap.id :=
      funext Lift.down_id
    rw [hi, hj, hd] at h
    exact h
  · have h := T.related (q.comp ((lifted hp L he).comp i))
    have heq : (q.comp ((lifted hp L he).comp i)).down =
        fun n ↦ (q.down n).comp ((concreteMapChain ℚ f n).comp (i.down n)) := by
      funext n
      rw [Lift.down_comp, Lift.down_comp, lifted_down hp L he f hf]
      rfl
    rw [heq] at h
    exact h

assert_standard_axioms formula

end TopologyByExample.OrbitLefschetz
