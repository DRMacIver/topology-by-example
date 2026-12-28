/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionDensity

/-!
# Successive jumps on an ordinal

The pairs separated by a fixed positive distance admit a finite
cover by cut tests. Only those cuts can support large jumps.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open _root_.OnePoint Order

variable {α : Ordinal.{0}} {G : Type} [MetricSpace G]

private def splitAt (i : Index α) : Set (Domain α × Domain α) :=
  {p | ¬ (p.1 ∈ cut i ↔ p.2 ∈ cut i)}

private theorem open_splitAt (i : Index α) : IsOpen (splitAt i) := by
  have hc : IsClopen (cut i) := clopen_initial i
  have he : splitAt i = ((cut i) ×ˢ (cut i)ᶜ) ∪ ((cut i)ᶜ ×ˢ (cut i)) := by
    ext p
    simp only [splitAt, mem_ofPred_eq, mem_union, mem_prod, mem_compl_iff]
    tauto
  rw [he]
  exact (hc.isOpen.prod hc.compl.isOpen).union (hc.compl.isOpen.prod hc.isOpen)

/-- A jump of size greater than ε, tested on a consecutive pair. -/
def jump (ε : ℝ) (i : Index α) : Set (Space α G) :=
  {f | ε < dist (f.toFun i) (f.toFun (↑(succ i)))}

theorem jump_open (ε : ℝ) (i : Index α) : IsOpen (jump (G := G) ε i) :=
  isOpen_lt continuous_const
    ((PointwiseFunctionSpace.continuous_eval _).dist (PointwiseFunctionSpace.continuous_eval _))

/-- A continuous function has only finitely many jumps above any given
positive scale. -/
theorem jump_finite {ε : ℝ} (hε : 0 < ε) (f : Space α G) :
    {i | f ∈ jump ε i}.Finite := by
  let K : Set (Domain α × Domain α) := {p | ε ≤ dist (f.toFun p.1) (f.toFun p.2)}
  have hc : Continuous f.toFun := f.toContinuousMap.continuous
  have hk : IsClosed K := isClosed_le continuous_const
    ((hc.comp continuous_fst).dist (hc.comp continuous_snd))
  have cover : K ⊆ ⋃ i, splitAt i := by
    rintro ⟨x, y⟩ h
    have hne : x ≠ y := by
      rintro rfl
      exact hε.not_ge (by simpa [K] using h)
    exact mem_iUnion.mpr (separate hne)
  obtain ⟨s, hs⟩ := hk.isCompact.elim_finite_subcover _ open_splitAt cover
  refine s.finite_toSet.subset ?_
  intro i hi
  obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp
    (hs (show ((i : Domain α), ↑(succ i)) ∈ K from
      (show ε < dist (f.toFun i) (f.toFun (↑(succ i))) from hi).le))
  exact ((cut_pair i j).mp h).symm ▸ hj

end TopologyByExample.OrdinalFunction
