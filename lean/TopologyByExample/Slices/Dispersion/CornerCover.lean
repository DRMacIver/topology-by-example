/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Corner
public import TopologyByExample.Theorems.Refinements
import Mathlib.Tactic.TypeStar

/-!
# Cover refinements for the corner cubes

Two exceptional corners have a common point in any countable collection
of their neighbourhoods. With one exception the complement of any chosen
neighbourhood there has the ordinary metric topology, and the neighbourhood
itself is a countable union of closed sets in the modified topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.PilotCorner

/-- Any countable sequence of pairs of opposite neighbourhoods shares a diagonal
point. Applying this to refinements of the two punctured cubes obstructs
subparacompactness. -/
theorem not_subparacompact : ¬SubparacompactSpace (Space .double) := by
  apply not_subpara_of_common_point (p := up .double 0) (q := up .double 1)
    ((WithTopology.toTopology_injective _).ne zero_ne_one)
  intro A B ha hb
  let D (n : ℕ) := {t : I | up .double (fun _ ↦ t) ∉ A n ∨
    up .double (fun _ ↦ t) ∉ B n}
  have hc : (⋃ n, D n).Countable := by
    refine countable_iUnion fun n ↦ ?_
    have hs := (small_of_mem_nhds (x := 0) (Or.inl rfl) (ha n)).1.diagonal
    have ht := (small_of_mem_nhds (x := 1) (Or.inr ⟨rfl, rfl⟩) (hb n)).1.diagonal
    exact hs.union ht
  obtain ⟨t, _, ht⟩ := not_subset.mp fun h ↦
    open_uncountable isOpen_univ univ_nonempty (hc.mono h)
  refine ⟨up .double (fun _ ↦ t), fun n ↦ ⟨?_, ?_⟩⟩
  · exact by_contra fun h ↦ ht (mem_iUnion.mpr ⟨n, Or.inl h⟩)
  · exact by_contra fun h ↦ ht (mem_iUnion.mpr ⟨n, Or.inr h⟩)

/-- A countable closed refinement supplies order-one open refinements.
At each step keep the selected member and subtract its closed patch from
every other member. -/
theorem order_one_of_countable_closed {X : Type*} [TopologicalSpace X]
    {U : Set (Set X)} (ho : ∀ u ∈ U, IsOpen u) (hc : ⋃₀ U = univ)
    (F : ℕ → Set X) (hf : ∀ n, IsClosed (F n)) (hn : ∀ x, ∃ n, x ∈ F n)
    (hr : ∀ n, ∃ u ∈ U, F n ⊆ u) :
    ∃ V : ℕ → Set (Set X), (∀ n, OpenRefinement U (V n)) ∧
      ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Subsingleton := by
  choose u hu hs using hr
  refine ⟨fun n ↦ insert (u n) ((fun v ↦ v \ F n) '' U), fun n ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ho _ (hu n)
    · exact (ho v hv).sdiff (hf n)
  · refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    by_cases h : x ∈ F n
    · exact ⟨_, Or.inl rfl, hs n h⟩
    obtain ⟨v, hv, h₀⟩ := Refinements.member hc x
    exact ⟨_, Or.inr ⟨v, hv, rfl⟩, h₀, h⟩
  · rintro _ (rfl | ⟨v, hv, rfl⟩)
    · exact ⟨_, hu n, Subset.rfl⟩
    · exact ⟨v, hv, sdiff_subset⟩
  · obtain ⟨n, hx⟩ := hn x
    refine ⟨n, (subsingleton_singleton (a := u n)).anti ?_⟩
    rintro _ ⟨rfl | ⟨v, -, rfl⟩, hm⟩
    · exact rfl
    · exact (hm.2 hx).elim

variable {r : Rule}

