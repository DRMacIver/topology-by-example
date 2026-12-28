/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpProjectiveConverse
public import TopologyByExample.OpenProblems.Resolved.CpProjectiveFull
public import TopologyByExample.OpenProblems.Resolved.CpProjectivePseudo
public import TopologyByExample.OpenProblems.Resolved.CpProjectiveSquare
public import TopologyByExample.OpenProblems.Resolved.CpSignalClosed

/-!
# Projective completeness in real function spaces

Arhangel'skiĭ's questions in V. V. Tkachuk, A Cₚ-Theory Problem Book,
Vol. 1, Problems 4.2.6–4.2.9, pp. 448–449.

The common condition is that every countable assignment of real
values extends continuously. This immediately rules out infinite
compact domains and survives passage to the square.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CpProjective

open TkachukCpOpenProblems

/-- Projective completeness implies full countable projections. -/
public theorem full {X : Type} [TopologicalSpace X] [T35Space X]
    (h : IsProjectivelyComplete (CpSpace X)) :
    Full (Subtype.val : CpSpace X → X → ℝ) :=
  full_of_projective h (CpSignals.closed (discrete h) h)

/-- TBE-OP-1099, affirmative in ZFC. -/
public theorem op1099 : CpProjectivelyCompleteIffPseudocomplete := by
  intro X _ _
  exact ⟨fun h ↦ pseudo_of_full (dense_cp (X := X)).isInducing (full h),
    fun h ↦ projective (dense_cp (X := X)).isInducing (full_of_pseudo h)⟩

/-- TBE-OP-1447, affirmative in ZFC. -/
public theorem op1447 : CompactCpProjectivelyCompleteImpliesFinite := by
  intro X _ _ _ _ h
  by_contra hn
  have : Infinite X := ⟨hn⟩
  let e := Infinite.natEmbedding X
  let v : X → ℕ := Function.invFun e
  obtain ⟨f, hf⟩ := full h _ (countable_range e) (fun i ↦ (v i.val : ℝ))
  obtain ⟨M, hm⟩ := (isCompact_range f.property).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have he : f.val (e n) = (v (e n) : ℝ) := congrFun hf ⟨e n, mem_range_self _⟩
  have hv : v (e n) = n := Function.leftInverse_invFun e.injective n
  rw [hv] at he
  exact hn.not_ge (he ▸ hm (mem_range_self (e n)))

/-- TBE-OP-1892, affirmative in ZFC. -/
public theorem op1892 : CpProjectivelyCompleteImpliesBaire := by
  intro X _ hX h
  have : RegularSpace (CpSpace X) := (dense_cp (X := X)).isInducing.regularSpace
  exact baire_of_pseudo ((op1099 X hX).mp h)

/-- TBE-OP-3536, affirmative in ZFC. -/
public theorem op3536 : CpProjectivelyCompleteSquareProjectivelyComplete := by
  intro X _ _ h
  obtain ⟨g, hg, hf⟩ := square (dense_cp (X := X)).isInducing (full h)
  exact projective hg hf

end TopologyByExample.OpenProblems.Resolved.CpProjective
