/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.MetricSpace.Basic

/-!
# Extending finite chains of open sets from a compact subspace

Each link can be extended to an ambient open set with the prescribed trace, while
the closures of nonconsecutive links remain disjoint. A connected space covered by
a chain with prescribed first and last links meets every link and every
intersection of consecutive links.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PseudoArcExtension

open Set

/-- Extend open links from a compact subspace with subordinate closures and no new intersections
between closures of nonconsecutive links. -/
theorem extend_trace {X : Type*} [MetricSpace X] {K : Set X}
    (hk : IsCompact K) {n : ℕ} (S : Fin n → Set K) (D : Fin n → Set X)
    (hop : ∀ i, IsOpen (S i)) (hd : ∀ i, IsOpen (D i))
    (hsub : ∀ i, ∀ x ∈ closure (S i), (x : X) ∈ D i)
    (ht : ∀ i j, (closure (S i) ∩ closure (S j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) :
    ∃ U : Fin n → Set X, (∀ i, IsOpen (U i)) ∧
      (∀ i, ∀ x : K, (x : X) ∈ U i ↔ x ∈ S i) ∧ (∀ i, closure (U i) ⊆ D i) ∧
      ∀ i j, (closure (U i) ∩ closure (U j)).Nonempty →
        i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
  classical
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let C (i : Fin n) : Set X := Subtype.val '' closure (S i)
  have hC (i : Fin n) : IsClosed (C i) :=
    (isClosed_closure.isCompact.image continuous_subtypeVal).isClosed
  have hCD (i : Fin n) : C i ⊆ D i := by
    rintro _ ⟨x, hx, rfl⟩
    exact hsub i x hx
  choose V hV hCV hVD using fun i ↦ normal_exists_closure_subset (hC i) (hd i) (hCD i)
  choose O hO htrace using fun i ↦ isOpen_induced_iff.mp (hop i)
  have hseparate (i j : Fin n) :
      ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ C i ⊆ A ∧ C j ⊆ B ∧
        (¬ (i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) → Disjoint (closure A) (closure B)) := by
    by_cases hij : i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, subset_univ _, subset_univ _,
        fun h ↦ (h hij).elim⟩
    have hDC : Disjoint (C i) (C j) := by
      rw [Set.disjoint_left]
      rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, heq⟩
      have hxy : x = y := Subtype.ext heq.symm
      exact hij (ht i j ⟨x, hx, hxy ▸ hy⟩)
    have hCi : C i ⊆ (C j)ᶜ := fun _ hx hy ↦ Set.disjoint_left.mp hDC hx hy
    obtain ⟨A, ha, hAi, haC⟩ := normal_exists_closure_subset (hC i) (hC j).isOpen_compl hCi
    have hCj : C j ⊆ (closure A)ᶜ := fun _ hx hy ↦ haC hy hx
    obtain ⟨B, hb, hBj, hbC⟩ :=
      normal_exists_closure_subset (hC j) isClosed_closure.isOpen_compl hCj
    exact ⟨A, B, ha, hb, hAi, hBj, fun _ ↦
      Set.disjoint_left.mpr fun _ hx hy ↦ hbC hy hx⟩
  choose A B ha hb hAi hBj hAB using hseparate
  let U (i : Fin n) := (((O i ∩ V i) ∩ ⋂ j, A i j) ∩ ⋂ j, B j i)
  refine ⟨U, ?_, ?_, ?_, ?_⟩
  · intro i
    exact (((hO i).inter (hV i)).inter (isOpen_iInter_of_finite (ha i))).inter
      (isOpen_iInter_of_finite fun j ↦ hb j i)
  · intro i x
    have hOi : (x : X) ∈ O i ↔ x ∈ S i := by
      change x ∈ Subtype.val ⁻¹' O i ↔ _
      rw [htrace i]
    refine ⟨fun hx ↦ hOi.mp hx.1.1.1, fun hx ↦ ?_⟩
    have hxC : (x : X) ∈ C i := ⟨x, subset_closure hx, rfl⟩
    exact ⟨⟨⟨hOi.mpr hx, hCV i hxC⟩, mem_iInter.mpr fun j ↦ hAi i j hxC⟩,
      mem_iInter.mpr fun j ↦ hBj j i hxC⟩
  · intro i
    exact (closure_mono (show U i ⊆ V i from fun _ hx ↦ hx.1.1.2)).trans (hVD i)
  · rintro i j ⟨x, hxi, hxj⟩
    by_contra hn
    have hi : U i ⊆ A i j := fun _ hx ↦ mem_iInter.mp hx.1.2 j
    have hj : U j ⊆ B i j := fun _ hx ↦ mem_iInter.mp hx.2 i
    exact Set.disjoint_left.mp (hAB i j hn) (closure_mono hi hxi) (closure_mono hj hxj)

/-- A chain cover of a connected space whose endpoints belong only to the extreme links has
nonempty intersections exactly for equal or consecutive indices. -/
theorem consecutive_links {X : Type*} [TopologicalSpace X] [ConnectedSpace X] {n : ℕ}
    (U : Fin n → Set X) (hop : ∀ i, IsOpen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i)
    (ht : ∀ i j, (closure (U i) ∩ closure (U j)).Nonempty →
      i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1)
    {p q : X} (hp : ∀ i, p ∈ U i → i.val = 0) (hq : ∀ i, q ∈ U i → i.val = n - 1) :
    ∀ i j, (U i ∩ U j).Nonempty ↔ i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1 := by
  have hbound {i j : Fin n} (h : (U i ∩ U j).Nonempty) :=
    ht i j (h.mono (Set.inter_subset_inter subset_closure subset_closure))
  obtain ⟨first, hpfirst⟩ := hcov p
  obtain ⟨last, hqlast⟩ := hcov q
  have hnext (i j : Fin n) (hij : j.val = i.val + 1) : (U i ∩ U j).Nonempty := by
    let A := ⋃ k : {k : Fin n // k.val ≤ i.val}, U k
    let B := ⋃ k : {k : Fin n // i.val < k.val}, U k
    have ha : IsOpen A := isOpen_iUnion fun k ↦ hop k
    have hb : IsOpen B := isOpen_iUnion fun k ↦ hop k
    have hab : A ∪ B = univ := by
      apply eq_univ_of_forall
      intro x
      obtain ⟨k, hx⟩ := hcov x
      by_cases hki : k.val ≤ i.val
      · exact Or.inl (mem_iUnion.mpr ⟨⟨k, hki⟩, hx⟩)
      · exact Or.inr (mem_iUnion.mpr ⟨⟨k, Nat.lt_of_not_ge hki⟩, hx⟩)
    have hfirst : first.val ≤ i.val := by rw [hp first hpfirst]; exact Nat.zero_le _
    have hlast : i.val < last.val := by
      have hj := j.isLt
      have hl := hq last hqlast
      omega
    obtain ⟨x, hxA, hxB⟩ := nonempty_inter ha hb hab
      ⟨p, mem_iUnion.mpr ⟨⟨first, hfirst⟩, hpfirst⟩⟩
      ⟨q, mem_iUnion.mpr ⟨⟨last, hlast⟩, hqlast⟩⟩
    obtain ⟨⟨k, hk⟩, hxk⟩ := mem_iUnion.mp hxA
    obtain ⟨⟨l, hl⟩, hxl⟩ := mem_iUnion.mp hxB
    have hkl := (hbound (i := k) (j := l) ⟨x, hxk, hxl⟩).2
    have hki : k = i := Fin.ext (by omega)
    have hlj : l = j := Fin.ext (by omega)
    exact ⟨x, hki ▸ hxk, hlj ▸ hxl⟩
  intro i j
  refine ⟨hbound, fun ⟨hij, hji⟩ ↦ ?_⟩
  rcases lt_trichotomy i.val j.val with h | h | h
  · exact hnext i j (by omega)
  · have heq : i = j := Fin.ext h
    subst j
    by_cases hi : i.val + 1 < n
    · obtain ⟨x, hx, _⟩ := hnext i ⟨i.val + 1, hi⟩ rfl
      exact ⟨x, hx, hx⟩
    · have hiN := i.isLt
      have hlast := hq last hqlast
      have hil : last = i := Fin.ext (by omega)
      exact ⟨q, hil ▸ hqlast, hil ▸ hqlast⟩
  · rw [inter_comm]
    exact hnext j i (by omega)

end TopologyByExample.OpenProblems.Solutions.PseudoArcExtension
