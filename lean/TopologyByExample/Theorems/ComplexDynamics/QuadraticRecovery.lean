/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCompactFamilies

/-!
# Continuous recovery of the parameter and the square of the mark

Rigidity and closedness of the two families recover the parameter
from a Julia compactum, or the square of the mark from a marked
compactum. This works even for limits containing only part of
the interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {ι : Type*} {l : Filter ι} {f : ι → NonemptyCompacts ℂ} {p : ι → ℂ}
  {K : NonemptyCompacts ℂ}

/-- One continuous map recovers the quadratic parameter from any
compact set containing its Julia set and contained in its filled Julia set. -/
theorem exists_continuous_quadratic_parameter :
    ∃ F : quadraticJuliaFamily → ℂ, Continuous F ∧
      ∀ K : quadraticJuliaFamily, ∀ c, juliaSet c ⊆ K.val →
        (K.val : Set ℂ) ⊆ filledJuliaSet c → F K = c :=
  exists_continuous_compactsBetween isClosed_compactsBetween_juliaSet continuous_id
    fun _ _ h ↦ juliaSet_subset_filledJuliaSet_iff.mp h

/-- The square of the starting point is continuously recoverable
from the marked boundary, the marked locus, or anything between. -/
theorem exists_continuous_quadratic_mark_sq :
    ∃ F : markedMandelbrotFamily → ℂ, Continuous F ∧
      ∀ K : markedMandelbrotFamily, ∀ z, frontier (markedMandelbrotSet z) ⊆ K.val →
        (K.val : Set ℂ) ⊆ markedMandelbrotSet z → F K = z ^ 2 :=
  exists_continuous_compactsBetween isClosed_compactsBetween_markedMandelbrotSet
    (continuous_id.pow 2) fun _ _ h ↦ sq_eq_sq_iff_eq_or_eq_neg.mpr
      (frontier_markedMandelbrotSet_subset_iff.mp h)

/-- When compacta between Julia and filled Julia sets have a limit,
the parameters converge and the limit satisfies the same inclusions. -/
theorem tendsto_parameter_of_tendsto_quadraticJuliaFamily [l.NeBot]
    (he : ∀ᶠ i in l, juliaSet (p i) ⊆ f i ∧ (f i : Set ℂ) ⊆ filledJuliaSet (p i))
    (hf : Tendsto f l (𝓝 K)) :
    ∃ c, Tendsto p l (𝓝 c) ∧ juliaSet c ⊆ K ∧ (K : Set ℂ) ⊆ filledJuliaSet c := by
  have hk := isClosed_quadraticJuliaFamily.mem_of_tendsto hf
    (he.mono (fun i hi ↦ ⟨p i, mem_univ _, hi⟩))
  obtain ⟨c, -, ha, hb⟩ := hk
  refine ⟨c, ?_, ha, hb⟩
  exact tendsto_of_tendsto_compactsBetween (x := c) isClosed_compactsBetween_juliaSet
    continuous_id (fun _ h _ ↦ juliaSet_subset_filledJuliaSet_iff.mp (h.trans hb)) he hf

/-- Convergence on the marked side implies convergence of the square
of the mark and identifies the corresponding limiting bounds. -/
theorem tendsto_mark_sq_of_tendsto_markedMandelbrotFamily [l.NeBot]
    (he : ∀ᶠ i in l, frontier (markedMandelbrotSet (p i)) ⊆ f i ∧
      (f i : Set ℂ) ⊆ markedMandelbrotSet (p i)) (hf : Tendsto f l (𝓝 K)) :
    ∃ z, Tendsto (fun i ↦ p i ^ 2) l (𝓝 (z ^ 2)) ∧
      frontier (markedMandelbrotSet z) ⊆ K ∧ (K : Set ℂ) ⊆ markedMandelbrotSet z := by
  have hk := isClosed_markedMandelbrotFamily.mem_of_tendsto hf
    (he.mono (fun i hi ↦ ⟨p i, mem_univ _, hi⟩))
  obtain ⟨z, -, ha, hb⟩ := hk
  refine ⟨z, ?_, ha, hb⟩
  exact tendsto_of_tendsto_compactsBetween (x := z)
    isClosed_compactsBetween_markedMandelbrotSet (continuous_id.pow 2)
    (fun _ h _ ↦ sq_eq_sq_iff_eq_or_eq_neg.mpr
      (frontier_markedMandelbrotSet_subset_iff.mp (h.trans hb))) he hf

/-- On any subset where the Julia sets vary continuously, the
hyperspace map is a topological embedding. -/
theorem isEmbedding_quadraticJuliaCompact {S : Set ℂ} (h : ContinuousOn quadraticJuliaCompact S) :
    IsEmbedding (fun c : S ↦ quadraticJuliaCompact c) :=
  isEmbedding_of_compactsBetween isClosed_compactsBetween_juliaSet continuous_id
    (fun _ _ hb ↦ juliaSet_subset_filledJuliaSet_iff.mp hb)
    (e := Subtype.val) IsEmbedding.subtypeVal (continuousOn_iff_continuous_domRestrict.mp h)
    fun c ↦ ⟨Subset.rfl, juliaSet_subset_filledJuliaSet c⟩

/-- The corresponding embedding result for filled Julia sets. -/
theorem isEmbedding_quadraticFilledJuliaCompact {S : Set ℂ}
    (h : ContinuousOn quadraticFilledJuliaCompact S) :
    IsEmbedding (fun c : S ↦ quadraticFilledJuliaCompact c) :=
  isEmbedding_of_compactsBetween isClosed_compactsBetween_juliaSet continuous_id
    (fun _ _ hb ↦ juliaSet_subset_filledJuliaSet_iff.mp hb)
    (e := Subtype.val) IsEmbedding.subtypeVal (continuousOn_iff_continuous_domRestrict.mp h)
    fun c ↦ ⟨juliaSet_subset_filledJuliaSet c, Subset.rfl⟩

end TopologyByExample
