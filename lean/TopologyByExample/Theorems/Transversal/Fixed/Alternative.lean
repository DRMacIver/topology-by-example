/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Fixed.Product
public import TopologyByExample.Theorems.Transversal.Groupwise.Alternative
public import TopologyByExample.Theorems.Transversal.Product.Alternative
import all TopologyByExample.Theorems.AlphaReflection

/-!
# The exceptional coordinate without cardinal bounds

If a product has the ordinary full dichotomy but fails its unrestricted
version, one factor already shows this difference. Its complementary
product has no convergent sequence of distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Function Filter Topology

namespace TopologyByExample.Alpha

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

/-- At a product point one may either allow overlaps there or test the
ordinary condition in one coordinate opposite a point without labels. -/
theorem fullAt_pi_iff_unrestricted_or_exception (x : ∀ i, Y i) :
    FullAt x ↔ UnrestrictedFullAt x ∨
      ∃ i, FullAt (x i) ∧ ¬∃ b : ℕ → ∀ j : {j // j ≠ i}, Y j.val, Injective b ∧
        Tendsto b atTop (𝓝 (fun j : {j // j ≠ i} ↦ x j.val)) := by
  classical
  constructor
  · intro h
    by_cases hu : ∀ i, UnrestrictedFullAt (x i)
    · exact .inl ((fullAt_pi_iff_unrestricted_of_factors x hu).mp h)
    push Not at hu
    obtain ⟨i, hi⟩ := hu
    let e := Homeomorph.piSplitAt i Y
    have hp : FullAt (e x) := h.restrict e.symm.injective
      (converges_image_iff e.symm.isEmbedding (e.symm_apply_apply x))
    refine .inr ⟨i, ?_, ?_⟩
    · exact hp.restrict (isEmbedding_prodMkLeft (e x).2).injective
        (converges_image_iff (isEmbedding_prodMkLeft (e x).2) rfl)
    rintro ⟨b, hb, ht⟩
    exact hi (hp.unrestricted_of_prod hb ht)
  rintro (hu | ⟨i, hi, hs⟩)
  · exact hu.fullAt
  let e := Homeomorph.piSplitAt i Y
  have hp : FullAt (e x) := hi.prod_of_no_sequence_at hs
  exact hp.restrict e.injective (converges_image_iff e.isEmbedding rfl)

/-- The ordinary full dichotomy holds if and only if the product has
the unrestricted form or one factor has the ordinary form and its
complement admits no injective converging sequence. -/
theorem full_pi_iff_unrestricted_or_exception :
    FullTransversalDichotomy (∀ i, Y i) ↔ UnrestrictedFullTransversalDichotomy (∀ i, Y i) ∨
      ∃ i, FullTransversalDichotomy (Y i) ∧
        ¬HasNontrivialConvergentSequence (∀ j : {j // j ≠ i}, Y j.val) := by
  classical
  constructor
  · intro h
    rcases isEmpty_or_nonempty (∀ i, Y i) with he | he
    · exact .inl ⟨fun x ↦ isEmptyElim x⟩
    exact h.pi_alternative.imp_left fun hu ↦ (full_pi_iff_unrestricted_of_factors hu).mp h
  rintro (hu | ⟨i, hi, hs⟩)
  · exact hu.full
  exact (fullTransversalDichotomy_iff (Homeomorph.piSplitAt i Y)).mpr
    (hi.prod_of_no_sequence hs)

end TopologyByExample.Alpha
