/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DimensionOneCompactSupports
import all TopologyByExample.Theorems.DimensionOneCompactSupports

/-!
# Compact images in the core in dimension one

On a countably compact part of the core, the assignment of point closures
is sequentially upper semicontinuous. This allows testing compact supports
using the topology on the parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.TailDimension

variable {X ι : Type*} [TopologicalSpace X] [DimAtMostOneSpace X]
  [SemilatticeSup ι] [OrderBot ι] {D : ι → Set X}

/-- If a sequence in the core converges, and specialisations of its terms
cluster, the two resulting point closures must meet. -/
theorem contact_sequence
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) (hd : Antitone D)
    (hc : ∀ i, IsClosed (D i)) (he : ∀ x, ∃ i, x ∉ D i)
    {a b : ℕ → X} (ha : ∀ n, a n ∈ Core D) (hb : ∀ n, b n ∈ closure ({a n} : Set X))
    {x y : X} (hx : Tendsto a atTop (𝓝 x)) (hy : MapClusterPt y atTop b) :
    (closure ({x} : Set X) ∩ closure ({y} : Set X)).Nonempty := by
  by_contra h
  obtain ⟨i, hi⟩ := compact_bound hd hc he ((hp x).union (hp y))
  obtain ⟨U, V, W, hu, hv, hw, hxu, hyv, hiw, hdis⟩ :=
    expand_three isClosed_closure isClosed_closure (hc i)
      (disjoint_left.mpr fun z hz hz' ↦ h ⟨z, hz, hz'⟩)
      (hi.mono_left subset_union_left) (hi.mono_left subset_union_right)
  obtain ⟨n, hn, hn'⟩ := ((mapClusterPt_iff_frequently.mp hy _
    (hv.mem_nhds (hyv (subset_closure rfl)))).and_eventually
      (hx (hu.mem_nhds (hxu (subset_closure rfl))))).exists
  have hvn := (specializes_iff_mem_closure.mpr (hb n)).mem_open hv hn
  obtain ⟨v, hv', hw'⟩ :=
    mem_closure_iff.mp (ha n i W hw hiw) (U ∩ V) (hu.inter hv) ⟨hn', hvn⟩
  exact hdis v hv'.1 hv'.2 hw'

/-- On a compact subset of the core, meeting a fixed closed set is
a sequentially closed condition on point closures. -/
theorem meets_closed
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) (hd : Antitone D)
    (hc : ∀ i, IsClosed (D i)) (he : ∀ x, ∃ i, x ∉ D i)
    {H : Set X} (hh : IsCompact H) (hH : H ⊆ Core D)
    {A : Set X} (hA : IsClosed A) {a : ℕ → X} {x : X}
    (ha : ∀ n, a n ∈ closure H) (hx : Tendsto a atTop (𝓝 x))
    (hs : ∀ n, (closure ({a n} : Set X) ∩ A).Nonempty) :
    (closure ({x} : Set X) ∩ A).Nonempty := by
  choose b hb hb' using hs
  obtain ⟨y, _, hy⟩ := (countablyCompact_closure_of_subset_core hp hd hc he hh hH).seq_clusterPt
    b (Eventually.of_forall fun n ↦
      (specializes_iff_mem_closure.mpr (hb n)).mem_closed isClosed_closure (ha n))
  obtain ⟨z, hz, hz'⟩ := contact_sequence hp hd hc he
    (fun n ↦ closure_minimal hH (isClosed_core D) (ha n)) hb hx hy
  exact ⟨z, hz, (specializes_iff_mem_closure.mpr hz').mem_closed hA
    (hA.mem_of_mapClusterPt hy (Eventually.of_forall hb'))⟩

/-- For a compact sequential image, the closure of the part adhering
to all open expansions misses a member of the decreasing family. -/
theorem bounded_core_of_sequential_image
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) (hd : Antitone D)
    (hc : ∀ i, IsClosed (D i)) (he : ∀ x, ∃ i, x ∉ D i)
    {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [SequentialSpace Y]
    {f : Y → X} (hf : Continuous f) :
    ∃ i, Disjoint (closure (range f ∩ Core D)) (D i) := by
  have hh := (isCompact_range hf).inter_right (isClosed_core D)
  let B (i : ι) := {t | f t ∈ Core D ∧ (closure ({f t} : Set X) ∩ D i).Nonempty}
  have hB (i) : IsClosed (B i) := by
    apply IsSeqClosed.isClosed
    intro u t hu ht
    have hfu := (hf.tendsto t).comp ht
    refine ⟨(isClosed_core D).mem_of_tendsto hfu
      (Eventually.of_forall fun n ↦ (hu n).1), ?_⟩
    exact meets_closed hp hd hc he hh inter_subset_right (hc i)
      (fun n ↦ subset_closure ⟨mem_range_self _, (hu n).1⟩) hfu (fun n ↦ (hu n).2)
  have hm : Antitone B := fun _ _ h _ ht ↦
    ⟨ht.1, ht.2.mono (inter_subset_inter_right _ (hd h))⟩
  have hpt := fun x ↦ compact_bound hd hc he (hp x)
  have he' (t : Y) : ∃ i, t ∉ B i := by
    obtain ⟨i, hi⟩ := hpt (f t)
    exact ⟨i, fun h ↦ h.2.ne_empty hi.inter_eq⟩
  obtain ⟨j, hj⟩ := compact_bound hm hB he' isCompact_univ
  refine ⟨j, disjoint_left.mpr fun z hz hz' ↦ ?_⟩
  obtain ⟨x, ⟨⟨t, rfl⟩, hx⟩, w, hw, hw'⟩ := contact hd hc hpt hh inter_subset_right hz
  exact disjoint_left.mp hj (mem_univ t) ⟨hx, w, hw,
    (specializes_iff_mem_closure.mpr hw').mem_closed (hc j) hz'⟩

end TopologyByExample.TailDimension
