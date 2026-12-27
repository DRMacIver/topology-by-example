/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MinimalPowers.Kernel
public import TopologyByExample.Theorems.MinimalPowers.Product
public import TopologyByExample.Theorems.BelowMeasurable

/-!
# Essentiality of the ultrafilter kernel

Countable completeness selects a common primary exponent for evaluation at one. Torsion
freeness ensures that taking this power preserves a nonidentity element.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter Topology Function

variable {I : Type} (u : Ultrafilter I)

open OpenProblems.Solutions.TbeOp0898

theorem essential_kernel (hu : CountableInterFilter (u : Filter I)) :
    Essential (kernel u) := by
  intro N _ hc hn
  obtain ⟨p, hp, x, hx, hv, he⟩ := subgroup_primary hc hn
  let f (i : I) : Chars (I → solenoid) := (atRat 1).comp
    (⟨Pi.evalMonoidHom _ i, continuous_apply i⟩ : ContinuousMonoidHom (I → solenoid) solenoid)
  choose n hn using fun i ↦ hv (f i)
  obtain ⟨m, hm⟩ := BelowMeasurable.fiber u hu BelowMeasurable.of_countable n
  refine ⟨x ^ (p ^ m), N.pow_mem hx _, (in_kernel _).mpr ?_, fun h ↦ he ?_⟩
  · change ∀ᶠ i in (u : Filter I), atRat 1 (x i ^ (p ^ m)) = 1
    have hs : ∀ᶠ i in (u : Filter I), n i = m := hm
    filter_upwards [hs] with i hi
    rw [map_pow, ← hi]
    exact hn _
  funext i
  exact torsion_free (pow_ne_zero m hp.ne_zero) (congrFun h i)

end TopologyByExample.MinimalPowers
