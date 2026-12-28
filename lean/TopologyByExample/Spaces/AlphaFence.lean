/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FenceFanProperties
public import TopologyByExample.Operators.AlphaBases
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Refinements

/-!
# The nowhere dense refinement of the fan of fences

Every neighbourhood of the apex meets uncountably many members of
any open refinement of the cover separating the edges. In particular
the nowhere dense refinement need not preserve para-Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Spaces.FenceFan

open Space

private def vertices : Set Space := {x | ∃ a n, x = vertex a n}

private def edges : Set Space := {x | ∃ a n, x = edge a n}

private theorem open_vertices : IsOpen vertices := by
  simp [isOpen_iff, vertices]

private theorem dense_vertices : Dense vertices := by
  intro x
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  cases x with
  | vertex a n => exact ⟨_, hx, a, n, rfl⟩
  | edge a n =>
    exact ⟨_, (isOpen_iff.mp hu).1 a n hx (.inr <| mem_insert _ _), a, n, rfl⟩
  | apex =>
    obtain ⟨n, hn⟩ := (isOpen_iff.mp hu).2 hx
    exact ⟨vertex ∅ n, hn (show n ≤ n from le_rfl), ∅, n, rfl⟩

private theorem closed_apex : IsClosed ({apex} : Set Space) := by
  simp [← isOpen_compl_iff, isOpen_iff, edgeStar, Set.subset_def]

theorem tHalf : THalfSpace Space := by
  intro x
  cases x with
  | vertex a n => exact .inl (isOpen_vertex a n)
  | apex => exact .inr closed_apex
  | edge a n =>
    right
    rw [← isOpen_compl_iff, isOpen_iff]
    refine ⟨?_, fun _ ↦ ⟨n+1, ?_⟩⟩
    · rintro b m h _ (rfl | rfl | rfl)
      · exact h
      · simp
      simp
    rintro _ h rfl
    exact Nat.not_succ_le_self _ h

theorem scattered : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases hv : ∃ a n, vertex a n ∈ S
  · obtain ⟨a, n, h⟩ := hv
    exact ⟨_, h, _, (isOpen_vertex a n).mem_nhds rfl, inter_subset_left⟩
  by_cases he : ∃ a n, edge a n ∈ S
  · obtain ⟨a, n, h⟩ := he
    refine ⟨_, h, _, (isOpen_edgeStar a n).mem_nhds (mem_insert _ _), ?_⟩
    rintro _ ⟨rfl | rfl | rfl, hx⟩
    · exact rfl
    · exact (hv ⟨_, _, hx⟩).elim
    exact (hv ⟨_, _, hx⟩).elim
  have hm : S ⊆ {apex} := by
    intro x hx
    cases x with
    | apex => exact rfl
    | vertex a n => exact (hv ⟨_, _, hx⟩).elim
    | edge a n => exact (he ⟨_, _, hx⟩).elim
  obtain ⟨x, hx⟩ := hs
  have heq : x = apex := hm hx
  exact ⟨apex, heq ▸ hx, univ, Filter.univ_mem, inter_subset_right.trans hm⟩

