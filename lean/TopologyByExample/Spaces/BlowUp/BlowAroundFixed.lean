/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowAroundInvariants
public import TopologyByExample.Spaces.BlowUp.BlowTransfer
public import TopologyByExample.Spaces.BlowUp.BlowRational
import TopologyByExample.Theorems.LefschetzCompression

/-!
# Fixed-point manifolds around rationally acyclic finite orders

Every multiple of four strictly larger than the size of the order
gives a compact manifold with the fixed-point property. Its rational
homology agrees with projective space in the same real dimension.
The Euler characteristic distinguishes the homotopy types. All
Lefschetz numbers remain positive after taking a product with a
rationally acyclic factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BlowUp.Around

open McCord CWTube CWComplexes

variable (P : Type) [PartialOrder P] [Fintype P] [PathConnectedSpace (Realization P)] (r : ℕ)
  (hp : RationallyAcyclicSpace (Realization P))

attribute [local instance] compact_original t2_original path_original cw compact path

include hp

/-- The rational homology of the manifold is projective. -/
theorem rational : ProjectiveHomology ℚ (B P r) (m P r + 1) := by
  have hk : RationallyAcyclicSpace (Realization (Faces (core P r))) :=
    (rationallyAcyclicSpace_iff_of_homotopyEquiv (flagsEquiv P _ (enough P r))).mpr hp
  exact projective_of_ranks (ball P r) (rational_vanish _ (vertices P r) hk)
    (rational_top _ (vertices P r) hk)

/-- The Euler characteristic grows by two with each increase of the parameter. -/
theorem characteristic : HasEuler (B P r) ((m P r : ℤ) + 2) := by
  simpa only [Nat.cast_add, Nat.cast_one, add_assoc, one_add_one_eq_two] using
    ProjectiveHomology.characteristic (rational P r hp)

/-- Different dimension parameters give different homotopy types. -/
theorem parameter {s : ℕ} (e : ContinuousMap.HomotopyEquiv (B P r) (B P s)) : r = s := by
  have he := (characteristic P r hp).unique (HasEulerOver.of_equiv
    (homotopyEquivSingularHomologyEquiv ℚ e) (characteristic P s hp))
  unfold m at he
  omega

theorem nonzero : ¬EulerCharacteristicZeroSpace (B P r) :=
  ProjectiveHomology.nonzero (rational P r hp)

theorem not_rationallyAcyclic : ¬RationallyAcyclicSpace (B P r) :=
  ProjectiveHomology.not_rationallyAcyclic (rational P r hp) (Nat.succ_pos _)

theorem not_hSpace : ¬AdmitsHSpaceStructure (B P r) :=
  ProjectiveHomology.not_hSpace (rational P r hp) (Nat.succ_pos _)

/-- The Lefschetz number of a continuous self-map is determined by its trace
in degree two. -/
theorem number (f : C(B P r, B P r)) :
    Lefschetz.number f = ∑ k ∈ Finset.range (m P r + 2), ComplexPlane.tr f 2 ^ k :=
  BlowUp.number (ball P r) (chart_original P r) (rational P r hp) f

/-- The geometric sum has odd length and is strictly positive. -/
theorem number_pos (f : C(B P r, B P r)) : 0 < Lefschetz.number f :=
  BlowUp.number_pos (ball P r) (chart_original P r) (rational P r hp) (odd P r) f

/-- Every continuous self-map has a fixed point. -/
theorem fixed : FixedPointProperty (B P r) :=
  ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ (number_pos P r hp _).ne'⟩

/-- This conclusion persists upon adjoining any rationally acyclic compact
CW complex as a factor. -/
theorem fixed_prod (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y]
    [RationallyAcyclicSpace Y] : FixedPointProperty (B P r × Y) :=
  (Lefschetz.compactCW_prod (B P r) Y).2 (fun f ↦ (number_pos P r hp f).ne')

end TopologyByExample.BlowUp.Around
