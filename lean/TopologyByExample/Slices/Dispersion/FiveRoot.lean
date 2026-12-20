/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.CWFirstHomology
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph

/-!
# An open cell with a marked point in a compact CW complex

Deleting a cell of greatest dimension leaves a closed subcomplex. Thus the
cell is open and the straight-line contraction in a Euclidean chart gives a
pointed contraction of a neighbourhood of its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.PilotFive

open CWComplexes WedgeAt

/-- A nonempty compact CW complex has an open set homeomorphic to a real
vector space of finite dimension. -/
theorem open_cell (X : Type) [TopologicalSpace X] [Nonempty X] [CompactSpace X]
    [h : CWComplexSpace X] :
    ∃ (U : Set X) (d : ℕ), IsOpen U ∧ Nonempty (U ≃ₜ (Fin d → ℝ)) := by
  classical
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  let := cw
  have : Finite (Σ n, cw.cell n) := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let := Fintype.ofFinite (Σ n, cw.cell n)
  let S : Finset (Σ n, cw.cell n) := Finset.univ
  have hs : (⋃ c ∈ S, cwOpenCell c.1 c.2) = (univ : Set X) := by
    apply eq_univ_of_forall
    intro x
    have hall : (⋃ n, ⋃ i : cw.cell n, cwOpenCell n i) = (univ : Set X) :=
      CWComplex.iUnion_openCell_eq_complex
    obtain ⟨n, i, hx⟩ := mem_iUnion₂.mp (hall.symm.subset (mem_univ x))
    exact mem_iUnion₂.mpr ⟨⟨n, i⟩, Finset.mem_univ _, hx⟩
  have hne : S.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨c, hc, _⟩ := mem_iUnion₂.mp (hs.symm.subset (mem_univ x))
    exact ⟨c, hc⟩
  obtain ⟨c, _, _, _, ⟨ca⟩⟩ := cw_peel_max_cell S hne (by rw [hs]; exact isClosed_univ)
  let e := (Homeomorph.setCongr hs).trans (Homeomorph.Set.univ X)
  have he := e.isOpenEmbedding.comp
    (ca.isClosed_A.isOpen_compl.isOpenEmbedding_subtypeVal.comp ca.eBall.isOpenEmbedding)
  exact ⟨_, c.1, he.isOpen_range,
    ⟨he.isEmbedding.toHomeomorph.symm.trans Homeomorph.unitBall.symm⟩⟩

/-- A choice of point possessing a pointed contraction on an open neighbourhood. -/
theorem exists_root (X : Type) [TopologicalSpace X] [Nonempty X] [CompactSpace X]
    [CWComplexSpace X] : ∃ x : X, ∃ A : Set X, IsOpen A ∧
      ∃ hx : x ∈ A, Nonempty (PointedContraction (⟨x, hx⟩ : A)) := by
  obtain ⟨U, d, hu, ⟨e⟩⟩ := open_cell X
  exact ⟨(e.symm 0).val, U, hu, (e.symm 0).property, ⟨chartContraction _ e⟩⟩

end TopologyByExample.PilotFive
