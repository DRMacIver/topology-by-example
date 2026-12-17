/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Inseparable
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.GridProperties

/-!
# `TopologyByExample.Theorems.TinyBundle008`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SparseTwin028
section _Consolidated_001

/-!
# `TopologyByExample.Theorems.SparseTwin028`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BiconnectedStrong
section _Consolidated_001

/-!
# Real-valued functions and biconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X D : Type*} [TopologicalSpace X] [TopologicalSpace D]

/-- Real-valued functions are constant on continuous images of locally connected
preconnected spaces in a biconnected space. -/
theorem BiconnectedSpace.eq_comp_of_continuous [BiconnectedSpace X]
    [LocallyConnectedSpace D] [PreconnectedSpace D] {f : X → ℝ} {g : D → X}
    (hf : Continuous f) (hg : Continuous g) (x y : D) : f (g x) = f (g y) := by
  by_contra hxy
  obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := t2_separation hxy
  have small {x y : D} {u : Set ℝ} (hne : f (g x) ≠ f (g y))
      (hu : IsOpen u) (hx : f (g x) ∈ u) :
      ∃ a ⊆ f ⁻¹' u, IsPreconnected a ∧ ¬a.Subsingleton := by
    by_contra hn
    push Not at hn
    let F := (f ∘ g) ⁻¹' {f (g x)}
    have hclosed : IsClosed F := isClosed_singleton.preimage (hf.comp hg)
    have hopen : IsOpen F := by
      apply isOpen_iff_mem_nhds.mpr
      intro t ht
      have he : f (g t) = f (g x) := ht
      have htu : f (g t) ∈ u := he ▸ hx
      obtain ⟨a, has, hao, hta, hac⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        ‹LocallyConnectedSpace D› t _ (((hu.preimage hf).preimage hg).mem_nhds htu)
      have hs := hn (g '' a) (image_subset_iff.mpr has)
        (hac.isPreconnected.image g hg.continuousOn)
      exact Filter.mem_of_superset (hao.mem_nhds hta) fun z hz ↦
        (congrArg f (hs (mem_image_of_mem g hz) (mem_image_of_mem g hta))).trans he
    have hall : F = univ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨x, rfl⟩
    exact hne (show f (g y) = f (g x) from (hall ▸ mem_univ y : y ∈ F)).symm
  obtain ⟨a, hau, hac, han⟩ := small hxy hu hxu
  obtain ⟨b, hbv, hbc, hbn⟩ := small (Ne.symm hxy) hv hyv
  exact (BiconnectedSpace.subsingleton_or_subsingleton hac hbc
    ((hd.preimage f).mono hau hbv)).elim han hbn

