/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Topology.NoetherianSpace
import Mathlib.Topology.Connected.LocallyPathConnected

/-!
# Completely normal Noetherian spaces are locally path connected

In a completely normal space any two points of an irreducible set are comparable in the
specialisation order, hence joined by a path with at most two values. A Noetherian space is the
union of finitely many closed irreducible sets, so the path components of an open set `U` in `U`
are complements in `U` of finite unions of closed sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompletelyNormalNoetherian

open FrontierMined

variable {X : Type} [TopologicalSpace X]

private theorem specializes_or [CompletelyNormalSpace X] {F : Set X} (hF : IsIrreducible F)
    {x y : X} (hx : x ∈ F) (hy : y ∈ F) : x ⤳ y ∨ y ⤳ x := by
  by_contra! h
  have h1 : Disjoint (𝓝ˢ {x}) (𝓝ˢ {y}) := by
    refine CompletelyNormalSpace.completely_normal ?_ ?_
    · exact disjoint_singleton_right.mpr fun h' ↦ h.1 (specializes_iff_mem_closure.mpr h')
    · exact disjoint_singleton_left.mpr fun h' ↦ h.2 (specializes_iff_mem_closure.mpr h')
  rw [nhdsSet_singleton, nhdsSet_singleton] at h1
  obtain ⟨U, ⟨hxU, hU⟩, V, ⟨hyV, hV⟩, hUV⟩ :=
    ((nhds_basis_opens x).disjoint_iff (nhds_basis_opens y)).mp h1
  obtain ⟨z, -, hz⟩ := hF.2 U V hU hV ⟨x, hx, hxU⟩ ⟨y, hy, hyV⟩
  exact disjoint_left.mp hUV hz.1 hz.2

private theorem locPathConnected [CompletelyNormalSpace X] [NoetherianSpace X] :
    LocallyPathConnectedSpace X := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x U hU ↦ ?_
  let 𝒞 : Set (Set X) := {F ∈ irreducibleComponents X | Disjoint F (pathComponentIn U x)}
  have h1 : 𝒞.Finite := NoetherianSpace.finite_irreducibleComponents.subset (sep_subset _ _)
  have h2 : IsClosed (⋃₀ 𝒞) :=
    h1.isClosed_sUnion fun F hF ↦ isClosed_of_mem_irreducibleComponents F hF.1
  have h3 : pathComponentIn U x = U \ ⋃₀ 𝒞 := by
    refine Subset.antisymm (fun y hy ↦ ⟨pathComponentIn_subset hy, ?_⟩) fun y hy ↦ ?_
    · rintro ⟨F, hF, hyF⟩
      exact disjoint_left.mp hF.2 hyF hy
    · by_contra hn
      refine hy.2 ⟨irreducibleComponent y, ⟨irreducibleComponent_mem_irreducibleComponents y,
        disjoint_left.mpr fun z hz hz' ↦ hn ?_⟩, mem_irreducibleComponent⟩
      have hzU : z ∈ U := pathComponentIn_subset hz'
      have h4 : JoinedIn U z y := by
        rcases specializes_or isIrreducible_irreducibleComponent hz
          (mem_irreducibleComponent (x := y)) with h | h
        · exact h.joinedIn hzU hy.1
        · exact (h.joinedIn hy.1 hzU).symm
      exact JoinedIn.trans hz' h4
  rw [h3]
  exact hU.sdiff h2

/-- Every completely normal Noetherian space is locally path connected. -/
public theorem op11107 : ¬ Curated100Frontier11107 := by
  rintro ⟨X, _, h1, h2, h3⟩
  exact h3 locPathConnected

end TopologyByExample.OpenProblems.Resolved.CompletelyNormalNoetherian
