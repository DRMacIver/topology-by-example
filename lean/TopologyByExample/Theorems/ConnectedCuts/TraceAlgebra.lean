/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.NoUnions
public import TopologyByExample.Theorems.ConnectedCuts.ClopenCountable

/-!
# Countability of clopen trace algebras in the coset ring

Suppose the labelled points meet every nonempty clopen. A countably
infinite clopen partition would give disjoint nonempty traces, all of
whose unions are again clopen traces. The arithmetic obstruction in
the coset ring rules this out.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open TopologicalSpace
open scoped Function

variable {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]

/-- A clopen algebra faithfully represented inside the coset ring is countable. -/
theorem countable_clopens_of_traces (p : Coordinate → X)
    (hhit : ∀ U : Set X, IsClopen U → U.Nonempty → (p ⁻¹' U).Nonempty)
    (hR : ∀ U : Set X, IsClopen U → mark (p ⁻¹' U) ∈ ring) :
    {U : Set X | IsClopen U}.Countable := by
  refine countable_clopens fun hp ↦ ?_
  obtain ⟨C, hc, hn, hd, hu⟩ := hp
  let A := fun i ↦ p ⁻¹' C i
  have ha : Pairwise (Disjoint on A) :=
    fun _ _ h ↦ Set.disjoint_left.mpr fun _ hx hy ↦ Set.disjoint_left.mp (hd h) hx hy
  obtain ⟨s, hs⟩ := exists_union_notMem_ring ha (fun i ↦ hhit _ (hc i) (hn i))
  have he : p ⁻¹' (⋃ i ∈ s, C i) = ⋃ i ∈ s, A i := by
    simp only [preimage_iUnion, A]
  exact hs (he ▸ hR _ (clopen_union_partition hc hd hu s))

/-- An injective trace on clopens automatically hits every nonempty clopen. -/
theorem countable_clopens_of_injective_trace (p : Coordinate → X)
    (hi : InjOn (fun U ↦ p ⁻¹' U) {U : Set X | IsClopen U})
    (hR : ∀ U : Set X, IsClopen U → mark (p ⁻¹' U) ∈ ring) :
    {U : Set X | IsClopen U}.Countable := by
  apply countable_clopens_of_traces p _ hR
  intro U hu hn
  by_contra! he
  exact hn.ne_empty (hi hu isClopen_empty (by simpa using he))

end TopologyByExample.ConnectedCuts.Boolean
