/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscreteSum
public import TopologyByExample.Theorems.NodecCompactSets
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Category and nodec in σ-discrete spaces

In a σ-discrete T_D space each layer of nonisolated points is nowhere
dense. In a nodec space this also provides closed initial segments,
after placing the frontier of the isolated points first.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaDiscreteSpace
variable {X : Type*} [TopologicalSpace X] [TDSpace X] [SigmaDiscreteSpace X]

/-- Outside the isolated points the space is meagre. -/
theorem isMeagre_nonisolated : IsMeagre {x : X | ¬ IsOpen ({x} : Set X)} := by
  obtain ⟨D, he, hd⟩ := out (X := X)
  let A := {x : X | ¬ IsOpen ({x} : Set X)}
  have h (n : ℕ) : IsNowhereDense (A ∩ D n) :=
    TDSpace.nowhereDense_of_discrete ((hd n).mono inter_subset_right) (fun _ hx ↦ hx.1)
  have hm := isMeagre_iUnion fun n ↦ (h n).isMeagre
  rwa [← inter_iUnion, he, inter_univ] at hm

/-- In second category there must be an isolated point. -/
theorem isolated (h : ¬ IsMeagre (univ : Set X)) : HasIsolatedPoint X := by
  by_contra hn
  exact h (IsMeagre.mono (s := {x : X | ¬ IsOpen ({x} : Set X)})
    (fun x _ hx ↦ hn ⟨x, hx⟩) isMeagre_nonisolated)

/-- In a Baire space every nonempty open set contains an isolated point. -/
theorem dense_isolated [BaireSpace X] : DenseIsolatedPoints X := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  by_contra h
  exact not_isMeagre_of_isOpen hu hn
    (IsMeagre.mono (s := {x : X | ¬ IsOpen ({x} : Set X)})
      (fun x hx hi ↦ h ⟨x, hx, hi⟩) isMeagre_nonisolated)

/-- In a nodec space the nowhere dense layers are closed. -/
theorem weaklySigmaDiscrete_of_nodec (h : NodecSpace X) : WeaklySigmaDiscreteSpace X := by
  obtain ⟨D, he, hd⟩ := out (X := X)
  let I := {x : X | IsOpen ({x} : Set X)}
  have ho : IsOpen I := isOpen_iff_mem_nhds.mpr fun x hx ↦
    mem_of_superset ((show IsOpen ({x} : Set X) from hx).mem_nhds rfl)
      (singleton_subset_iff.mpr hx)
  have hi : IsDiscrete I := isDiscrete_iff_forall_mem_exists_isOpen.mpr
    fun x hx ↦ ⟨{x}, hx, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩
  have hnd : IsNowhereDense (frontier I) := by
    rw [IsNowhereDense, isClosed_frontier.closure_eq, ← frontier_compl]
    exact interior_frontier ho.isClosed_compl
  let E : ℕ → Set X
    | 0 => frontier I
    | 1 => I
    | n + 2 => D n \ I
  have hdis : ∀ n, IsDiscrete (E n)
    | 0 => NodecSpace.iff_discrete.mp h _ hnd
    | 1 => hi
    | n + 2 => (hd n).mono sdiff_subset
  refine ⟨E, hdis, (WeaklySigmaDiscreteSpace.initial_closed_iff E).mpr ?_,
    eq_univ_of_forall fun x ↦ ?_⟩
  · rintro (_ | _ | n)
    · exact isClosed_frontier.closure_eq.subset.trans
        (subset_iUnion₂_of_subset 0 le_rfl Subset.rfl)
    · rw [show E 1 = I from rfl, closure_eq_self_union_frontier]
      exact union_subset (subset_iUnion₂_of_subset 1 le_rfl Subset.rfl)
        (subset_iUnion₂_of_subset 0 (Nat.zero_le 1) Subset.rfl)
    · exact (h.closed_of_discrete (hdis (n + 2)) (fun _ hx ↦ hx.2)).closure_eq.subset.trans
        (subset_iUnion₂_of_subset _ le_rfl Subset.rfl)
  by_cases hx : x ∈ I
  · exact mem_iUnion.mpr ⟨1, hx⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
  exact mem_iUnion.mpr ⟨n + 2, hn, hx⟩

end TopologyByExample.SigmaDiscreteSpace