/-- Any open neighbourhood of the unique exceptional point is a countable
union of closed sets in the modified topology. -/
theorem closed_exhaustion (hr : r ≠ .double) {V : Set (Space r)}
    (hv : IsOpen V) (h0 : up r 0 ∈ V) :
    ∃ G : ℕ → Set (Space r), (∀ n, IsClosed (G n)) ∧ (∀ n, G n ⊆ V) ∧
      ∀ x ∈ V, ∃ n, x ∈ G n := by
  obtain ⟨W, ho, he⟩ := (hv.preimage continuous_up).isClosed_compl.isGδ.eq_iInter_nat
  let G (n : ℕ) := down (r := r) ⁻¹' insert 0 (W n)ᶜ
  refine ⟨G, fun n ↦ ?_, fun n x hx ↦ ?_, fun x hx ↦ ?_⟩
  · rw [← isOpen_compl_iff]
    refine ⟨(isClosed_singleton.union (ho n).isClosed_compl).isOpen_compl, ?_⟩
    rintro _ (rfl | ⟨hr', -⟩) h
    · exact (h (Or.inl rfl)).elim
    · exact (hr hr').elim
  · rcases (show down x ∈ insert 0 (W n)ᶜ from hx) with h | h
    · have he' : x = up r 0 := congrArg (up r) h
      exact he'.symm ▸ h0
    · by_contra hh
      have hm : down x ∈ (up r ⁻¹' V)ᶜ := hh
      rw [he] at hm
      exact h (mem_iInter.mp hm n)
  · by_contra h
    have hm : down x ∈ ⋂ n, W n :=
      mem_iInter.mpr fun n ↦ by_contra fun hh ↦ h ⟨n, Or.inr hh⟩
    rw [← he] at hm
    exact hm hx

/-- The one-exception modifications are subparacompact. -/
theorem subparacompact (hr : r ≠ .double) : SubparacompactSpace (Space r) := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, h0⟩ := Refinements.member hc (up r 0)
  obtain ⟨G, hG, hGV, hGV'⟩ := closed_exhaustion hr (ho V hv) h0
  choose u hu hx using fun x ↦ Refinements.member hc (up r x)
  choose F hF hf hf' using fun x ↦ exists_mem_nhds_isClosed_subset
    (((ho _ (hu x)).preimage continuous_up).mem_nhds (hx x))
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover
    (U := fun x ↦ interior (F x)) (fun _ ↦ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hF x)⟩)
  let K (x : Cube) : Set (Space r) := down ⁻¹' (F x ∩ (up r ⁻¹' V)ᶜ)
  have hk (x : Cube) : IsClosed (K x) :=
    closed_down ((hf x).inter ((ho V hv).preimage continuous_up).isClosed_compl)
      (((isOpen_iff.mp (ho V hv)).2 0 (Or.inl rfl) h0).mono inter_subset_right)
  have hct := (countable_range G).union (t.countable_toSet.image K)
  obtain ⟨P, hp⟩ := hct.exists_eq_range ⟨G 0, Or.inl (mem_range_self _)⟩
  have hmem (n : ℕ) : P n ∈ range G ∪ K '' (t : Set Cube) := hp.symm ▸ mem_range_self n
  apply order_one_of_countable_closed ho hc P
  · intro n
    rcases hmem n with ⟨m, he⟩ | ⟨x, _, he⟩
    · exact he ▸ hG m
    · exact he ▸ hk x
  · intro x
    suffices ∃ p ∈ range G ∪ K '' (t : Set Cube), x ∈ p by
      rw [hp] at this
      obtain ⟨_, ⟨n, rfl⟩, hn⟩ := this
      exact ⟨n, hn⟩
    by_cases hm : x ∈ V
    · obtain ⟨m, hxm⟩ := hGV' x hm
      exact ⟨_, Or.inl (mem_range_self m), hxm⟩
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (ht (mem_univ (down x)))
    exact ⟨_, Or.inr ⟨y, hy, rfl⟩, interior_subset hxy, hm⟩
  · intro n
    rcases hmem n with ⟨m, he⟩ | ⟨x, _, he⟩
    · exact ⟨V, hv, he ▸ hGV m⟩
    · rw [← he]
      exact ⟨u x, hu x, fun _ hm ↦ hf' x hm.1⟩

/-- Compactness gives the strong covering property even with both exceptions. -/
theorem stronglyParacompact (r : Rule) : StronglyParacompactSpace (Space r) :=
  strong_of_paracompact

end TopologyByExample.PilotCorner
