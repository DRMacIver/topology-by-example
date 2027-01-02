/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Inducing.Partial
public import TopologyByExample.Theorems.Transversal.Inducing.Exceptions
public import TopologyByExample.Operators.KolmogorovQuotient

/-!
# Transversal dichotomies on the Kolmogorov quotient

The full dichotomy always descends. It returns to the original space if the
indistinguishability classes have uniformly bounded size outside an α₁ support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} {E : Set Y} {d : ℕ}

/-- A surjective inducing map admits an embedded section, so the full dichotomy
always descends. -/
theorem FullTransversalDichotomy.image (h : FullTransversalDichotomy X)
    (hf : IsInducing f) (hs : Surjective f) : FullTransversalDichotomy Y := by
  have hl : LeftInverse f (surjInv hs) := surjInv_eq hs
  exact h.of_embedding ⟨hf.of_comp_iff.mp (by rw [hl.comp_eq_id]; exact IsInducing.id),
    hl.injective⟩

/-- Finitely many exceptional fibres may have any size. -/
theorem full_iff_of_surjective_inducing (hf : IsInducing f) (hs : Surjective f)
    (hE : E.Finite) (hb : ∀ z ∉ E, Nonempty ((f ⁻¹' {z}) ↪ Fin d)) :
    FullTransversalDichotomy Y ↔ FullTransversalDichotomy X :=
  ⟨fun h ↦ ⟨fun x ↦ (h.out (f x)).of_inducing_except_finite hf hE hb⟩,
    fun h ↦ h.image hf hs⟩

/-- The full dichotomy passes to the Kolmogorov quotient in every space. -/
theorem FullTransversalDichotomy.quotient (h : FullTransversalDichotomy X) :
    FullTransversalDichotomy (SeparationQuotient X) :=
  h.of_embedding KolmogorovQuotient.isEmbedding_mkSection

/-- If all but finitely many indistinguishability classes are uniformly bounded
in size, the Kolmogorov quotient detects the full dichotomy. -/
theorem full_quotient_iff_of_bounded {D : Set (SeparationQuotient X)} (hD : D.Finite)
    (hb : ∀ z ∉ D, Nonempty ((SeparationQuotient.mk ⁻¹' {z}) ↪ Fin d)) :
    FullTransversalDichotomy (SeparationQuotient X) ↔ FullTransversalDichotomy X :=
  full_iff_of_surjective_inducing SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk hD hb

end TopologyByExample.Alpha
