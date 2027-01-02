/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Piece
public import TopologyByExample.Theorems.Transversal.FullCover
import all TopologyByExample.Theorems.Transversal.FullCover
public import TopologyByExample.Theorems.Transversal.Embedding
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Passing the partial dichotomy through countable covers

Partial selection need not survive restriction to a subfamily. To
transfer the dichotomy, we eliminate partial transversals on one
piece at a time and take row i after the first i + 1 refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

open Transversal

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → Set X}

omit [TopologicalSpace X] in
private theorem finite_indices (hd : Pairwise (Disjoint on s)) {A : Set X} (ha : A.Finite) :
    {i | (s i ∩ A).Nonempty}.Finite := by
  have hf (z : X) : {i | z ∈ s i}.Finite := by
    apply Set.Subsingleton.finite
    exact fun _ hi _ hj ↦ by_contra fun hn ↦ disjoint_left.mp (hd hn) hi hj
  refine (ha.biUnion fun z _ ↦ hf z).subset ?_
  rintro i ⟨z, hz, hm⟩
  exact mem_iUnion₂.mpr ⟨z, hm, hz⟩

private theorem eliminate_countably (hs : Rows x s) (hd : Pairwise (Disjoint on s))
    (hn : ∀ A, Converges x A → {i | (s i ∩ A).Infinite}.Finite) {K : ℕ → Set X}
    (hk : ∀ n, ∃ hx : x ∈ K n, PartialAt (⟨x, hx⟩ : K n)) :
    ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      ∀ n, ∀ A ⊆ K n, Converges x A → {i | (t i ∩ A).Nonempty}.Finite := by
  let R := {r : ℕ → Set X | ∀ i, r i ⊆ s i ∧ (r i).Infinite}
  have step (n) (r : R) : ∃ t : R, t.val ≤ r.val ∧
      ∀ A ⊆ K n, Converges x A → {i | (t.val i ∩ A).Nonempty}.Finite := by
    have sub (i) := (r.property i).1
    have hr : Rows x r.val := fun i ↦
      ⟨(hs i).1.mono (sub i), (r.property i).2, (hs i).2.2.subset (sub i)⟩
    obtain ⟨hx, hp⟩ := hk n
    obtain ⟨t, ht, hi, he⟩ := hp.eliminate hr
      (fun i j hij ↦ (hd hij).mono (sub i) (sub j))
      (fun A ha ↦ (hn _ ha).subset fun i him ↦ Set.Infinite.mono
        (inter_subset_inter (sub i) Subset.rfl) him)
    exact ⟨⟨t, fun i ↦ ⟨(ht i).trans (sub i), hi i⟩⟩, ht, he⟩
  choose f hle hgood using step
  let g : ℕ → R := Nat.rec ⟨s, fun i ↦ ⟨Subset.rfl, (hs i).2.1⟩⟩ f
  have hmono : Antitone fun n ↦ (g n).val := antitone_nat_of_succ_le fun n ↦ hle n (g n)
  let t i := (g (i + 1)).val i
  refine ⟨t, fun i ↦ ((g (i + 1)).property i).1, fun i ↦ ((g (i + 1)).property i).2, ?_⟩
  intro n A hA hl
  refine ((finite_Iio n).union (hgood n (g n) _ hA hl)).subset ?_
  rintro i ⟨z, hz, hm⟩
  rcases lt_or_ge i n with h | h
  · exact .inl h
  exact .inr ⟨z, hmono (Nat.succ_le_succ h) i hz, hm⟩

/-- Transfer the partial dichotomy along a countable cover cofinal
modulo finite sets for convergence on each countable support. -/
theorem partialAt_of_cover
    (h : ∀ D : Set X, D.Countable → x ∈ D → ∃ K : ℕ → Set X, AbsorbsOn x D K ∧
      ∀ n, ∃ hx : x ∈ K n, PartialAt (⟨x, hx⟩ : K n)) :
    PartialAt x := by
  intro s hs hd ht
  let D := insert x (⋃ i, s i)
  obtain ⟨K, hc, hk⟩ := h D ((countable_iUnion fun i ↦ (hs i).1).insert x) (mem_insert _ _)
  by_contra hn
  obtain ⟨t, hsub, hi, he⟩ := eliminate_countably hs hd
    (fun A ha ↦ not_infinite.mp fun hin ↦ hn ⟨A, ha, hin⟩) hk
  obtain ⟨A, ha, hm⟩ := ht t hsub hi
  obtain ⟨n, hf⟩ := hc (A ∩ D) inter_subset_right (ha.subset inter_subset_left)
  apply hm
  refine ((he n (A ∩ K n) inter_subset_right (ha.subset inter_subset_left)).union
    (finite_indices hd hf)).subset ?_
  rintro i ⟨z, hz, hza⟩
  by_cases hzn : z ∈ K n
  · exact .inl ⟨z, hz, hza, hzn⟩
  have hz' := hsub i hz
  exact .inr ⟨z, hz', ⟨hza, mem_insert_of_mem _ (mem_iUnion.mpr ⟨i, hz'⟩)⟩, hzn⟩

end TopologyByExample.Alpha
