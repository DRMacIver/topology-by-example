/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DispersionDouble
import TopologyByExample.Operators.DispersionGlue
import TopologyByExample.Operators.DispersionSides
import TopologyByExample.Operators.DispersionTransfer
import TopologyByExample.Operators.WedgeRigidity

/-!
# Rigidity and dimension of doubles

The gluing point is fixed by all homeomorphisms. If the original space is rigid,
the choice of two different points prevents an interchange. The two closed copies
give the same dimension bounds as the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologicalSpace

namespace TopologyByExample.DispersionDouble

variable {X : Type*} [TopologicalSpace X] [T1Space X] [HasDispersionPoint X]

/-- Gluing away from a dispersion point destroys biconnectedness. -/
public theorem not_biconnected (hn : ¬Subsingleton X) :
    ¬BiconnectedSpace (DispersionDouble X) := by
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  refine transfer (fun Y ↦ ¬BiconnectedSpace Y) hn fun a b h ↦ ?_
  obtain ⟨p, hp, ha, _⟩ := h.1
  exact WedgeAt.not_biconnectedSpace_of_not_dispersion_left
    (fun ha' ↦ ha (ClosedPointWedge.eq_of_isTotallyDisconnected_compl ha' hp))

/-- Rigidity is preserved by using distinct gluing points. -/
public theorem rigid [RigidSpace X] (hn : ¬Subsingleton X) :
    RigidSpace (DispersionDouble X) := by
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  refine transfer RigidSpace hn fun a b h ↦ ?_
  obtain ⟨p, hp, ha, hb⟩ := h.1
  exact WedgeAt.rigid_of_fixed_glue (h.2.mpr inferInstance)
    (WedgeAt.preconnected_compl_of_ne_dispersion hp ha)
    (WedgeAt.preconnected_compl_of_ne_dispersion hp hb)
    (WedgeAt.fix_glue_of_dispersion hp ha hb)

/-- Separability passes to the double. -/
public theorem separable [SeparableSpace X] (hn : ¬Subsingleton X) :
    SeparableSpace (DispersionDouble X) :=
  transfer SeparableSpace hn fun _ _ _ ↦ WedgeAt.separableSpace_self

/-- A compact neighbourhood would restrict to one on a closed copy. -/
public theorem nowhereLocallyCompact [NowhereLocallyCompactSpace X] (hn : ¬Subsingleton X) :
    NowhereLocallyCompactSpace (DispersionDouble X) :=
  transfer NowhereLocallyCompactSpace hn fun _ _ _ ↦ WedgeAt.nowhereLocallyCompact_self

/-- The double has dimension at most one exactly when the original space does. -/
public theorem dimAtMostOne_iff (hn : ¬Subsingleton X) :
    DimAtMostOneSpace (DispersionDouble X) ↔ DimAtMostOneSpace X :=
  transfer (fun Y ↦ DimAtMostOneSpace Y ↔ DimAtMostOneSpace X) hn
    fun _ _ _ ↦ WedgeAt.dimAtMostOne_self_iff

/-- The double is finite-dimensional exactly when the original space is. -/
public theorem finiteDimensional_iff (hn : ¬Subsingleton X) :
    FiniteDimensionalSpace (DispersionDouble X) ↔ FiniteDimensionalSpace X :=
  transfer (fun Y ↦ FiniteDimensionalSpace Y ↔ FiniteDimensionalSpace X) hn
    fun _ _ _ ↦ WedgeAt.finiteDimensional_self_iff

/-- Countable dimensionality is unchanged by doubling. -/
public theorem countableDimensional_iff (hn : ¬Subsingleton X) :
    CountableDimensionalSpace (DispersionDouble X) ↔ CountableDimensionalSpace X :=
  transfer (fun Y ↦ CountableDimensionalSpace Y ↔ CountableDimensionalSpace X) hn
    fun _ _ _ ↦ WedgeAt.countableDimensional_self_iff

/-- For completely normal spaces, weak infinite dimensionality is unchanged. -/
public theorem weaklyInfiniteDimensional_iff [CompletelyNormalSpace X] (hn : ¬Subsingleton X) :
    WeaklyInfiniteDimensionalSpace (DispersionDouble X) ↔ WeaklyInfiniteDimensionalSpace X :=
  transfer (fun Y ↦ WeaklyInfiniteDimensionalSpace Y ↔ WeaklyInfiniteDimensionalSpace X) hn
    fun _ _ _ ↦ WedgeAt.weaklyInfiniteDimensional_self_iff

end TopologyByExample.DispersionDouble
