/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Tests
public import TopologyByExample.Theorems.AlphaPointOverlap
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# The full transversal dichotomy for rows with arbitrary overlaps

Every thinning must still keep an infinite subset of each row.
Allowing repeated points across the rows gives the missing condition
for upgrading α₂ all the way to α₁.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha

open Transversal

variable {X : Type*} [TopologicalSpace X] {x : X}

/-- The full transversal dichotomy at a point, allowing arbitrary overlaps of the rows. -/
def UnrestrictedFullAt (x : X) : Prop :=
  ∀ s, Rows x s → HasFull x s → ∃ A, Converges x A ∧ Captures s A .half

/-- The full transversal dichotomy with overlapping rows at every point. -/
class UnrestrictedFullTransversalDichotomy (X : Type*) [TopologicalSpace X] : Prop where
  /-- The condition at the given point. -/
  out : ∀ x : X, UnrestrictedFullAt x

/-- The unrestricted test includes the disjoint one. -/
theorem UnrestrictedFullAt.fullAt (h : UnrestrictedFullAt x) : FullAt x :=
  fun s hs _ ↦ h s hs

/-- Allowing every pattern of overlaps implies the ordinary full dichotomy. -/
theorem UnrestrictedFullTransversalDichotomy.full (h : UnrestrictedFullTransversalDichotomy X) :
    FullTransversalDichotomy X :=
  ⟨fun x ↦ (h.out x).fullAt⟩

/-- The first selection property gives cofinite capture in every row. -/
theorem Selects.unrestrictedFullAt (h : Selects .one x) : UnrestrictedFullAt x :=
  h.halfFor (P := HasFull x)

/-- The full dichotomy on arbitrary rows is precisely the extra requirement
that upgrades α₂ at a point to α₁. -/
theorem one_iff_two_unrestrictedFullAt :
    Selects .one x ↔ Selects .two x ∧ UnrestrictedFullAt x := by
  refine ⟨fun h ↦ ⟨h.weaken (by decide), h.unrestrictedFullAt⟩, ?_⟩
  rintro ⟨h, ht⟩
  apply halfFor_pointFinite_iff.mp
  intro s hs _
  apply ht s hs
  intro t hsub hi
  obtain ⟨A, -, -, -, ha, hm⟩ := h t (fun i ↦
    ⟨(hs i).1.mono (hsub i), hi i, (hs i).2.2.subset (hsub i)⟩) (by nofun)
  exact ⟨A, ha, fun i _ ↦ (hm i).nonempty⟩

/-- Factorisation of α₁ by α₂ and the unrestricted full dichotomy. -/
theorem space_one_iff_two_unrestrictedFull :
    Space .one X ↔ Space .two X ∧ UnrestrictedFullTransversalDichotomy X :=
  ⟨fun h ↦ ⟨one_two h, ⟨fun x ↦ (show Selects .one x from h.out x).unrestrictedFullAt⟩⟩,
    fun h ↦ ⟨fun x ↦ one_iff_two_unrestrictedFullAt.mpr ⟨h.1.out x, h.2.out x⟩⟩⟩

end TopologyByExample.Alpha
