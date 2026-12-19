/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeFlags
public import TopologyByExample.Spaces.CWTubeEuler
public import TopologyByExample.Spaces.CWTubeCharts
public import TopologyByExample.Spaces.CWTubeLevel
public import TopologyByExample.Spaces.CWTubePi
import all TopologyByExample.Theorems.BinaryHomology

/-!
# A closed manifold around the order complex of a finite poset

Use at least four extra vertices so the disjoint-pair projection preserves
fundamental groups. Choose their parity to make the dimension of the
manifold even. In this case its Euler characteristic is twice that of the
original complex. The projection has a section, so torsion in homology
persists as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.CWTube

open CWComplexes McCord FinitePoset

variable {V : Type} [Fintype V] (K : Complex V)

/-- The level charts give homogeneity of the pair complex. -/
theorem homogeneous [PreconnectedSpace (Space K)] : HomogeneousSpace (Space K) := by
  let e := levelHomeo K
  have : PreconnectedSpace (Level K) := e.surjective.denseRange.preconnectedSpace e.continuous
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨f, hf⟩ := (levelHomogeneous K).out (e x) (e y)
  exact ⟨e.trans (f.trans e.symm), by simp [hf]⟩

/-- The positive face complex is a retract at the level of finite models. -/
theorem reflect (hg : Ghosts K 4) (h : TorsionFreeHomologySpace (Space K)) :
    TorsionFreeHomologySpace (Realization (Faces K)) := by
  apply Realization.weakComparison.torsionFreeHomologySpace_iff.mpr
  exact retract_tf (Pivot.sectionMap K hg) (projection K) (fun _ ↦ rfl)
    (Realization.weakComparison.torsionFreeHomologySpace_iff.mp h)

namespace Around

variable (P : Type) [PartialOrder P] [Fintype P]

/-- Pad an odd order by four vertices and an even order by five. -/
def extra := if Even (Fintype.card P) then 5 else 4

omit [PartialOrder P] in
theorem four : 4 ≤ extra P := by
  unfold extra
  split <;> decide

omit [PartialOrder P] in
theorem enough : 1 ≤ extra P := le_trans (by decide) (four P)

/-- The order complex with additional unused vertices. -/
abbrev core := flags P (extra P) (enough P)

/-- The space of pairs of disjoint faces around the order complex. -/
abbrev M := Space (core P)

omit [PartialOrder P] in
theorem odd : Odd (Fintype.card (P ⊕ Fin (extra P))) := by
  rw [Fintype.card_sum, Fintype.card_fin]
  unfold extra
  split
  · exact Even.add_odd ‹_› (by decide)
  · exact (Nat.not_even_iff_odd.mp ‹_›).add_even (by decide)

theorem unused : Ghosts (core P) 4 := by
  obtain ⟨g, hg⟩ := ghosts_flags P (extra P) (enough P)
  exact ⟨(Fin.castLEEmb (four P)).trans g, fun i ↦ hg _⟩

theorem cw : CWComplexSpace (M P) := Realization.cwComplexSpace

theorem compact : CompactSpace (M P) := compactSpace_realization

theorem path [PathConnectedSpace (Realization P)] : PathConnectedSpace (M P) := by
  have := flags_pathConnected P (extra P) (enough P)
  exact pathConnected (core P) (unused P)

theorem hom [PathConnectedSpace (Realization P)] : HomogeneousSpace (M P) := by
  have := path P
  exact homogeneous (core P)

theorem pi (x : M P) : ∃ p : Realization P, Nonempty
    (FundamentalGroup (M P) x ≃* FundamentalGroup (Realization P) p) := by
  let f := piEquiv (core P) (unused P) x
  obtain ⟨p, ⟨e⟩⟩ := flags_pi P (extra P) (enough P)
    (projection (core P) (Realization.comparison x))
  exact ⟨p, ⟨f.trans e⟩⟩

theorem nonzero (h : ¬EulerCharacteristicZeroSpace (Realization P)) :
    ¬EulerCharacteristicZeroSpace (M P) :=
  euler_realization (core P) (odd P) (mt (flags_euler P _ (enough P)).mp h)

theorem torsion (h : ¬TorsionFreeHomologySpace (Realization P)) :
    ¬TorsionFreeHomologySpace (M P) :=
  fun hf ↦ h ((torsionFreeHomologySpace_iff_of_homotopyEquiv (flagsEquiv P _ (enough P))).mp
    (reflect (core P) (unused P) hf))

end Around

end TopologyByExample.CWTube
