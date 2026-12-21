/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointedHigman
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SparseTwin031

/-!
# Odd multiplicities with no singleton classes on the four-block order

Adding two more copies everywhere removes the last closed point. The
multiplicities remain odd and distinct, and the space is homotopy
equivalent to the model with one closed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.OddHigman

open CWComplexes
open PointedHigman (Base finiteBase)
open PaintedCopies (project sectionMap singleton_iff)

attribute [local instance] finiteBase

/-- The numbers of additional copies are positive, even and distinct. -/
def extra (y : Base) : ℕ := PointedHigman.extra y + 2

/-- Odd multiplicities at least three on the private extension of the order. -/
abbrev Space := PaintedCopies.Space extra

theorem nonempty : Nonempty Space := ⟨sectionMap extra PointedHigman.origin⟩

theorem finite : Finite Space :=
  inferInstanceAs (Finite (Σ y : Base, Fin (extra y + 1)))

theorem distinct : ClassSize.Distinct Space :=
  PaintedCopies.distinct fun _ _ h ↦ PointedHigman.injective (Nat.add_right_cancel h)

theorem odd (x : Space) : Odd (Nat.card ↥{z : Space | Inseparable z x}) := by
  obtain ⟨n, hn⟩ := PointedHigman.odd (sectionMap PointedHigman.extra (project x))
  rw [PaintedCopies.class_card, PaintedCopies.project_section] at hn
  rw [PaintedCopies.class_card, extra]
  exact ⟨n + 1, by omega⟩

theorem semiregular : SemiregularSpace Space := PaintedCopies.semiregular

private theorem partner (x : Space) (h : ∀ z, Inseparable z x → z = x) : False := by
  have he := (singleton_iff x).mp h
  simp [extra] at he

theorem not_hasClosedPoint : ¬HasClosedPoint Space := by
  rintro ⟨x, hx⟩
  exact partner x fun _ hz ↦ (hz.mem_closed_iff hx).mpr rfl

theorem not_hasIsolatedPoint : ¬HasIsolatedPoint Space := by
  intro h
  obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
  exact partner x fun _ hz ↦ (hz.mem_open_iff hx).mpr rfl

/-- Compare the two multiplicity choices by projecting to the same base. -/
def equiv : ContinuousMap.HomotopyEquiv Space PointedHigman.Space :=
  (PaintedCopies.projectionEquiv extra).trans
    (PaintedCopies.projectionEquiv PointedHigman.extra).symm

theorem acyclic : AcyclicSpace Space :=
  (acyclicSpace_iff_of_homotopyEquiv equiv).mpr PointedHigman.acyclic

theorem aspherical : AsphericalSpace Space :=
  (asphericalSpace_iff_of_homotopyEquiv equiv).mpr PointedHigman.aspherical

theorem nonabelian : ¬AbelianFundamentalGroupSpace Space :=
  fun h ↦ PointedHigman.nonabelian ((abelianFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mp h)

theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  (torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mpr PointedHigman.torsionFree

end TopologyByExample.OddHigman
