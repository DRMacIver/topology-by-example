/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# Narrowness of a paratopological group with a dense narrow subgroup

Sánchez, *Cardinal invariants of paratopological groups*, Proposition 20, answers
Arhangel'skii and Tkachenko's Problem 5.2.1. For a neighborhood `U` of the identity,
choose an open neighborhood `V` with `V * V ⊆ U`. A small left-translate cover of the
subgroup using `V` also covers the whole group if `V` is replaced by `U`.
Only joint continuity of multiplication is needed.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology Cardinal
open scoped Pointwise
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.DenseNarrowSubgroup

/-- Left narrowness passes from a dense subgroup to its ambient paratopological group. -/
theorem of_dense {G : Type} [Group G] [TopologicalSpace G] {κ : Cardinal} (H : Subgroup G)
    (hp : IsParatopologicalGroup G) (hd : Dense (H : Set G)) (hn : IsLeftKappaNarrow H κ) :
    IsLeftKappaNarrow G κ := by
  let : ContinuousMul G := ⟨hp⟩
  intro U hU h1
  obtain ⟨V, hV, hV1, hVV⟩ := exists_open_nhds_one_mul_subset (hU.mem_nhds h1)
  obtain ⟨C, hC, hcover⟩ := hn (Subtype.val ⁻¹' V) (hV.preimage continuous_subtypeVal) hV1
  refine ⟨Subtype.val '' C, Cardinal.mk_image_le.trans hC, eq_univ_of_forall fun g => ?_⟩
  have ho : IsOpen ((fun x : G => x * g) ⁻¹' V) := hV.preimage (continuous_mul_const g)
  have hne : ((fun x : G => x * g) ⁻¹' V).Nonempty := ⟨g⁻¹, by simpa using hV1⟩
  obtain ⟨x, hx, hxH⟩ := hd.inter_open_nonempty _ ho hne
  have hxi : (⟨x, hxH⟩ : H)⁻¹ ∈ ⋃ c ∈ C, (fun y => c * y) '' (Subtype.val ⁻¹' V) :=
    hcover.symm ▸ mem_univ _
  obtain ⟨c, hc, y, hy, he⟩ := mem_iUnion₂.mp hxi
  refine mem_iUnion₂.mpr ⟨c.val, mem_image_of_mem _ hc, y.val * (x * g),
    hVV (Set.mul_mem_mul hy hx), ?_⟩
  have hcy : c.val * y.val = x⁻¹ := congrArg Subtype.val he
  change c.val * (y.val * (x * g)) = g
  rw [← mul_assoc, hcy, inv_mul_cancel_left]

/-- The regular case of Arhangel'skii and Tkachenko's Problem 5.2.1. -/
theorem regular_case : At521DenseKappaNarrowSubgroupRegularParaIsKappaNarrow := by
  intro κ G _ _ H _ hp _ _ hd hn
  exact of_dense H hp hd hn

/-- The Hausdorff case of Arhangel'skii and Tkachenko's Problem 5.2.1. -/
theorem hausdorff_case : At521DenseKappaNarrowSubgroupHausdorffParaIsKappaNarrow := by
  intro κ G _ _ H _ hp _ hd hn
  exact of_dense H hp hd hn

end TopologyByExample.OpenProblems.Solutions.DenseNarrowSubgroup
