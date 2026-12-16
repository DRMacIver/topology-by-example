/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Spaces.Polish.Bundle09`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.KnasterTychonoffPlankBouquet
section _Consolidated_001

/-!
# The Knaster–Kuratowski bouquet over the Tychonoff plank

Applying `KnasterDowkerBouquet` to the Tychonoff plank `[0, ω₁] × [0, ω]` yields a ZFC example of
a Hausdorff, normal, countably metacompact space with a dispersion point that is neither
completely normal, strongly connected, nor locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Knaster–Kuratowski bouquet over the Tychonoff plank `[0, ω₁] × [0, ω]`, modelled with
second factor `OnePoint ℕ` so that the carrier lives in `Type 0`. -/
abbrev KnasterTychonoffPlankBouquet : Type :=
  KnasterDowkerBouquet (OnePoint OmegaOne × OnePoint ℕ)

namespace KnasterTychonoffPlankBouquet

/-- `KnasterTychonoffPlankBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterTychonoffPlankBouquet := inferInstance

/-- `KnasterTychonoffPlankBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterTychonoffPlankBouquet := inferInstance

/-- `KnasterTychonoffPlankBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterTychonoffPlankBouquet := inferInstance

/-- `KnasterTychonoffPlankBouquet` is normal. -/
theorem normalSpace : NormalSpace KnasterTychonoffPlankBouquet := inferInstance

/-- `KnasterTychonoffPlankBouquet` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace KnasterTychonoffPlankBouquet :=
  KnasterDowkerBouquet.not_completelyNormalSpace_of_not
    TychonoffPlank.not_completelyNormalSpace_onePoint

/-- `KnasterTychonoffPlankBouquet` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace KnasterTychonoffPlankBouquet :=
  inferInstance

/-- `KnasterTychonoffPlankBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterTychonoffPlankBouquet := by
  have : TotallySeparatedSpace (OnePoint OmegaOne) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop OmegaOne)).2
      totallySeparatedSpace_of_wellFoundedLT
  have : TotallySeparatedSpace (OnePoint ℕ) :=
    (Homeomorph.totallySeparatedSpace_iff (onePointHomeomorphWithTop ℕ)).2
      totallySeparatedSpace_of_wellFoundedLT
  exact inferInstance

/-- `KnasterTychonoffPlankBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace KnasterTychonoffPlankBouquet :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterTychonoffPlankBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterTychonoffPlankBouquet :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterTychonoffPlankBouquet

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.SuslinCantorCone
section _Consolidated_002

/-!
# The Cantor cone over a compact Suslin interval

A nondegenerate closed interval in the nowhere-separable Suslin line is a
compact connected, locally connected, perfectly normal height space with
only constant paths. Its cone over Cantor space is compact, perfectly normal,
connected and totally path disconnected, but not locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.SuslinCantorCone

variable (L : SuslinLine.StandardLine)

/-- The upper endpoint of a selected bounded interval in the reduced line. -/
def upper : L.Reduced := (exists_gt (default : L.Reduced)).choose

/-- The selected endpoints are distinct and correctly ordered. -/
theorem default_lt_upper : (default : L.Reduced) < upper L :=
  (exists_gt (default : L.Reduced)).choose_spec

instance : Fact ((default : L.Reduced) ≤ upper L) := ⟨(default_lt_upper L).le⟩

/-- The compact height interval. -/
abbrev Height := Icc (default : L.Reduced) (upper L)

instance : Nontrivial (Height L) :=
  ⟨⟨⊥, ⊤, fun h ↦ (default_lt_upper L).ne (congrArg Subtype.val h)⟩⟩

instance : ConnectedSpace (Height L) :=
  isConnected_iff_connectedSpace.mp (isConnected_Icc (default_lt_upper L).le)

instance : LocallyConnectedSpace (Height L) := locallyConnectedSpace_of_orderTopology

instance : TotallyPathDisconnectedSpace (Height L) :=
  TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal

/-- The compact interval remains nonseparable. -/
theorem height_not_separable : ¬SeparableSpace (Height L) := by
  intro h
  let := h
  have hs : IsSeparable (Icc (default : L.Reduced) (upper L)) := IsSeparable.of_subtype _
  exact L.reduced_interval_nonseparable _ _ (default_lt_upper L)
    (separableSpace_of_isOpen_isSeparable isOpen_Ioo (hs.mono Ioo_subset_Icc_self))

/-- The Cantor cone with the selected compact Suslin height. -/
abbrev Space := Cone (ℕ → Bool) (Height L)

instance : PerfectlyNormalSpace (Space L) := perfectlyNormalSpace

instance : FirstCountableTopology (Space L) :=
  firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- The cone is compact. -/
theorem compactSpace : CompactSpace (Space L) := inferInstance

/-- The cone is Hausdorff. -/
theorem t2Space : T2Space (Space L) := inferInstance

/-- The cone is connected. -/
theorem connectedSpace : ConnectedSpace (Space L) := inferInstance

/-- Every path in the cone is constant. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (Space L) := inferInstance

/-- The cone is not locally connected, because its open cylinder has Cantor base. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace (Space L) := by
  intro h
  let := h
  let : LocallyConnectedSpace (ℕ → Bool) := locallyConnectedSpace_base (H := Height L)
  let : DiscreteTopology (ℕ → Bool) := discreteTopology_of_locallyConnectedSpace
  let : Finite (ℕ → Bool) := finite_of_compact_of_discrete
  exact not_finite (ℕ → Bool)

/-- The height projection is onto. -/
theorem height_surjective : Function.Surjective (height : Space L → Height L) :=
  fun h ↦ ⟨collapse _ _ (fun _ ↦ false, h), height_collapse _⟩

instance : Nontrivial (Space L) := (height_surjective L).nontrivial

/-- A separable cone would have separable height. -/
theorem not_separableSpace : ¬SeparableSpace (Space L) := by
  intro h
  let := h
  exact height_not_separable L
    ((height_surjective L).denseRange.separableSpace continuous_height)

/-- No countable base exists for the cone. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology (Space L) := by
  intro h
  let := h
  exact not_separableSpace L inferInstance

/-- The cone is not biconnected. -/
theorem not_biconnected : ¬BiconnectedSpace (Space L) := not_biconnectedSpace

/-- Compactness makes a sigma-locally finite base countable, which is impossible here. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase (Space L) := by
  intro h
  let := h
  exact not_secondCountableTopology L
    secondCountableTopology_of_sigmaLocallyFiniteBase_of_countablyCompactSpace

/-- The conditional cone obtained from a normal binary Souslin tree. -/
abbrev ConditionalSpace (h : SuslinLine.ExistsBinarySouslinTree) := Space (SuslinLine.chosenLine h)

namespace Conditional
variable {h : SuslinLine.ExistsBinarySouslinTree}

/-- The cone is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace (ConditionalSpace h) :=
  SuslinCantorCone.not_locallyConnectedSpace _

/-- The cone is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (ConditionalSpace h) :=
  SuslinCantorCone.not_separableSpace _

/-- The cone is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace (ConditionalSpace h) :=
  SuslinCantorCone.not_biconnected _

/-- The cone has no sigma-locally finite base. -/
theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase (ConditionalSpace h) :=
  SuslinCantorCone.not_sigmaLocallyFiniteBase _

end Conditional

end TopologyByExample.SuslinCantorCone

end

end _Consolidated_002