/-- A locally connected space with a biconnected topology is strongly connected. -/
theorem stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
    [BiconnectedSpace X] [LocallyConnectedSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  exact BiconnectedSpace.eq_comp_of_continuous f.continuous continuous_id x y

/-- A path-connected space with a biconnected topology is strongly connected. -/
theorem stronglyConnectedSpace_of_pathPreconnectedSpace_of_biconnectedSpace
    [BiconnectedSpace X] [PathPreconnectedSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  simpa using BiconnectedSpace.eq_comp_of_continuous f.continuous p.continuous 0 1
end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BiconnectedT0
section _Consolidated_002

/-!
# Separation in infinite biconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- Removing one of two inseparable points preserves preconnectedness. -/
theorem IsPreconnected.diff_singleton_of_inseparable {s : Set X} (hs : IsPreconnected s)
    {a b : X} (hab : Inseparable a b) (hne : a ≠ b) (hb : b ∈ s) :
    IsPreconnected (s \ {a}) := by
  classical
  let f : X → X := fun x ↦ if x = a then b else x
  have hf : Continuous f := (continuous_congr_of_inseparable (f := id) (g := f)
    (fun x ↦ by by_cases h : x = a; · simpa [f, h] using hab
                · simpa [f, h] using (Inseparable.refl x))).mp continuous_id
  have he : f '' s = s \ {a} := by
    ext x
    simp only [mem_image, mem_sdiff, mem_singleton_iff]
    constructor
    · rintro ⟨y, hy, rfl⟩
      by_cases h : y = a <;> simp [f, h, hb, hne.symm, hy]
    · rintro ⟨hx, hxa⟩
      exact ⟨x, hx, by simp [f, hxa]⟩
  rw [← he]
  exact hs.image f hf.continuousOn

/-- The complement of a nondegenerate connected set is totally disconnected
in a biconnected space. -/
theorem BiconnectedSpace.isTotallyDisconnected_compl [BiconnectedSpace X]
    {s : Set X} (hs : IsPreconnected s) (hn : ¬s.Subsingleton) :
    IsTotallyDisconnected sᶜ := by
  intro t ht hc
  exact (BiconnectedSpace.subsingleton_or_subsingleton hs hc
    (Set.disjoint_left.mpr fun _ hx hy ↦ ht hy hx)).resolve_left hn

/-- An inseparable pair in a biconnected space with at least four points is closed. -/
theorem BiconnectedSpace.isClosed_pair_of_four [BiconnectedSpace X]
    (hfour : ∀ a b c : X, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c)
    {a b : X} (hab : Inseparable a b) (hne : a ≠ b) : IsClosed ({a,b} : Set X) := by
  classical
  have hp : IsPreconnected ({a,b} : Set X) := by
    apply (isPreconnected_singleton (x := a)).subset_closure (by simp)
    exact insert_subset (subset_closure (by simp))
      (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hab.specializes))
  have hn : ¬({a,b} : Set X).Subsingleton := fun h ↦ hne (h (by simp) (by simp))
  have ht := BiconnectedSpace.isTotallyDisconnected_compl hp hn
  have hc (c : X) (hca : c ≠ a) (hcb : c ≠ b) : IsPreconnected ({c}ᶜ : Set X) := by
    have hcp : c ∈ ({a,b} : Set X)ᶜ := by simp [hca, hcb]
    have he : connectedComponentIn ({a,b} : Set X)ᶜ c = {c} := by
      apply Set.Subset.antisymm
      · intro z hz
        exact ht _ (connectedComponentIn_subset _ _) isPreconnected_connectedComponentIn
          hz (mem_connectedComponentIn hcp)
      · exact singleton_subset_iff.mpr (mem_connectedComponentIn hcp)
    rw [← he]
    exact isPreconnected_compl_connectedComponentIn_compl hp hcp
  apply isClosed_of_closure_subset
  intro c hccl
  by_contra hnot
  have hca : c ≠ a := fun h ↦ hnot (by simp [h])
  have hcb : c ≠ b := fun h ↦ hnot (by simp [h])
  have hccl' : c ∈ closure ({a} : Set X) := by
    apply closure_minimal (t := closure ({a} : Set X)) ?_ isClosed_closure hccl
    exact insert_subset (subset_closure (by simp))
      (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hab.specializes))
  have hpair : IsPreconnected ({a,c} : Set X) :=
    (isPreconnected_singleton (x := a)).subset_closure (by simp)
      (insert_subset (subset_closure (by simp)) (singleton_subset_iff.mpr hccl'))
  have hrest := IsPreconnected.diff_singleton_of_inseparable (hc c hca hcb) hab hne
    (by simpa using hcb.symm)
  obtain ⟨d, hd⟩ := hfour a b c
  rcases BiconnectedSpace.subsingleton_or_subsingleton hpair hrest (by
    apply Set.disjoint_left.mpr
    simp only [mem_insert_iff, mem_singleton_iff, mem_sdiff, mem_compl_iff]
    grind) with h | h
  · exact hca (h (by simp) (by simp)).symm
  · exact hd.2.1 (h (by simp [hd.1, hd.2.2]) (by simp [hne.symm, hcb.symm]))

/-- One part of an open separation outside an inseparable pair remains connected
when one point of the pair is added. -/
theorem isPreconnected_insert_of_inseparable_partition [PreconnectedSpace X]
    {a b : X} (hab : Inseparable a b) {U V : Set X}
    (hU : IsOpen U) (hV : IsOpen V) (hd : Disjoint U V)
    (hcov : U ∪ V = ({a,b} : Set X)ᶜ) : IsPreconnected (insert a U) := by
  classical
  let f : X → X := fun x ↦ if x ∈ U then x else a
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro O hO
    by_cases haO : a ∈ O
    · have hbO : b ∈ O := (hab.mem_open_iff hO).mp haO
      have he : f ⁻¹' O = O ∪ V := by
        ext x
        have hc := congrArg (fun s : Set X ↦ x ∈ s) hcov
        have hdis := Set.disjoint_left.mp hd
        simp only [mem_union, mem_compl_iff, mem_insert_iff, mem_singleton_iff] at hc
        simp only [mem_preimage, f, mem_union]
        split_ifs <;> grind
      rw [he]
      exact hO.union hV
    · have he : f ⁻¹' O = O ∩ U := by
        ext x
        simp only [mem_preimage, f, mem_inter_iff]
        split_ifs <;> tauto
      rw [he]
      exact hO.inter hU
  have he : f '' univ = insert a U := by
    ext x
    simp only [mem_image, mem_univ, true_and, mem_insert_iff]
    constructor
    · rintro ⟨y, rfl⟩
      by_cases hy : y ∈ U <;> simp [f, hy]
    · rintro (rfl | hx)
      · exact ⟨x, by simp [f]⟩
      · exact ⟨x, by simp [f, hx]⟩
  rw [← he]
  exact isPreconnected_univ.image f hf.continuousOn

/-- Every biconnected space with at least four points is T₀. -/
theorem BiconnectedSpace.t0Space_of_four [BiconnectedSpace X]
    (hfour : ∀ a b c : X, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c) : T0Space X := by
  classical
  refine ⟨fun a b hab ↦ ?_⟩
  by_contra hne
  have hp : IsPreconnected ({a,b} : Set X) := by
    apply (isPreconnected_singleton (x := a)).subset_closure (by simp)
    exact insert_subset (subset_closure (by simp))
      (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hab.specializes))
  have hn : ¬({a,b} : Set X).Subsingleton := fun h ↦ hne (h (by simp) (by simp))
  have ht := BiconnectedSpace.isTotallyDisconnected_compl hp hn
  have hclosed := BiconnectedSpace.isClosed_pair_of_four hfour hab hne
  have hnc : ¬ IsPreconnected ({a,b} : Set X)ᶜ := by
    intro h
    have hs := ht _ Subset.rfl h
    obtain ⟨c, hc⟩ := hfour a b b
    obtain ⟨d, hd⟩ := hfour a b c
    exact hd.2.2 (hs (by simp [hd.1, hd.2.1]) (by simp [hc.1, hc.2.1]))
  unfold IsPreconnected at hnc
  push Not at hnc
  obtain ⟨u,v,hu,hv,hcov,hun,hvn,hdis⟩ := hnc
  let U := u ∩ ({a,b} : Set X)ᶜ
  let V := v ∩ ({a,b} : Set X)ᶜ
  have hU : IsOpen U := hu.inter hclosed.isOpen_compl
  have hV : IsOpen V := hv.inter hclosed.isOpen_compl
  have he : U ∪ V = ({a,b} : Set X)ᶜ := by ext x; simp only [U,V,mem_union,mem_inter_iff]; grind
  have hd : Disjoint U V := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    exact (Set.eq_empty_iff_forall_notMem.mp hdis) x ⟨hx.2, hx.1, hy.1⟩
  have hcU := isPreconnected_insert_of_inseparable_partition hab hU hV hd he
  have hcV := isPreconnected_insert_of_inseparable_partition hab.symm hV hU hd.symm
    (by simpa [union_comm, Set.pair_comm] using he)
  rcases BiconnectedSpace.subsingleton_or_subsingleton hcU hcV (by
    apply Set.disjoint_left.mpr
    intro x hx hy
    rcases hx with rfl | hx
    · rcases hy with h | hy
      · exact hne h
      · exact hy.2 (by simp)
    · rcases hy with rfl | hy
      · exact hx.2 (by simp)
      · exact Set.disjoint_left.mp hd hx hy) with h | h
  · obtain ⟨x,hx,hxu⟩ := hun
    have hxa : x ≠ a := fun h ↦ hx (by simp [h])
    exact hxa (h (Or.inr ⟨hxu,hx⟩) (Or.inl rfl))
  · obtain ⟨x,hx,hxv⟩ := hvn
    have hxb : x ≠ b := fun h ↦ hx (by simp [h])
    exact hxb (h (Or.inr ⟨hxv,hx⟩) (Or.inl rfl))
/-- An inseparable pair in an infinite biconnected space is closed. -/
theorem BiconnectedSpace.isClosed_pair [BiconnectedSpace X] [Infinite X]
    {a b : X} (hab : Inseparable a b) (hne : a ≠ b) : IsClosed ({a,b} : Set X) := by
  classical
  apply BiconnectedSpace.isClosed_pair_of_four ?_ hab hne
  intro x y z
  obtain ⟨d, hd⟩ := Infinite.exists_notMem_finset ({x,y,z} : Finset X)
  exact ⟨d, by simpa using hd⟩

/-- Every infinite biconnected space is T₀. -/
theorem BiconnectedSpace.t0Space_of_infinite [BiconnectedSpace X] [Infinite X] : T0Space X := by
  classical
  apply BiconnectedSpace.t0Space_of_four
  intro a b c
  obtain ⟨d, hd⟩ := Infinite.exists_notMem_finset ({a,b,c} : Finset X)
  exact ⟨d, by simpa using hd⟩

/-- A biconnected space which is not T₀ is covered by at most three points. -/
theorem BiconnectedSpace.exists_three_cover_of_not_t0 [BiconnectedSpace X] (h : ¬T0Space X) :
    ∃ a b c : X, ∀ d, d = a ∨ d = b ∨ d = c := by
  have hf : ¬∀ a b c : X, ∃ d, d ≠ a ∧ d ≠ b ∧ d ≠ c :=
    fun hf ↦ h (BiconnectedSpace.t0Space_of_four hf)
  push Not at hf
  obtain ⟨a, b, c, hc⟩ := hf
  exact ⟨a, b, c, fun d ↦ by simpa only [or_iff_not_imp_left] using hc d⟩

/-- A biconnected space that is not T₀ is finite. -/
theorem BiconnectedSpace.finite_of_not_t0 [BiconnectedSpace X] (h : ¬T0Space X) :
    Finite X := not_infinite_iff_finite.mp fun _ ↦ h BiconnectedSpace.t0Space_of_infinite

end TopologyByExample

end
end _Consolidated_002

end _Consolidated_001

-- Source: TopologyByExample.Theorems.NestedSubcontinua
section _Consolidated_002

/-!
# Consequences of hereditary indecomposability

A compact locally connected continuum with nested intersecting subcontinua has
at most one point. Applying this to continuous images of the unit interval
rules out nonconstant paths in a hereditarily indecomposable continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Any intersecting compact preconnected subsets are nested. -/
def HasNestedSubcontinua (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsCompact A → IsPreconnected A → IsCompact B → IsPreconnected B →
    (A ∩ B).Nonempty → A ⊆ B ∨ B ⊆ A

/-- Continuous injections inherit the nesting property for subcontinua. -/
theorem HasNestedSubcontinua.of_injective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : HasNestedSubcontinua X) {f : Y → X} (hf : Continuous f) (hi : Function.Injective f) :
    HasNestedSubcontinua Y := by
  intro A B hAc hA hBc hB hAB
  obtain ⟨x, hxA, hxB⟩ := hAB
  have himages := h (f '' A) (f '' B) (hAc.image hf) (hA.image f hf.continuousOn)
    (hBc.image hf) (hB.image f hf.continuousOn)
    ⟨f x, mem_image_of_mem f hxA, mem_image_of_mem f hxB⟩
  exact himages.imp ((Set.image_subset_image_iff hi).mp) ((Set.image_subset_image_iff hi).mp)

/-- A locally connected compact Hausdorff space with nested subcontinua is degenerate. -/
theorem HasNestedSubcontinua.subsingleton_of_locallyConnected {X : Type*}
    [TopologicalSpace X] [T2Space X] [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] (h : HasNestedSubcontinua X) : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨U, hUx, hUc, hUy⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({y} : Set X)ᶜ from hxy))
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X› x U hUx
  let C := closure V
  have hCcompact : IsCompact C := isClosed_closure.isCompact
  have hCconn : IsPreconnected C := hVc.isPreconnected.closure
  have hxC : x ∈ C := subset_closure hxV
  have hyC : y ∉ C := fun hy ↦ (hUy (closure_minimal hVU hUc hy)) rfl
  have hCproper : C ≠ univ := fun he ↦ hyC (he ▸ mem_univ y)
  obtain ⟨z, hz⟩ := nonempty_frontier_iff.mpr ⟨⟨x, hxC⟩, hCproper⟩
  have hzC : z ∈ C := by simpa [C] using hz.1
  have hzint : z ∉ interior C := hz.2
  have hzx : z ≠ x := by
    intro he
    exact hzint (he ▸ hVo.subset_interior_closure hxV)
  obtain ⟨U', hU'z, hU'c, hU'x⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_singleton.isOpen_compl.mem_nhds (show z ∈ ({x} : Set X)ᶜ from hzx))
  obtain ⟨W, hWU, hWo, hzW, hWc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X› z U' hU'z
  have hxW : x ∉ closure W := fun hx ↦ hU'x (closure_minimal hWU hU'c hx) rfl
  rcases h C (closure W) hCcompact hCconn isClosed_closure.isCompact
      hWc.isPreconnected.closure ⟨z, hzC, subset_closure hzW⟩ with hCW | hWC
  · exact hxW (hCW hxC)
  · exact hzint ((hWo.subset_interior_iff.mpr (subset_closure.trans hWC)) hzW)

