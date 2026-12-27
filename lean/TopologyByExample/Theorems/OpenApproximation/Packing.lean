/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenApproximation.Saturation

/-!
# Combining local motions with controlled displacement

When the supports of motions of one colour are disjoint, composing them costs only one
support diameter. A finite colouring thus bounds the total displacement independently
of the number of patches.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenApproximation

variable {X : Type} [MetricSpace X]

namespace Motion

variable {G : Changes X} {B : Set X} (hb : IsCompact B)
    {ι κ : Type} (D : ι → Motion G B) (U : ι → Set X)

include hb

private theorem pack_same (hu : ∀ i, (D i).Within (U i)) (s : Finset ι)
    (hd : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → Disjoint (U i) (U j)) :
    ∃ E : Motion G B, (∀ i ∈ s, ∀ x ∈ B, (D i).value x ⊆ E.value x) ∧
      ∀ x ∈ B, ∀ y ∈ E.value x, y = x ∨ ∃ i ∈ s, x ∈ U i ∧ y ∈ U i := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨identity G hb, by simp, fun _ _ _ h ↦ Or.inl h⟩
  | @insert i s hi ih =>
    have hs := Finset.subset_insert i s
    obtain ⟨E, he, h⟩ := ih (fun _ hj _ hk ↦ hd _ (hs hj) _ (hs hk))
    refine ⟨E.trans (D i) hb, ?_, ?_⟩
    · intro j hj x hx y hy
      rcases Finset.mem_insert.mp hj with rfl | h'
      · exact right hb _ _ hx hy
      · exact left hb _ _ hx (he j h' x hx hy)
    · rintro x hx y ⟨z, hz, hy⟩
      have hy' := hu i z (E.subset x hx hz) y hy
      rcases h x hx z hz with rfl | ⟨j, hj, hxj, hzj⟩
      · exact hy'.imp_right fun h' ↦ ⟨i, Finset.mem_insert_self _ _, h'⟩
      · rcases hy' with rfl | hl
        · exact Or.inr ⟨j, hs hj, hxj, hzj⟩
        have hn : i ≠ j := fun e ↦ hi (e.symm ▸ hj)
        exact (disjoint_left.mp (hd _ (Finset.mem_insert_self _ _) _ (hs hj) hn) hl.1 hzj).elim

private theorem pack_all (c : κ → Motion G B) {δ : ℝ}
    (h : ∀ i, ∀ x ∈ B, ∀ y ∈ (c i).value x, dist x y ≤ δ) (s : Finset κ) :
    ∃ E : Motion G B, (∀ i ∈ s, ∀ x ∈ B, (c i).value x ⊆ E.value x) ∧
      ∀ x ∈ B, ∀ y ∈ E.value x, dist x y ≤ s.card * δ := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨identity G hb, by simp, ?_⟩
    intro x _ y hy
    change y = x at hy
    simp [hy]
  | @insert i s hi ih =>
    obtain ⟨E, he, h'⟩ := ih
    refine ⟨E.trans (c i) hb, ?_, ?_⟩
    · intro j hj x hx y hy
      rcases Finset.mem_insert.mp hj with rfl | hj'
      · exact right hb _ _ hx hy
      · exact left hb _ _ hx (he j hj' x hx hy)
    · rintro x hx y ⟨z, hz, hy⟩
      rw [Finset.card_insert_of_notMem hi, Nat.cast_add, Nat.cast_one, add_mul, one_mul]
      exact (dist_triangle _ z _).trans (add_le_add (h' x hx z hz)
        (h i z (E.subset x hx hz) y hy))

/-- One motion containing all the given motions with a displacement bounded by the
number of colours times a common bound on support diameters. -/
theorem pack [Finite ι] [Fintype κ] (c : ι → κ) {δ : ℝ} (hδ : 0 ≤ δ)
    (hu : ∀ i, (D i).Within (U i))
    (hd : ∀ i j, c i = c j → i ≠ j → Disjoint (U i) (U j))
    (hbnd : ∀ i, ∀ x ∈ U i, ∀ y ∈ U i, dist x y ≤ δ) :
    ∃ E : Motion G B, (∀ i, ∀ x ∈ B, (D i).value x ⊆ E.value x) ∧
      ∀ x ∈ B, ∀ y ∈ E.value x, dist x y ≤ Fintype.card κ * δ := by
  classical
  let := Fintype.ofFinite ι
  let s (j : κ) := Finset.univ.filter (fun i ↦ c i = j)
  have h (j : κ) :=
    pack_same hb D U hu (s j) fun i hi k hk ↦ hd i k
      ((Finset.mem_filter.mp hi).2.trans (Finset.mem_filter.mp hk).2.symm)
  choose E hE hE' using h
  have he (j x) (hx : x ∈ B) (y) (hy : y ∈ (E j).value x) : dist x y ≤ δ := by
    rcases hE' j x hx y hy with rfl | ⟨i, _, hxi, hyi⟩
    · simpa using hδ
    · exact hbnd i _ hxi _ hyi
  obtain ⟨F, hf, hf'⟩ := pack_all hb E he Finset.univ
  refine ⟨F, ?_, hf'⟩
  intro i x hx
  exact (hE (c i) i (by simp [s]) x hx).trans (hf _ (Finset.mem_univ _) x hx)

end Motion

end TopologyByExample.OpenApproximation
