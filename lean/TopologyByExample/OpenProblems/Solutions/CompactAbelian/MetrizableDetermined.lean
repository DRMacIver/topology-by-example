/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.DualDiscrete
public import TopologyByExample.Theorems.CompactAbelian.MetrizableDeterminedDual

/-!
# Compact metrizable abelian groups are determined

A Hausdorff abelian topological group `G` is *determined* (in the sense of the catalogue's
`IsDeterminedAbelianGroup`) if for every dense subgroup `D` the restriction map from the
character group of `G` to that of `D`, both with the compact-open topology, is bijective,
continuous and open. We prove that every compact Hausdorff first-countable (in particular every
compact metrizable, or second-countable) abelian group is determined:

* the restriction is injective because two continuous maps into the circle that agree on a dense
  set are equal;
* it is surjective because a continuous character of `D` extends to `G`
  (`exists_extend_of_dense`);
* it is continuous and open because both character groups are discrete
  (`discreteTopology_charDual_of_compactSpace` and
  `discreteTopology_continuousMonoidHom_of_dense`).

That metrizable abelian groups are determined is due to M. J. Chasco (Arch. Math. 70 (1998)) and,
independently, L. Außenhofer (Dissertationes Math. 384 (1999)); neither paper was read for this
file. The proof here is a direct argument for the compact case written for this project, not
taken from those papers, and it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Function TopologyByExample.OpenProblems

/-- Every compact Hausdorff first-countable abelian topological group is determined. -/
theorem isDeterminedAbelianGroup_of_firstCountable {G : Type} [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [CompactSpace G] [FirstCountableTopology G] :
    Opit2Ch38To55.IsDeterminedAbelianGroup G := by
  refine ⟨inferInstance, inferInstance, fun D hD => ?_⟩
  have := discreteTopology_charDual_of_compactSpace G
  have : DiscreteTopology (ContinuousMonoidHom D Circle) :=
    discreteTopology_continuousMonoidHom_of_dense hD
  have : DiscreteTopology (Opit2Ch38To55.CharDual D) := discreteTopology_charDual_of_discrete
  intro res
  refine ⟨⟨?_, ?_⟩, continuous_of_discreteTopology, fun s _ => isOpen_discrete _⟩
  · intro χ₁ χ₂ h
    have hval : ∀ d : D, χ₁.val d = χ₂.val d := fun d =>
      congrArg (fun ψ : Opit2Ch38To55.CharDual D => ψ.val d) h
    have hfun : (χ₁.val : G → Circle) = χ₂.val :=
      Continuous.ext_on hD χ₁.val.continuous χ₂.val.continuous fun x hx => hval ⟨x, hx⟩
    exact Subtype.ext (ContinuousMap.ext (congrFun hfun))
  · intro ψ
    obtain ⟨χ, hχ⟩ := exists_extend_of_dense hD (charDualToHom ψ)
    refine ⟨⟨χ.toContinuousMap, map_mul χ⟩, Subtype.ext (ContinuousMap.ext fun d => ?_)⟩
    exact hχ d

/-- Every compact Hausdorff second-countable (equivalently, metrizable) abelian topological group
is determined. -/
theorem isDeterminedAbelianGroup_of_secondCountable {G : Type} [CommGroup G]
    [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [CompactSpace G]
    [SecondCountableTopology G] :
    Opit2Ch38To55.IsDeterminedAbelianGroup G :=
  isDeterminedAbelianGroup_of_firstCountable

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
