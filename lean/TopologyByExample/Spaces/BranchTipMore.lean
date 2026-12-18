/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchTipCoherence
public import TopologyByExample.Theorems.DispersionPoint

/-!
# Further properties of the binary tree with a tip

For closure at a point, either a single point specialises to it or the set
escapes all finite families of branches. In the latter case one sequence
converges to every point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.BranchTip

open BranchMAD (branch Node escape)

/-- Every closure is witnessed by a sequence. -/
theorem frechet : FrechetUrysohnSpace Space := by
  classical
  constructor
  intro S x hx
  by_cases h : ∃ y ∈ S, y.paths ⊆ x.paths
  · obtain ⟨y, hy, hs⟩ := h
    exact ⟨fun _ ↦ y, fun _ ↦ hy, tendsto_const_nhds.mono_right (spec hs)⟩
  let V := {y : Space | y.paths ⊆ x.paths}
  have aux (F : Set (Set ℕ)) (hf : F.Finite) :
      (node ⁻¹' S \ ⋃ A ∈ F, branch A).Infinite := by
    intro he
    let E := node ⁻¹' S \ ⋃ A ∈ F, branch A
    have pick (p : E) : ∃ A, A ∈ (node p.val).paths :=
      (not_subset.mp (show ¬ (node p.val).paths ⊆ x.paths from
        fun hs ↦ h ⟨_, p.property.1, hs⟩)).imp fun _ ha ↦ ha.1
    choose f hp using pick
    let G := F ∪ range f
    have hfin : G.Finite := by
      have : Finite E := he
      exact hf.union (finite_range _)
    have hs : S ⊆ ⋃ A ∈ G, line A := by
      intro y hy
      obtain ⟨p, rfl⟩ := surjective_node y
      by_cases hm : p ∈ ⋃ A ∈ F, branch A
      · obtain ⟨A, ha, hb⟩ := mem_iUnion₂.mp hm
        exact mem_iUnion₂.mpr ⟨A, Or.inl ha, hb⟩
      let t : E := ⟨p, hy, hm⟩
      exact mem_iUnion₂.mpr ⟨f t, Or.inr (mem_range_self t), hp t⟩
    let U := V ∪ (⋃ A ∈ G, line A)ᶜ
    have ho : IsOpen U := by
      refine fun y hy ↦ ⟨fun z hz ↦ ?_, G, hfin, ?_⟩
      · rcases hy with hv | hc
        · exact Or.inl (hz.trans hv)
        refine Or.inr fun hm ↦ hc ?_
        obtain ⟨A, ha, hb⟩ := mem_iUnion₂.mp hm
        exact mem_iUnion₂.mpr ⟨A, ha, hz hb⟩
      exact fun _ hm ↦ of_not_not fun hh ↦ hm (Or.inr hh)
    obtain ⟨y, hy, hys⟩ := mem_closure_iff.mp hx _ ho (Or.inl (Subset.rfl : x.paths ⊆ x.paths))
    exact h ⟨y, hys, hy.resolve_right fun k ↦ k (hs hys)⟩
  obtain ⟨T, ht, hi, he⟩ := escape aux
  let e := hi.natEmbedding
  let u : ℕ → Node := fun n ↦ e n
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  refine ⟨node ∘ u, fun n ↦ ht (e n).property, tendsto_nhds.mpr fun U ho hxu ↦ ?_⟩
  obtain ⟨F, hf, hs⟩ := (ho x hxu).2
  have hfin := hf.biUnion fun A _ ↦ he A
  filter_upwards [(hu.tendsto_cofinite.mono_left atTop_le_cofinite).eventually
    hfin.eventually_cofinite_notMem] with n hn
  by_contra hm
  obtain ⟨A, ha, hb⟩ := mem_iUnion₂.mp (hs hm)
  exact hn (mem_iUnion₂.mpr ⟨A, ha, (e n).property, hb⟩)

/-- A countable tree with no open singletons. -/
theorem no_isolated : ¬ HasIsolatedPoint Space := by
  rintro ⟨x, ho⟩
  have he : tip = x := (ho _ rfl).1 tip (empty_subset _)
  subst x
  obtain ⟨F, hf, hs⟩ := (ho _ rfl).2
  obtain ⟨A, ha⟩ := hf.exists_notMem
  apply ha
  refine not_covered hf (Subset.trans ?_ hs)
  rintro y hy rfl
  exact hy

/-- One branch and its complement form a nontrivial connected partition. -/
theorem not_biconnected : ¬ BiconnectedSpace Space := by
  intro h
  let A : Set ℕ := ∅
  have hr : root ∈ line A := show A ∈ root.paths by rw [root_paths]; trivial
  have ht : tip ∈ (line A)ᶜ := fun h ↦ h
  have hl : IsPreconnected (line A) := by
    rintro U V ho hv hc ⟨u, hu, hU⟩ ⟨v, hv', hV⟩
    rcases comparable hu hv' with he | he
    · exact ⟨u, hu, hU, specializes_iff_forall_open.mp he _ hv hV⟩
    exact ⟨v, hv', specializes_iff_forall_open.mp he _ ho hU, hV⟩
  have hc : IsPreconnected (line A)ᶜ := by
    rintro U V ho hv _ ⟨u, _, hU⟩ ⟨v, _, hV⟩
    exact ⟨_, ht, (ho u hU).1 tip (empty_subset _), (hv v hV).1 tip (empty_subset _)⟩
  rcases h.partition_subsingleton _ _ hl hc disjoint_compl_right (union_compl_self _) with hs | hs
  · have he : node (1, ∅) ∈ line A := by simp [line, node, cylinder, branch, A]
    have hm := congrArg Space.paths (hs hr he)
    rw [root_paths] at hm
    have hp : ({0} : Set ℕ) ∈ (node (1, ∅)).paths := hm ▸ mem_univ _
    simp [node, cylinder, branch, Finset.filter_singleton] at hp
    exact (Finset.singleton_nonempty _).ne_empty hp.symm
  exact no_isolated ⟨tip, (hs.eq_singleton_of_mem ht) ▸ (closed_line A).isOpen_compl⟩

/-- The two one-letter words are separated singletons with no disjoint neighbourhoods. -/
theorem not_completelyNormal : ¬ CompletelyNormalSpace Space := by
  classical
  intro h
  let x := node (1, ∅)
  let y := node (1, {0})
  have hm : x ∈ line ∅ := by simp [x, node, line, cylinder, branch]
  have hn : y ∉ line ∅ := by simp [y, node, line, cylinder, branch]
  have hp : y ∈ line {0} := by simp [y, node, line, cylinder, branch, Finset.filter_singleton]
  have hq : x ∉ line {0} := by simp [x, node, line, cylinder, branch, Finset.filter_singleton]
  have h₁ : y ∉ closure {x} := fun hy ↦
    hn (closure_minimal (singleton_subset_iff.mpr hm) (closed_line _) hy)
  have h₂ : x ∉ closure {y} := fun hx ↦
    hq (closure_minimal (singleton_subset_iff.mpr hp) (closed_line _) hx)
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := separatedNhds_iff_disjoint.mpr
    (h.completely_normal (s := {x}) (t := {y})
      (disjoint_singleton_right.mpr h₁) (disjoint_singleton_left.mpr h₂))
  exact disjoint_left.mp hd ((hu x (hx rfl)).1 tip (empty_subset _))
    ((hv y (hy rfl)).1 tip (empty_subset _))

open PrivateExtension

/-- The empty word remains a focal point after adding private leaves. -/
theorem private_focal : HasFocalPoint (PrivateExtension Space) := by
  refine ⟨base root, fun z ↦ specializes_iff_forall_open.mpr fun U ho hx ↦ ?_⟩
  have hs : (proj z).paths ⊆ root.paths := root_paths.symm ▸ subset_univ _
  exact expand_subset ho (show z ∈ expand _ from (ho.1 root hx).1 (proj z) hs)

end TopologyByExample.BranchTip
