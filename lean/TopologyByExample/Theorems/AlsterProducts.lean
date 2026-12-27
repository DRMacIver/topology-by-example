/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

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
  constructor
  intro l _ _ _
  obtain ⟨m, hm, hm', hm'', K, hk, ht⟩ := hx.refine_map l Prod.fst
  obtain ⟨y, hy⟩ := cluster_point_of_Lindelof (map Prod.snd m)
  obtain ⟨u, hu, hu'⟩ := mapClusterPt_iff_ultrafilter.mp
    (show MapClusterPt y m Prod.snd from hy)
  obtain ⟨x, hx⟩ := coordinate_limit hk (ht.mono_left hu)
  exact ⟨(x, y), trivial, clusterPt_iff_ultrafilter.mpr
    ⟨u, hu.trans hm, tendsto_id'.mp (hx.prodMk_nhds hu')⟩⟩

/-- A sequence of Alster spaces has Lindelöf product. -/
theorem pi_nat {B : ℕ → Type*} [∀ n, TopologicalSpace (B n)] (h : ∀ n, Alster (B n)) :
    LindelofSpace (∀ n, B n) := by
  classical
  constructor
  intro l hl hi _
  let F := {m : Filter (∀ n, B n) // m.NeBot ∧ CountableInterFilter m}
  let step (n : ℕ) (m : F) (r : F) := r.val ≤ m.val ∧
    ∃ K : Set (B n), IsCompact K ∧ Tendsto (fun x ↦ x n) r.val (𝓝ˢ K)
  have hs (n : ℕ) (m : F) : ∃ r, step n m r := by
    have := m.property.1
    have := m.property.2
    obtain ⟨f, hf, hf', hf'', hK⟩ := (h n).refine_map m.val (fun x ↦ x n)
    exact ⟨⟨f, hf', hf''⟩, hf, hK⟩
  choose next hn using hs
  let f : ℕ → F := Nat.rec ⟨l, hl, hi⟩ next
  have hstep (n) : step n (f n) (f (n + 1)) := hn _ _
  have hd : Antitone (fun n ↦ (f n).val) := antitone_nat_of_succ_le fun n ↦ (hstep n).1
  have hb : NeBot (⨅ n, (f n).val) :=
    iInf_neBot_of_directed' hd.directed_ge fun n ↦ (f n).property.1
  obtain ⟨u, hu⟩ := exists_ultrafilter_iff.mpr hb
  have hle (n) : (u : Filter (∀ i, B i)) ≤ (f n).val := hu.trans (iInf_le _ n)
  have hc (n) : ∃ x : B n, Tendsto (fun (z : ∀ i, B i) ↦ z n) u (𝓝 x) := by
    obtain ⟨K, hk, ht⟩ := (hstep n).2
    exact coordinate_limit hk (ht.mono_left (hle (n + 1)))
  choose x hx using hc
  exact ⟨x, trivial, clusterPt_iff_ultrafilter.mpr
    ⟨u, hle 0, tendsto_id'.mp (tendsto_pi_nhds.mpr hx)⟩⟩

end TopologyByExample.Alster
