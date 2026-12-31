/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterWords.Stars
public import TopologyByExample.Theorems.SmallClasses

/-!
# Compact sets of words

A compact set can meet only finitely many child cones
outside any given star. If it meets infinitely many child
cones in all, every injective sequence indexing them tends
to the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- The letters labelling the child cones that meet a given set. -/
def branches (s : Tree F) (K : Set (Tree F)) : Set ι :=
  {a | (K ∩ cone (ext a s)).Nonempty}

/-- Compact sets have only finitely many branches outside a star. -/
theorem finite_branches_sdiff (h : OmitsPoints F) (s : Tree F)
    {K : Set (Tree F)} (hk : IsCompact K) {S : Set ι} (hs : S ∈ F) :
    (branches s K \ S).Finite := by
  have hc := (hk.inter_right (clopen_cone h s).1).inter_right (isOpen_star s hs).isClosed_compl
  obtain ⟨J,hJ⟩ := hc.elim_finite_subcover (fun a ↦ cone (ext a s))
    (fun _ ↦ isOpen_cone _) fun t ht ↦ mem_iUnion.mpr (exists_ext ht.1.2
      (fun he ↦ ht.2 (he.symm ▸ centre _ _)))
  refine J.finite_toSet.subset ?_
  rintro a ⟨⟨t,hk',ht⟩,ha⟩
  have hn : t ∉ star s S := by
    rintro (rfl | hm)
    · exact self_notMem_cone_ext _ _ ht
    obtain ⟨b,hb,hm⟩ := mem_iUnion₂.mp hm
    exact ha (eq_of_mem_cone_ext hm ht ▸ hb)
  obtain ⟨b,hb,hm⟩ := mem_iUnion₂.mp
    (hJ ⟨⟨hk',cone_subset (ext_mem_cone _ _) ht⟩,hn⟩)
  exact eq_of_mem_cone_ext hm ht ▸ hb

/-- If no sequence tends to the filter, every compact set branches
only finitely at each node. -/
theorem finite_branches (h : NoLimit F) (s : Tree F)
    {K : Set (Tree F)} (hk : IsCompact K) : (branches s K).Finite := by
  by_contra hi
  let e := Set.Infinite.natEmbedding (branches s K) hi
  let g (n : ℕ) := (e n).val
  have hinj : Injective g := Subtype.val_injective.comp e.injective
  refine h g (tendsto_def.mpr fun S hs ↦ ?_)
  have hf := (finite_branches_sdiff h.ne s hk hs).preimage hinj.injOn
  filter_upwards [hf.eventually_cofinite_notMem.filter_mono atTop_le_cofinite] with n hn
  exact by_contra fun h' ↦ hn ⟨(e n).property,h'⟩

/-- Without a sequence tending to the filter all compact sets are finite. -/
theorem anticompact (h : NoLimit F) : AnticompactSpace (Tree F) := by
  refine ⟨fun K hk ↦ hk.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun s hs ↦ ?_)⟩
  have he : ∀ᶠ b in F, ∀ a ∈ branches s K, b ≠ a :=
    (finite_branches h s hk).eventually_all.mpr fun a _ ↦ h.ne a
  have hm : (branches s K)ᶜ ∈ F := he.mono fun b hb ha ↦ hb b ha rfl
  refine ⟨_,isOpen_star s hm,subset_antisymm ?_ (singleton_subset_iff.mpr ⟨centre _ _,hs⟩)⟩
  rintro t ⟨ht | ht,hk'⟩
  · exact ht
  obtain ⟨a,ha,ht⟩ := mem_iUnion₂.mp ht
  exact (ha ⟨t,hk',ht⟩).elim

/-- A sequence tending to the filter gives a nontrivial convergent
sequence at every node. -/
theorem tendsto_ext {g : ℕ → ι} (hg : Tendsto g atTop F) (s : Tree F) :
    Tendsto (fun n ↦ ext (g n) s) atTop (𝓝 s) := by
  refine tendsto_nhds.mpr fun U ho hs ↦ ?_
  filter_upwards [hg (allowed_mem ho hs)] with n hn
  exact hn (self_mem_cone _)

/-- A filter tree is sequentially discrete exactly when no sequence
of letters tends to the filter. -/
theorem sequentially_discrete_iff : SequentiallyDiscreteSpace (Tree F) ↔ NoLimit F := by
  refine ⟨fun hd g hg ↦ ?_,sequentiallyDiscreteSpace⟩
  let s : Tree F := []
  obtain ⟨n,hn⟩ := (hd.eventually_eq_of_tendsto _ s (tendsto_ext hg s)).exists
  exact Nat.succ_ne_self (List.length s) (congrArg (fun t : Tree F ↦ List.length t) hn)

/-- On a tree for a free filter the absence of nontrivial
convergent sequences already implies anticompactness. -/
theorem anticompact_iff (h : OmitsPoints F) : AnticompactSpace (Tree F) ↔ NoLimit F := by
  have := t1 h
  exact ⟨fun _ ↦ sequentially_discrete_iff.mp AnticompactSpace.sequentiallyDiscreteSpace,
    anticompact⟩

end TopologyByExample.FilterTree
