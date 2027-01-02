/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Unrestricted
public import TopologyByExample.Theorems.Transversal.Inducing.Incidence
public import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Operators.ProductTransfers

/-!
# Arbitrary multiplicity and the full transversal dichotomy

A countably infinite indiscrete factor supplies enough copies to realise
every pattern of overlaps. Testing this one product suffices to decide
whether the full dichotomy lifts along every inducing map.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

universe u

variable {X : Type u} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {y : Y} {f : X → Y}

/-- The unrestricted full dichotomy lifts the ordinary one along every inducing map. -/
theorem UnrestrictedFullAt.fullAt_of_inducing (h : UnrestrictedFullAt (f x))
    (hf : IsInducing f) : FullAt x :=
  (fullAt_iff_fibres hf).mpr fun s hs _ ↦ h s hs

/-- If every fibre is infinite then every set of row occurrences fits its fibre. -/
theorem fullAt_iff_unrestricted_of_infinite_fibres (hf : IsInducing f)
    (hi : ∀ z, (f ⁻¹' {z}).Infinite) : FullAt x ↔ UnrestrictedFullAt (f x) := by
  refine ⟨fun h s hs ↦ (fullAt_iff_fibres hf).mp h s hs ?_,
    fun h ↦ h.fullAt_of_inducing hf⟩
  exact fun z ↦ ⟨(Embedding.subtype _).trans ((hi z).natEmbedding _)⟩

/-- An infinite indiscrete factor detects the unrestricted condition pointwise. -/
theorem fullAt_indiscrete_prod_iff [Infinite Y] [IndiscreteTopology Y] :
    FullAt (x, y) ↔ UnrestrictedFullAt x := by
  refine fullAt_iff_unrestricted_of_infinite_fibres isInducing_fst_of_indiscreteTopology ?_
  intro z
  have hi : Injective (Prod.mk z : Y → X × Y) := fun _ _ he ↦ (Prod.mk.inj he).2
  exact (infinite_range_of_injective hi).mono (by rintro _ ⟨a, rfl⟩; exact rfl)

/-- With overlapping rows allowed, the dichotomy itself lifts along inducing maps. -/
theorem UnrestrictedFullAt.of_inducing (h : UnrestrictedFullAt (f x))
    (hf : IsInducing f) : UnrestrictedFullAt x :=
  (fullAt_indiscrete_prod_iff (y := (⟨0⟩ : IndiscreteNat.{0}))).mp
    (h.fullAt_of_inducing (f := f ∘ Prod.fst) (x := (x, (⟨0⟩ : IndiscreteNat.{0})))
      (hf.comp isInducing_fst_of_indiscreteTopology))

/-- The global unrestricted condition is preserved by passage to induced topologies. -/
theorem UnrestrictedFullTransversalDichotomy.of_inducing
    (h : UnrestrictedFullTransversalDichotomy Y) (hf : IsInducing f) :
    UnrestrictedFullTransversalDichotomy X :=
  ⟨fun x ↦ (h.out (f x)).of_inducing hf⟩

/-- Indistinguishable copies do not affect the unrestricted full dichotomy. -/
theorem unrestrictedFull_iff_of_surjective_inducing (hf : IsInducing f) (hs : Surjective f) :
    UnrestrictedFullTransversalDichotomy Y ↔ UnrestrictedFullTransversalDichotomy X := by
  refine ⟨fun h ↦ h.of_inducing hf, fun h ↦ h.of_inducing (f := surjInv hs) ?_⟩
  have hl : LeftInverse f (surjInv hs) := surjInv_eq hs
  exact hf.of_comp_iff.mp (by rw [hl.comp_eq_id]; exact IsInducing.id)

/-- The Kolmogorov quotient preserves and reflects the unrestricted condition. -/
theorem unrestrictedFull_quotient_iff :
    UnrestrictedFullTransversalDichotomy (SeparationQuotient X) ↔
      UnrestrictedFullTransversalDichotomy X :=
  unrestrictedFull_iff_of_surjective_inducing SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk

/-- Countably many indistinguishable copies suffice to detect all overlaps. -/
theorem full_indiscreteCountableProd_iff :
    FullTransversalDichotomy (IndiscreteCountableProd X) ↔
      UnrestrictedFullTransversalDichotomy X :=
  ⟨fun h ↦ ⟨fun x ↦ fullAt_indiscrete_prod_iff.mp (h.out (x, ⟨0⟩))⟩,
    fun h ↦ (h.of_inducing isInducing_fst_of_indiscreteTopology).full⟩

/-- The unrestricted dichotomy characterises lifting of the full dichotomy along
all inducing maps, already when testing domains in the same universe. -/
theorem unrestrictedFull_iff_all_inducing :
    UnrestrictedFullTransversalDichotomy X ↔
      ∀ (Z : Type u) [TopologicalSpace Z] (g : Z → X), IsInducing g →
        FullTransversalDichotomy Z :=
  ⟨fun h _ _ _ hg ↦ (h.of_inducing hg).full, fun h ↦ full_indiscreteCountableProd_iff.mp
    (h _ Prod.fst isInducing_fst_of_indiscreteTopology)⟩

end TopologyByExample.Alpha
