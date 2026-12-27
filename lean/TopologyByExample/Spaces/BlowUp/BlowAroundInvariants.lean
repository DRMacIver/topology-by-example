/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowAround
public import TopologyByExample.Spaces.BlowUp.BlowFundamental
public import TopologyByExample.Spaces.CWTubeInvariants

/-!
# Integral invariants of blow-ups around finite orders

The projection from disjoint face pairs to the first component preserves
fundamental groups when there are four unused vertices. The blow-down
map induces an isomorphism too. A section detects all homology torsion
of the initial order complex. Conversely Alexander duality and
Mayer–Vietoris preserve torsion-freeness up to the last step, where
the exceptional divisor adds only free summands.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BlowUp.Around

open McCord CWTube CWComplexes Topology

variable (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)] (r : ℕ)

attribute [local instance] compact_original t2_original path_original cw compact path

/-- The fundamental group is that of the original order complex. -/
theorem pi (x : B P r) :
    ∃ p : Realization P, Nonempty
      (FundamentalGroup (B P r) x ≃* FundamentalGroup (Realization P) p) :=
  let a := fundamentalGroup (ball P r) (chart_original P r) (odd P r).pos x
  let y := down (ball P r) x
  let b := piEquiv (core P r) (unused P r) y
  let z := projection (core P r) (Realization.comparison y)
  (flags_pi P (extra P r) (enough P r) z).imp fun _ h ↦ h.map fun e ↦ (a.trans b).trans e

theorem simply_iff : SimplyConnectedSpace (B P r) ↔ SimplyConnectedSpace (Realization P) :=
  Groups.simply (pi P r)

theorem abelian_iff :
    AbelianFundamentalGroupSpace (B P r) ↔ AbelianFundamentalGroupSpace (Realization P) :=
  Groups.abelian (pi P r)

theorem finite_iff :
    FiniteFundamentalGroupSpace (B P r) ↔ FiniteFundamentalGroupSpace (Realization P) :=
  Groups.finite (pi P r)

theorem torsionFree_iff :
    TorsionFreeFundamentalGroupSpace (B P r) ↔ TorsionFreeFundamentalGroupSpace (Realization P) :=
  Groups.torsionFree (pi P r)

theorem first_iff :
    TrivialFirstHomologySpace (B P r) ↔ TrivialFirstHomologySpace (Realization P) :=
  Groups.first (pi P r)

/-- The integral homology is torsion free exactly when the original
order complex has torsion-free homology. -/
theorem homology_iff :
    TorsionFreeHomologySpace (B P r) ↔ TorsionFreeHomologySpace (Realization P) := by
  refine (torsionFreeHomology_iff (ball P r)).trans ?_
  have hh := torsionFreeHomologySpace_iff_of_homotopyEquiv
    (flagsEquiv P (extra P r) (enough P r))
  refine Iff.trans ⟨reflect (core P r) (unused P r), ?_⟩ hh
  intro h
  have := flags_pathConnected P (extra P r) (enough P r)
  have : Nonempty (Faces (core P r)) := (PathConnectedSpace.nonempty
    (X := WithUpperSet (Faces (core P r)))).map WithUpperSet.ofUpperSet
  have hc : 3 ≤ Fintype.card (P ⊕ Fin (extra P r)) := by rw [vertices]; omega
  have : Nonempty (P ⊕ Fin (extra P r)) := Fintype.card_pos_iff.mp (by omega)
  exact homology_tf (core P r) (unused P r) h (torsionFree_dual (core P r) h)
    (ambient_homology _ hc)

/-- Even when the order complex is aspherical, the resulting manifold
contains a homologically essential simply connected divisor. -/
theorem not_aspherical : ¬AsphericalSpace (B P r) :=
  BlowUp.not_aspherical (ball P r) (odd P r).pos

end TopologyByExample.BlowUp.Around
