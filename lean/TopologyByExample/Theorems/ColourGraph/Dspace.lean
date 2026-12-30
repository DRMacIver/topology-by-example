/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Rectangles
public import TopologyByExample.Theorems.ColourGraph.Stable
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.NodecCategory
public import TopologyByExample.Theorems.SparseTwin062

/-!
# Discrete kernels from right-separated sets on a graph

A greedy choice for a neighbourhood assignment gives a right-separated
set. Group its points by the vertical intervals in their assigned
rectangles. Each group projects to a nowhere dense subset of the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open TopologicalSpace

variable {X D Y : Type*} [TopologicalSpace X] [TopologicalSpace D] [TopologicalSpace Y]

omit [TopologicalSpace X] in
/-- Pick a covering subset by taking points not already covered by
earlier choices. Every nonempty subfamily has a first member. -/
theorem greedy_cover (N : X → Set X) (hn : ∀ x, x ∈ N x) :
    ∃ S : Set X, (⋃ x ∈ S, N x) = univ ∧
      ∀ T ⊆ S, T.Nonempty → ∃ x ∈ T, ∀ y ∈ T, y ∈ N x → y = x := by
  let r := @WellOrderingRel X
  have hw : WellFounded r := WellOrderingRel.isWellOrder.wf
  let F (x : X) (p : ∀ y, r y x → Prop) := ∀ y (h : r y x), p y h → x ∉ N y
  let S : Set X := {x | hw.fix F x}
  have he (x : X) : x ∈ S ↔ ∀ y, r y x → y ∈ S → x ∉ N y := by
    change hw.fix F x ↔ _
    rw [hw.fix_eq F x]
    rfl
  refine ⟨S,eq_univ_of_forall fun x ↦ ?_,fun T ht hne ↦ ?_⟩
  · by_cases hm : x ∈ S
    · exact mem_iUnion₂.mpr ⟨x,hm,hn x⟩
    rw [he] at hm
    push Not at hm
    obtain ⟨y,_,hy,hx⟩ := hm
    exact mem_iUnion₂.mpr ⟨y,hy,hx⟩
  let x := hw.min T hne
  have hx : x ∈ T := hw.min_mem _ _
  refine ⟨x,hx,fun y hy hm ↦ ?_⟩
  rcases trichotomous_of WellOrderingRel y x with h|h|h
  · exact (hw.not_lt_min T hy h).elim
  · exact h
  exact ((he y).mp (ht hy) x h (ht hx) hm).elim

namespace GraphMap

variable (g : GraphMap X D Y) [T1Space D]

private theorem projected_thin (hi : ¬ HasIsolatedPoint D) (N : X → Set X) {S : Set X}
    (hs : ∀ T ⊆ S, T.Nonempty → ∃ x ∈ T, ∀ y ∈ T, y ∈ N x → y = x) {K : Set Y} :
    IsNowhereDense (g.base '' {x ∈ S | g.value x ∈ K ∧
      ∃ H, IsOpen H ∧ g.base x ∈ H ∧ g.rect H K ⊆ N x}) := by
  let T := {x ∈ S | g.value x ∈ K ∧
      ∃ H, IsOpen H ∧ g.base x ∈ H ∧ g.rect H K ⊆ N x}
  let U := interior (closure (g.base '' T))
  change U = ∅
  refine not_nonempty_iff_eq_empty.mp ?_
  rintro ⟨d,hd⟩
  obtain ⟨_,hd',z,hz,rfl⟩ := mem_closure_iff.mp (interior_subset hd) U isOpen_interior hd
  obtain ⟨x,hx,hx'⟩ := hs (T ∩ g.base ⁻¹' U) (fun _ h ↦ h.1.1) ⟨z,hz,hd'⟩
  obtain ⟨H,ho,hm,hn⟩ := hx.1.2.2
  have he : H ∩ U = {g.base x} := by
    refine subset_antisymm (fun a ha ↦ ?_) (singleton_subset_iff.mpr ⟨hm,hx.2⟩)
    by_contra hne
    obtain ⟨_,hb,y,hy,rfl⟩ := mem_closure_iff.mp (interior_subset ha.2) _
      ((ho.inter isOpen_interior).sdiff isClosed_singleton) ⟨ha,hne⟩
    exact hb.2 (congrArg g.base (hx' y ⟨hy,hb.1.2⟩ (hn ⟨hb.1.1,hy.2.1⟩)))
  exact hi ⟨_,he ▸ ho.inter isOpen_interior⟩

include g in
/-- Every graph over a crowded nodec T₁ P-space with second-countable
vertical space is a D-space in van Douwen's sense. The base is
automatically Baire. -/
theorem dspace [PSpace D] [SecondCountableTopology Y]
    (hd : NodecSpace D) (hi : ¬ HasIsolatedPoint D) : VanDouwenDSpace X := by
  have : BaireSpace D := NodecSpace.baire_of_almostP hd AlmostPSpace.of_pSpace
  intro N hn
  obtain ⟨S,hcov,hs⟩ := greedy_cover N fun x ↦ (hn x).1
  obtain ⟨K,hk⟩ := exists_seq_basis Y
  let R (n : ℕ) := {x ∈ S | g.value x ∈ K n ∧
    ∃ H, IsOpen H ∧ g.base x ∈ H ∧ g.rect H (K n) ⊆ N x}
  let B (n : ℕ) := g.base '' R n
  have hB (n : ℕ) : IsNowhereDense (B n) := g.projected_thin hi N hs
  have hU : IsNowhereDense (⋃ n, B n) := by
    apply (isClosed_isNowhereDense_iff_compl.mpr ?_).2
    rw [compl_iUnion]
    have ho (n : ℕ) := (hd _ (hB n)).isOpen_compl
    exact ⟨PSpace.isOpen_iInter _ ho,dense_iInter_of_isOpen ho
      fun n ↦ (isClosed_isNowhereDense_iff_compl.mp ⟨hd _ (hB n),hB n⟩).2⟩
  have hb : g.base '' S ⊆ ⋃ n, B n := by
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨H,V,ho,hv,hm,ht⟩ := g.rectangle (hn x).2 (hn x).1
    obtain ⟨_,⟨n,rfl⟩,h',hsub⟩ := hk.exists_subset_of_mem_open
      (show g.value x ∈ V from hm.2) hv
    exact mem_iUnion.mpr ⟨n,x,⟨hx,h',H,ho,hm.1,
      fun _ h ↦ ht ⟨h.1,hsub h.2⟩⟩,rfl⟩
  have hc (T : Set X) (ht : T ⊆ S) : IsClosed T := by
    have he := (hd _ (hU.mono ((image_mono ht).trans hb))).preimage g.continuous_base
    rwa [preimage_image_eq _ g.injective] at he
  refine ⟨S,hc S Subset.rfl,?_,hcov⟩
  refine isDiscrete_iff_forall_subset_exists_isOpen.mpr fun T ht ↦ ?_
  exact ⟨_,(hc (S \ T) sdiff_subset).isOpen_compl,by grind⟩

end GraphMap

end TopologyByExample.ColourGraph