/-- A continuous map from a compact locally connected connected space has constant image. -/
theorem HasNestedSubcontinua.eq_of_continuous {X D : Type*}
    [TopologicalSpace X] [T2Space X] [TopologicalSpace D] [CompactSpace D]
    [ConnectedSpace D] [LocallyConnectedSpace D] (h : HasNestedSubcontinua X)
    {f : D → X} (hf : Continuous f) (x y : D) : f x = f y := by
  let R := Set.range f
  have hRc : IsCompact R := isCompact_range hf
  have hRconn : IsConnected R := isConnected_range hf
  let : CompactSpace R := isCompact_iff_compactSpace.mp hRc
  let : ConnectedSpace R := isConnected_iff_connectedSpace.mp hRconn
  let g : D → R := fun t ↦ ⟨f t, mem_range_self t⟩
  have hg : Continuous g := hf.subtype_mk _
  have hgs : Function.Surjective g := by rintro ⟨_, t, rfl⟩; exact ⟨t, rfl⟩
  let : LocallyConnectedSpace R :=
    (Topology.IsQuotientMap.of_surjective_continuous hgs hg).isCoinducing.locallyConnectedSpace
  have hR : HasNestedSubcontinua R := h.of_injective continuous_subtypeVal Subtype.val_injective
  have hs := hR.subsingleton_of_locallyConnected
  exact congrArg Subtype.val (hs.elim (g x) (g y))

/-- A Hausdorff space with nested subcontinua has no nonconstant paths. -/
theorem HasNestedSubcontinua.totallyPathDisconnectedSpace {X : Type*}
    [TopologicalSpace X] [T2Space X] (h : HasNestedSubcontinua X) :
    TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  simpa using h.eq_of_continuous p.continuous 0 1

/-- Boundary bumping gives a nondegenerate connected subset in a small closed ball. -/
theorem exists_nontrivial_preconnected_closedBall {X : Type*} [MetricSpace X]
    [CompactSpace X] [ConnectedSpace X] (x y : X) {r : ℝ} (hr : 0 < r)
    (hxy : r < dist x y) :
    ∃ C ⊆ Metric.closedBall x r, IsPreconnected C ∧ ¬C.Subsingleton := by
  let U := (Metric.closedBall x r)ᶜ
  have hU : IsOpen U := Metric.isClosed_closedBall.isOpen_compl
  have hyU : y ∈ U := by simpa [U, Metric.mem_closedBall, dist_comm] using hxy
  have hx : x ∈ (univ : Set X) \ U := by simp [U, hr.le]
  obtain ⟨z, hzC, hzU⟩ := connectedComponentIn_diff_inter_closure_nonempty
    isPreconnected_univ isCompact_univ hU ⟨y, trivial, hyU⟩ hx
  let C := connectedComponentIn ((univ : Set X) \ U) x
  have hC : C ⊆ Metric.closedBall x r := by
    have h := connectedComponentIn_subset ((univ : Set X) \ U) x
    simpa [C, U] using h
  have hznot : z ∉ Metric.ball x r := by
    apply closure_minimal (s := U) (t := (Metric.ball x r)ᶜ) _ Metric.isOpen_ball.isClosed_compl hzU
    exact compl_subset_compl.mpr Metric.ball_subset_closedBall
  refine ⟨C, hC, isPreconnected_connectedComponentIn, ?_⟩
  intro hs
  have he : z = x := hs hzC (mem_connectedComponentIn hx)
  exact hznot (he ▸ Metric.mem_ball_self hr)

/-- A nondegenerate compact metric continuum is not biconnected. -/
theorem not_biconnected_of_compact_metric {X : Type*} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] [Nontrivial X] : ¬BiconnectedSpace X := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let r := dist x y / 4
  have hd : 0 < dist x y := dist_pos.mpr hxy
  have hr : 0 < r := by dsimp [r]; positivity
  obtain ⟨A, hA, hAc, hAn⟩ := exists_nontrivial_preconnected_closedBall x y hr
    (by dsimp [r]; linarith)
  obtain ⟨B, hB, hBc, hBn⟩ := exists_nontrivial_preconnected_closedBall y x hr
    (by rw [dist_comm y x]; dsimp [r]; linarith)
  have hdis : Disjoint A B := by
    apply disjoint_left.mpr
    intro z hzA hzB
    have hz₁ := hA hzA
    have hz₂ := hB hzB
    simp only [Metric.mem_closedBall] at hz₁ hz₂
    have htri := dist_triangle x z y
    rw [dist_comm x z] at htri
    dsimp [r] at hz₁ hz₂
    linarith
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdis).elim hAn hBn

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.T1BiconnectedTPD
section _Consolidated_003

