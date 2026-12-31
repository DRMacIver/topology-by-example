/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecOrbit.Profile
public import TopologyByExample.Theorems.NodecOrbit.Selection
public import TopologyByExample.Theorems.NodecOrbit.Action
public import TopologyByExample.Theorems.NodecOrbit.Extent
public import TopologyByExample.Theorems.LuzinHurewicz
public import TopologyByExample.Theorems.ProductivelyLindelof
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.LeafBundle026
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.Separation

/-!
# A homogeneous extremally disconnected Luzin space with non-Menger square

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecOrbit

open RigidTraces (Branch Free)
open CoverGames

variable (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)

/-- The subgroup chosen by the recursion. -/
def base : Set Branch := (exists_good hCH).choose

theorem chosen : Good (base hCH) := (exists_good hCH).choose_spec

/-- Refine the group by transporting one remote direction throughout it. -/
abbrev Space := Lift selected (base hCH)

theorem profile : Core (Space hCH) :=
  core (chosen hCH).dense (chosen hCH).luzin _

/-- The refinement contains the zero sequence. -/
instance : Nonempty (Space hCH) := ⟨⟨⟨0, (chosen hCH).zero⟩⟩⟩

/-- The underlying Luzin set is uncountable. -/
instance : Uncountable (Space hCH) := ⟨uncountable _ (chosen hCH).luzin⟩

theorem cardinality : CardinalityContinuum (Space hCH) := by
  change Cardinal.mk _ = _
  rw [Cardinal.mk_congr (label selected (base hCH))]
  exact (chosen hCH).luzin.cardinalityContinuum_of_ch hCH

theorem homogeneous : HomogeneousSpace (Space hCH) :=
  (chosen hCH).toSubgroup.homogeneous _

theorem strongly_locally_homogeneous : StronglyLocallyHomogeneousSpace (Space hCH) :=
  (chosen hCH).toSubgroup.strongly_locally_homogeneous _

theorem no_group : ¬ AdmitsTopologicalGroupStructure (Space hCH) := by
  intro h
  have := pi_weight selected (chosen hCH).dense
  have : CountablePiCharacter (Space hCH) := CountablePiWeight.character
  have : FirstCountableTopology (Space hCH) := first_of_group_pi
  have := extremal selected (chosen hCH).dense
  have : SequentiallyDiscreteSpace (Space hCH) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  have : DiscreteTopology (Space hCH) := SequentiallyDiscreteSpace.discreteTopology
  exact no_isolated selected (chosen hCH).dense
    ⟨Classical.arbitrary (Space hCH), isOpen_discrete _⟩

theorem open_uncountable {U : Set (Space hCH)} (ho : IsOpen U) (hn : U.Nonempty) :
    ¬ U.Countable :=
  BooleanLuzin.uncountable_open _
    ((chosen hCH).toSubgroup.uncountable_patch (chosen hCH).luzin.not_countable
      (chosen hCH).seed_subset) ho hn

theorem baire : BaireSpace (Space hCH) :=
  BooleanLuzin.baire _ (chosen hCH).dense (chosen hCH).luzin
    ((chosen hCH).toSubgroup.uncountable_patch (chosen hCH).luzin.not_countable
      (chosen hCH).seed_subset)

theorem example_pi : CountablePiWeight (Space hCH) := pi_weight _ (chosen hCH).dense

theorem example_nodec : NodecSpace (Space hCH) := nodec _ (chosen hCH).dense

theorem example_extremal : ExtremallyDisconnected (Space hCH) := extremal _ (chosen hCH).dense

theorem example_crowded : ¬ HasIsolatedPoint (Space hCH) := no_isolated _ (chosen hCH).dense

theorem example_pytkeev : PytkeevSpace (Space hCH) := pytkeev _ (chosen hCH).dense

theorem example_submetrizable : SubmetrizableSpace (Space hCH) := submetrizable _

theorem example_lindelof : HereditarilyLindelofSpace (Space hCH) :=
  (hereditary _ (chosen hCH).dense (chosen hCH).luzin).1

