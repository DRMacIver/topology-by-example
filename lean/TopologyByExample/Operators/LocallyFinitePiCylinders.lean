/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Tactic.TypeStar

/-!
# σ-locally finite π-bases from products with discrete powers

The last coordinate of a finite prefix selects a π-base member in
the first factor. Distinct prefixes of one length determine disjoint
cylinders covering the second factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set PiNat Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFinitePiBase
variable {X I : Type*} [TopologicalSpace X] [TopologicalSpace I] [DiscreteTopology I]

/-- A discrete power indexed by a π-base gives the product a σ-locally finite π-base. -/
theorem prod_discrete_power {U : I → Set X} (hu : Cardinals.IsPiBase (range U)) :
    SigmaLocallyFinitePiBase (X × (ℕ → I)) := by
  let T (n : ℕ) (f : ℕ → I) := U (f n) ×ˢ cylinder f (n + 1)
  let B (n : ℕ) := range (T n)
  refine ⟨B, ⟨?_, ?_⟩, ?_⟩
  · intro V hv
    obtain ⟨n, f, rfl⟩ := mem_iUnion.mp hv
    obtain ⟨ho, hn⟩ := hu.1 _ (mem_range_self (f := U) (f n))
    exact ⟨ho.prod (isOpen_cylinder _ _ _), hn.prod ⟨f, self_mem_cylinder _ _⟩⟩
  · rintro W hw ⟨⟨x, y⟩, hxy⟩
    obtain ⟨A, C, ha, hc, hx, hy, hs⟩ := isOpen_prod_iff.mp hw x y hxy
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hu.2 A ha ⟨x, hx⟩
    obtain ⟨_, ⟨g, n, rfl⟩, -, hsub⟩ :=
      (isTopologicalBasis_cylinders fun _ ↦ I).exists_subset_of_mem_open hy hc
    let f := Function.update g n i
    refine ⟨T n f, mem_iUnion.mpr ⟨n, mem_range_self _⟩, Subset.trans ?_ hs⟩
    refine Set.prod_mono (by simpa [f] using hi) (Subset.trans (cylinder_anti f n.le_succ) ?_)
    exact (mem_cylinder_iff_eq.mp (update_mem_cylinder g n i)).subset.trans hsub
  rintro n ⟨x, f⟩
  let b : B n := ⟨T n f, mem_range_self f⟩
  have ho : IsOpen (Prod.snd ⁻¹' cylinder f (n + 1) : Set (X × (ℕ → I))) :=
    (isOpen_cylinder _ _ _).preimage continuous_snd
  refine ⟨_, ho.mem_nhds (show (x, f) ∈ _ from self_mem_cylinder _ _),
    (finite_singleton b).subset ?_⟩
  rintro ⟨V, g, rfl⟩ ⟨⟨y, z⟩, hz, hz'⟩
  have he : cylinder g (n + 1) = cylinder f (n + 1) :=
    (mem_cylinder_iff_eq.mp hz.2).symm.trans (mem_cylinder_iff_eq.mp hz')
  have hi : g n = f n := mem_cylinder_iff.mp (mem_cylinder_iff_eq.mpr he) _ n.lt_succ_self
  exact Subtype.ext (show T n g = T n f by unfold T; rw [he, hi])

end TopologyByExample.SigmaLocallyFinitePiBase
