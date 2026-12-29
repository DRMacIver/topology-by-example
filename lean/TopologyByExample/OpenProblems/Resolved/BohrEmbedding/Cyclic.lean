/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar

/-!
# Cyclic direct sums in circle notation

The catalogue realizes a cyclic direct sum as the finitely supported
families of roots of unity. The standard additive character identifies
this model with the usual direct sum of modular integers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrEmbedding

open Multiplicative Opit2Ch38To55

theorem cyclic (I : Type) (m : ℕ) [NeZero m] :
    IsCyclicDirectSum I m (Multiplicative (I →₀ ZMod m)) := by
  let φ : Multiplicative (I →₀ ZMod m) →* (I → Circle) := {
    toFun := fun x i ↦ ZMod.toCircle (x.toAdd i)
    map_one' := funext fun _ ↦ ZMod.toCircle.map_zero_eq_one
    map_mul' := fun _ _ ↦ funext fun _ ↦ ZMod.toCircle.map_add_eq_mul _ _ }
  refine ⟨φ, fun x y h ↦ congrArg ofAdd (Finsupp.ext fun i ↦
    ZMod.injective_toCircle (congrFun h i)), ?_⟩
  ext f
  constructor
  · rintro ⟨x, rfl⟩
    refine ⟨fun i ↦ ?_, x.toAdd.support.finite_toSet.subset ?_⟩
    · change ZMod.toCircle (x.toAdd i) ^ m = 1
      simp [← AddChar.map_nsmul_eq_pow]
    intro i hi
    exact Finsupp.mem_support_iff.mpr fun h ↦ hi (show ZMod.toCircle (x.toAdd i) = 1 by simp [h])
  rintro ⟨hf, hs⟩
  have lift (i) : ∃ a : ZMod m, ZMod.toCircle a = f i := by
    let z : rootsOfUnity m Circle := ⟨toUnits (f i), by
      rw [mem_rootsOfUnity']
      exact hf i⟩
    obtain ⟨a, ha⟩ := (bijective_rootsOfUnityAddChar m).surjective z
    exact ⟨a, congrArg (fun u : rootsOfUnity m Circle ↦ (u.val : Circle)) ha⟩
  choose a ha using lift
  have ha' : (Function.support a).Finite := by
    refine hs.subset fun i hi h ↦ hi (ZMod.injective_toCircle ?_)
    exact (ha i).trans ((show f i = 1 from h).trans ZMod.toCircle.map_zero_eq_one.symm)
  exact ⟨ofAdd (Finsupp.ofSupportFinite a ha'), funext ha⟩

end TopologyByExample.OpenProblems.Resolved.BohrEmbedding
