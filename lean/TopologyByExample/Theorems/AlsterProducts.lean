/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterLindelof
public import TopologyByExample.Theorems.AlsterCovers

/-!
# Products with Alster factors

The filter criterion gives the finite product theorem, the mixed
product theorem with a Lindelöf factor, and Lindelöfness of arbitrary
sequences of Alster factors. The arguments use no separation axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alster

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Finite products preserve the Alster property. -/
theorem prod (hx : Alster X) (hy : Alster Y) : Alster (X × Y) := by
  refine iff_filter.mpr fun l _ _ ↦ ?_
  obtain ⟨m, hm, hm', hm'', K, hk, ht⟩ := hx.refine_map l Prod.fst
  obtain ⟨n, hn, hn', hn'', L, hl, hu⟩ := hy.refine_map m Prod.snd
  refine ⟨n, hn.trans hm, hn', hn'', _, hk.prod hl, ?_⟩
  rw [hk.nhdsSet_prod_eq hl]
  exact tendsto_id'.mp ((ht.mono_left hn).prodMk hu)

private theorem coordinate_limit {A : Type*} {u : Ultrafilter A} {p : A → X}
    {K : Set X} (hk : IsCompact K) (ht : Tendsto p u (𝓝ˢ K)) :
    ∃ x, Tendsto p u (𝓝 x) := by
  by_contra! hn
  have hd : Disjoint (𝓝ˢ K) (u.map p : Filter X) := by
    refine hk.disjoint_nhdsSet_left.mpr fun x _ ↦ ?_
    by_contra h
    exact hn x (Ultrafilter.clusterPt_iff.mp (clusterPt_iff_not_disjoint.mpr h))
  exact (neBot_iff.mp (inferInstance : NeBot (u.map p : Filter X)))
    (disjoint_self.mp (hd.mono_left ht))

/-- Every Alster space has Lindelöf product with every Lindelöf space. -/
theorem prod_lindelof (hx : Alster X) [LindelofSpace Y] : LindelofSpace (X × Y) := by
  apply lindelof_prod_of_refinement
  intro l _ _
  obtain ⟨m, hm, hn, hi, K, hk, ht⟩ := hx.refine_map l Prod.fst
  exact ⟨m, hm, hn, hi, fun _ hu ↦ coordinate_limit hk (ht.mono_left hu)⟩

/-- A sequence of Alster spaces has Lindelöf product. -/
theorem pi_nat {B : ℕ → Type*} [∀ n, TopologicalSpace (B n)] (h : ∀ n, Alster (B n)) :
    LindelofSpace (∀ n, B n) := by
  apply lindelof_pi_nat_of_refinement
  intro n l _ _
  obtain ⟨m, hm, hn, hi, K, hk, ht⟩ := (h n).refine_map l (fun x ↦ x n)
  exact ⟨m, hm, hn, hi, fun _ hu ↦ coordinate_limit hk (ht.mono_left hu)⟩

end TopologyByExample.Alster
