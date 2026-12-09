/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.StronglyZeroDim
public import TopologyByExample.OpenProblems.Solutions.Dimension.CozeroDim
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.LindelofFactorizable

/-!
# Dimension obstructions for nonarchimedean groups

Consequences of `stronglyZeroDimensional_of_isRFactorizableGroup` for nonarchimedean groups
(topological groups whose identity has a neighbourhood base of open subgroups):

* subgroups of nonarchimedean groups are nonarchimedean (`nonarchimedeanGroup_subgroup`);
* a Lindelöf nonarchimedean group is strongly zero-dimensional, so has cozero covering dimension
  `0` (`stronglyZeroDimensional_of_lindelofSpace`, `cozeroCoveringDimLe_zero_of_lindelofSpace`);
* if a nonarchimedean group has a retract `Z` that is not strongly zero-dimensional, then the
  group is neither strongly zero-dimensional nor `ℝ`-factorizable
  (`not_stronglyZeroDimensional_of_retract`, `not_isRFactorizableGroup_of_retract`).

The last item is the mechanism behind Sipacheva's non-`ℝ`-factorizable product of
`ℝ`-factorizable groups: there `Z` is a product space of positive cozero dimension. Sipacheva
argues through z-embedded subspaces (Hernández–Sanchis–Tkachenko 2000, Theorem 3.2, and
Charalambous, *Dimension Theory*, Theorem 11.22) and Morita's theorem on products of
second-countable zero-dimensional spaces (1973); those sources were not consulted. For
nonarchimedean groups the direct argument of `stronglyZeroDimensional_of_isRFactorizableGroup`
is used instead.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension

universe u v

variable {G : Type u} [Group G] [TopologicalSpace G]

/-- A subgroup of a nonarchimedean group is nonarchimedean. -/
theorem nonarchimedeanGroup_subgroup [NonarchimedeanGroup G] (H : Subgroup G) :
    NonarchimedeanGroup H where
  is_nonarchimedean U hU := by
    rw [nhds_subtype, Filter.mem_comap] at hU
    obtain ⟨U', hU', hsub⟩ := hU
    obtain ⟨O, hO⟩ := NonarchimedeanGroup.is_nonarchimedean U' (by simpa using hU')
    refine ⟨⟨O.toSubgroup.comap H.subtype, O.isOpen.preimage continuous_subtypeVal⟩, ?_⟩
    intro x hx
    exact hsub (hO hx)

/-- A Lindelöf nonarchimedean group is strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_lindelofSpace [NonarchimedeanGroup G] [LindelofSpace G] :
    StronglyZeroDimensional G :=
  stronglyZeroDimensional_of_isRFactorizableGroup FreeBoolean.isRFactorizableGroup_of_lindelofSpace

/-- A Lindelöf nonarchimedean group has cozero covering dimension `0`. -/
theorem cozeroCoveringDimLe_zero_of_lindelofSpace [NonarchimedeanGroup G] [LindelofSpace G] :
    CozeroCoveringDimLe 0 G :=
  cozeroCoveringDimLe_zero_iff.2 stronglyZeroDimensional_of_lindelofSpace

/-- A space with a retract that is not strongly zero-dimensional is not strongly
zero-dimensional. -/
theorem not_stronglyZeroDimensional_of_retract {X : Type u} [TopologicalSpace X] {Z : Type v}
    [TopologicalSpace Z] (hZ : ¬ StronglyZeroDimensional Z) {s : Z → X} {r : X → Z}
    (hs : Continuous s) (hr : Continuous r) (hrs : ∀ z, r (s z) = z) :
    ¬ StronglyZeroDimensional X := fun hX => hZ (StronglyZeroDimensional.of_retract hX hs hr hrs)

/-- A nonarchimedean group with a retract that is not strongly zero-dimensional is not
`ℝ`-factorizable. -/
theorem not_isRFactorizableGroup_of_retract [NonarchimedeanGroup G] {Z : Type v}
    [TopologicalSpace Z] (hZ : ¬ StronglyZeroDimensional Z) {s : Z → G} {r : G → Z}
    (hs : Continuous s) (hr : Continuous r) (hrs : ∀ z, r (s z) = z) :
    ¬ IsRFactorizableGroup G := fun hG =>
  not_stronglyZeroDimensional_of_retract hZ hs hr hrs
    (stronglyZeroDimensional_of_isRFactorizableGroup hG)

end TopologyByExample.Dimension
