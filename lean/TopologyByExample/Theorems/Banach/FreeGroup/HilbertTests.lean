/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.FreeGroup.SmallImages
public import Mathlib.Analysis.InnerProductSpace.l2Space

/-!
# Testing pseudo-ℵ₁-compactness by maps into Hilbert spaces

Encode an entire locally finite family by a single continuous map
into a Hilbert space. Each marked point has a prescribed coordinate,
and that coordinate vanishes off its corresponding open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach.Markov

universe u v w z

variable {X : Type z} [TopologicalSpace X] [CompletelyRegularSpace X]

/-- Simultaneous continuous coordinate tests for a locally finite family. -/
theorem exists_hilbert_tests {I : Type u} (U : I → Set X) (hl : LocallyFinite U)
    (ho : ∀ i, IsOpen (U i)) (x : I → X) (hx : ∀ i, x i ∈ U i) :
    ∃ f : X → lp (fun _ : I ↦ ℝ) 2, Continuous f ∧
      ∀ i, f (x i) i = 1 ∧ ∀ y ∉ U i, f y i = 0 := by
  classical
  choose g hg hg₀ hg₁ using fun i ↦ CompletelyRegularSpace.completely_regular_isOpen
    (x i) (U i) (ho i) (hx i)
  let E := fun _ : I ↦ ℝ
  let F (i : I) (y : X) := lp.single (E := E) 2 i (1 - (g i y : ℝ))
  have hf (i : I) : Continuous (F i) :=
    (lp.isometry_single i).continuous.comp
      (continuous_const.sub (continuous_subtypeVal.comp (hg i)))
  have hlf : LocallyFinite (fun i ↦ support (F i)) := by
    refine hl.subset fun i y hy ↦ ?_
    by_contra h
    exact hy (by simp [F, hg₁ i h])
  let f (y : X) := ∑ᶠ i, F i y
  have he (i : I) (y : X) : f y i = 1 - (g i y : ℝ) := by
    change lp.evalₗ (𝕜 := ℝ) E 2 i (∑ᶠ j, F j y) = _
    rw [map_finsum _ (show HasFiniteSupport (fun j ↦ F j y) from hlf.point_finite y)]
    rw [finsum_eq_single _ i]
    · simp [F]
    intro j hj
    simp [F, Ne.symm hj]
  refine ⟨f, continuous_finsum hf hlf, fun i ↦ ⟨?_, ?_⟩⟩
  · simp [he, hg₀]
  intro y hy
  simp [he, hg₁ i hy]

/-- To test countability it suffices to use maps to real Hilbert space. -/
theorem CountableOpenFamilies.of_hilbert_tests (h : ∀ (I : Type u)
    (f : X → lp (fun _ : I ↦ ℝ) 2), Continuous f → IsSeparable (range f)) :
    CountableOpenFamilies.{u, z} X := by
  intro I U hl ho hn
  choose x hx using hn
  obtain ⟨f, hf, hv⟩ := exists_hilbert_tests U hl ho x hx
  have := (h I f hf).separableSpace
  obtain ⟨D, hd, hd', hD⟩ := exists_countable_dense_subset (range f)
  have hcount : (⋃ v ∈ D, support (⇑v)).Countable := by
    apply hd.biUnion
    intro v h
    obtain ⟨y, rfl⟩ := hd' h
    apply (hl.point_finite y).countable.mono
    intro i hi
    exact by_contradiction fun h ↦ hi ((hv i).2 y h)
  apply countable_univ_iff.mp
  apply hcount.mono
  intro i _
  by_contra hi
  have he : D ⊆ {v | v i = (0 : ℝ)} := by
    intro v h
    exact by_contradiction fun h' ↦ hi (mem_iUnion₂.mpr ⟨v, h, h'⟩)
  have hz : f (x i) i = 0 :=
    closure_minimal he (isClosed_eq (lp.lipschitzWith_one_eval 2 i).continuous
      continuous_const) (hD (mem_range_self _))
  exact one_ne_zero ((hv i).1.symm.trans hz)

/-- A completely regular space has separable metric images if and only if
every locally finite family of nonempty open sets is countable. -/
theorem separableImages_iff_countableOpenFamilies :
    SeparableImages.{u, z} X ↔ CountableOpenFamilies.{u, z} X :=
  ⟨fun h ↦ CountableOpenFamilies.of_hilbert_tests (fun _ ↦ h),
    CountableOpenFamilies.separableImages⟩

end TopologyByExample.Banach.Markov