/-!
# T₁ biconnected spaces are totally path disconnected

This file proves that every `T₁` biconnected space is totally path disconnected (in ZFC, with no
extra separation assumptions such as Hausdorff or unique sequential limits).

## Main statements

* `TopologyByExample.totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace`: every `T₁`
  biconnected space is totally path disconnected.
* `TopologyByExample.BiconnectedSpace.subsingleton_of_t1Space_of_pathPreconnectedSpace`: every
  `T₁`, path preconnected, biconnected space has at most one point.

## Proof outline

Suppose `γ : Path x y` is a nonconstant path (`x ≠ y`) in a `T₁` biconnected space `X`.
Restricting to the image `Y := Set.range γ` gives a `T₁` biconnected subspace with a continuous
surjection `g : I → Y` satisfying `g 0 ≠ g 1`. Let `U := localConstSet g ⊆ I` be the open set of
points at which `g` is locally constant, and `K := Uᶜ` its closed complement.

1. `K` is nonempty (otherwise `g` is locally constant on the connected space `I`, hence constant).
2. For every open preconnected `J ⊆ I` meeting `K`, `g '' (J ∩ K) = g '' J`: any point `s ∈ J \ K`
   lies in an open connected component `C` of `U ∩ J`, whose closure meets `J \ C` at a point
   `r ∈ J ∩ K`; `g` is constant on `C`, and closedness of singletons in `Y` gives `g r = g s`.
3. `Y` is hyperconnected: any nonempty open `G ⊆ Y` meets `g(K) = Y`, so `g ⁻¹' G` contains an
   open connected neighbourhood `J` of a point of `K`; then `g '' J ⊆ G` is a nondegenerate
   connected subset of `Y`, and in a biconnected space any two such subsets meet.
4. For every open preconnected `J ⊆ I` meeting `K`, `g '' J` contains a nonempty open subset `W`
   of `Y`: either `(g '' J)ᶜ` is a subsingleton (hence closed, so `g '' J` is open), or `(g '' J)ᶜ`
   is disconnected by biconnectedness, yielding nonempty open `U₁, U₂ ⊆ Y` with
   `U₁ ∩ U₂ ⊆ g '' J`, and `U₁ ∩ U₂` is nonempty by hyperconnectedness.
5. For every nonempty open `W ⊆ Y`, `{t : K | g t.val ∈ W}` is open and dense in `K`.
6. Applying the Baire category theorem on the compact Hausdorff space `K` to the countable family
   of rational open intervals `J` meeting `K` yields `t₀ ∈ K` such that `y₀ := g t₀` lies in
   `g '' J` for every rational interval `J` meeting `K`. Thus
   `K ⊆ closure (g ⁻¹' {y₀}) = g ⁻¹' {y₀}` by `T₁`, so `Y = g '' K ⊆ {y₀}`, contradicting
   `g 0 ≠ g 1`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A connected subspace of a biconnected space is biconnected. -/
private theorem biconnectedSpace_of_isPreconnected [BiconnectedSpace X] {s : Set X}
    (hs : IsPreconnected s) : BiconnectedSpace s := by
  have : PreconnectedSpace s := isPreconnected_iff_preconnectedSpace.mp hs
  refine ⟨fun a b ha hb hdisj _ ↦ ?_⟩
  have ha' : IsPreconnected ((Subtype.val : s → X) '' a) :=
    ha.image Subtype.val continuous_subtypeVal.continuousOn
  have hb' : IsPreconnected ((Subtype.val : s → X) '' b) :=
    hb.image Subtype.val continuous_subtypeVal.continuousOn
  have hdisj' : Disjoint ((Subtype.val : s → X) '' a) ((Subtype.val : s → X) '' b) :=
    Set.disjoint_image_of_injective Subtype.val_injective hdisj
  rcases BiconnectedSpace.subsingleton_or_subsingleton ha' hb' hdisj' with h1 | h2
  · exact Or.inl (Set.subsingleton_of_image Subtype.val_injective a h1)
  · exact Or.inr (Set.subsingleton_of_image Subtype.val_injective b h2)

/-- The set of points of `I` on some open neighbourhood of which `g` is constant. -/
private def localConstSet (g : I → Y) : Set I :=
  {t : I | ∃ V : Set I, IsOpen V ∧ t ∈ V ∧ ∀ s ∈ V, g s = g t}

omit [TopologicalSpace Y] in
/-- `localConstSet g` is open in `I`. -/
private theorem isOpen_localConstSet (g : I → Y) : IsOpen (localConstSet g) := by
  rw [isOpen_iff_forall_mem_open]
  rintro t ⟨V, hVo, htV, hVconst⟩
  refine ⟨V, fun s hsV ↦ ⟨V, hVo, hsV, fun r hrV ↦ (hVconst r hrV).trans (hVconst s hsV).symm⟩,
    hVo, htV⟩

