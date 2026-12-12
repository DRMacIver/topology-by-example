/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464
public import TopologyByExample.OpenProblems.Solutions.TbeOp1151.Bohr
public import TopologyByExample.OpenProblems.Solutions.TbeOp1151.Character
public import TopologyByExample.OpenProblems.Solutions.TbeOp1151.D
public import TopologyByExample.OpenProblems.Solutions.TbeOp1151.Special

/-!
# Evaluation need not induce an isomorphism of Bohr compactifications

We answer Wu's question in Galindo, Hernández and Wu, *Open Problems in Topology II*,
Chapter 42, Question 4. Use the discrete group of null-homotopic maps of the quaternionic
sphere from the counterexample to Question 3. Restriction to the compact family of point
representations defines a homomorphism from the Chu quasi-dual to the group of continuous
maps of the sphere. It takes the element constructed there to the identity map. A continuous
character on the mapping group detects this map and vanishes on every null-homotopic map.
It therefore distinguishes the two compactifications with their prescribed evaluation maps.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Set Opit2Ch38To55 TbeOp0464

/-- Restriction to the compact family of point representations as a homomorphism. -/
def traceHom : D →* C(ThreeSphere, ThreeSphere) where
  toFun a := traceMap (unpack a)
  map_one' := (traceMap_eval (unpack 1) 1 (epsilon_apply 1)).trans rfl
  map_mul' a b := by
    ext x : 1
    apply Function.LeftInverse.injective
      (show Function.LeftInverse firstRow quat from firstRow_quat)
    apply Subtype.ext
    rw [ContinuousMap.mul_apply, quat_mul, quat_traceMap, quat_traceMap, quat_traceMap]
    rfl

/-- No compatible isomorphism exists for the Bohr compactifications of this example. -/
theorem not_wuBohrCompactificationOfChuQuasiDual :
    ¬ WuBohrCompactificationOfChuQuasiDual := by
  intro hw
  obtain ⟨K, _, _, χ, _, _, _, hχ, hnull, hn⟩ := exists_character
  obtain ⟨B, _, _, i, hB, ht, hc, hi, hd, hu⟩ := exists_bohr G
  obtain ⟨C, _, _, j, hC, ht', hc', hj, hd', hv⟩ := exists_bohr D
  obtain ⟨Φ, hΦ, _, he⟩ := hw G inferInstance inferInstance inferInstance isMAP D unpack
    inferInstance (fun _ π ↦ π.property.1) (fun _ _ _ _ ↦ rfl) B C i j epsilon
    hB ht hc hC ht' hc' hi hd hj hd' epsilon_apply hu hv
  have htH : Continuous traceHom := traceMap.continuous.comp unpack.continuous
  obtain ⟨F, ⟨hF, hFj⟩, _⟩ := hv K (χ.comp traceHom) inferInstance inferInstance inferInstance
    (hχ.comp htH)
  have eq : (fun x ↦ F (Φ x)) = fun _ ↦ (1 : K) := by
    funext x
    exact EqOn.closure (s := range i) (by
      rintro _ ⟨g, rfl⟩
      change F (Φ (i g)) = 1
      rw [he g, hFj, MonoidHom.comp_apply]
      have e : traceHom (epsilon g) = g.toMap := traceMap_eval _ _ (epsilon_apply g)
      rw [e, hnull]) (hF.comp hΦ) (continuous_const (y := (1 : K))) (hd x)
  let p := unpack.symm patch
  have h : traceHom p = ContinuousMap.id ThreeSphere := traceMap_patch
  have ht := congrFun eq (Φ.symm (j p))
  change F (Φ (Φ.symm (j p))) = 1 at ht
  rw [Φ.apply_symm_apply, hFj, MonoidHom.comp_apply, h] at ht
  exact hn ht

end TopologyByExample.OpenProblems.Solutions.TbeOp1151
