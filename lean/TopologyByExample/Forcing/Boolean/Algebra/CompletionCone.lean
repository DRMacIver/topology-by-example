/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Algebra.SmallCompletion
public import TopologyByExample.Forcing.Boolean.Algebra.ConeEmbedding

/-!
# Sending the original forcing into any presentation of its completion

An isomorphism of the completion with a small Boolean algebra gives a
dense complete embedding into the coded positive cone. In particular,
forcing in the small presentation agrees with the original forcing for
statements about ground parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open OrderDual

namespace BooleanForcing

variable {P : ForcingPoset (Set.univ : Set ZFSet.{u})} {B : Type u}
    [CompleteBooleanAlgebra B] (e : P.Values ≃o B)

/-- The image of a condition in the chosen Boolean algebra. -/
def presented (p : P.P) : Positive B :=
  ⟨e (RO.principal (P.cond _ p.property)), fun h =>
    RO.principal_ne_bot _ (e.injective (h.trans (map_bot e).symm))⟩

/-- Strengthening a condition decreases its Boolean value. -/
theorem presented_mono {p q} (hp : p ∈ P.P) (hq : q ∈ P.P) (h : P.Le p q) :
    val (presented e ⟨p, hp⟩) ≤ val (presented e ⟨q, hq⟩) :=
  e.monotone (RO.principal_mono h)

/-- A common positive lower bound implies compatibility in the original order. -/
theorem presented_compat {p q} (hp : p ∈ P.P) (hq : q ∈ P.P)
    (h : val (presented e ⟨p, hp⟩) ⊓ val (presented e ⟨q, hq⟩) ≠ ⊥) :
    P.Compat p q := by
  have he : RO.principal (P.cond p hp) ⊓ RO.principal (P.cond q hq) ≠ ⊥ := by
    intro he
    apply h
    change e _ ⊓ e _ = ⊥
    rw [← map_inf, he, map_bot]
  obtain ⟨r, hrp, hrq⟩ := RO.inf_principal_ne_bot.mp he
  exact ⟨_, (ofDual r).property, hrp, hrq⟩

/-- Every positive element lies above the value of some condition. -/
theorem presented_dense (b : Positive B) :
    ∃ p : P.P, val (presented e p) ≤ val b := by
  have hn : e.symm (val b) ≠ ⊥ :=
    fun h => val_ne_bot b (e.symm.injective (h.trans (map_bot e.symm).symm))
  obtain ⟨p, hp⟩ := RO.ne_bot_iff.mp hn
  refine ⟨ofDual p, ?_⟩
  exact (e.monotone (RO.principal_le_iff.mpr hp)).trans_eq (e.apply_symm_apply _)

variable [Nontrivial B]

/-- The weakest condition represents the greatest element of the algebra. -/
theorem presented_one : presented e ⟨P.one, P.one_mem_P⟩ = ⊤ := by
  have h : RO.principal (P.cond _ P.one_mem_P) = ⊤ := by
    refine top_unique (RO.le_iff.mpr fun p _ => ?_)
    exact RO.mem_of_le (P.le_one _ (ofDual p).property) (RO.mem_principal _)
  apply val_injective
  change e _ = ⊤
  rw [h, map_top]

/-- The dense complete embedding into the positive cone of the external
completion. This uses that the ground is the full universe. -/
def presentationMap : CompleteEmbedding P (poset B) where
  fn := funGraph P.P (coneCode ∘ presented e)
  fn_mem := Set.mem_univ _
  isFunc := isFunc_funGraph (fun _ => coneCode_mem _)
  map_one := (apply_funGraph _ P.one_mem_P).trans (congrArg coneCode (presented_one e))
  mono := by
    intro p hp q hq h
    rw [apply_funGraph _ hp, apply_funGraph _ hq]
    exact coneCode_le.mpr (presented_mono e hp hq h)
  incompat := by
    intro p hp q hq h hc
    rw [apply_funGraph _ hp, apply_funGraph _ hq] at hc
    exact h (presented_compat e hp hq (coneCode_compat.mp hc))
  reduction := by
    intro q hq
    obtain ⟨b, rfl⟩ := exists_coneCode hq
    obtain ⟨p, hp⟩ := presented_dense e b
    refine ⟨p.val, p.property, fun r hr h => ?_⟩
    rw [apply_funGraph _ hr]
    exact ForcingPoset.Compat.of_le (coneCode_le.mpr ((presented_mono e hr p.property h).trans hp))

/-- The graph sends each condition to the code of its represented value. -/
theorem presentationMap_apply (p : P.P) :
    apply (presentationMap e).fn p.val = coneCode (presented e p) :=
  apply_funGraph _ p.property

/-- The graph has dense image in the coded order. -/
theorem presentationMap_dense : (presentationMap e).Dense := by
  intro q hq
  obtain ⟨b, rfl⟩ := exists_coneCode hq
  obtain ⟨p, hp⟩ := presented_dense e b
  refine ⟨p.val, p.property, ?_⟩
  rw [presentationMap_apply]
  exact coneCode_le.mpr hp

end BooleanForcing

end TopologyByExample.Forcing
