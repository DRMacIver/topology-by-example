/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Separator
public import TopologyByExample.Theorems.FixedPointCubical.Sparse
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Splitting a planar obstruction along sparse slices

Separate two compact subsets by a union of finite intersections of
half-spaces at good levels. The two complementary closed pieces overlap
only along a compact set with nowhere dense coordinate projections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {S T D E K L P Q U V O : Set Pt} {a b x y : Pt} {h r t : ℝ} {i j k : Axis}

namespace Sparse

variable (hD : Sparse D)
include hD

theorem half_space (ht : Tri i j 2) (he : a i < b i) : Separator D {a} {b} := by
  obtain ⟨t, hh, ha, hb⟩ := (hD.levels ht).exists_mem_open isOpen_Ioo (nonempty_Ioo.mpr he)
  let U := {x : Pt | x i < t}
  refine ⟨U, isOpen_lt (continuous_apply _) continuous_const, singleton_subset_iff.mpr ha,
    disjoint_singleton_right.mpr ?_, ?_⟩
  · have hc : closure U ⊆ {x : Pt | x i ≤ t} :=
      closure_minimal (fun x hx ↦ (show x i < t from hx).le)
        (isClosed_le (continuous_apply _) continuous_const)
    exact fun hx ↦ hb.not_ge (hc hx)
  exact hh.subset (hD.compact.inter_right isClosed_frontier)
    (inter_subset_inter_right _ (frontier_lt_subset_eq (continuous_apply _) continuous_const))

theorem point_separator (hx : x ∈ D) (hy : y ∈ D) (hne : x ≠ y) : Separator D {x} {y} := by
  have aux (i j : Axis) (ht : Tri i j 2) (he : x i ≠ y i) : Separator D {x} {y} := by
    rcases lt_or_gt_of_ne he with h | h
    · exact hD.half_space ht h
    exact (hD.half_space ht h).symm hD.compact
  have ht : Tri 0 1 2 := cyclic 0
  by_cases hi : x 0 = y 0
  · exact aux 1 0 ht.mirror (fun h ↦
      hne (ht.ext hi h ((hD.plane x hx).trans (hD.plane y hy).symm)))
  exact aux 0 1 ht hi

theorem separate (hk : IsCompact K) (hl : IsCompact L) (hk' : K ⊆ D) (hl' : L ⊆ D)
    (hd : Disjoint K L) : Separator D K L :=
  Separator.compact_both hD.compact hk hl fun _ hx _ hy ↦
    hD.point_separator (hk' hx) (hl' hy) (fun he ↦ disjoint_left.mp hd hx (he ▸ hy))

theorem split (hk : IsCompact K) (hl : IsCompact L) (hk' : K ⊆ D) (hl' : L ⊆ D)
    (hd : Disjoint K L) :
    ∃ E F : Set Pt, IsCompact E ∧ IsCompact F ∧ D = E ∪ F ∧ Dust (E ∩ F) ∧
      Disjoint E K ∧ Disjoint F L := by
  obtain ⟨U, ho, hs, he, hh⟩ := hD.separate hk hl hk' hl' hd
  refine ⟨D ∩ Uᶜ, D ∩ closure U, hD.compact.inter_right ho.isClosed_compl,
    hD.compact.inter_right isClosed_closure, ?_, ?_, ?_, he.mono_left inter_subset_right⟩
  · exact Set.Subset.antisymm (fun x hx ↦ by
      by_cases hu : x ∈ U
      · exact .inr ⟨hx, subset_closure hu⟩
      exact .inl ⟨hx, hu⟩) (union_subset inter_subset_left inter_subset_left)
  · refine hh.subset ((hD.compact.inter_right ho.isClosed_compl).inter_right
      (hD.compact.isClosed.inter isClosed_closure)) ?_
    rintro x ⟨⟨hx, hx'⟩, -, he'⟩
    exact ⟨hx, he', fun h ↦ hx' (interior_subset h)⟩
  exact disjoint_left.mpr fun _ hx hy ↦ hx.2 (hs hy)

end Sparse

assert_standard_axioms Sparse.split

end TopologyByExample.FixedPointIndex.Cubical
