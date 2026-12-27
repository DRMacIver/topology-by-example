/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointHit
public import TopologyByExample.Spaces.IdealPointSets
public import TopologyByExample.Theorems.CompactlyAnalyticGroupable

/-!
# A compact-valued parametrisation cannot cover the ranked ideal point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

/-- The branch obstruction can force convergence of a prescribed sequence
of parameters at the same time as sparseness. -/
theorem not_analytic : ¬CompactlyAnalytic family.Domain := by
  obtain ⟨P⟩ := panel
  rintro ⟨K, hk, ho, hc⟩
  choose c h using fun a ↦ hc (family.point (P.x a 0))
  obtain ⟨f, t, a, hi, ha⟩ := branch_injective not_countable_univ c
  let y (i : ℕ) := P.x (a i) 0
  have hy : Injective y := fun _ _ he ↦ hi (P.row_eq he)
  have hs : family.Small (range y) := P.branch_small 0 f a fun i ↦ (ha i).2.1
  let A := family.point ⁻¹' K t
  let U := (family.point '' (range y \ A))ᶜ
  have hu : IsOpen U := by
    refine family.isOpen_iff.mpr fun _ ↦ family.mono ?_ hs
    intro d hd
    exact (family.injective.mem_set_image.mp (not_not.mp hd)).1
  have ht : K t ⊆ U := by
    rintro _ hm ⟨d, hd, rfl⟩
    exact hd.2 hm
  have hg : Tendsto (fun i ↦ c (a i)) atTop (𝓝 t) := by
    refine tendsto_pi_nhds.mpr fun j ↦ ?_
    exact tendsto_const_nhds.congr' (by
      filter_upwards [eventually_gt_atTop j] with i hi using ((ha i).2.2 j hi).symm)
  have hm : (A ∩ range y).Finite := family.compact_orthogonal (hk t) _ hs
  have he := (hm.preimage hy.injOn).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at he
  obtain ⟨i, hu', hn⟩ := ((hg.eventually (ho _ _ hu ht)).and he).exists
  have hf : family.point (y i) ∈ U := hu' (h (a i))
  exact hf (mem_image_of_mem _ ⟨mem_range_self i, fun hj ↦ hn ⟨hj, mem_range_self i⟩⟩)

end Ranked.Tree

end TopologyByExample.IdealPoint
