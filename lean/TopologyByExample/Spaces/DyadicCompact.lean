/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicTree
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Spaces.SparseTwin003

/-!
# Compact subspaces of the dyadic tree

A set of nodes with first labels outside the ultrafilter is closed discrete
away from the tip. Hence a compact set outside the tip must be finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DyadicTree

open DyadicTree.Tree

variable {G : Ultrafilter ℕ}

private def label : Tree G.toFilter → ℕ
  | node (i :: _) _ => i
  | _ => 0

private theorem small_labels {K : Set (Tree G.toFilter)} (hk : IsCompact K) (ht : tip ∉ K)
    {A : Set ℕ} (ha : A ∉ G) : (K ∩ label ⁻¹' A).Finite := by
  by_contra hi
  obtain ⟨x, hx, hacc⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hi hk inter_subset_left
  let U := {y | y ≠ tip ∧ (label y ∉ A ∨ y = x)}
  have ho : IsOpen U := by
    refine ⟨fun h ↦ (h.1 rfl).elim, fun s n _ ↦ ?_⟩
    have he : ∀ᶠ i in G.toFilter, i ∉ A := Ultrafilter.compl_mem_iff_notMem.mpr ha
    exact he.mono fun i h m _ _ ↦ ⟨by simp, Or.inl h⟩
  have hxu : x ∈ U := ⟨fun he ↦ ht (he ▸ hx), Or.inr rfl⟩
  obtain ⟨y, ⟨hy, hym⟩, hne⟩ := accPt_iff_nhds.mp hacc _ (ho.mem_nhds hxu)
  exact hne (hy.2.resolve_left (not_not.mpr hym.2))

variable [Fact (G.toFilter ≤ cofinite)]

/-- A compact subset avoiding the tip is finite. -/
theorem finite_of_compact {K : Set (Tree G.toFilter)} (hk : IsCompact K) (ht : tip ∉ K) :
    K.Finite := by
  have h : (label '' K).Finite := by
    by_contra hi
    obtain ⟨A, ha, hinf, hsmall⟩ := exists_infinite_subset_notMem hi G
    apply hinf
    refine ((small_labels hk ht hsmall).image label).subset fun i hi ↦ ?_
    obtain ⟨x, hx, rfl⟩ := ha hi
    exact ⟨x, ⟨hx, hi⟩, rfl⟩
  have hm := SingleUltrafilter.notMem_of_finite (F := G) (Fact.out : G.toFilter ≤ cofinite) h
  exact (small_labels hk ht hm).subset fun _ hx ↦
    ⟨hx, mem_image_of_mem _ hx⟩

private theorem isolate {K : Set (Tree G.toFilter)} (hk : IsCompact K) {x : Tree G.toFilter}
    (hx : x ≠ tip) :
    ∃ U : Set (Tree G.toFilter), IsOpen U ∧ x ∈ U ∧ ∀ y ∈ K, y ∈ U → y = x := by
  cases x with
  | tip => exact (hx rfl).elim
  | node s n =>
    obtain ⟨N, hn⟩ := exists_cut s n
    have hf := finite_of_compact (hk.diff (open_tailSet N)) (fun h ↦ h.2 (.inl rfl))
    refine ⟨_, (open_above N).sdiff (hf.sdiff (t := {node s n})).isClosed,
      ⟨⟨s, n, rfl, hn⟩, fun h ↦ h.2 rfl⟩, ?_⟩
    rintro _ hy ⟨⟨t, m, rfl, hm⟩, h⟩
    by_contra he
    refine h ⟨⟨hy, ?_⟩, he⟩
    rintro (h' | ⟨u, k, eq, hk'⟩)
    · cases h'
    obtain ⟨rfl, rfl⟩ := node.inj eq
    omega

private theorem hausdorff {K : Set (Tree G.toFilter)} (hk : IsCompact K) : T2Space K := by
  have sep (x y : K) (h : x.val ≠ tip) (hne : x ≠ y) :
      ∃ U V : Set K, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
    obtain ⟨U, ho, hx, hu⟩ := isolate hk h
    exact ⟨_, {x}ᶜ, ho.preimage continuous_subtypeVal, isClosed_singleton.isOpen_compl, hx,
      hne.symm, disjoint_left.mpr fun z hz h' ↦ h' (Subtype.ext (hu _ z.property hz))⟩
  constructor
  intro x y hne
  by_cases h : x.val = tip
  · have hy : y.val ≠ tip := fun he ↦ hne (Subtype.ext (h.trans he.symm))
    obtain ⟨U, V, ho, hp, hu, hv, hd⟩ := sep y x hy hne.symm
    exact ⟨V, U, hp, ho, hv, hu, hd.symm⟩
  exact sep x y h hne

instance : KCSquare (Tree G.toFilter) := by
  refine kcSquare_iff.mpr fun K hk ↦ ⟨isClosed_of_closure_subset fun x hx ↦ ?_, hausdorff hk⟩
  by_cases h : x = tip
  · by_contra ht
    exact ht ((finite_of_compact hk (h ▸ ht)).isClosed.closure_subset hx)
  obtain ⟨U, ho, hu, he⟩ := isolate hk h
  obtain ⟨y, hy, hyk⟩ := mem_closure_iff.mp hx U ho hu
  exact he y hyk hy ▸ hyk

end TopologyByExample.DyadicTree