theorem example_separable : HereditarilySeparableSpace (Space hCH) :=
  (hereditary _ (chosen hCH).dense (chosen hCH).luzin).2.1

theorem example_rothberger : Wins .point .one .sequence (Space hCH) :=
  (hereditary _ (chosen hCH).dense (chosen hCH).luzin).2.2.1

theorem hereditary_rothberger (A : Set (Space hCH)) : Wins .point .one .sequence A :=
  (hereditary _ (chosen hCH).dense (chosen hCH).luzin).2.2.2 A

theorem example_no_omega : ¬ Wins .omega .fin .sequence (Space hCH) := (chosen hCH).no_omega

theorem example_no_sigma : ¬ SigmaLocallyFiniteNetwork (Space hCH) :=
  no_sigma _ (chosen hCH).dense (chosen hCH).luzin

theorem example_no_local : ¬ LocallyCountableNetwork (Space hCH) :=
  no_local _ (chosen hCH).dense (chosen hCH).luzin

theorem example_bad_square : ¬ ProjectivelyMenger (Space hCH × Space hCH) :=
  (chosen hCH).bad_product

theorem example_onto {W : Set (Space hCH × Space hCH)} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ f : W → Branch, Continuous f ∧ Surjective f := (chosen hCH).onto_patch ho hn

theorem example_bad_open {U : Set (Space hCH)} (ho : IsOpen U) (hn : U.Nonempty) :
    ¬ Wins .omega .fin .sequence U := (chosen hCH).no_omega_open ho hn

open Cardinal
open BooleanLuzin (project continuous_project project_injective)

theorem example_extent {W : Set (Space hCH × Space hCH)} (ho : IsOpen W) (hn : W.Nonempty) :
    ∃ D : Set W, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D := by
  have := hn.to_subtype
  exact (chosen hCH).large hCH ho.isOpenEmbedding_subtypeVal

theorem example_square {W : Set (Space hCH × Space hCH)} (ho : IsOpen W) (hn : W.Nonempty) :
    ¬ NormalSpace W ∧ ¬ CountablyParacompactSpace W := by
  have := hn.to_subtype
  exact (chosen hCH).bad_separation hCH ho.isOpenEmbedding_subtypeVal

theorem not_lindelof_square : ¬ LindelofSpace (Space hCH × Space hCH) := by
  intro h
  obtain ⟨_, hc, hd, hu⟩ := (chosen hCH).extent
    (show IsOpenEmbedding (@id (Space hCH × Space hCH)) from .id)
  exact hu (hc.isLindelof.countable_of_isDiscrete hd)

theorem not_productive : ¬ ProductivelyLindelof (Space hCH) := by
  have := example_lindelof hCH
  exact fun h ↦ not_lindelof_square hCH (h (Space hCH) inferInstance)

/-- Projective Hurewicz selection would make the ordinary image
meagre, even when restricted to a subspace. -/
theorem small {Y : Type*} [TopologicalSpace Y] {f : Y → Space hCH}
    (hc : Continuous f) (hi : Injective f) (hp : ProjectivelyHurewicz Y) :
    Countable Y := by
  let g := project ∘ f
  have hg : Continuous g := continuous_project.comp hc
  have hi' : Injective g := project_injective.comp hi
  by_contra h
  have hl : IsLuzinSet (range g) := by
    refine ⟨?_,
      fun M hm ↦ ((chosen hCH).luzin.countable_inter M hm).mono ?_⟩
    · intro ht
      have := ht.to_subtype
      exact h (Equiv.ofInjective g hi').symm.surjective.countable
    rintro _ ⟨⟨y, rfl⟩, hy⟩
    exact ⟨(f y).val.property, hy⟩
  have : PerfectSpace Branch := perfectSpace_pi_of_infinite
  exact hl.not_projectivelyHurewicz hg.rangeFactorization rangeFactorization_surjective hp

theorem not_projective : ¬ ProjectivelyHurewicz (Space hCH) :=
  fun h ↦ not_countable (small hCH continuous_id injective_id h)

end TopologyByExample.NodecOrbit
