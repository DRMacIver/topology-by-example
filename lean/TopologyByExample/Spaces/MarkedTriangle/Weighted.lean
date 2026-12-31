/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.FibreCard
public import TopologyByExample.Spaces.MarkedTriangle.Diagonal
import Mathlib.Tactic.Ring

/-!
# A stabilizer-weighted trace formula

Group the terms of the trace on kernel orbits according to their
full group orbits. The diagonal terms agree over each such orbit.
Clearing denominators gives an integral formula with weights
inversely proportional to the stabilizer orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open MulAction

namespace TopologyByExample.TriangleGroups.Dual.OrbitCover

open OrbitLefschetz

variable {N G A S I : Type} [Group N] [Group G] [Group A] (Q : OrbitCover N G A)
  [MulAction N S] [MulAction G S] [Finite (Orbits N S)] [Fintype I]
  (π : Projection G S I) (h : Q.Acts S)
  {a : G ≃* G} (ha : ∀ g, Q.label (a g) = Q.label g)
  {F : Module.End ℤ (Ch S)} (hf : Twists a F)

include h ha hf

theorem trace_fibres :
    traceOrbit N F = ∑ i, (Nat.card (Q.Fibre π h i) : ℤ) *
      coeff N (F (atom (π.lift i))) (π.lift i) := by
  classical
  let _ := Fintype.ofFinite (Orbits N S)
  rw [traceOrbit, finsum_eq_sum_of_fintype, ← Fintype.sum_fiberwise (Q.base π h)]
  apply Finset.sum_congr rfl
  intro i _
  let T (x : S) := coeff N (F (atom x)) x
  change ∑ q : Q.Fibre π h i, descend N (F (atom q.val.out)) q.val = _ * T (π.lift i)
  have eq (q : Q.Fibre π h i) : descend N (F (atom q.val.out)) q.val = T (π.lift i) := by
    have e : T q.val.out = descend N (F (atom q.val.out)) q.val :=
      DFunLike.congr_arg (descend N (F (atom q.val.out))) (Quotient.out_eq _)
    rw [← e]
    obtain ⟨g, hg⟩ := Q.translate π h i q
    rw [← hg]
    exact Q.diagonal h ha hf g _
  simp only [eq, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, Nat.card_eq_fintype_card]

theorem weighted [IsCancelSMul N S] (d : ℤ) (w : I → ℤ)
    (hw : ∀ i, (Nat.card (stabilizer G (π.lift i)) : ℤ) * w i = d) :
    d * traceOrbit N F = (Nat.card A : ℤ) * ∑ i, w i *
      coeff N (F (atom (π.lift i))) (π.lift i) := by
  rw [Q.trace_fibres π h ha hf, Finset.mul_sum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  have he : (Nat.card (Q.Fibre π h i) : ℤ) * Nat.card (stabilizer G (π.lift i)) =
      Nat.card A := by exact_mod_cast Q.fibre_card π h i
  rw [← hw i, ← he]
  ring

end TopologyByExample.TriangleGroups.Dual.OrbitCover
