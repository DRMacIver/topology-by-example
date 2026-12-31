/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Weak.Relabel
public import TopologyByExample.Theorems.PL.Realization.Basic
import Mathlib.Tactic.TypeStar

/-!
# Finite models of compact weak realizations

On a finite label type the identity on coordinates is a continuous bijection from the
compact weak realization to the Hausdorff coordinate model. Thus any compact weak
realization, even over a label type in a higher universe, is homeomorphic to a finite
coordinate realization on some `Fin n`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set

variable {V : Type*} (K : PreAbstractSimplicialComplex V)

namespace WeakRealization

section Finite

variable [Fintype V]

/-- Forget the weak topology, retaining the same weights on a finite label type. -/
def toRealization (x : WeakRealization K) : Realization K :=
  ⟨x.weight, x.nonneg, x.sum_of_subset (Finset.subset_univ _), x.support, x.support_mem,
    fun _ hi ↦ mem_support_iff_pos.mpr hi⟩

theorem continuous_toRealization : Continuous (toRealization K) :=
  Continuous.subtype_mk (continuous_pi (continuous_weight K)) _

theorem bijective_toRealization : Function.Bijective (toRealization K) := by
  refine ⟨fun _ _ he ↦ ext fun i ↦ congrArg (fun z : Realization K ↦ z.val i) he,
    fun y ↦ ?_⟩
  have hs : ∑ i ∈ y.support, y.val i = 1 :=
    (Finset.sum_subset (Finset.subset_univ _) fun i _ hi ↦ (y.notMem_support_iff i).mp hi).trans
      y.sum_eq_one
  exact ⟨⟨y.val, y.nonneg, y.support, y.support_mem, fun i hi ↦ (y.mem_support i).mpr
    ((y.nonneg i).lt_iff_ne'.mpr hi), hs⟩, rfl⟩

/-- The weak and coordinate topologies on a finite complex agree. -/
def finiteHomeomorph : WeakRealization K ≃ₜ Realization K :=
  IsHomeomorph.homeomorph _ (isHomeomorph_iff_continuous_bijective.mpr
    ⟨continuous_toRealization K, bijective_toRealization K⟩)

@[simp] theorem finiteHomeomorph_val (x : WeakRealization K) :
    (finiteHomeomorph K x).val = x.weight := rfl

@[simp] theorem finiteHomeomorph_support (x : WeakRealization K) :
    (finiteHomeomorph K x).support = x.support := by
  ext i
  rw [Realization.mem_support, mem_support_iff_pos, finiteHomeomorph_val]

theorem finiteHomeomorph_incl {L : PreAbstractSimplicialComplex V} (h : K ≤ L)
    (x : WeakRealization K) :
    finiteHomeomorph L (incl h x) = PL.incl h (finiteHomeomorph K x) :=
  Subtype.ext (funext (incl_weight h x))

end Finite

/-- Every compact weak realization has a finite coordinate model on a finite ordinal. -/
theorem exists_fin_realization [CompactSpace (WeakRealization K)] :
    ∃ (n : ℕ) (L : PreAbstractSimplicialComplex (Fin n)),
      Nonempty (Realization L ≃ₜ WeakRealization K) := by
  obtain ⟨n, L, _, ⟨e⟩⟩ := exists_fin_weak K
  exact ⟨n, L, ⟨(finiteHomeomorph L).symm.trans e⟩⟩

end WeakRealization

/-- A finite coordinate realization in any universe can be realized on some finite ordinal. -/
theorem Realization.exists_fin_realization [Fintype V] :
    ∃ (n : ℕ) (L : PreAbstractSimplicialComplex (Fin n)),
      Nonempty (Realization L ≃ₜ Realization K) := by
  obtain ⟨n, L, ⟨e⟩⟩ := WeakRealization.exists_fin_realization K
  exact ⟨n, L, ⟨e.trans (WeakRealization.finiteHomeomorph K)⟩⟩

end TopologyByExample.PL
