/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeGroups
public import TopologyByExample.Spaces.CWTubeManifold
public import TopologyByExample.Spaces.CWTubeDualTorsion
public import TopologyByExample.Spaces.CWTubeSphere
public import TopologyByExample.Spaces.CWTubeMV

/-!
# Homology of a manifold around an order complex

Torsion-freeness passes to both face orders by subdivision and Alexander
duality. The two face orders control the manifold by the Mayer–Vietoris
sequence in a sphere. Conversely a section detects all torsion of the
original order complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWTube.Around

open CWComplexes McCord Topology

variable (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)]

/-- Torsion-free integral homology is equivalent on the two complexes. -/
theorem homology_iff :
    TorsionFreeHomologySpace (M P) ↔ TorsionFreeHomologySpace (Realization P) := by
  constructor
  · intro h
    by_contra hn
    exact torsion P hn h
  intro h
  have := flags_pathConnected P (extra P) (enough P)
  have : Nonempty (Faces (core P)) := (PathConnectedSpace.nonempty
    (X := WithUpperSet (Faces (core P)))).map WithUpperSet.ofUpperSet
  have hc : 3 ≤ Fintype.card (P ⊕ Fin (extra P)) := by
    rw [Fintype.card_sum, Fintype.card_fin]
    have := four P
    omega
  have : Nonempty (P ⊕ Fin (extra P)) := Fintype.card_pos_iff.mp (by omega)
  have hf := (torsionFreeHomologySpace_iff_of_homotopyEquiv (flagsEquiv P _ (enough P))).mpr h
  exact homology_tf (core P) (unused P) hf (torsionFree_dual (core P) hf)
    (ambient_homology _ hc)

attribute [local instance] path

/-- Commutativity of the fundamental group is unchanged. -/
theorem abelian_iff :
    AbelianFundamentalGroupSpace (M P) ↔ AbelianFundamentalGroupSpace (Realization P) :=
  Groups.abelian (pi P)

/-- Finiteness of the fundamental group is unchanged. -/
theorem finite_iff :
    FiniteFundamentalGroupSpace (M P) ↔ FiniteFundamentalGroupSpace (Realization P) :=
  Groups.finite (pi P)

/-- Torsion-freeness of the fundamental group is unchanged. -/
theorem torsionFree_iff :
    TorsionFreeFundamentalGroupSpace (M P) ↔ TorsionFreeFundamentalGroupSpace (Realization P) :=
  Groups.torsionFree (pi P)

/-- Vanishing of the abelianisation is unchanged. -/
theorem first_iff :
    TrivialFirstHomologySpace (M P) ↔ TrivialFirstHomologySpace (Realization P) :=
  Groups.first (pi P)

end TopologyByExample.CWTube.Around
