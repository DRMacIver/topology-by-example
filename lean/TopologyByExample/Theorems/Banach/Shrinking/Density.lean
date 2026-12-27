/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Cardinals.Basic
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import TopologyByExample.Theorems.Banach.Reflexivity.Hull

/-!
# Dense spans and independent perturbations

The density of a normed space bounds how many vectors one can
perturb so that each avoids the closed span of all its predecessors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace
open scoped Ordinal

namespace TopologyByExample.Banach

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Passing to the closed real linear span does not increase infinite
bounds on the number of generators. -/
theorem density_le_of_dense_span {s : Set X} (h : Dense (Submodule.span ℝ s : Set X)) :
    Cardinals.density X ≤ max ℵ₀ #s := by
  have hcount (t : Finset X) :
      ∃ D : Set X, D.Countable ∧ (Submodule.span ℝ (t : Set X) : Set X) ⊆ closure D := by
    let V := Submodule.span ℝ (t : Set X)
    let : ProperSpace V := FiniteDimensional.proper ℝ V
    obtain ⟨D, hc, -, hd⟩ := exists_countable_dense_subset (V : Set X)
    exact ⟨D, hc, hd⟩
  choose A hA hd using hcount
  have hs : (Submodule.span ℝ s : Set X) ⊆ closure (finitaryHull A s) := by
    intro x hx
    obtain ⟨t, ht, hxt⟩ := Submodule.mem_span_finite_of_mem_span hx
    exact closure_mono (stableUnder_finitaryHull A s t (ht.trans (subset_finitaryHull A s)))
      (hd t hxt)
  refine (Cardinals.density_le_iff (le_max_left _ _)).mpr
    ⟨_, ?_, mk_finitaryHull_le hA (le_max_left _ _) (le_max_right _ _)⟩
  exact fun x ↦ closure_minimal hs isClosed_closure (h x)

/-- A family of cardinality below the density of an infinite-dimensional
space generates a proper closed subspace, including in the separable case. -/
theorem span_closure_ne_top_of_mk_lt_density (hi : ¬ FiniteDimensional ℝ X)
    {s : Set X} (hs : #s < Cardinals.density X) :
    (Submodule.span ℝ s).topologicalClosure ≠ ⊤ := by
  intro ht
  rcases lt_or_ge #s ℵ₀ with hf | hf
  · have hfin : FiniteDimensional ℝ (Submodule.span ℝ s) :=
      FiniteDimensional.span_of_finite ℝ (lt_aleph0_iff_set_finite.mp hf)
    rw [(Submodule.span ℝ s).isClosed_of_finiteDimensional.submodule_topologicalClosure_eq] at ht
    rw [ht] at hfin
    exact hi (FiniteDimensional.of_surjective (⊤ : Submodule ℝ X).subtype
      (fun x ↦ ⟨⟨x, Submodule.mem_top⟩, rfl⟩))
  · have hd : Dense (Submodule.span ℝ s : Set X) := fun x ↦
      show x ∈ (Submodule.span ℝ s).topologicalClosure by rw [ht]; exact Submodule.mem_top
    exact hs.not_ge ((density_le_of_dense_span hd).trans_eq (max_eq_right hf))

/-- Choose a point in each of a well ordered family of open sets so that
it avoids the closed span of the earlier choices. -/
theorem exists_outside_predecessor_span {ι : Type u} [LinearOrder ι] [WellFoundedLT ι]
    (hi : ¬ FiniteDimensional ℝ X) (hord : ord #ι = typeLT ι)
    (hcard : #ι ≤ Cardinals.density X) {U : ι → Set X}
    (ho : ∀ i, IsOpen (U i)) (hne : ∀ i, (U i).Nonempty) :
    ∃ v : ι → X, ∀ i, v i ∈ U i ∧
      v i ∉ (Submodule.span ℝ (range fun j : Iio i ↦ v j.val)).topologicalClosure := by
  have h (i : ι) (w : Iio i → X) :
      ∃ x ∈ U i, x ∉ (Submodule.span ℝ (range w)).topologicalClosure := by
    by_contra! hn
    apply span_closure_ne_top_of_mk_lt_density hi
      (mk_range_le.trans_lt ((mk_Iio_lt i hord).trans_le hcard))
    exact Submodule.eq_top_of_nonempty_interior' _ ((hne i).mono (interior_maximal hn (ho i)))
  choose step hs hv using h
  let v : ι → X := wellFounded_lt.fix fun i old ↦ step i (fun j ↦ old j.val j.property)
  have he (i : ι) : v i = step i (fun j ↦ v j.val) := wellFounded_lt.fix_eq _ i
  exact ⟨v, fun i ↦ ⟨(he i).symm ▸ hs i _, (he i).symm ▸ hv i _⟩⟩

end TopologyByExample.Banach
