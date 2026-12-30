/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.GridMarks
public import TopologyByExample.Theorems.CoreCube.Retraction
public import TopologyByExample.Theorems.CoreBase.GridBaire
public import TopologyByExample.Theorems.CoreCube.RowCategory
public import TopologyByExample.Theorems.CoreCube.RowDirected
public import TopologyByExample.Theorems.CoreCube.RowLeaves
public import TopologyByExample.Theorems.CoreBase.GridOrder
import TopologyByExample.Theorems.CoreBase.Homotopy
import TopologyByExample.Theorems.EmbeddingHeredity

/-!
# Restrictions on arbitrary attachments to the time and grid base

Only the distinguished grid has to carry all rational marks. The vertex
space may be arbitrary. Path connectedness of that space is used for
the exact cut-point criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube.GridMarks

variable {F S T : Type} [TopologicalSpace F] [TopologicalSpace S] [TopologicalSpace T]
  {v : F × CoreBase.Grid} {P C Q : Bool} {M : GridMarks v P C Q} {u : Bool}

local notation "X" => CoreCube.Space (M.design u) S T

/-- The open part with full fibres always obstructs the Baire property. -/
theorem not_baire : ¬BaireSpace X :=
  fun h ↦ CoreBase.Space.not_baire (v := v) (P := P) (C := C) (Q := Q)
    (CoreCube.Space.baire_iff.mp h)

/-- Second category detects the final interval. -/
theorem second_category_iff : ¬IsMeagre (univ : Set X) ↔ Q = true := by
  rw [CoreCube.Space.meagre_iff]
  exact CoreBase.Space.second_category_iff (v := v) (P := P) (C := C) (Q := Q)

/-- A point of irrational time in the final interval is a cut point.
When that interval is absent every punctured base is dense and connected. -/
theorem cut_iff [PathConnectedSpace F] : HasCutPoint X ↔ Q = true := by
  have : ConnectedSpace (CoreBase.Space v P C Q) := CoreBase.Space.connected
  constructor
  · intro h
    by_contra hn
    exact CoreCube.Space.no_cut (CoreBase.Space.puncture (Bool.eq_false_iff.mpr hn)) h
  · intro hQ
    obtain ⟨b, hb, hc⟩ := CoreBase.Space.cut (v := v) (P := P) (C := C) hQ
    exact CoreCube.Space.has_cut ⟨b, fun hd ↦ hb (M.rational hd), hc⟩

/-- The cut-point and category properties have the same truth value. -/
theorem second_category_iff_cut [PathConnectedSpace F] :
    ¬IsMeagre (univ : Set X) ↔ HasCutPoint X :=
  second_category_iff.trans cut_iff.symm

/-- A countable dispersion set would restrict to one on the base. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet X := by
  intro h
  have e := CoreCube.Space.embedding_base (A := M.design u) (S := S) (T := T)
  exact CoreBase.Space.not_hasCountableDispersionSet (v := v) (P := P) (C := C) (Q := Q)
    (hasCountableDispersionSet_of_injective e.injective e.continuous)

/-- The grid is a retract, so monotone convergence fails. -/
theorem not_dSpace : ¬DSpace X :=
  fun h ↦ CoreBase.Space.not_dSpace (v := v) (P := P) (C := C) (Q := Q)
    (CoreCube.Space.dSpace_iff.mp h).1

/-- The marks in a single fibre already obstruct limit point compactness. -/
theorem not_limitPointCompact : ¬∀ D : Set X, D.Infinite → ∃ x, AccPt x (𝓟 D) := by
  obtain ⟨_, hb⟩ := CoreBase.Space.infinitely_many_marks_above M.axis
  exact CoreCube.Space.not_limitPointCompact
    (infinite_coe_iff.mp (infinite_univ_iff.mp (hb.mono (subset_univ _))))

end TopologyByExample.CoreCube.GridMarks
