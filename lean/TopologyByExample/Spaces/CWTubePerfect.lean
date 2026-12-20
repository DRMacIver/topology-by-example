/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanRealization
public import TopologyByExample.Spaces.IcosahedralComplexCW

/-!
# Three acyclic order complexes with nonabelian fundamental group

The specialization order of each upper set topology is its original order.
We use this equality to read the results on the two icosahedral examples
and on the Higman example directly on their order complexes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWTube

open FinitePoset.Pi1Cert.Examples

private theorem original (X : Type) [o : PartialOrder X] [f : Fintype X]
    [TopologicalSpace X] [T0Space X] [Topology.IsUpperSet X]
    (q : (Y : Type) → [TopologicalSpace Y] → Prop)
    (h : q (FiniteT0.OrderRealization X)) : q (McCord.Realization X) := by
  have ho : specializationOrder X = o :=
    PartialOrder.ext fun _ _ ↦ Topology.IsUpperSet.specializes_iff_le
  let Q (a : PartialOrder X) (b : Fintype X) := q (@McCord.Realization X a b)
  exact (congrArg₂ Q ho (Subsingleton.elim (Fintype.ofFinite X) f)).mp h

namespace Small

/-- The icosahedral order. -/
abbrev P : Type := icosahedralCode.Space

theorem pathConnected : PathConnectedSpace (McCord.Realization P) :=
  original P (@PathConnectedSpace) (inferInstanceAs (PathConnectedSpace PoincareMinusBall.Space))

theorem nonabelian : ¬AbelianFundamentalGroupSpace (McCord.Realization P) :=
  original P (fun X _ ↦ ¬AbelianFundamentalGroupSpace X) IcosahedralWitnesses.K.not_abelian

theorem finite : FiniteFundamentalGroupSpace (McCord.Realization P) :=
  original P (@FiniteFundamentalGroupSpace) PoincareMinusBall.finiteFundamentalGroup

theorem torsion : ¬TorsionFreeFundamentalGroupSpace (McCord.Realization P) :=
  original P (fun X _ ↦ ¬TorsionFreeFundamentalGroupSpace X)
    IcosahedralWitnesses.K.not_torsionFree

theorem acyclic : AcyclicSpace (McCord.Realization P) :=
  original P (@AcyclicSpace) PoincareMinusBall.acyclic

end Small

namespace Double

/-- The wedge of two copies of the icosahedral order. -/
abbrev P : Type := WedgeTwoIcosahedral.WedgePoset

theorem pathConnected : PathConnectedSpace (McCord.Realization P) :=
  original P (@PathConnectedSpace)
    (inferInstanceAs (PathConnectedSpace WedgeTwoIcosahedral.Space))

theorem nonabelian : ¬AbelianFundamentalGroupSpace (McCord.Realization P) :=
  original P (fun X _ ↦ ¬AbelianFundamentalGroupSpace X) IcosahedralWitnesses.Wedge.not_abelian

theorem infinite : ¬FiniteFundamentalGroupSpace (McCord.Realization P) :=
  original P (fun X _ ↦ ¬FiniteFundamentalGroupSpace X)
    WedgeTwoIcosahedral.not_finiteFundamentalGroup

theorem torsion : ¬TorsionFreeFundamentalGroupSpace (McCord.Realization P) :=
  original P (fun X _ ↦ ¬TorsionFreeFundamentalGroupSpace X)
    IcosahedralWitnesses.Wedge.not_torsionFree

theorem acyclic : AcyclicSpace (McCord.Realization P) :=
  original P (@AcyclicSpace) WedgeTwoIcosahedral.acyclic

end Double

namespace Large

/-- The 84-point acyclic order with Higman's group. -/
abbrev P : Type := acyclic84Code.Space

theorem pathConnected : PathConnectedSpace (McCord.Realization P) :=
  original P (@PathConnectedSpace) HigmanRealization.pathConnected

theorem nonabelian : ¬AbelianFundamentalGroupSpace (McCord.Realization P) :=
  original P (fun X _ ↦ ¬AbelianFundamentalGroupSpace X) HigmanRealization.nonabelian

theorem infinite : ¬FiniteFundamentalGroupSpace (McCord.Realization P) :=
  original P (fun X _ ↦ ¬FiniteFundamentalGroupSpace X) HigmanRealization.infinite

theorem torsionFree : TorsionFreeFundamentalGroupSpace (McCord.Realization P) :=
  original P (@TorsionFreeFundamentalGroupSpace) HigmanRealization.torsionFree

theorem acyclic : AcyclicSpace (McCord.Realization P) :=
  original P (@AcyclicSpace) HigmanRealization.acyclic

end Large

end TopologyByExample.CWTube
