/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.MarkushevichSeparable
public import TopologyByExample.Theorems.Banach.Reflexivity.ProjectionHull
public import TopologyByExample.Theorems.Banach.Reflexivity.Chain

/-!
# Markushevich bases of weakly compactly generated Banach spaces

Well-order a generating set in its initial ordinal order. Closing the
initial segments under a single finitary choice rule yields a compatible
chain of coordinate projections. Each difference subspace has a smaller
generating set, so cardinal induction reduces the existence of a
fundamental total biorthogonal system to the separable case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.Banach

universe u

private theorem hasMarkushevichBasis_aux (κ : Cardinal.{u}) :
    ∀ (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E],
      IsWeaklyCompactlyGenerated E → ∀ s : Set E, #s = κ →
        Dense (Submodule.span ℝ s : Set E) → HasMarkushevichBasis E := by
  induction κ using WellFoundedLT.induction with
  | _ κ ih =>
  intro E _ _ _ h s hs hd
  subst κ
  rcases le_or_gt (#s) ℵ₀ with hc | hc
  · have hsep := (le_aleph0_iff_set_countable.mp hc).isSeparable.span (R := ℝ)
    have : SeparableSpace E := isSeparable_univ_iff.mp (hd.closure_eq ▸ hsep.closure)
    exact hasMarkushevichBasis_of_separable E
  obtain ⟨f, A, hz, ha, hp⟩ := h.exists_projection_rule
  obtain ⟨o, w, ho⟩ := exists_ord_eq_type_lt s
  let U (i : s) := Subtype.val '' Iic i
  let B (i : s) := finitaryHull A (U i)
  have hu : Monotone U := fun _ _ hij ↦ image_mono (Iic_subset_Iic.mpr hij)
  have hm : Monotone B := (monotone_finitaryHull A).comp hu
  have hgen : Dense (Submodule.span ℝ (⋃ i, B i) : Set E) := by
    refine Dense.mono (Submodule.span_mono ?_) hd
    intro x hx
    let i : s := ⟨x, hx⟩
    exact mem_iUnion.mpr ⟨i, subset_finitaryHull A (U i)
      (mem_image_of_mem Subtype.val (mem_Iic.mpr le_rfl))⟩
  have htotal : StableUnder A (⋃ i, B i) := by
    unfold B
    rw [← finitaryHull_iUnion hz hu]
    exact stableUnder_finitaryHull _ _
  have hprev (i : s) : StableUnder A (⋃ j : Iio i, B j.val) := by
    have hm' : Monotone (fun j : Iio i ↦ U j.val) := fun _ _ hj ↦ hu hj
    unfold B
    rw [← finitaryHull_iUnion hz hm']
    exact stableUnder_finitaryHull _ _
  let P (i : s) := Classical.choice (hp _ (hprev i))
  let Q (i : s) := Classical.choice (hp _ (stableUnder_finitaryHull A (U i)))
  have hn := (Classical.choice (hp _ htotal)).norming
  refine HasMarkushevichBasis.of_coordinate_chain hm hgen hn P Q fun i ↦ ?_
  have hB : #(B i) < #s := by
    refine (mk_finitaryHull_le ha (le_max_right (#(Iic i)) ℵ₀)
      (mk_image_le.trans (le_max_left _ _))).trans_lt ?_
    exact max_lt (mk_Iic_lt i ho hc.le) hc
  have hsub : (⋃ j : Iio i, B j.val) ⊆ B i := iUnion_subset fun j ↦ hm j.property.le
  let V := (P i).block (B i)
  let L := (P i).blockProjection (Q i) hsub
  have : CompleteSpace V := ((P i).isClosed_block (B i)).completeSpace_coe
  have hw : IsWeaklyCompactlyGenerated V := h.map L ((P i).surjective_blockProjection (Q i) hsub)
  exact ih (#(L '' B i)) (mk_image_le.trans_lt hB) V hw _ rfl
    ((P i).dense_span_blockProjection (Q i) hsub)

variable {E : Type u} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Every weakly compactly generated real Banach space has a Markushevich basis. -/
theorem IsWeaklyCompactlyGenerated.hasMarkushevichBasis [CompleteSpace E]
    (h : IsWeaklyCompactlyGenerated E) : HasMarkushevichBasis E :=
  hasMarkushevichBasis_aux _ E h univ rfl (dense_univ.mono Submodule.subset_span)

/-- A fundamental total biorthogonal system in a weakly compactly generated Banach space. -/
theorem IsWeaklyCompactlyGenerated.exists_markushevichBasis [CompleteSpace E]
    (h : IsWeaklyCompactlyGenerated E) :
    ∃ (ι : Type u) (x : ι → E) (f : ι → StrongDual ℝ E),
      (∀ i, f i (x i) = 1) ∧ (∀ i j, i ≠ j → f i (x j) = 0) ∧
      Dense (Submodule.span ℝ (range x) : Set E) ∧ ∀ y : E, (∀ i, f i y = 0) → y = 0 :=
  h.hasMarkushevichBasis

/-- Every reflexive real normed space has a fundamental total biorthogonal system. -/
theorem IsReflexive.exists_markushevichBasis (h : IsReflexive E) :
    ∃ (ι : Type u) (x : ι → E) (f : ι → StrongDual ℝ E),
      (∀ i, f i (x i) = 1) ∧ (∀ i j, i ≠ j → f i (x j) = 0) ∧
      Dense (Submodule.span ℝ (range x) : Set E) ∧ ∀ y : E, (∀ i, f i y = 0) → y = 0 := by
  have := h.completeSpace
  exact h.weaklyCompactlyGenerated.exists_markushevichBasis

end TopologyByExample.Banach
