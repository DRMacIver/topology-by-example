/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Selector.Choice
public import TopologyByExample.Theorems.Transversal.Separation.Columns

/-!
# Selecting in the first exceptional column

Test the columns for failure of membership in their respective
families. Select on the first exceptional one and set all other
output bits to false.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function MeasureTheory

namespace TopologyByExample.Alpha.Transversal.Separation

variable {ι : Type} [Countable ι] {X : ι → Type} {I : ∀ i, Set (Set (X i))}

/-- Borel membership of the components gives Borel membership of the sum. -/
theorem measurableSet_incidence_directSum (hm : ∀ i, MeasurableSet (incidence (I i))) :
    MeasurableSet (incidence (directSum I)) := by
  have he : incidence (directSum I) =
      ⋂ i, (fun u : (Σ j, X j) → Bool ↦ u ∘ Sigma.mk i) ⁻¹' incidence (I i) := by
    ext u
    rw [mem_iInter]
    rfl
  rw [he]
  exact MeasurableSet.iInter fun i ↦ (hm i).preimage (measurable_code_precomp _)

/-- A countable direct sum of Borel uniformly Fréchet families has a selector. -/
theorem uniformlyFrechet_directSum (hm : ∀ i, MeasurableSet (incidence (I i)))
    (h : ∀ i, UniformlyFrechet (I i)) : UniformlyFrechet (directSum I) := by
  unfold UniformlyFrechet at h
  choose F hf hs using h
  let B (u : (Σ i, X i) → Bool) := {i | u ∘ Sigma.mk i ∉ incidence (I i)}
  have hb (i) : Measurable fun u ↦ i ∈ B u :=
    ((hm i).mem.comp (measurable_code_precomp (Sigma.mk i))).not
  obtain ⟨T, ht, hp⟩ := exists_measurable_first hb
  let A (u : (Σ i, X i) → Bool) :=
    {z : Σ i, X i | z.1 ∈ T u ∧ F z.1 (u ∘ Sigma.mk z.1) z.2 = true}
  refine UniformlyFrechet.of_bits (B := A) ?_ ?_
  · rintro ⟨i, x⟩
    exact (ht i).and (((measurable_pi_iff.mp (hf i) x).comp
      (measurable_code_precomp (Sigma.mk i))).eq_const true)
  intro u hu
  have hn : (B u).Nonempty := by
    by_contra hn
    exact hu fun i ↦ by_contra fun hi ↦ hn ⟨i, hi⟩
  obtain ⟨i, hi⟩ := (hp u).2.2 hn
  obtain ⟨ha, hin, ho⟩ := hs i (u ∘ Sigma.mk i) ((hp u).1 hi)
  have he : A u = Sigma.mk i '' codeSet (F i (u ∘ Sigma.mk i)) := by
    ext ⟨j, y⟩
    constructor
    · intro hy
      have hji : j = i := (hp u).2.1 hy.1 hi
      subst j
      exact ⟨y, hy.2, rfl⟩
    rintro ⟨x, hx, e⟩
    exact e ▸ (show Sigma.mk i x ∈ A u from ⟨hi, hx⟩)
  rw [he]
  have hix : Injective (Sigma.mk i : X i → Σ j, X j) :=
    fun _ _ e ↦ eq_of_heq (Sigma.mk.inj e).2
  exact ⟨image_subset_iff.mpr ha, hin.image hix.injOn, column_mem_orth ho⟩

end TopologyByExample.Alpha.Transversal.Separation
