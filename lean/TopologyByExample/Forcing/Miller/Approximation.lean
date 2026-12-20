/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.StagePredictor
public import TopologyByExample.Forcing.Miller.Reflect
public import TopologyByExample.Forcing.Miller.IterSuccessor

/-!
# Miller approximation from successful splices and reflection

For each assignment of small families of tests, use reflection to choose a
stage closed under those tests. The next Miller predictor works throughout
the final extension because its witness sequences belong to the earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace MillerApprox

/-- An earlier sequence of subsets of ω is still such a sequence in a
larger transitive model. -/
theorem real_sequence_mono {N V : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel V]
    (hs : N ⊆ V) {a : ZFSet.{u}}
    (ha : a ∈ funsIn N ZFSet.omega (powersetIn N ZFSet.omega)) :
    a ∈ funsIn V ZFSet.omega (powersetIn V ZFSet.omega) := by
  obtain ⟨ham, hf⟩ := (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha
  refine (mem_funsIn omega_mem (powersetIn_mem omega_mem)).mpr ⟨hs ham, ?_, hf.2⟩
  intro p hp
  obtain ⟨j, hj, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  obtain ⟨hzm, hsub⟩ := (mem_powersetIn omega_mem).mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hj, (mem_powersetIn omega_mem).mpr ⟨hs hzm, hsub⟩⟩

end MillerApprox

/-- The Miller iteration over CH satisfies simultaneous approximation. -/
theorem millerApproximationIn_miller (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G) :
    MillerApproximationIn (M.extend _ hG).carrier := by
  intro F hf hF hsmall
  obtain ⟨α, hα, hreflect⟩ := millerReflect_approximation M hCH hG hf hF hsmall
  let a : MillerApprox.Site := ⟨M, α, hα⟩
  let N := millerReflectStage M hG hα
  obtain ⟨H, hH, hnext, hact⟩ := millerIter_stage M hG hα
  obtain ⟨d, hd, hpredict⟩ := a.predictor hG hH hact
  obtain ⟨hdm, hdF⟩ := mem_omegaFunsIn.mp hd
  refine ⟨d, mem_omegaFunsIn.mpr ⟨hnext hdm, hdF⟩, fun x hx ↦ ?_⟩
  obtain ⟨A, ha, hpred⟩ := hpredict x ((mem_powersetIn omega_mem).mp hx).1
  have ha' := MillerApprox.real_sequence_mono (MillerReflect.stage_subset M hG hα) ha
  have hAm : A ∈ N.carrier := ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha).1
  refine ⟨A, ha', fun b hb ↦ ?_⟩
  have hbm := hreflect _ ha' hAm b hb
  have hbf := ((mem_powersetIn omegaFunsIn_mem).mp (apply_mem_codomain hF ha')).2 hb
  exact hpred b (mem_omegaFunsIn.mpr ⟨hbm, (mem_omegaFunsIn.mp hbf).2⟩)

end TopologyByExample.Forcing
