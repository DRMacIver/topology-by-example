/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StarMaps
public import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Operators.ProductTransfers

/-!
# Star degrees of indistinguishable copies

Both infinite cardinal star-selection bounds are invariant under
inducing surjections. Every section of such a map is continuous
and its range meets every equivalence class of indistinguishable
points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace Function

namespace TopologyByExample.Cardinals

open StarCover

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

private theorem exists_section (hf : IsInducing f) (hs : Surjective f) :
    ∃ g : Y → X, Continuous g ∧ RightInverse g f := by
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  refine ⟨g, hf.continuous_iff.mpr ?_, hg⟩
  rw [show f ∘ g = id from funext hg]
  exact continuous_id

private theorem star_full {g : Y → X} {𝒰 : Set (Set X)} {A : Set X}
    (hf : IsInducing f) (hg : RightInverse g f)
    (ho : ∀ U ∈ 𝒰, IsOpen U) (h : ∀ y, g y ∈ star A 𝒰) : star A 𝒰 = univ := by
  obtain ⟨V, -, he⟩ := hf.isOpen_iff.mp
    (show IsOpen (star A 𝒰) from isOpen_sUnion fun U hu ↦ ho U hu.1)
  refine eq_univ_of_forall fun x ↦ ?_
  have hx := h (f x)
  rw [← he, mem_preimage, hg (f x)] at hx
  rw [← he, mem_preimage]
  exact hx

/-- Weak extent is unchanged by an inducing surjection. -/
theorem weakExtent_of_inducing (hf : IsInducing f) (hs : Surjective f) :
    weakExtent X = weakExtent Y := by
  refine le_antisymm ?_ (weakExtent_le_of_continuous_surjective hf.continuous hs)
  obtain ⟨g, hg, hr⟩ := exists_section hf hs
  refine (weakExtent_le_iff (aleph0_le_weakExtent Y)).mpr fun _ ho hu ↦ ?_
  obtain ⟨A, ha, he⟩ := weakExtent_on_image hg ho hu
  exact ⟨A, ha, star_full hf hr ho he⟩

/-- The star-Lindelöf degree is unchanged by an inducing surjection. -/
theorem starLindelofDegree_of_inducing (hf : IsInducing f) (hs : Surjective f) :
    starLindelofDegree X = starLindelofDegree Y := by
  refine le_antisymm ?_ (starLindelofDegree_le_of_continuous_surjective hf.continuous hs)
  obtain ⟨g, hg, hr⟩ := exists_section hf hs
  refine (starLindelofDegree_le_iff (aleph0_le_starLindelofDegree Y)).mpr fun _ ho hu ↦ ?_
  obtain ⟨A, ha, hv, he⟩ := starLindelofDegree_on_image hg ho hu
  exact ⟨A, ha, hv, star_full hf hr ho he⟩

variable (X)

/-- Weak extent of a Kolmogorov quotient. -/
theorem weakExtent_quotient : weakExtent (SeparationQuotient X) = weakExtent X :=
  (weakExtent_of_inducing SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- Star-Lindelöf degree of a Kolmogorov quotient. -/
theorem starLindelofDegree_quotient :
    starLindelofDegree (SeparationQuotient X) = starLindelofDegree X :=
  (starLindelofDegree_of_inducing SeparationQuotient.isInducing_mk
    SeparationQuotient.surjective_mk).symm

/-- Weak extent of an indiscrete product. -/
theorem weakExtent_indiscrete_prod {I : Type u} [TopologicalSpace I] [IndiscreteTopology I]
    [Nonempty I] : weakExtent (X × I) = weakExtent X :=
  weakExtent_of_inducing isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- Star-Lindelöf degree of an indiscrete product. -/
theorem starLindelofDegree_indiscrete_prod {I : Type u} [TopologicalSpace I]
    [IndiscreteTopology I] [Nonempty I] : starLindelofDegree (X × I) = starLindelofDegree X :=
  starLindelofDegree_of_inducing isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- Weak extent after a single-point duplication. -/
theorem weakExtent_single : weakExtent (SinglePointBlowUp X) = weakExtent X :=
  weakExtent_of_inducing SinglePointBlowUp.isInducing_retract SinglePointBlowUp.retract_surjective

/-- Star-Lindelöf degree after a single-point duplication. -/
theorem starLindelofDegree_single :
    starLindelofDegree (SinglePointBlowUp X) = starLindelofDegree X :=
  starLindelofDegree_of_inducing SinglePointBlowUp.isInducing_retract
    SinglePointBlowUp.retract_surjective

/-- Weak extent after duplicating a single point arbitrarily many times. -/
theorem weakExtent_single_by {I : Type u} :
    weakExtent (SinglePointBlowUpBy X I) = weakExtent X :=
  weakExtent_of_inducing SinglePointBlowUpBy.isInducing_retract
    SinglePointBlowUpBy.retract_surjective

/-- Star-Lindelöf degree after duplicating a single point arbitrarily many times. -/
theorem starLindelofDegree_single_by {I : Type u} :
    starLindelofDegree (SinglePointBlowUpBy X I) = starLindelofDegree X :=
  starLindelofDegree_of_inducing SinglePointBlowUpBy.isInducing_retract
    SinglePointBlowUpBy.retract_surjective

end TopologyByExample.Cardinals
