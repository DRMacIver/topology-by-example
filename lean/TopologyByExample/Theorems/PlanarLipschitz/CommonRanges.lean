/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Surjective
public import Mathlib.Topology.Separation.Hausdorff

/-!
# The common ranges of iterates of commuting maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {X ι : Type*}

/-- The points admitting preimages of every order under every member
of a family of self-maps. -/
def commonRanges (F : ι → X → X) : Set X :=
  {x | ∀ (i : ι) (n : ℕ), x ∈ range (F i)^[n]}

/-- A map commuting with the family preserves the common ranges. -/
theorem maps_commonRanges {F : ι → X → X} {g : X → X}
    (hg : ∀ i, Function.Commute g (F i)) : MapsTo g (commonRanges F) (commonRanges F) := by
  intro x hx i n
  obtain ⟨z, rfl⟩ := hx i n
  exact ⟨g z, ((hg i).iterate_right n z).symm⟩

section Compact

variable [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {F : ι → X → X}

/-- Every nonempty compact forward invariant set meets the common
ranges of a commuting family of continuous maps. -/
theorem commonRanges_meets (hf : ∀ i, Continuous (F i))
    (hc : ∀ i j, Function.Commute (F i) (F j))
    {S : Set X} (hs : IsCompact S) (hn : S.Nonempty) (hm : ∀ i, MapsTo (F i) S S) :
    (S ∩ commonRanges F).Nonempty := by
  classical
  let A (p : ι × ℕ) := range (F p.1)^[p.2]
  have ha (p) : IsClosed (A p) := (isCompact_range ((hf p.1).iterate p.2)).isClosed
  have he (u : Finset (ι × ℕ)) : (S ∩ ⋂ p ∈ u, A p).Nonempty := by
    induction u using Finset.induction_on with
    | empty => simpa using hn
    | @insert p u _ ih =>
      obtain ⟨x, hx, hx'⟩ := ih
      refine ⟨(F p.1)^[p.2] x, (hm _).iterate _ hx, mem_iInter₂.mpr ?_⟩
      intro q hq
      rcases Finset.mem_insert.mp hq with hq | hq
      · subst q
        exact mem_range_self x
      obtain ⟨z, hz⟩ := mem_iInter₂.mp hx' q hq
      exact ⟨(F p.1)^[p.2] z, ((hc q.1 p.1).iterate_iterate q.2 p.2 z).trans
        (congrArg (F p.1)^[p.2] hz)⟩
  obtain ⟨x, hx, hx'⟩ := hs.inter_iInter_nonempty A ha he
  exact ⟨x, hx, fun i n ↦ mem_iInter.mp hx' (i, n)⟩

/-- A continuous map commuting with every member of the family has
a fixed point in the common ranges whenever it has any fixed point. -/
theorem fixed_in_commonRanges (hf : ∀ i, Continuous (F i))
    (hc : ∀ i j, Function.Commute (F i) (F j))
    {g : X → X} (hg : Continuous g) (hgc : ∀ i, Function.Commute g (F i))
    (hp : ∃ x, g x = x) : ∃ x ∈ commonRanges F, g x = x := by
  have hs : IsCompact {x | g x = x} := (isClosed_eq hg continuous_id).isCompact
  obtain ⟨x, hx, hx'⟩ := commonRanges_meets hf hc hs hp fun i x hx ↦
    (hgc i x).trans (congrArg (F i) hx)
  exact ⟨x, hx', hx⟩

end Compact

/-- On the common ranges all nonexpansive maps in the family
preserve distances. -/
theorem dist_commonRanges [MetricSpace X] [CompactSpace X] {F : ι → X → X}
    (hf : ∀ i x y, dist (F i x) (F i y) ≤ dist x y)
    (i : ι) {x y : X} (hx : x ∈ commonRanges F) (hy : y ∈ commonRanges F) :
    dist (F i x) (F i y) = dist x y :=
  isometric_on_all_ranges (hf i) (hx i) (hy i)

end TopologyByExample.PlanarLipschitz
