/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.TietzeExtension
import Mathlib.Logic.Equiv.Nat

/-!
# Extending a decomposition along a closed embedding

Interleave the images of the original closed sets with the closed sets covering the
complement of the embedding. Point-finiteness is preserved because each point has at
most one preimage. The real coordinates separating points on an original closed set
extend by Tietze's theorem and still separate points on its image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.ArclessPol

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The complement of `M` has a point-finite countable closed cover by countable-dimensional
sets, each admitting finitely many continuous real coordinates separating its points. -/
@[expose] public def Layered (M : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ (⋃ n, F n) = Mᶜ ∧
    (∀ x, {n | x ∈ F n}.Finite) ∧ (∀ n, CountableDimensionalSpace (F n)) ∧
    ∀ n, ∃ (k : ℕ) (f : Fin k → C(X, ℝ)), InjOn (fun x i ↦ f i x) (F n)

variable [NormalSpace Y] {j : X → Y}

private theorem extend_coordinates (hj : IsClosedEmbedding j) {S : Set X}
    (hs : ∃ (k : ℕ) (f : Fin k → C(X, ℝ)), InjOn (fun x i ↦ f i x) S) :
    ∃ (k : ℕ) (g : Fin k → C(Y, ℝ)), InjOn (fun y i ↦ g i y) (j '' S) := by
  obtain ⟨k, f, hf⟩ := hs
  choose g hg using fun i ↦ (f i).exists_extension' hj
  refine ⟨k, g, ?_⟩
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ he
  refine congrArg j (hf hx hy (funext fun i ↦ ?_))
  exact (congrFun (hg i) x).symm.trans ((congrFun he i).trans (congrFun (hg i) y))

/-- Combine a decomposition inside a closed copy with one outside the copy. -/
public theorem Layered.extend {M : Set X} (hj : IsClosedEmbedding j) (hM : Layered M)
    (hY : Layered (range j)) : Layered (j '' M) := by
  obtain ⟨F, hf, hcovF, hfinF, hdF, hcF⟩ := hM
  obtain ⟨G, hg, hcovG, hfinG, hdG, hcG⟩ := hY
  let L := Sum.elim (fun n ↦ j '' F n) G
  let e := Equiv.natSumNatEquivNat.symm
  refine ⟨fun n ↦ L (e n), fun n ↦ ?_, ?_, fun y ↦ ?_, fun n ↦ ?_, fun n ↦ ?_⟩
  · change IsClosed (L (e n))
    cases e n with
    | inl k => exact hj.isClosedMap _ (hf k)
    | inr k => exact hg k
  · rw [e.surjective.iUnion_comp]
    unfold L
    rw [iUnion_sumElim, ← image_iUnion, hcovF, hcovG]
    refine Subset.antisymm
      (union_subset (image_compl_subset hj.injective)
        (compl_subset_compl.mpr (image_subset_range j M))) ?_
    intro y hy
    by_cases h : y ∈ range j
    · obtain ⟨x, rfl⟩ := h
      exact Or.inl ⟨x, fun hx ↦ hy ⟨x, hx, rfl⟩, rfl⟩
    · exact Or.inr h
  · have hfy : {k | y ∈ j '' F k}.Finite := by
      by_cases h : y ∈ range j
      · obtain ⟨x, rfl⟩ := h
        simpa only [hj.injective.mem_set_image] using hfinF x
      · exact finite_empty.subset fun k hk ↦ (h (image_subset_range j (F k) hk)).elim
    have hly : {i | y ∈ L i}.Finite := by
      refine ((hfy.image (Sum.inl : ℕ → ℕ ⊕ ℕ)).union ((hfinG y).image Sum.inr)).subset ?_
      rintro (k | k) hk
      · exact Or.inl ⟨k, hk, rfl⟩
      · exact Or.inr ⟨k, hk, rfl⟩
    exact hly.preimage e.injective.injOn
  · change CountableDimensionalSpace (L (e n))
    cases e n with
    | inl k =>
      exact (Homeomorph.countableDimensionalSpace_iff
        (hj.isEmbedding.homeomorphImage (F k))).mp (hdF k)
    | inr k => exact hdG k
  · change ∃ (k : ℕ) (f : Fin k → C(Y, ℝ)), InjOn (fun x i ↦ f i x) (L (e n))
    cases e n with
    | inl k => exact extend_coordinates hj (hcF k)
    | inr k => exact hcG k

end TopologyByExample.ArclessPol
