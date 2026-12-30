/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TipExtension.Basic
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Countably compact subspaces of an ultrafilter extension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting and extending an argument supplied to the project.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TipExtension

noncomputable section

variable {I : Type*} {U : I → Ultrafilter ℕ}

local notation "X" => Space U
local notation "a" => @Space.node I U
local notation "b" => @Space.tip I U


/-- An infinite set of nodes has an infinite subset small for finitely many ultrafilters. -/
theorem thin {B : Set I} (hb : B.Finite) {A : Set ℕ} (ha : A.Infinite) :
    ∃ D ⊆ A, D.Infinite ∧ ∀ i ∈ B, D ∉ U i := by
  induction B, hb using Set.Finite.induction_on with
  | empty => exact ⟨A, Subset.rfl, ha, by simp⟩
  | @insert i B _ _ ih =>
    obtain ⟨D, hd, hD, he⟩ := ih
    obtain ⟨E, he', F, hf, hi, hj, hdj⟩ := InfiniteThinning.exists_disjoint_infinite_subsets hD
    have hs : ∃ C ⊆ D, C.Infinite ∧ C ∉ U i := by
      by_cases h : E ∈ U i
      · refine ⟨F, hf, hj, fun h' ↦ ?_⟩
        obtain ⟨n, hn, hn'⟩ := Filter.nonempty_of_mem (inter_mem h h')
        exact Set.disjoint_left.mp hdj hn hn'
      exact ⟨E, he', hi, h⟩
    obtain ⟨C, hc, hc', hu⟩ := hs
    refine ⟨C, hc.trans hd, hc', ?_⟩
    rintro j (rfl | h)
    · exact hu
    exact fun h' ↦ he j h (mem_of_superset h' hc)

/-- A set whose node trace is small at all the tips in S cannot accumulate in S. -/
theorem finite_if_small {S T : Set X} (hs : IsCountablyCompact S) (ht : T ⊆ S)
    (h : ∀ i, b i ∈ S → a ⁻¹' T ∉ U i) : T.Finite := by
  by_contra hT
  obtain ⟨x, hx, hp⟩ := hs.exists_accPt_of_infinite ht hT
  cases x with
  | node n =>
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.mp hp _ ((isolated n).mem_nhds rfl)
    exact hne hy
  | tip i =>
    have ho : IsOpen (block U (a ⁻¹' T)ᶜ {i}) :=
      open_block.mpr <| by simpa using Ultrafilter.compl_mem_iff_notMem.mpr (h i hx)
    obtain ⟨y, ⟨hy, hy'⟩, hne⟩ := accPt_iff_nhds.mp hp _ (ho.mem_nhds (tip_mem.mpr rfl))
    cases y with
    | node n => exact node_mem.mp hy hy'
    | tip j => exact hne (congrArg b (tip_mem.mp hy))

/-- First keep only the tips and then thin the nodes against those finitely many tips. -/
theorem finite {S : Set X} (hs : IsCountablyCompact S) : S.Finite := by
  have ht : (b '' (b ⁻¹' S)).Finite := by
    refine finite_if_small hs (image_preimage_subset _ _) fun i _ h ↦ ?_
    obtain ⟨n, j, _, he⟩ := Filter.nonempty_of_mem h
    exact nomatch (show b j = a n from he)
  have hb : (b ⁻¹' S).Finite :=
    Set.Finite.of_finite_image ht
      (show Function.Injective b from fun _ _ he ↦ Space.tip.inj he).injOn
  have ha : (a ⁻¹' S).Finite := by
    by_contra hA
    obtain ⟨D, hd, hd', he⟩ := thin (U := U) hb hA
    have hi : Function.Injective a := fun _ _ e ↦ Space.node.inj e
    refine hd' (Set.Finite.of_finite_image
      (finite_if_small hs (image_subset_iff.mpr hd) ?_) hi.injOn)
    intro i h
    rw [preimage_image_eq _ hi]
    exact he i h
  refine ((ha.image a).union ht).subset ?_
  rintro (n | i) h
  · exact Or.inl ⟨_, h, rfl⟩
  exact Or.inr ⟨_, h, rfl⟩

theorem anticompact : AnticompactSpace X :=
  ⟨fun _ hc ↦ finite hc.isCountablyCompact⟩

theorem strongly_kc (hf : ∀ i, (U i : Filter ℕ) ≤ cofinite) : StronglyKCSpace X := by
  have := t1 hf
  exact ⟨fun _ hc ↦ (finite hc).isClosed⟩

end

end TopologyByExample.TipExtension
