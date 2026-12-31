/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsNoethMatrixStage
import all TopologyByExample.Theorems.AlphaProductsPlans

/-!
# Preserving free sets for the Fréchet property

If a set meets infinitely many tests infinitely often, no finite
union of tests and rows can cover it. Fewer than 𝔭 old tests therefore
allow an infinite part with finite trace on each old test and each row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal Filter

namespace TopologyByExample.Alpha.NoethMatrix

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

/-- The set has infinite support in the almost disjoint test family. -/
def Many {J : Type} (F : J → Set D) (S : Set D) : Prop :=
  {j | (S ∩ F j).Infinite}.Infinite

private theorem uncovered {J I : Type} {F : J → Set D}
    (hr : ∀ j n, (row n ∩ F j).Finite)
    (had : ∀ i j, i ≠ j → (F i ∩ F j).Finite)
    (g : I → J) {S : Set D} (hs : Many F S) (L : Finset (I ⊕ ℕ)) :
    ∃ x : S, ∀ j ∈ L, x.val ∉ Sum.elim (F ∘ g) row j := by
  let M : I ⊕ ℕ → Set J := Sum.elim (fun i ↦ {g i}) fun _ ↦ ∅
  have hm (j) : (M j).Finite := by
    cases j
    · exact finite_singleton _
    exact finite_empty
  obtain ⟨a, ha, hn⟩ := hs.exists_notMem_finite
    (L.finite_toSet.biUnion (t := M) fun j _ ↦ hm j)
  let G := Sum.elim (F ∘ g) row
  have hf (j) (hj : j ∈ (L : Set (I ⊕ ℕ))) : (G j ∩ F a).Finite := by
    cases j with
    | inl i =>
      exact had (g i) a (fun e ↦ hn (mem_iUnion₂.mpr ⟨.inl i, hj, e.symm⟩))
    | inr n => exact hr a n
  obtain ⟨x, ⟨hx, hxa⟩, hu⟩ :=
    (show (S ∩ F a).Infinite from ha).exists_notMem_finite (L.finite_toSet.biUnion hf)
  exact ⟨⟨x, hx⟩, fun j hj h ↦ hu (mem_iUnion₂.mpr ⟨j, hj, h, hxa⟩)⟩

/-- A promised free part of a set with infinite support can always be
chosen against fewer than 𝔭 existing tests. -/
theorem free_part {J I : Type} {F : J → Set D}
    (p : Plan) (hp : Suitable p) (hi : #I < pseudoIntersectionNumber)
    (hr : ∀ j n, (row n ∩ F j).Finite)
    (had : ∀ i j, i ≠ j → (F i ∩ F j).Finite) (g : I → J)
    {S : Set D} (hs : Many F S) : ∃ W, p.small W ∧ Free (F ∘ g) S W := by
  let G := Sum.elim (F ∘ g) row
  obtain ⟨u, hu⟩ := exists_eventually_of_lt_pseudoIntersectionNumber
    (PowerMatrices.add_countable hi) (fun j (x : S) ↦ x.val ∉ G j) (uncovered hr had g hs)
  let f := Subtype.val ∘ u
  have hf (j) : (G j ∩ range f).Finite := by
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hu j)
    refine ((finite_Iio N).image f).subset ?_
    rintro _ ⟨h, n, rfl⟩
    exact ⟨n, show n < N from lt_of_not_ge fun hn ↦ hN n hn h, rfl⟩
  refine ⟨range f, hp _ (fun n ↦ hf (.inr n)), range_subset_iff.mpr fun n ↦ (u n).property,
    ?_, fun i ↦ ?_⟩
  · intro h
    obtain ⟨n, hn⟩ := ((h.image Prod.fst).eventually_all.mpr fun i _ ↦ hu (.inr i)).exists
    exact hn (f n).1 (mem_image_of_mem _ (mem_range_self n)) rfl
  rw [inter_comm]
  exact hf (.inl i)

end TopologyByExample.Alpha.NoethMatrix
