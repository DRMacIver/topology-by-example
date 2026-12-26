/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Clusters

/-!
# Selecting a subsequence by complete normality

A right-separated sequence of points in the closure of a range admits an injective
choice of indices whose cluster points belong to the boundary of that sequence. We
first construct pairwise disjoint neighborhoods and then use complete normality to
exclude any extra accumulation points of those neighborhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff.FreeTower

variable {X : Type*} [TopologicalSpace X] [CompletelyNormalSpace X]

/-- Given a closed set disjoint from a set of points, exclude from the closure of an
open neighborhood all points of the closed set outside the original closure. -/
theorem trim {P T : Set X} (ht : IsClosed T) (hpt : Disjoint P T) :
    ∃ U : Set X, IsOpen U ∧ P ⊆ U ∧ closure U ∩ T ⊆ closure P := by
  have h₁ : Disjoint (closure P) (T \ closure P) :=
    disjoint_sdiff_self_right
  have h₂ : Disjoint P (closure (T \ closure P)) :=
    hpt.mono_right (closure_minimal sdiff_subset ht)
  obtain ⟨U, V, hu, hv, hp, hq, hd⟩ :=
    separatedNhds_iff_disjoint.mpr (CompletelyNormalSpace.completely_normal h₁ h₂)
  have h : closure U ⊆ Vᶜ := closure_minimal hd.subset_compl_right hv.isClosed_compl
  exact ⟨U, hu, hp, fun _ hx ↦ Classical.byContradiction fun hnp ↦ h hx.1 (hq ⟨hx.2, hnp⟩)⟩

/-- Select a subsequence accumulating only at points of the boundary of a right-separated
sequence, with no new cluster points elsewhere. -/
theorem diagonal [T1Space X] (p d : ℕ → X)
    (hr : ∀ i, p i ∉ closure (p '' Ioi i)) (hp : ∀ i, p i ∈ closure (range d)) :
    ∃ j : ℕ → ℕ, Function.Injective j ∧
      clusterSet d (range j) ⊆ closure (range p) \ range p := by
  have hsep (i : ℕ) := normal_separation (isClosed_singleton (x := p i))
    (isClosed_closure (s := p '' Ioi i)) (disjoint_singleton_left.mpr (hr i))
  choose O V ho hv hpo hpv hd using hsep
  let T := ⋂ i, closure (V i)
  have ht : Disjoint (range p) T := by
    rw [disjoint_left]
    rintro _ ⟨i, rfl⟩ hi
    exact (closure_minimal (hd i).symm.subset_compl_right (ho i).isClosed_compl
      (mem_iInter.mp hi i)) (hpo i rfl)
  obtain ⟨U, hu, hpu, hcut⟩ := trim (isClosed_iInter fun _ ↦ isClosed_closure) ht
  have hchoose (i : ℕ) :
      ∃ k, d k ∈ O i ∩ U ∩ ⋂ m ∈ Finset.range i, V m := by
    have hopen := ((ho i).inter hu).inter
      (isOpen_biInter_finset (s := Finset.range i) fun m _ ↦ hv m)
    have hi : p i ∈ O i ∩ U ∩ ⋂ m ∈ Finset.range i, V m :=
      ⟨⟨hpo i rfl, hpu (mem_range_self i)⟩, mem_iInter₂.mpr fun m hm ↦
        hpv m (subset_closure ⟨i, Finset.mem_range.mp hm, rfl⟩)⟩
    obtain ⟨_, h, k, rfl⟩ := mem_closure_iff.mp (hp i) _ hopen hi
    exact ⟨k, h⟩
  choose j hj using hchoose
  have hV {m n} (h : m < n) : d (j n) ∈ V m :=
    mem_iInter₂.mp (hj n).2 m (Finset.mem_range.mpr h)
  have hne {m n} (h : m < n) : j m ≠ j n := fun he ↦
    disjoint_left.mp (hd m) (hj m).1.1 (he.symm ▸ hV h)
  refine ⟨j, fun m n h ↦ le_antisymm (le_of_not_gt fun h' ↦ hne h' h.symm)
    (le_of_not_gt fun h' ↦ hne h' h), fun y hy ↦ ?_⟩
  have hyU : y ∈ closure U := by
    refine closure_mono ?_ (clusterSet_subset d _ hy)
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    exact (hj i).1.2
  have hyT : y ∈ T := by
    refine mem_iInter.mpr fun i ↦ ?_
    have hfin : (range j \ j '' Ioi i).Finite := by
      refine ((finite_Iic i).image j).subset ?_
      rintro _ ⟨⟨n, rfl⟩, hn⟩
      exact ⟨n, mem_Iic.mpr (le_of_not_gt fun h ↦ hn ⟨n, h, rfl⟩), rfl⟩
    refine closure_mono ?_ (clusterSet_subset d _ (clusterSet_mono_mod d hfin hy))
    rintro _ ⟨_, ⟨n, hn, rfl⟩, rfl⟩
    exact hV hn
  exact ⟨hcut ⟨hyU, hyT⟩, fun h ↦ disjoint_left.mp ht h hyT⟩

end TopologyByExample.CompactHausdorff.FreeTower
