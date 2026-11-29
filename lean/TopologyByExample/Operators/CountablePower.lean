/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Constructions

/-!
# Weak local compactness of infinite products

A product of nonempty spaces that is weakly locally compact has only finitely many non-compact
factors: a compact neighbourhood of a point contains a basic open set, which constrains only
finitely many coordinates, and so projects onto every other factor. In particular a countable
power `ℕ → X` is weakly locally compact if and only if `X` is compact.

## Main statements

* `TopologyByExample.finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi`: if a
  product of nonempty spaces is weakly locally compact, all but finitely many of its factors are
  compact.
* `TopologyByExample.weaklyLocallyCompactSpace_pi_nat_iff`: a countable power `ℕ → X` is weakly
  locally compact if and only if `X` is compact.

(The companion statement for compactness, `TopologyByExample.compactSpace_pi_nat_iff`, is in
`TopologyByExample.Theorems.Compactness`.)

## Tags

weakly locally compact, product, countable power, Tychonoff

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample

/-- If a product of nonempty spaces is weakly locally compact, then all but finitely many of the
factors are compact. -/
theorem finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi {ι : Type*}
    {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)] [∀ i, Nonempty (Y i)]
    [WeaklyLocallyCompactSpace (∀ i, Y i)] : {i | ¬CompactSpace (Y i)}.Finite := by
  classical
  let x : ∀ i, Y i := fun _ ↦ Classical.arbitrary _
  obtain ⟨N, hN, hNx⟩ := exists_compact_mem_nhds x
  rw [nhds_pi, Filter.mem_pi] at hNx
  obtain ⟨I, hI, t, ht, hIt⟩ := hNx
  refine hI.subset fun i hi ↦ by_contra fun hiI ↦ hi <| isCompact_univ_iff.1 ?_
  have : Function.eval i '' N = univ := eq_univ_of_forall fun y ↦
    ⟨Function.update x i y, hIt fun j hj ↦ by
      rw [Function.update_of_ne (ne_of_mem_of_not_mem hj hiI)]
      exact mem_of_mem_nhds (ht j), by simp⟩
  exact this ▸ hN.image (continuous_apply i)

variable {X : Type*} [TopologicalSpace X]

/-- A countable power `ℕ → X` is weakly locally compact if and only if `X` is compact. -/
theorem weaklyLocallyCompactSpace_pi_nat_iff :
    WeaklyLocallyCompactSpace (ℕ → X) ↔ CompactSpace X := by
  refine ⟨fun _ ↦ ?_, fun _ ↦ inferInstance⟩
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  · by_contra h
    exact infinite_univ (finite_setOf_not_compactSpace_of_weaklyLocallyCompactSpace_pi
      (Y := fun _ : ℕ ↦ X) |>.subset fun _ _ ↦ h)

end TopologyByExample
