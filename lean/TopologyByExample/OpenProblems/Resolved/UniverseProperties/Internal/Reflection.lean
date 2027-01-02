/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Forcing.Internal.Alpha
public import TopologyByExample.Forcing.Internal.Alternatives
public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.Internal.Paracompact
public import TopologyByExample.Forcing.Internal.Separation
import TopologyByExample.Forcing.Internal.Bridge.Alpha
import TopologyByExample.Forcing.Internal.Bridge.Alternatives
import TopologyByExample.Forcing.Internal.Bridge.Closure
import TopologyByExample.Forcing.Internal.Bridge.Corson
import TopologyByExample.Forcing.Internal.Bridge.Covers
import TopologyByExample.Forcing.Internal.Bridge.FirstCountable
import TopologyByExample.Forcing.Internal.Bridge.Paracompact
import TopologyByExample.Forcing.Internal.Bridge.Sequences

/-!
# Interpreting topological assertions in the full universe

Each equivalence identifies the relativised statement with the corresponding
proposition used in the study of topological properties of universes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Internal

/-- The internal small compactum principle recovers the catalogue statement. -/
theorem T.univ_iff : T (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.T := by
  unfold T UniverseProperty.T
  apply forall_spaces_iff
  intro α t X c
  simp only [c.compact_iff, c.hausdorff_iff, c.small_iff_continuum, c.seqCompact_iff]

/-- The internal Moore–Mrówka principle recovers the catalogue statement. -/
theorem A.univ_iff : A (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.A := by
  unfold A UniverseProperty.A
  apply forall_spaces_iff
  intro α t X c
  simp only [c.compact_iff, c.hausdorff_iff, c.countablyTight_iff, c.sequential_iff]

/-- The internal size bound recovers the catalogue statement. -/
theorem V.univ_iff : V (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.V := by
  unfold V UniverseProperty.V
  apply forall_spaces_iff
  intro α t X c
  simp only [c.compact_iff, c.hausdorff_iff, c.separable_iff, c.seqCompact_iff,
    c.small_iff_continuum]

/-- Perfect normality and separability have the intended interpretation. -/
theorem L.univ_iff : L (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.L := by
  unfold L UniverseProperty.L
  apply forall_spaces_iff
  intro α t X c
  simp only [c.compact_iff, c.hausdorff_iff, c.perfectlyNormal_iff, c.separable_iff]

/-- No extra separation hypothesis is used on either side. -/
theorem N.univ_iff : N (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.N := by
  unfold N UniverseProperty.N
  apply forall_spaces_iff
  intro α t X c
  simp only [c.perfectlyNormal_iff, c.countablyCompact_iff, c.compact_iff]

/-- The assertion about hereditarily separable compacta recovers the catalogue statement. -/
theorem K.univ_iff : K (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.K := by
  unfold K UniverseProperty.K
  apply forall_spaces_iff
  intro α t X c
  simp only [c.compact_iff, c.hausdorff_iff, c.hereditarilySeparable_iff, c.perfectlyNormal_iff]

/-- The sequential compactness assertion for completely normal compacta. -/
theorem B.univ_iff : B (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.B := by
  unfold B UniverseProperty.B
  apply forall_spaces_iff
  intro α t X c
  simp only [c.compact_iff, c.hausdorff_iff, c.completelyNormal_iff, c.seqCompact_iff]

/-- The countable tightness assertion for separable completely normal compacta. -/
theorem J.univ_iff : J (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.J := by
  unfold J UniverseProperty.J
  apply forall_spaces_iff
  intro α t X c
  simp only [c.compact_iff, c.hausdorff_iff, c.separable_iff, c.completelyNormal_iff,
    c.countablyTight_iff]

/-- The disjoint expansion statement uses exactly the catalogue's bound on the domain. -/
theorem F.univ_iff : F (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.F := by
  unfold F UniverseProperty.F
  apply forall_spaces_iff
  intro α t X c
  simp only [c.normal_iff, c.t1_iff, c.firstCountable_iff, c.all_pow, c.closed_iff,
    c.discreteIn_iff, c.small_iff, c.disjointExpansion_iff]

/-- The α₂ to α₁ implication recovers the catalogue statement. -/
theorem Al.univ_iff : Al (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.Al := by
  unfold Al UniverseProperty.Al
  apply forall_spaces_iff
  intro α t X c
  simp only [c.alphaTwo_iff, c.alphaOne_iff]

/-- The three alternatives for infinite compact Hausdorff spaces have the stated meaning. -/
theorem I.univ_iff : I (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.I := by
  unfold I UniverseProperty.I
  apply forall_spaces_iff
  intro α t X c
  simp only [c.infinite_iff, c.compact_iff, c.hausdorff_iff, c.ex_iff, c.countablePiCharacter_iff,
    c.nontrivialSequence_iff]
  refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
  rw [c.betaSequence_iff]

/-- The Corson compactum assertion agrees with the statement about Σ-products. -/
theorem Hp.univ_iff : Hp (Set.univ : Set ZFSet.{0}) ↔ UniverseProperty.Hp := by
  unfold Hp UniverseProperty.Hp
  apply forall_spaces_iff
  intro α t X c
  simp only [c.compact_iff, c.hausdorff_iff, c.completelyNormal_iff, c.hereditarilyParacompact_iff]
  refine imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
  rw [c.hasCorsonFamily_iff]

end TopologyByExample.Forcing.Internal
