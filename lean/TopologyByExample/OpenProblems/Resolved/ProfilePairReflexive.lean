/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfilePairBaire
public import TopologyByExample.OpenProblems.Resolved.ProfilePairDual
import TopologyByExample.OpenProblems.Resolved.ProfileUltraLimits
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A meagre precompact reflexive group

Evaluation gives a homeomorphism to the bidual of the Boolean word
group. For surjectivity, compose any character on the dual with our
identification of the group with the dual and use symmetry of the
pairing. For continuity, use finiteness of compact sets in the dual.

Ferrer, Hernández and Tkachenko (*On convergent sequences in dual groups*, RACSAM 114 (2020),
article 71, Theorem 3.9) gave the first category example of such a group by another method.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.SparsePairing


open SpmAndArxivSurveys

private abbrev Second := {Φ : C(Dual, Circle) //
  ∀ χ ψ η : Dual, (∀ g, η.val g = χ.val g * ψ.val g) → Φ η = Φ χ * Φ ψ}

private def ev (x : G) : Second :=
  ⟨⟨fun χ => χ.val x, (continuous_eval_const x).comp continuous_subtypeVal⟩,
    fun _ _ _ h => h x⟩

private theorem evCoord (x : G) (i) : (ev x).val (toDual (gen i)) = x.val i :=
  pairCoordinate i x

private theorem evInjective : Injective ev := by
  intro x y h
  apply Subtype.ext
  funext i
  rw [← evCoord x, h,evCoord]

private theorem evSurjective : Surjective ev := by
  intro F
  let χ : Dual := ⟨⟨F.val ∘ toDual,F.val.continuous.comp continuousDual⟩,
    fun x y => F.property _ _ _ (pairLeft x y)⟩
  obtain ⟨x,hx⟩ := toDualSurj χ
  refine ⟨x,Subtype.ext (ContinuousMap.ext fun ψ => ?_)⟩
  obtain ⟨y,rfl⟩ := toDualSurj ψ
  exact (pairSymm y x).trans (congrArg (fun f : Dual => f.val y) hx)

private noncomputable def secondEquiv : G ≃ Second :=
  Equiv.ofBijective ev ⟨evInjective,evSurjective⟩

private theorem continuousEv : Continuous ev := by
  apply Continuous.subtype_mk
  exact continuousCompact (fun _ h => dualFinite h) _ fun χ => χ.val.continuous

private theorem continuousInv : Continuous secondEquiv.symm := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  have h : (fun χ : Second => (secondEquiv.symm χ).val i) =
      (fun χ : Second => χ.val (toDual (gen i))) := by
    funext χ
    obtain ⟨x,rfl⟩ := secondEquiv.surjective χ
    rw [secondEquiv.symm_apply_apply]
    exact (evCoord _ _).symm
  change Continuous (fun χ : Second => (secondEquiv.symm χ).val i)
  rw [h]
  exact (continuous_eval_const (toDual (gen i))).comp continuous_subtypeVal

/-- Evaluation identifies the Boolean word group with its Pontryagin bidual. -/
public theorem reflexive : IsPontryaginReflexive G :=
  ⟨⟨secondEquiv,continuousEv,continuousInv⟩,fun _ _ => rfl⟩

/-- TBE-OP-1174. A precompact reflexive group need not be a Baire space. -/
public theorem op1174 : ¬ LeidermanMorrisTkachenkoPrecompactReflexiveGroupIsBaire :=
  fun h => notBaire (h G (UltraWords.precompact cube) reflexive)

assert_standard_axioms op1174

end TopologyByExample.OpenProblems.Resolved.SparsePairing
