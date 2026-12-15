/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.IncidenceRealisation
public import TopologyByExample.Theorems.BooleanIncidenceFactor
public import TopologyByExample.Theorems.OmegaIncidenceFactor
public import TopologyByExample.Theorems.SplitCompactOpen
public import TopologyByExample.Theorems.SplitHomeomorphisms
public import TopologyByExample.Theorems.UltrafilterIncidenceConvergence
public import TopologyByExample.Theorems.IncidenceNeighbours

/-!
# Uncountable uniquely homogeneous products with incidence spaces

Take the product of a compact uncountable Boolean incidence space X with
a countable hyperconnected uniquely homogeneous T₁ space Y. Every proper
closed subset of X is countable. The horizontal fibres are therefore
intrinsically defined and every homeomorphism splits. The product keeps
the compactness, commutativity, torsion and bihomogeneity of Y, while its
homeomorphism group becomes uncountable.

The separable choice of X gives a separable nondiscrete space. Sharp
transitivity rules out countable dense homogeneity in that case. With
the chain topology on X there is no countable dense subset, so countable
dense homogeneity holds vacuously. Either choice may therefore be made.

The incidence spaces of a model, with the compact, cofinite block and
ultrafilter block topologies, are all admissible second factors.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

open HomeoGroups

/-- There is a uniquely homogeneous, non-Hausdorff T₁ space with uncountably many
homeomorphisms, sharing with `Y` compactness, commutativity and torsion of the
homeomorphism group and bihomogeneity, whose homeomorphism group has continuous operations
in the compact-open topology whenever that topology is discrete on the homeomorphisms of
`Y`, and fails to when `Y` has only finite compact subsets and its own group fails to; it is
countable dense homogeneous exactly when `p` holds. -/
def UncountableProductProfile (Y : Type) [TopologicalSpace Y] (p : Prop) : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z), UniquelyHomogeneousSpace Z ∧
    (CompactSpace Z ↔ CompactSpace Y) ∧ ¬ T2Space Z ∧ T1Space Z ∧
    ¬ CountableHomeomorphismGroup Z ∧
    (AbelianHomeomorphismGroup Z ↔ AbelianHomeomorphismGroup Y) ∧
    (TorsionHomeomorphismGroup Z ↔ TorsionHomeomorphismGroup Y) ∧
    (BihomogeneousSpace Z ↔ BihomogeneousSpace Y) ∧
    (@DiscreteTopology (Y ≃ₜ Y) (compactOpenHomeoTopology Y) → CompactOpenHomeoGroup Z) ∧
    ((∀ K : Set Y, IsCompact K → K.Finite) → ¬ CompactOpenHomeoGroup Y →
      ¬ CompactOpenHomeoGroup Z) ∧
    (CountableDenseHomogeneousSpace Z ↔ p)

variable {Y : Type} [TopologicalSpace Y] [Nonempty Y]

/-- A split product with a Noetherian, uniquely homogeneous, bihomogeneous first factor whose
homeomorphism group is abelian and torsion realises the profile of the second factor, with
countable dense homogeneity equivalent to nonseparability of the first factor. -/
theorem uncountableProductProfile_of_splits {X : Type} [TopologicalSpace X] [Uncountable X]
    [T1Space Y] [Countable Y] [UniquelyHomogeneousSpace Y]
    [NoetherianSpace X] [T1Space X] [UniquelyHomogeneousSpace X]
    [BihomogeneousSpace X] [AbelianHomeomorphismGroup X] [TorsionHomeomorphismGroup X]
    (h : SplitsProduct X Y) (hn : ¬ T2Space X) :
    UncountableProductProfile Y (¬ SeparableSpace X) := by
  have := h.sharp
  have ht := not_t2Space_prod_of_left (Y := Y) hn
  refine ⟨X × Y, inferInstance, h.sharp, ⟨fun hc ↦ ?_, fun _ ↦ inferInstance⟩,
    ht, inferInstance, not_countableHomeomorphismGroup_prod, h.abelian_iff, h.torsion_iff,
    h.bihomogeneous_iff, h.discrete discrete_of_noetherian_uniquelyHomogeneous,
    fun hk hn ↦ notCog_prod_of_finite_compacts hk hn, ?_, cdh_prod_of_not_separable_left⟩
  · by_contra hy
    exact not_compactSpace_prod_of_right (X := X) hy hc
  · intro hd hs
    exact not_cdh_of_separable_of_not_t2 ht hd

/-- Every countable, hyperconnected, uniquely homogeneous T₁ space realises the uncountable
product profile, with countable dense homogeneity prescribed arbitrarily. -/
theorem uncountableProductProfile (Y : Type) [TopologicalSpace Y] [Nonempty Y] [T1Space Y]
    [Countable Y] [PreirreducibleSpace Y] [UniquelyHomogeneousSpace Y] (p : Prop) :
    UncountableProductProfile Y p := by
  by_cases hp : p
  · have he : p = (¬ SeparableSpace OmegaFactor.X) :=
      propext (iff_of_true hp (AxisChain.notSeparable Axes.Omega.chain))
    rw [he]
    exact uncountableProductProfile_of_splits (OmegaFactor.split Y)
      (AxisChain.notT2Y Axes.Omega.chain)
  have he : p = (¬ SeparableSpace BooleanFactor.X) :=
    propext (iff_of_false hp (fun h ↦ h inferInstance))
  rw [he]
  exact uncountableProductProfile_of_splits (BooleanFactor.split Y) (AxisCompact.notT2Y Axes.data)

namespace Model

/-- The compact incidence space of a model realises the uncountable product profile. -/
theorem uncountableProductProfile_X (M : Model) (p : Prop) : UncountableProductProfile M.X p := by
  have := hyperconnected M.labels M.fc
  have := unique M.sharp
  exact uncountableProductProfile M.X p

/-- The cofinite block space of a model realises the uncountable product profile. -/
theorem uncountableProductProfile_Y (M : Model) (p : Prop) : UncountableProductProfile M.Y p := by
  have := M.sharpY
  exact uncountableProductProfile M.Y p

/-- The ultrafilter block space of a model realises the uncountable product profile. -/
theorem uncountableProductProfile_W (M : Model) (p : Prop) :
    UncountableProductProfile (M.W (Fin 0)) p := by
  have := M.hyperconnectedW (Fin 0)
  have := (M.actionW (Fin 0)).sharp
  exact uncountableProductProfile (M.W (Fin 0)) p

/-- The compact incidence space of a model is compact. -/
theorem compactSpace_X (M : Model) : CompactSpace M.X := by
  have : NoetherianSpace M.X := noetherian
  infer_instance

/-- The compact-open topology on the homeomorphisms of the compact incidence space of a model
is discrete. -/
theorem discrete_homeomorph_X (M : Model) :
    @DiscreteTopology (M.X ≃ₜ M.X) (compactOpenHomeoTopology M.X) := by
  have : NoetherianSpace M.X := noetherian
  have := unique M.sharp
  exact discrete_of_noetherian_uniquelyHomogeneous

end Model

end TopologyByExample.Spaces.Incidence
