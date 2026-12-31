/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.Levels
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Theorems.Independence.Avoidance

/-!
# Singletons and pairs in the repeated complex

Above one vertex there are uncountably many compatible vertices. Repeating
it gives a countable closed set which cannot be separated from the remaining
vertices even by disjoint open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} [DecidableEq E] {C : Set (Finset E)} (h : IsCccComplex C)

include h in
private theorem pair_point {a b : E} (hab : ({b, a} : Finset E) ∈ C) (m : ℕ) :
    ∃ x : Space (copies C), ∀ i, bits x i = true ↔ i = (a, m) ∨ i = (b, 0) := by
  refine realize_finite h (S := {(a, m), (b, 0)}) ⟨_, Or.inl rfl⟩ hab ?_
  rintro _ ⟨i, hi, rfl⟩
  rcases hi with rfl | hi
  · simp
  · rw [mem_singleton_iff] at hi
    simp [hi]

variable [Uncountable E]

include h in
private theorem many_neighbours : ∃ a : E, ¬ {b | ({b, a} : Finset E) ∈ C}.Countable := by
  obtain ⟨S, hs, he⟩ := avoid h (fun _ ↦ ∅)
  obtain ⟨a, ha⟩ := show ∃ a : E, a ∉ S from by
    by_contra! hall
    exact not_countable_univ (hs.mono fun a _ ↦ hall a)
  refine ⟨a, fun hc ↦ he {a} (h.singleton_mem a) ?_ ?_⟩
  · simpa using ha
  · exact hc.mono fun _ hb ↦ hb.1

omit [Uncountable E] in
private theorem neighbours {a : E} (ha : ¬ {b | ({b, a} : Finset E) ∈ C}.Countable)
    (t : ℕ → ℕ) (U : ℕ → Set (Space (copies C))) (hu : ∀ n, IsOpen (U n))
    (hs : ∀ n, vertex (copies_complex h) (a, t n) ∈ U n) :
    ∃ b ≠ a, ({b, a} : Finset E) ∈ C ∧
      ∀ n x, (∀ i, bits x i = true ↔ i = (a, t n) ∨ i = (b, 0)) → x ∈ U n := by
  choose F hf using fun n ↦ cylinder (hu n) (hs n)
  have hc := (countable_singleton a).union
    (countable_iUnion fun n ↦ ((F n).image Prod.fst).finite_toSet.countable)
  obtain ⟨b, hb, hout⟩ := not_subset.mp (fun hsub ↦ ha (hc.mono hsub))
  refine ⟨b, fun he ↦ hout (Or.inl he), hb, fun n x hx ↦ hf n x fun i hi ↦ ?_⟩
  apply Bool.eq_iff_iff.mpr
  rw [hx, bits_vertex]
  refine ⟨fun he ↦ he.resolve_right ?_, Or.inl⟩
  rintro rfl
  exact hout (Or.inr (mem_iUnion.mpr ⟨n, Finset.mem_image_of_mem Prod.fst hi⟩))

include h in
/-- One of the singleton faces fails to be a Gδ point. -/
theorem not_gdelta_points : ¬ ∀ x : Space (copies C), IsGδ ({x} : Set (Space (copies C))) := by
  intro hg
  obtain ⟨a, ha⟩ := many_neighbours h
  obtain ⟨U, hu, he⟩ := (hg (vertex (copies_complex h) (a, 0))).eq_iInter_nat
  have hm : ∀ n, vertex (copies_complex h) (a, 0) ∈ U n :=
    mem_iInter.mp (he ▸ mem_singleton _)
  obtain ⟨b, hba, hb, hs⟩ := neighbours h ha (fun _ ↦ 0) U hu hm
  obtain ⟨x, hx⟩ := pair_point h hb 0
  have hmem : x ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ hs n x hx
  rw [← he, mem_singleton_iff] at hmem
  rw [hmem] at hx
  exact hba (congrArg Prod.fst ((bits_vertex _ _ _).mp ((hx (b, 0)).mpr (Or.inr rfl))))

include h in
/-- No disjoint open sets separate the copies of one vertex from the other vertices. -/
theorem not_pseudonormal : ¬ PseudonormalSpace (Space (copies C)) := by
  intro hp
  obtain ⟨a, ha⟩ := many_neighbours h
  let v := vertex (copies_complex h)
  let A := range (fun n ↦ v (a, n))
  have hs : A ⊆ range v := by rintro _ ⟨n, rfl⟩; exact mem_range_self _
  obtain ⟨U, V, hu, hv, hau, hbv, hd⟩ := hp.out (countable_range (fun n ↦ v (a, n)))
    (closed_vertices _ hs) (closed_vertices _ (sdiff_subset : range v \ A ⊆ range v))
    disjoint_sdiff_right
  obtain ⟨b, hba, hb, hf⟩ := neighbours h ha id (fun _ ↦ U) (fun _ ↦ hu)
    (fun n ↦ hau (mem_range_self n))
  have hmem : v (b, 0) ∈ V := by
    refine hbv ⟨mem_range_self _, ?_⟩
    rintro ⟨n, hn⟩
    exact hba (congrArg Prod.fst (injective_vertex _ hn.symm))
  obtain ⟨I, hi⟩ := cylinder hv hmem
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset (I.image Prod.snd)
  obtain ⟨x, hx⟩ := pair_point h hb m
  refine disjoint_left.mp hd (hf m x hx) (hi x fun i him ↦ ?_)
  apply Bool.eq_iff_iff.mpr
  rw [hx, show v = vertex (copies_complex h) from rfl, bits_vertex]
  refine ⟨fun he ↦ he.resolve_left ?_, Or.inr⟩
  rintro rfl
  exact hm (Finset.mem_image_of_mem Prod.snd him)

end Punctured

end TopologyByExample.Independence