theorem weaklySigmaDiscrete : WeaklySigmaDiscreteSpace Space := by
  let D : ℕ → Set Space
    | 0 => {apex}
    | 1 => edges
    | _ + 2 => vertices
  have hall : (⋃ i < 3, D i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    cases x with
    | apex => exact mem_iUnion₂.mpr ⟨0, by decide, rfl⟩
    | edge a n => exact mem_iUnion₂.mpr ⟨1, by decide, a, n, rfl⟩
    | vertex a n => exact mem_iUnion₂.mpr ⟨2, by decide, a, n, rfl⟩
  refine ⟨D, ?_, ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · rintro (_ | _ | n)
    · exact subsingleton_singleton.isDiscrete
    · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
      rintro _ ⟨a, n, rfl⟩
      refine ⟨_, isOpen_edgeStar a n, ?_⟩
      ext y
      cases y <;> simp [edgeStar, D, edges]
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨a, n, rfl⟩
    exact ⟨_, isOpen_vertex a n, inter_eq_left.mpr (singleton_subset_iff.mpr ⟨a, n, rfl⟩)⟩
  · intro n
    by_cases hn : 3 ≤ n
    · have hu : (⋃ i < n, D i) = univ := by
        refine eq_univ_of_forall fun x ↦ ?_
        obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp (hall.symm.subset (mem_univ x))
        exact mem_iUnion₂.mpr ⟨k, hk.trans_le hn, hx⟩
      rw [hu]
      exact isClosed_univ
    have : n = 0 ∨ n = 1 ∨ n = 2 := by omega
    rcases this with rfl | rfl | rfl
    · simp
    · simpa [D] using closed_apex
    have h : (⋃ i < 2, D i) = verticesᶜ := by
      rw [show (2 : ℕ) = 1 + 1 from rfl, biUnion_lt_succ]
      ext x
      cases x <;> simp [D, vertices, edges]
    exact h.symm ▸ open_vertices.isClosed_compl
  obtain ⟨k, _, hx⟩ := mem_iUnion₂.mp (hall.symm.subset (mem_univ x))
  exact mem_iUnion.mpr ⟨k, hx⟩

open NowhereDenseRefinement

private abbrev Y := NowhereDenseRefinement Space

private def cover : Set (Set Y) :=
  {U | IsOpen U ∧ {x ∈ edges | forget.symm x ∈ U}.Subsingleton}

private theorem all_covered : ⋃₀ cover = univ := by
  refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
  by_cases h : forget x ∈ edges
  · obtain ⟨a, n, he⟩ := h
    refine ⟨forget ⁻¹' edgeStar a n, ⟨(isOpen_edgeStar a n).preimage continuous_forget,
      ?_⟩, show forget x ∈ edgeStar a n from he.symm ▸ mem_insert _ _⟩
    rintro _ ⟨⟨b, m, rfl⟩, hb⟩ _ ⟨⟨c, k, rfl⟩, hc⟩
    exact (show edge b m = edge a n from by simpa [edgeStar] using hb).trans
      (show edge c k = edge a n from by simpa [edgeStar] using hc).symm
  have he : IsNowhereDense edges := by
    refine ((isClosed_compl_and_isNowhereDense_compl.mpr
      ⟨open_vertices, dense_vertices⟩).2).mono ?_
    rintro _ ⟨a, n, rfl⟩
    simp [vertices]
  have ho : IsOpen (forget ⁻¹' edgesᶜ : Set Y) :=
    NowhereDenseRefinement.isOpen_iff_diff.mpr ⟨univ, edges, isOpen_univ, he,
      Subset.antisymm (fun _ h ↦ ⟨mem_univ _, h⟩) (fun _ h ↦ h.2)⟩
  exact ⟨_, ⟨ho, fun _ ha ↦ (ha.2 ha.1).elim⟩, h⟩

private theorem edge_vertex {V : Set Y} (ho : IsOpen V) (a : Set ℝ) (n : ℕ)
    (hx : forget.symm (edge a n) ∈ V) : forget.symm (vertex a n) ∈ V := by
  obtain ⟨U, hu, hxU, _, he, hs⟩ := IdealRefinement.isOpen_iff.mp ho _ hx
  exact hs (a := vertex a n) ⟨(isOpen_iff.mp hu).1 a n hxU (.inr (mem_insert _ _)),
    isolated_not_mem (isOpen_vertex a n) he⟩

/-- Local countability at the apex fails for any open refinement separating the edges. -/
theorem alpha_not_paraLindelof : ¬ ParaLindelofSpace (NowhereDenseRefinement Space) := by
  intro h
  obtain ⟨V, hv, hl⟩ := h.refineCover cover (fun _ h ↦ h.1) all_covered
  obtain ⟨T, ht, hk⟩ := hl (forget.symm apex)
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp ht
  obtain ⟨U, hu, hxU, _, he, hs⟩ := IdealRefinement.isOpen_iff.mp ho _ hx
  obtain ⟨n, hn⟩ := (isOpen_iff.mp hu).2 hxU
  have hvT (a : Set ℝ) : forget.symm (vertex a n) ∈ T :=
    hw (@hs (vertex a n) ⟨hn (show n ≤ n from le_rfl),
      isolated_not_mem (isOpen_vertex a n) he⟩)
  have hc (r : ℝ) : ∃ v ∈ V 0, forget.symm (edge {r} n) ∈ v :=
    mem_sUnion.mp ((hv 0).cover.symm.subset (mem_univ _))
  choose v hm hh using hc
  have hi : Function.Injective v := by
    intro r s hrs
    obtain ⟨u, hu, hsub⟩ := (hv 0).refines _ (hm s)
    have eq : edge {r} n = edge {s} n := hu.2
      ⟨⟨_, _, rfl⟩, hsub (hrs ▸ hh r)⟩ ⟨⟨_, _, rfl⟩, hsub (hh s)⟩
    simpa using eq
  apply not_countable_univ (α := ℝ)
  refine countable_of_injective_of_countable_image hi.injOn (hk.mono ?_)
  rintro _ ⟨r, _, rfl⟩
  exact ⟨hm r, _, edge_vertex ((hv 0).isOpen _ (hm r)) _ _ (hh r), hvT _⟩

end TopologyByExample.Spaces.FenceFan
