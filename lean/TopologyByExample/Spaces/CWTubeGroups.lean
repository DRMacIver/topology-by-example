/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01

/-!
# Fundamental group properties of path connected spaces

A comparison at one point suffices by change of basepoint. Abelianising
the comparison and applying Hurewicz also identifies the first integral
homology groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWTube.Groups

open FinitePoset.Pi1Cert

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y]
    (e : ∀ x : X, ∃ y : Y, Nonempty (FundamentalGroup X x ≃* FundamentalGroup Y y))

include e

/-- Commutativity of the fundamental groups agrees. -/
theorem abelian : AbelianFundamentalGroupSpace X ↔ AbelianFundamentalGroupSpace Y := by
  obtain ⟨y, ⟨f⟩⟩ := e (Classical.arbitrary X)
  exact (abelianFundamentalGroupSpace_iff_of_mulEquiv f).trans
    (abelianFundamentalGroupSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y))).symm

/-- Vanishing of the first integral homology groups agrees. -/
theorem first : TrivialFirstHomologySpace X ↔ TrivialFirstHomologySpace Y := by
  let x := Classical.arbitrary X
  obtain ⟨y, ⟨f⟩⟩ := e x
  let g := (hurewiczH1 x).symm.trans (f.abelianizationCongr.trans (hurewiczH1 y))
  let i : SingularHomology ℤ X 1 ≃ SingularHomology ℤ Y 1 :=
    Multiplicative.ofAdd.trans (g.toEquiv.trans Multiplicative.toAdd)
  constructor
  · intro h
    have := h.out
    exact ⟨i.symm.subsingleton⟩
  · intro h
    have := h.out
    exact ⟨i.subsingleton⟩

/-- Finiteness of the fundamental groups agrees. -/
theorem finite : FiniteFundamentalGroupSpace X ↔ FiniteFundamentalGroupSpace Y := by
  obtain ⟨y, ⟨f⟩⟩ := e (Classical.arbitrary X)
  exact (finiteFundamentalGroupSpace_iff_of_mulEquiv f).trans
    (finiteFundamentalGroupSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y))).symm

/-- Torsion-freeness of the fundamental groups agrees. -/
theorem torsionFree :
    TorsionFreeFundamentalGroupSpace X ↔ TorsionFreeFundamentalGroupSpace Y := by
  obtain ⟨y, ⟨f⟩⟩ := e (Classical.arbitrary X)
  exact (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv f).trans
    (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y))).symm

/-- The two spaces are simply connected simultaneously. -/
theorem simply : SimplyConnectedSpace X ↔ SimplyConnectedSpace Y := by
  obtain ⟨y, ⟨f⟩⟩ := e (Classical.arbitrary X)
  exact (simplyConnectedSpace_iff_of_mulEquiv f).trans
    (simplyConnectedSpace_iff_of_mulEquiv (MulEquiv.refl (FundamentalGroup Y y))).symm

end TopologyByExample.CWTube.Groups
