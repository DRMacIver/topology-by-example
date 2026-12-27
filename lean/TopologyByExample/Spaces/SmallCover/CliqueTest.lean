/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Insert
public import Mathlib.Data.Fintype.Fin

/-!
# Checking all cliques of a finite graph

In the independence test for a colouring only cliques matter. Enumerate them
recursively, omitting the branch for adding a vertex as soon as an edge is missing.
The resulting test works for any decidable property of finite subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CubeManifold

variable {V : Type*} [DecidableEq V] (adj : V → V → Prop) [DecidableRel adj]
  (P : Finset V → Prop) [DecidablePred P]

/-- Check all extensions of `s` by vertices from a list in order. -/
def checkCliques : List V → Finset V → Bool
  | [], s => decide (P s)
  | v :: vs, s => checkCliques vs s &&
    (!decide (∀ u ∈ s, adj v u) || checkCliques vs (insert v s))

private theorem checkCliques_sound {t : Finset V} (ht : ∀ u ∈ t, ∀ v ∈ t, u ≠ v → adj u v) :
    ∀ (vs : List V) (s : Finset V), s ⊆ t → (∀ u ∈ t, u ∉ s → u ∈ vs) →
      checkCliques adj P vs s = true → P t := by
  intro vs
  induction vs with
  | nil =>
    intro s hs he hc
    have : t = s := Finset.Subset.antisymm (fun u hu ↦ by
      by_contra h
      exact List.not_mem_nil (he u hu h)) hs
    rw [this]
    exact of_decide_eq_true hc
  | cons v vs ih =>
    intro s hs he hc
    rw [checkCliques, Bool.and_eq_true] at hc
    by_cases hv : v ∈ t ∧ v ∉ s
    · have ha : ∀ u ∈ s, adj v u := fun u hu ↦
        ht v hv.1 u (hs hu) (fun e ↦ hv.2 (e.symm ▸ hu))
      apply ih (insert v s) (Finset.insert_subset hv.1 hs)
      · intro u hu h
        exact (List.mem_cons.mp (he u hu fun h' ↦ h (Finset.mem_insert_of_mem h'))).resolve_left
          fun e ↦ h (Finset.mem_insert.mpr (Or.inl e))
      · simpa only [decide_eq_true ha, Bool.not_true, Bool.false_or] using hc.2
    · apply ih s hs _ hc.1
      exact fun u hu h ↦ (List.mem_cons.mp (he u hu h)).resolve_left fun e ↦
        hv (e ▸ And.intro hu h)

/-- The clique test implies the property for every clique. -/
theorem of_checkCliques (vs : List V) (h : ∀ v, v ∈ vs)
    (hc : checkCliques adj P vs ∅ = true) (s : Finset V)
    (hs : ∀ u ∈ s, ∀ v ∈ s, u ≠ v → adj u v) : P s :=
  checkCliques_sound adj P hs vs ∅ (Finset.empty_subset _) (fun u _ _ ↦ h u) hc

end TopologyByExample.CubeManifold
