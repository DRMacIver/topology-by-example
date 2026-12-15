/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.OCAReduction
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.Basic

/-!
# Bridges between the formulations of the Open Coloring Axiom

The library states Todorčević's Open Coloring Axiom in several ways:

* `SetTheory.OCA`: separable metric spaces, open symmetric `K₀`, distinct pairs;
* `OcaTrivial.OCAT`: separable metrizable spaces, open symmetric irreflexive `G`;
* `Opit2Ch18To37.OpenColoringAxiom` and `PearlTopologyProceedings2.OpenColoringAxiom`: the same
  statement as `OCAT`, written out twice (they are definitionally equal to `OCAT`, so
  `Iff.rfl` identifies them);
* `PorterWoodsMonkSetTheory.OCATodorcevicProp`: second countable metrizable spaces, open
  symmetric `K`, distinct pairs.

All of them are equivalent to `SetTheory.OCA`, hence (`SetTheory.ocaBaire_iff_oca`) to the axiom
for subsets of Baire space, `SetTheory.OCABaire`.

## Main results

* `SetTheory.oca_iff_ocat`, `SetTheory.oca_iff_ocaTodorcevicProp`: the equivalences.
* `SetTheory.ocaT_of_ocaBaire` and the further `*_of_ocaBaire` and `ocaBaire_of_*`
  implications.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SetTheory

open TopologicalSpace

/-- `OCA` for separable metric spaces implies `OCAT`. -/
theorem ocat_of_oca (h : OCA) : OpenProblems.Solutions.OcaTrivial.OCAT := by
  intro X _ hsep hmet G hG hsymm hirr
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  rcases h X G hG hsymm with ⟨H, hH, hHhom⟩ | ⟨C, hC, hChom⟩
  · exact Or.inr ⟨H, hH, hHhom⟩
  · refine Or.inl ⟨C, Set.iUnion_eq_univ_iff.mpr (fun x => ?_), fun n x hx y hy => ?_⟩
    · exact Set.mem_iUnion.mp (hC ▸ Set.mem_univ x)
    · by_cases hxy : x = y
      · exact hxy ▸ hirr x
      · exact hChom n x hx y hy hxy

/-- `OCAT` implies `OCA` for separable metric spaces. -/
theorem oca_of_ocat (h : OpenProblems.Solutions.OcaTrivial.OCAT) : OCA := by
  intro X _ _ K₀ hK₀ hsymm
  let G : Set (X × X) := K₀ ∩ {p | p.1 ≠ p.2}
  have hG : IsOpen G := hK₀.inter (isOpen_ne_fun continuous_fst continuous_snd)
  have hGsymm : ∀ x y, (x, y) ∈ G → (y, x) ∈ G := fun x y hxy =>
    ⟨hsymm x y hxy.1, fun e => hxy.2 e.symm⟩
  rcases h X inferInstance inferInstance G hG hGsymm (fun x hx => hx.2 rfl) with
    ⟨C, hC, hChom⟩ | ⟨H, hH, hHhom⟩
  · refine Or.inr ⟨C, hC, fun n x hx y hy hxy hK => hChom n x hx y hy ⟨hK, hxy⟩⟩
  · exact Or.inl ⟨H, hH, fun x hx y hy hxy => (hHhom x hx y hy hxy).1⟩

/-- The formulation of `OCA` for separable metric spaces agrees with `OCAT`. -/
theorem oca_iff_ocat : OCA ↔ OpenProblems.Solutions.OcaTrivial.OCAT :=
  ⟨ocat_of_oca, oca_of_ocat⟩

/-- The two copies of `OpenColoringAxiom` in the library are `OCAT` written out again. -/
theorem opit2OpenColoringAxiom_iff_ocat :
    OpenProblems.Opit2Ch18To37.OpenColoringAxiom ↔ OpenProblems.Solutions.OcaTrivial.OCAT :=
  Iff.rfl

/-- See `opit2OpenColoringAxiom_iff_ocat`. -/
theorem pearlOpenColoringAxiom_iff_ocat :
    OpenProblems.PearlTopologyProceedings2.OpenColoringAxiom ↔
      OpenProblems.Solutions.OcaTrivial.OCAT :=
  Iff.rfl

/-- `OCA` for separable metric spaces implies Todorčević's formulation on second countable
metrizable spaces. -/
theorem ocaTodorcevicProp_of_oca (h : OCA) :
    OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp := by
  intro X _ hsc hmet K hK hsymm
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  have : SeparableSpace X := inferInstance
  rcases h X K hK hsymm with ⟨H, hH, hHhom⟩ | ⟨C, hC, hChom⟩
  · exact Or.inr ⟨H, hH, hHhom⟩
  · exact Or.inl ⟨C, hC, hChom⟩

/-- Todorčević's formulation on second countable metrizable spaces implies `OCA`. -/
theorem oca_of_ocaTodorcevicProp (h : OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp) :
    OCA := by
  intro X _ _ K₀ hK₀ hsymm
  have : SecondCountableTopology X := UniformSpace.secondCountable_of_separable X
  rcases h X inferInstance inferInstance K₀ hK₀ hsymm with ⟨C, hC, hChom⟩ | ⟨H, hH, hHhom⟩
  · exact Or.inr ⟨C, hC, hChom⟩
  · exact Or.inl ⟨H, hH, hHhom⟩

/-- `OCA` for separable metric spaces agrees with `OCATodorcevicProp`. -/
theorem oca_iff_ocaTodorcevicProp :
    OCA ↔ OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp :=
  ⟨ocaTodorcevicProp_of_oca, oca_of_ocaTodorcevicProp⟩

/-- The axiom for subsets of Baire space implies `OCAT`. -/
theorem ocaT_of_ocaBaire (h : OCABaire) : OpenProblems.Solutions.OcaTrivial.OCAT :=
  ocat_of_oca (oca_of_ocaBaire h)

/-- The axiom for subsets of Baire space implies `OpenColoringAxiom`. -/
theorem openColoringAxiom_of_ocaBaire (h : OCABaire) :
    OpenProblems.Opit2Ch18To37.OpenColoringAxiom :=
  ocat_of_oca (oca_of_ocaBaire h)

/-- The axiom for subsets of Baire space implies `OCATodorcevicProp`. -/
theorem ocaTodorcevicProp_of_ocaBaire (h : OCABaire) :
    OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp :=
  ocaTodorcevicProp_of_oca (oca_of_ocaBaire h)

/-- `OCAT` implies the axiom for subsets of Baire space. -/
theorem ocaBaire_of_ocaT (h : OpenProblems.Solutions.OcaTrivial.OCAT) : OCABaire :=
  ocaBaire_of_oca (oca_of_ocat h)

/-- `OCATodorcevicProp` implies the axiom for subsets of Baire space. -/
theorem ocaBaire_of_ocaTodorcevicProp
    (h : OpenProblems.PorterWoodsMonkSetTheory.OCATodorcevicProp) : OCABaire :=
  ocaBaire_of_oca (oca_of_ocaTodorcevicProp h)

end TopologyByExample.SetTheory