/-- A continuous map `g : I → Y` into a `T₁` space is constant on every preconnected subset of
`localConstSet g`. -/
private theorem eq_of_subset_localConstSet [T1Space Y] {g : I → Y} (hg : Continuous g)
    {C : Set I} (hCU : C ⊆ localConstSet g) (hCc : IsPreconnected C) {a b : I}
    (ha : a ∈ C) (hb : b ∈ C) : g a = g b := by
  have : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp hCc
  have hlc : IsLocallyConstant (fun t : C ↦ g t.val) := by
    rw [IsLocallyConstant.iff_eventually_eq]
    rintro ⟨t, htC⟩
    obtain ⟨V, hVo, htV, hVconst⟩ := hCU htC
    have hopen : IsOpen ((Subtype.val : C → I) ⁻¹' V) := hVo.preimage continuous_subtypeVal
    exact Filter.mem_of_superset (hopen.mem_nhds htV) fun s hs ↦ hVconst s.val hs
  have hclopen : IsClopen ((fun t : C ↦ g t.val) ⁻¹' {g a}) :=
    ⟨isClosed_singleton.preimage (hg.comp continuous_subtypeVal), hlc {g a}⟩
  have hfib : (fun t : C ↦ g t.val) ⁻¹' {g a} = univ := hclopen.eq_univ ⟨⟨a, ha⟩, rfl⟩
  have hb' : (⟨b, hb⟩ : C) ∈ (fun t : C ↦ g t.val) ⁻¹' {g a} := hfib ▸ mem_univ (⟨b, hb⟩ : C)
  exact hb'.symm

/-- For an open preconnected `J ⊆ I` meeting `(localConstSet g)ᶜ`, every value of `g` on `J` is
already attained on `J ∩ (localConstSet g)ᶜ`. -/
private theorem image_inter_compl_localConstSet [T1Space Y] {g : I → Y} (hg : Continuous g)
    {J : Set I} (hJo : IsOpen J) (hJc : IsPreconnected J)
    (hJK : (J ∩ (localConstSet g)ᶜ).Nonempty) :
    g '' (J ∩ (localConstSet g)ᶜ) = g '' J := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hUo : IsOpen (localConstSet g) := isOpen_localConstSet g
  refine subset_antisymm (image_mono inter_subset_left) ?_
  rintro _ ⟨s, hsJ, rfl⟩
  by_cases hsK : s ∈ (localConstSet g)ᶜ
  · exact ⟨s, ⟨hsJ, hsK⟩, rfl⟩
  · have hsU : s ∈ localConstSet g := not_not.mp hsK
    let C := connectedComponentIn (localConstSet g ∩ J) s
    have hsC : s ∈ C := mem_connectedComponentIn ⟨hsU, hsJ⟩
    have hC_sub : C ⊆ localConstSet g ∩ J := connectedComponentIn_subset _ _
    have hC_conn : IsPreconnected C := isPreconnected_connectedComponentIn
    have hC_open : IsOpen C := by
      rw [isOpen_iff_forall_mem_open]
      intro r hrC
      obtain ⟨N, hNUJ, hNo, hrN, hNc⟩ :=
        locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
          (inferInstance : LocallyConnectedSpace I) r _ ((hUo.inter hJo).mem_nhds (hC_sub hrC))
      refine ⟨N, ?_, hNo, hrN⟩
      have hCN : IsPreconnected (C ∪ N) := hC_conn.union' ⟨r, hrC, hrN⟩ hNc.isPreconnected
      exact subset_union_right.trans
        (hCN.subset_connectedComponentIn (Or.inl hsC) (union_subset hC_sub hNUJ))
    have hex_bdry : ∃ r ∈ closure C ∩ J, r ∉ C := by
      by_contra hsub
      push Not at hsub
      obtain ⟨t, htJ, htK⟩ := hJK
      have htC : t ∉ C := fun h ↦ htK (hC_sub h).1
      have htcl : t ∉ closure C := fun h ↦ htC (hsub t ⟨h, htJ⟩)
      have hcov : J ⊆ C ∪ (closure C)ᶜ := fun r hrJ ↦ by
        by_cases hcl : r ∈ closure C
        · exact Or.inl (hsub r ⟨hcl, hrJ⟩)
        · exact Or.inr hcl
      obtain ⟨r, -, hrC, hrnotcl⟩ := hJc C (closure C)ᶜ hC_open isClosed_closure.isOpen_compl
        hcov ⟨s, hsJ, hsC⟩ ⟨t, htJ, htcl⟩
      exact hrnotcl (subset_closure hrC)
    obtain ⟨r, ⟨hrcl, hrJ⟩, hrnotC⟩ := hex_bdry
    have hrK : r ∈ (localConstSet g)ᶜ := by
      intro hrU
      obtain ⟨N, hNUJ, hNo, hrN, hNc⟩ :=
        locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
          (inferInstance : LocallyConnectedSpace I) r _ ((hUo.inter hJo).mem_nhds ⟨hrU, hrJ⟩)
      obtain ⟨w, hwN, hwC⟩ := mem_closure_iff.mp hrcl N hNo hrN
      have hCN : IsPreconnected (C ∪ N) := hC_conn.union' ⟨w, hwC, hwN⟩ hNc.isPreconnected
      exact hrnotC
        ((hCN.subset_connectedComponentIn (Or.inl hsC) (union_subset hC_sub hNUJ)) (Or.inr hrN))
    have hC_fib : C ⊆ g ⁻¹' {g s} := fun w hwC ↦
      eq_of_subset_localConstSet hg (hC_sub.trans inter_subset_left) hC_conn hwC hsC
    have hcl_fib : closure C ⊆ g ⁻¹' {g s} :=
      closure_minimal hC_fib (isClosed_singleton.preimage hg)
    exact ⟨r, ⟨hrJ, hrK⟩, hcl_fib hrcl⟩

omit [TopologicalSpace Y] in
/-- If an open set `J ⊆ I` meets `(localConstSet g)ᶜ`, then `g '' J` is not a subsingleton. -/
private theorem not_subsingleton_image_of_inter_compl {g : I → Y} {J : Set I}
    (hJo : IsOpen J) (hJK : (J ∩ (localConstSet g)ᶜ).Nonempty) : ¬(g '' J).Subsingleton := by
  intro hsub
  obtain ⟨t, htJ, htK⟩ := hJK
  exact htK ⟨J, hJo, htJ, fun s hsJ ↦ hsub ⟨s, hsJ, rfl⟩ ⟨t, htJ, rfl⟩⟩

/-- A `T₁` biconnected continuous image `Y` of `I` (with nonempty `(localConstSet g)ᶜ`) is
hyperconnected: any two nonempty open subsets intersect. -/
private theorem inter_nonempty_of_biconnected [T1Space Y] [BiconnectedSpace Y] {g : I → Y}
    (hg : Continuous g) (hgsurj : Function.Surjective g)
    (hKne : (localConstSet g)ᶜ.Nonempty) {G₁ G₂ : Set Y}
    (hG₁o : IsOpen G₁) (hG₂o : IsOpen G₂) (hG₁ne : G₁.Nonempty) (hG₂ne : G₂.Nonempty) :
    (G₁ ∩ G₂).Nonempty := by
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hgK_univ : g '' (localConstSet g)ᶜ = univ := by
    have h1 := image_inter_compl_localConstSet hg isOpen_univ isPreconnected_univ
      (by simpa using hKne)
    simpa [hgsurj.range_eq] using h1
  have hex_conn : ∀ {G : Set Y}, IsOpen G → G.Nonempty →
      ∃ C ⊆ G, IsPreconnected C ∧ ¬C.Subsingleton := by
    intro G hGo ⟨y, hyG⟩
    obtain ⟨t, htK, rfl⟩ : y ∈ g '' (localConstSet g)ᶜ := hgK_univ ▸ mem_univ y
    obtain ⟨J, hJG, hJo, htJ, hJc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace I) t _ ((hGo.preimage hg).mem_nhds hyG)
    refine ⟨g '' J, image_subset_iff.mpr hJG, hJc.isPreconnected.image g hg.continuousOn,
      not_subsingleton_image_of_inter_compl hJo ⟨t, htJ, htK⟩⟩
  obtain ⟨C₁, hC₁G, hC₁c, hC₁ns⟩ := hex_conn hG₁o hG₁ne
  obtain ⟨C₂, hC₂G, hC₂c, hC₂ns⟩ := hex_conn hG₂o hG₂ne
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  have hCdisj : Disjoint C₁ C₂ :=
    (Set.disjoint_iff_inter_eq_empty.mpr hdisj).mono hC₁G hC₂G
  exact (BiconnectedSpace.subsingleton_or_subsingleton hC₁c hC₂c hCdisj).elim hC₁ns hC₂ns

/-- In a `T₁` biconnected continuous image `Y` of `I`, the image of any open preconnected `J ⊆ I`
meeting `(localConstSet g)ᶜ` contains a nonempty open subset of `Y`. -/
private theorem exists_open_subset_image [T1Space Y] [BiconnectedSpace Y] {g : I → Y}
    (hg : Continuous g) (hgsurj : Function.Surjective g) {J : Set I}
    (hJo : IsOpen J) (hJc : IsPreconnected J) (hJK : (J ∩ (localConstSet g)ᶜ).Nonempty) :
    ∃ W : Set Y, IsOpen W ∧ W.Nonempty ∧ W ⊆ g '' J := by
  let A := g '' J
  have hAc : IsPreconnected A := hJc.image g hg.continuousOn
  have hAns : ¬A.Subsingleton := not_subsingleton_image_of_inter_compl hJo hJK
  by_cases hAcs : Aᶜ.Subsingleton
  · have hAc_cl : IsClosed Aᶜ := by
      rcases hAcs.eq_empty_or_singleton with h | ⟨a, h⟩
      · rw [h]; exact isClosed_empty
      · rw [h]; exact isClosed_singleton
    have hAne : A.Nonempty := by
      rcases A.eq_empty_or_nonempty with h | h
      · exact absurd (h ▸ subsingleton_empty) hAns
      · exact h
    exact ⟨A, isClosed_compl_iff.mp hAc_cl, hAne, Subset.rfl⟩
  · have hAc_not_conn : ¬IsPreconnected Aᶜ := fun hconn ↦
      (BiconnectedSpace.subsingleton_or_subsingleton hAc hconn disjoint_compl_right).elim
        hAns hAcs
    rw [IsPreconnected] at hAc_not_conn
    push Not at hAc_not_conn
    obtain ⟨U, V, hUo, hVo, -, hAUne, hAVne, hAUVe⟩ := hAc_not_conn
    have hKne : (localConstSet g)ᶜ.Nonempty := hJK.mono inter_subset_right
    refine ⟨U ∩ V, hUo.inter hVo,
      inter_nonempty_of_biconnected hg hgsurj hKne hUo hVo
        (hAUne.mono inter_subset_right) (hAVne.mono inter_subset_right), ?_⟩
    intro y hyUV
    by_contra hyA
    have hmem : y ∈ (∅ : Set Y) := hAUVe ▸ ⟨hyA, hyUV⟩
    exact hmem

/-- Every `T₁` biconnected space is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace
    [T1Space X] [BiconnectedSpace X] : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  by_contra hxy
  let Y := Set.range γ
  have hY_conn : IsPreconnected Y := by
    simpa only [image_univ] using isPreconnected_univ.image γ γ.continuous.continuousOn
  have : BiconnectedSpace Y := biconnectedSpace_of_isPreconnected hY_conn
  let g : I → Y := fun t ↦ ⟨γ t, ⟨t, rfl⟩⟩
  have hg_cont : Continuous g := γ.continuous.subtype_mk _
  have hg_surj : Function.Surjective g := fun ⟨_, t, ht⟩ ↦ ⟨t, Subtype.ext ht⟩
  have hg_ne : g 0 ≠ g 1 := fun h ↦
    hxy (γ.source.symm.trans ((congrArg Subtype.val h).trans γ.target))
  let : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let K : Set I := (localConstSet g)ᶜ
  have hK_closed : IsClosed K := (isOpen_localConstSet g).isClosed_compl
  have hK_nonempty : K.Nonempty := by
    by_contra hKe
    rw [Set.not_nonempty_iff_eq_empty] at hKe
    have hU_univ : localConstSet g = univ := compl_empty_iff.mp hKe
    exact hg_ne (eq_of_subset_localConstSet hg_cont hU_univ.symm.subset
      isPreconnected_univ (mem_univ 0) (mem_univ 1))
  have hgK_univ : g '' K = univ := by
    have h1 := image_inter_compl_localConstSet hg_cont isOpen_univ isPreconnected_univ
      (by simpa using hK_nonempty)
    simpa [hg_surj.range_eq] using h1
  have hdense_K : ∀ {W : Set Y}, IsOpen W → W.Nonempty →
      IsOpen {t : K | g t.val ∈ W} ∧ Dense {t : K | g t.val ∈ W} := by
    intro W hWo hWne
    refine ⟨hWo.preimage (hg_cont.comp continuous_subtypeVal), ?_⟩
    rw [dense_iff_inter_open]
    intro V hVo ⟨⟨t, htK⟩, htV⟩
    rw [isOpen_induced_iff] at hVo
    obtain ⟨V', hV'o, rfl⟩ := hVo
    obtain ⟨J, hJV', hJo, htJ, hJc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace I) t _ (hV'o.mem_nhds htV)
    obtain ⟨W_J, hWJo, hWJne, hWJg⟩ :=
      exists_open_subset_image hg_cont hg_surj hJo hJc.isPreconnected ⟨t, htJ, htK⟩
    obtain ⟨y, hyW, hyWJ⟩ :=
      inter_nonempty_of_biconnected hg_cont hg_surj hK_nonempty hWo hWJo hWne hWJne
    have hyJK : y ∈ g '' (J ∩ K) := by
      rw [image_inter_compl_localConstSet hg_cont hJo hJc.isPreconnected ⟨t, htJ, htK⟩]
      exact hWJg hyWJ
    obtain ⟨s, ⟨hsJ, hsK⟩, rfl⟩ := hyJK
    exact ⟨⟨s, hsK⟩, hJV' hsJ, hyW⟩
  let Jrat : ℚ × ℚ → Set I := fun pq ↦ Subtype.val ⁻¹' Ioo (pq.1 : ℝ) (pq.2 : ℝ)
  have hJrat_open : ∀ pq, IsOpen (Jrat pq) := fun pq ↦ isOpen_Ioo.preimage continuous_subtypeVal
  have hJrat_conn : ∀ pq, IsPreconnected (Jrat pq) := fun pq ↦
    (show (Jrat pq).OrdConnected from ⟨fun _ ha _ hb _ hc ↦
      ⟨lt_of_lt_of_le ha.1 hc.1, lt_of_le_of_lt hc.2 hb.2⟩⟩).isPreconnected_of_preconnectedSpace
  let ι := {pq : ℚ × ℚ // (Jrat pq ∩ K).Nonempty}
  choose W hWo hWne hWsub using fun i : ι ↦
    exists_open_subset_image hg_cont hg_surj (hJrat_open i.val) (hJrat_conn i.val) i.property
  let D : ι → Set K := fun i ↦ {t : K | g t.val ∈ W i}
  have : Nonempty K := hK_nonempty.to_subtype
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK_closed.isCompact
  have : BaireSpace K := BaireSpace.of_t2Space_locallyCompactSpace
  have hInter_dense : Dense (⋂ i : ι, D i) :=
    dense_iInter_of_isOpen (fun i ↦ (hdense_K (hWo i) (hWne i)).1)
      (fun i ↦ (hdense_K (hWo i) (hWne i)).2)
  obtain ⟨t₀, ht₀⟩ := hInter_dense.nonempty
  let y₀ : Y := g t₀.val
  have hK_const : ∀ t ∈ K, g t = y₀ := by
    intro t htK
    have ht_cl : t ∈ closure (g ⁻¹' {y₀}) := by
      rw [mem_closure_iff]
      intro U hUo htU
      rw [isOpen_induced_iff] at hUo
      obtain ⟨U', hU'o, rfl⟩ := hUo
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU'o t.val htU
      obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (sub_lt_self t.val hε)
      obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (lt_add_of_pos_right t.val hε)
      have hJU : Jrat (p, q) ⊆ Subtype.val ⁻¹' U' := fun s hs ↦ hball <| by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        exact ⟨by linarith [hs.1, hp1], by linarith [hs.2, hq2]⟩
      let i : ι := ⟨(p, q), ⟨t, ⟨hp2, hq1⟩, htK⟩⟩
      obtain ⟨s, hsJ, hgs⟩ := hWsub i (mem_iInter.mp ht₀ i)
      exact ⟨s, hJU hsJ, hgs⟩
    rwa [(isClosed_singleton.preimage hg_cont).closure_eq] at ht_cl
  obtain ⟨t₁, ht₁K, ht₁⟩ : g 0 ∈ g '' K := hgK_univ ▸ mem_univ (g 0)
  obtain ⟨t₂, ht₂K, ht₂⟩ : g 1 ∈ g '' K := hgK_univ ▸ mem_univ (g 1)
  exact hg_ne ((ht₁.symm.trans (hK_const t₁ ht₁K)).trans (ht₂.symm.trans (hK_const t₂ ht₂K)).symm)

/-- Every `T₁`, path preconnected, biconnected space has at most one point. -/
theorem BiconnectedSpace.subsingleton_of_t1Space_of_pathPreconnectedSpace
    [T1Space X] [PathPreconnectedSpace X] [BiconnectedSpace X] : Subsingleton X :=
  have := totallyPathDisconnectedSpace_of_t1Space_of_biconnectedSpace (X := X)
  TotallyPathDisconnectedSpace.subsingleton

end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ScatteredObstructions
section _Consolidated_004

/-!
# Strong connectedness obstructions for scattered spaces

A scattered space admits no non-constant real-valued continuous function along any continuous path
and no non-constant real-valued continuous function on any connected locally connected space:

* `stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace`:
  every path-connected scattered space is strongly connected.
* `stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace`:
  every connected, locally connected, scattered space is strongly connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable preconnected subset of `ℝ` is a subsingleton. -/
private theorem subsingleton_of_isPreconnected_countable {s : Set ℝ}
    (hs : IsPreconnected s) (hc : s.Countable) : s.Subsingleton := by
  intro x hx y hy
  by_contra hne
  wlog hlt : x < y generalizing x y
  · exact this hy hx (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
  have hsub : Icc x y ⊆ s := hs.Icc_subset hx hy
  have hunc : ¬(Icc x y).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable]
    push Not
    rw [Cardinal.mk_Icc_real hlt]
    exact Cardinal.aleph0_lt_continuum
  exact hunc (hc.mono hsub)

/-- Along any continuous map `g : ℝ → X` into a scattered space, every continuous real-valued
function `f : C(X, ℝ)` is constant on every closed interval `[a, b]`. -/
private theorem apply_comp_const_of_scattered [ScatteredSpace X]
    (f : C(X, ℝ)) {g : ℝ → X} (hg : Continuous g) :
    ∀ a b : ℝ, a ≤ b → ∀ t ∈ Icc a b, f (g t) = f (g a) := by
  let P : Set X → Prop := fun W ↦
    IsOpen W ∧ ∀ a b : ℝ, a ≤ b → g '' Icc a b ⊆ W → ∀ t ∈ Icc a b, f (g t) = f (g a)
  let U : Set X := ⋃₀ {W : Set X | P W}
  have hU_open : IsOpen U := isOpen_sUnion fun _ hW ↦ hW.1
  have hU_const : ∀ a b : ℝ, a ≤ b → g '' Icc a b ⊆ U → ∀ t ∈ Icc a b, f (g t) = f (g a) := by
    intro a b hab hsub
    have hloc : IsLocallyConstant (fun t : Icc a b ↦ f (g t)) := by
      rw [IsLocallyConstant.iff_eventually_eq]
      intro t
      obtain ⟨W, hW, hgtW⟩ := hsub ⟨t.val, t.property, rfl⟩
      have hpre : IsOpen (g ⁻¹' W) := hW.1.preimage hg
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hpre t.val hgtW
      have hIcc_sub : Icc (t.val - ε / 2) (t.val + ε / 2) ⊆ g ⁻¹' W := by
        intro s hs
        apply hball
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        constructor <;> linarith [hs.1, hs.2]
      have hnhds : Ioo (t.val - ε / 2) (t.val + ε / 2) ∈ 𝓝 t.val :=
        Ioo_mem_nhds (by linarith) (by linarith)
      filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds hnhds] with s hs
      have hle : t.val - ε / 2 ≤ t.val + ε / 2 := by linarith
      have hg_sub : g '' Icc (t.val - ε / 2) (t.val + ε / 2) ⊆ W := image_subset_iff.mpr hIcc_sub
      have hs_eq := hW.2 (t.val - ε / 2) (t.val + ε / 2) hle hg_sub s.val ⟨hs.1.le, hs.2.le⟩
      have ht_eq := hW.2 (t.val - ε / 2) (t.val + ε / 2) hle hg_sub t.val ⟨by linarith, by linarith⟩
      exact hs_eq.trans ht_eq.symm
    have : PreconnectedSpace (Icc a b) :=
      Subtype.preconnectedSpace isPreconnected_Icc
    intro t ht
    exact hloc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ ⟨t, ht⟩)
      (mem_univ ⟨a, left_mem_Icc.mpr hab⟩)
  have hU_univ : U = univ := by
    by_contra hne
    have hcomp_ne : Uᶜ.Nonempty := nonempty_compl.mpr hne
    obtain ⟨p, hpU, V, hV, hVU⟩ := scatteredSpace_iff_exists_isolated.mp ‹_› Uᶜ hcomp_ne
    obtain ⟨V₀, hV₀sub, hV₀o, hpV₀⟩ := mem_nhds_iff.mp hV
    have hW'_eq : U ∪ V₀ = insert p U := by
      ext x
      constructor
      · rintro (hxU | hxV)
        · exact Or.inr hxU
        · by_cases hx : x ∈ U
          · exact Or.inr hx
          · exact Or.inl (mem_singleton_iff.mp (hVU ⟨hV₀sub hxV, hx⟩))
      · rintro (rfl | hxU)
        · exact Or.inr hpV₀
        · exact Or.inl hxU
    have hW'_open : IsOpen (insert p U) := hW'_eq ▸ hU_open.union hV₀o
    have hW'_P : P (insert p U) := by
      refine ⟨hW'_open, fun a b hab hsub ↦ ?_⟩
      have himg_conn : IsPreconnected ((f ∘ g) '' Icc a b) :=
        isPreconnected_Icc.image (f ∘ g) (f.continuous.comp hg).continuousOn
      have himg_sub : (f ∘ g) '' Icc a b ⊆
          ({f (g a), f (g b), f p} : Set ℝ) ∪ range (fun q : ℚ ↦ f (g q)) := by
        rintro _ ⟨t, ht, rfl⟩
        by_cases hta : t = a
        · exact Or.inl (Or.inl (by simp [hta]))
        by_cases htb : t = b
        · exact Or.inl (Or.inr (Or.inl (by simp [htb])))
        by_cases hgtU : g t ∈ U
        · have ht_Ioo : t ∈ Ioo a b :=
            ⟨lt_of_le_of_ne ht.1 (Ne.symm hta), lt_of_le_of_ne ht.2 htb⟩
          have hO : IsOpen (Ioo a b ∩ g ⁻¹' U) := isOpen_Ioo.inter (hU_open.preimage hg)
          obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO t ⟨ht_Ioo, hgtU⟩
          obtain ⟨q₁, hq₁l, hq₁r⟩ := exists_rat_btwn (show t - ε / 2 < t by linarith)
          obtain ⟨q₂, hq₂l, hq₂r⟩ := exists_rat_btwn (show t < t + ε / 2 by linarith)
          have hq_sub : g '' Icc (q₁ : ℝ) (q₂ : ℝ) ⊆ U := by
            rintro _ ⟨s, hs, rfl⟩
            have hs_ball : s ∈ Metric.ball t ε := by
              rw [Metric.mem_ball, Real.dist_eq, abs_lt]
              constructor <;> linarith [hs.1, hs.2, hq₁l, hq₂r]
            exact (hball hs_ball).2
          have hft : f (g t) = f (g q₁) :=
            hU_const q₁ q₂ (hq₁r.trans hq₂l).le hq_sub t ⟨hq₁r.le, hq₂l.le⟩
          exact Or.inr ⟨q₁, hft.symm⟩
        · have hgp : g t = p := (hsub ⟨t, ht, rfl⟩).resolve_right hgtU
          exact Or.inl (Or.inr (Or.inr (by simp [hgp])))
      have himg_count : ((f ∘ g) '' Icc a b).Countable :=
        (((toFinite ({f (g a), f (g b), f p} : Set ℝ)).countable).union
          (countable_range _)).mono himg_sub
      have hss := subsingleton_of_isPreconnected_countable himg_conn himg_count
      intro t ht
      exact hss ⟨t, ht, rfl⟩ ⟨a, left_mem_Icc.mpr hab, rfl⟩
    have hp_in_U : p ∈ U := mem_sUnion.mpr ⟨insert p U, hW'_P, mem_insert p U⟩
    exact hpU hp_in_U
  intro a b hab
  exact hU_const a b hab (by simp [hU_univ])

/-- Every path-connected scattered space is strongly connected. -/
theorem stronglyConnectedSpace_of_pathPreconnectedSpace_scatteredSpace
    [PathPreconnectedSpace X] [ScatteredSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  obtain ⟨γ⟩ := PathPreconnectedSpace.joined x y
  let g : ℝ → X := fun r ↦ γ (Set.projIcc (0 : ℝ) 1 zero_le_one r)
  have hg : Continuous g := γ.continuous.comp continuous_projIcc
  have hconst :=
    apply_comp_const_of_scattered f hg 0 1 zero_le_one 1 (right_mem_Icc.mpr zero_le_one)
  have hg0 : g 0 = x := by simp [g]
  have hg1 : g 1 = y := by simp [g]
  rw [← hg0, ← hg1]
  exact hconst.symm

/-- Every continuous real-valued function on a locally connected scattered space is locally
constant. -/
theorem isLocallyConstant_of_locallyConnectedSpace_scatteredSpace
    [LocallyConnectedSpace X] [ScatteredSpace X] (f : C(X, ℝ)) :
    IsLocallyConstant f := by
  let U : Set X := {x : X | ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, f y = f x}
  have hU_open : IsOpen U := by
    rw [isOpen_iff_forall_mem_open]
    intro x ⟨V, hV, hxV, hVc⟩
    refine ⟨V, fun y hyV ↦ ⟨V, hV, hyV, fun z hzV ↦ (hVc z hzV).trans (hVc y hyV).symm⟩, hV, hxV⟩
  have hU_const : ∀ {K : Set X}, K ⊆ U → IsPreconnected K → ∀ x ∈ K, ∀ y ∈ K, f y = f x := by
    intro K hKU hK x hxK y hyK
    have hloc : IsLocallyConstant (fun z : K ↦ f z) := by
      rw [IsLocallyConstant.iff_eventually_eq]
      intro z
      obtain ⟨V, hV, hzV, hVc⟩ := hKU z.property
      filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds
        (hV.mem_nhds hzV)] with w hw
      exact hVc w.val hw
    have : PreconnectedSpace K := Subtype.preconnectedSpace hK
    exact hloc.apply_eq_of_isPreconnected isPreconnected_univ (mem_univ ⟨y, hyK⟩)
      (mem_univ ⟨x, hxK⟩)
  have hU_univ : U = univ := by
    by_contra hne
    obtain ⟨p, hpU, V, hV, hVU⟩ :=
      scatteredSpace_iff_exists_isolated.mp ‹_› Uᶜ (nonempty_compl.mpr hne)
    obtain ⟨C, hCV, hCo, hpC, hCc⟩ :=
      (locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹_› p V hV)
    have hCU : C \ {p} ⊆ U := by
      intro y ⟨hyC, hyp⟩
      by_contra hyU
      exact hyp (mem_singleton_iff.mp (hVU ⟨hCV hyC, hyU⟩))
    have hC_const : ∀ y ∈ C, f y = f p := by
      intro y hyC
      by_cases hyp : y = p
      · exact congrArg f hyp
      · have hCU_open : IsOpen (C ∩ U) := hCo.inter hU_open
        let K : Set X := connectedComponentIn (C ∩ U) y
        have hyK : y ∈ K := mem_connectedComponentIn ⟨hyC, hCU ⟨hyC, hyp⟩⟩
        have hK_sub : K ⊆ C ∩ U := connectedComponentIn_subset (C ∩ U) y
        have hK_open : IsOpen K := hCU_open.connectedComponentIn
        have hK_conn : IsPreconnected K := isPreconnected_connectedComponentIn
        have hp_cl : p ∈ closure K := by
          by_contra hp_ncl
          let W : Set X := ((C ∩ U) \ K) ∪ (C ∩ (closure K)ᶜ)
          have hCU_sdiff_open : IsOpen ((C ∩ U) \ K) := by
            rw [isOpen_iff_forall_mem_open]
            intro z ⟨hzCU, hzK⟩
            refine ⟨connectedComponentIn (C ∩ U) z, ?_, hCU_open.connectedComponentIn,
              mem_connectedComponentIn hzCU⟩
            intro w hw
            refine ⟨connectedComponentIn_subset _ _ hw, fun hwK ↦ hzK ?_⟩
            have heq : connectedComponentIn (C ∩ U) z = K :=
              (connectedComponentIn_eq hw).trans (connectedComponentIn_eq hwK).symm
            exact heq ▸ mem_connectedComponentIn hzCU
          have hW_open : IsOpen W :=
            hCU_sdiff_open.union (hCo.inter isClosed_closure.isOpen_compl)
          have hC_cov : C ⊆ K ∪ W := by
            intro z hzC
            by_cases hzK : z ∈ K
            · exact Or.inl hzK
            · right
              by_cases hzp : z = p
              · exact Or.inr ⟨hzC, hzp ▸ hp_ncl⟩
              · exact Or.inl ⟨⟨hzC, hCU ⟨hzC, hzp⟩⟩, hzK⟩
          obtain ⟨w, -, hwK, hwW⟩ := hCc.isPreconnected K W hK_open hW_open hC_cov
            ⟨y, hyC, hyK⟩ ⟨p, hpC, Or.inr ⟨hpC, hp_ncl⟩⟩
          rcases hwW with ⟨-, hw_nK⟩ | ⟨-, hw_ncl⟩
          · exact hw_nK hwK
          · exact hw_ncl (subset_closure hwK)
        have hK_pre : K ⊆ f ⁻¹' {f y} := fun z hzK ↦
          hU_const (hK_sub.trans inter_subset_right) hK_conn y hyK z hzK
        have hcl_pre : closure K ⊆ f ⁻¹' {f y} :=
          closure_minimal hK_pre (isClosed_singleton.preimage f.continuous)
        exact (hcl_pre hp_cl).symm
    exact hpU ⟨C, hCo, hpC, hC_const⟩
  rw [IsLocallyConstant.iff_eventually_eq]
  intro x
  have hxU : x ∈ U := hU_univ.symm ▸ mem_univ x
  obtain ⟨V, hV, hxV, hVc⟩ := hxU
  filter_upwards [hV.mem_nhds hxV] with y hyV
  exact hVc y hyV

/-- Every connected, locally connected, scattered space is strongly connected. -/
theorem stronglyConnectedSpace_of_preconnectedSpace_locallyConnectedSpace_scatteredSpace
    [PreconnectedSpace X] [LocallyConnectedSpace X] [ScatteredSpace X] :
    StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  exact (isLocallyConstant_of_locallyConnectedSpace_scatteredSpace f).apply_eq_of_isPreconnected
    isPreconnected_univ (mem_univ x) (mem_univ y)

end TopologyByExample
end

end _Consolidated_004
