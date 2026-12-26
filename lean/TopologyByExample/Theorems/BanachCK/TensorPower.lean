/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.TensorCompact
public import TopologyByExample.Theorems.BanachCK.DualPower
public import Mathlib.Topology.Algebra.Module.Equiv.Pi

/-!
# Vectorizing isomorphisms of finite powers

A finite power represents functions on a disjoint union of copies of
the original compact space. Consequently an isomorphism of two powers
of scalar function spaces induces an isomorphism for Banach-valued
functions, even for two different powers and two different compacta.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BanachCK

/-- A continuous linear isomorphism with the square gives isomorphisms
with all positive finite powers. -/
theorem nonempty_power_equiv_of_square {V : Type*} [TopologicalSpace V] [AddCommGroup V]
    [Module ℝ V] (e : V ≃L[ℝ] (V × V)) (I : Type*) [Finite I] [Nonempty I] :
    Nonempty ((I → V) ≃L[ℝ] V) := by
  have h (n : ℕ) : Nonempty ((Fin (n + 1) → V) ≃L[ℝ] V) := by
    induction n with
    | zero => exact ⟨ContinuousLinearEquiv.funUnique (Fin 1) ℝ V⟩
    | succ n ih =>
      exact ⟨((Fin.consEquivL ℝ (fun _ : Fin (n + 2) ↦ V)).symm.trans
        ((ContinuousLinearEquiv.refl ℝ V).prodCongr ih.some)).trans e.symm⟩
  let := Fintype.ofFinite I
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Fintype.card_pos (α := I)).ne'
  exact ⟨(ContinuousLinearEquiv.piCongrLeft ℝ (fun _ ↦ V)
    (Fintype.equivFinOfCardEq hn)).trans (h n).some⟩

variable (E : Type*) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  {K L : Type*} [TopologicalSpace K] [CompactSpace K] [TopologicalSpace L] [CompactSpace L]

/-- Vectorize an isomorphism between two finite powers. -/
def vectorizePowerEquiv {I J : Type*} [Fintype I] [Fintype J]
    (e : (I → C(K, ℝ)) ≃L[ℝ] (J → C(L, ℝ))) :
    (I → C(K, E)) ≃L[ℝ] (J → C(L, E)) := by
  letI : TopologicalSpace I := ⊥
  letI : TopologicalSpace J := ⊥
  haveI := discreteTopology_bot I
  haveI := discreteTopology_bot J
  let a := (((finitePowerIsometry I K ℝ).toContinuousLinearEquiv.trans e).trans
    (finitePowerIsometry J L ℝ).toContinuousLinearEquiv.symm)
  exact (((finitePowerIsometry I K E).toContinuousLinearEquiv.symm.trans
    (vectorizeEquiv E a)).trans (finitePowerIsometry J L E).toContinuousLinearEquiv)

/-- A scalar isomorphism with the square transfers to every real Banach coefficient space. -/
def vectorizeSquareEquiv (e : C(K, ℝ) ≃L[ℝ] (C(K, ℝ) × C(K, ℝ))) :
    C(K, E) ≃L[ℝ] (C(K, E) × C(K, E)) :=
  ((ContinuousLinearEquiv.funUnique (Fin 1) ℝ C(K, E)).symm.trans
    (vectorizePowerEquiv E (((ContinuousLinearEquiv.funUnique (Fin 1) ℝ C(K, ℝ)).trans e).trans
      (ContinuousLinearEquiv.finTwoArrow ℝ _).symm))).trans (ContinuousLinearEquiv.finTwoArrow ℝ _)

end TopologyByExample.BanachCK
