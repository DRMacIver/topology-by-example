/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalTop

/-!
# Recovery of Higman's presentation from pending cases

Four redundant generators are removed by relator consequences. A subsequent
change of basis gives Higman's presentation. The certificate checks that both
substitutions preserve the relators and are mutually inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.GroupCert.RecoveredHigman

open Examples

private def higmanDerivation : Derivation := ⟨[higmanPres.rels], []⟩

namespace Case4ee85b34

/-- The simplified edge presentation of candidate 4ee85b34. -/
def presentation : Pres := ⟨8, [[13, 13], [10, 6, 11, 7, 7], [6, 9, 9, 7, 8], [13, 9, 12, 8, 13],
    [13, 10, 10, 12, 11], [15, 1, 14, 0, 15], [14, 14, 12, 15, 15, 13], [12, 14, 14, 12, 15, 15],
      [2, 1, 3, 0, 0], [4, 3, 5, 2, 2], [15, 3, 4, 14, 5, 2, 5, 2]]⟩

private def derivation : Derivation := ⟨[
    [
      [13, 13], [10, 6, 11, 7, 7], [6, 9, 9, 7, 8], [13, 9, 12, 8, 13], [13, 10, 10, 12, 11],
      [15, 1, 14, 0, 15], [14, 14, 12, 15, 15, 13], [12, 14, 14, 12, 15, 15], [2, 1, 3, 0, 0],
      [4, 3, 5, 2, 2], [15, 3, 4, 14, 5, 2, 5, 2], [13, 13], [12, 12], [9, 9, 7, 8, 6],
      [7, 9, 6, 8, 8], [12, 9, 12, 8, 12]],
    [
      [12, 9, 12, 8, 13], [9, 12, 8], [12], [13], [10], [11], [6, 6, 7], [6], [7], [9, 9, 8], [9],
      [1, 14, 0, 15, 15], [14, 0, 15, 15, 1], [15, 0, 14, 14, 1], [0, 15, 15, 1, 14],
      [1, 15, 0, 14, 14]],
    [
      [3, 5, 2, 2, 4], [3, 3, 4, 2, 5], [2, 5, 3, 3, 4], [2, 4, 3, 5, 2], [3, 4, 2, 5, 3],
      [5, 2, 5, 2, 2, 4, 4, 3], [3, 4, 3, 4, 2, 5, 5, 3], [15, 3, 4, 14, 2, 5, 5, 3],
      [15, 3, 4, 14, 5, 2, 5, 2], [15, 3, 4, 14, 2, 5, 5, 3]]],
  [
    [⟨[12], 0, false⟩], [⟨[12], 11, true⟩], [⟨[7], 2, false⟩], [⟨[], 13, true⟩],
    [⟨[12, 9, 12, 8], 11, true⟩, ⟨[], 11, true⟩, ⟨[], 3, false⟩],
    [⟨[12, 9, 12, 8], 12, true⟩, ⟨[], 15, false⟩],
    [⟨[], 12, true⟩, ⟨[12], 16, false⟩, ⟨[], 12, false⟩], [⟨[8], 17, false⟩],
    [⟨[], 11, false⟩, ⟨[], 18, false⟩], [⟨[10, 10], 18, true⟩, ⟨[], 19, true⟩, ⟨[], 4, false⟩],
    [⟨[], 20, true⟩], [⟨[], 1, true⟩, ⟨[], 20, false⟩, ⟨[6], 21, false⟩], [⟨[], 22, false⟩],
    [⟨[], 23, true⟩], [⟨[], 14, true⟩, ⟨[], 24, false⟩, ⟨[9], 23, false⟩], [⟨[8], 25, false⟩],
    [⟨[14], 5, false⟩], [⟨[0], 27, false⟩], [⟨[15], 28, true⟩], [⟨[], 29, true⟩],
    [⟨[1], 30, true⟩], [⟨[5], 9, false⟩], [⟨[], 9, true⟩], [⟨[2], 32, true⟩], [⟨[2], 33, true⟩],
    [⟨[], 35, true⟩], [⟨[], 34, true⟩, ⟨[2, 5], 32, false⟩], [⟨[], 35, true⟩, ⟨[2, 4], 33, false⟩],
    [⟨[15, 3, 4, 14], 37, true⟩, ⟨[], 10, false⟩],
    [⟨[15, 3, 4, 14], 34, true⟩, ⟨[15, 3, 4, 14, 2, 5, 5], 33, true⟩, ⟨[], 39, false⟩],
    [⟨[], 40, false⟩, ⟨[], 38, false⟩]]⟩

private def certificate : Tietze where
  fwd := [
    [1], [2], [2, 4], [], [], [], [], [7]]
  bwd := [
    [1], [2], [3, 4], [15]]
  fwdRels := [
    [], [], [], [], [], [⟨[7], 3, true⟩], [], [], [⟨[], 0, false⟩], [⟨[3], 1, true⟩],
    [⟨[], 2, false⟩]]
  bwdRels := [
    [⟨[], 8, false⟩], [⟨[], 36, false⟩], [⟨[], 41, false⟩, ⟨[2, 4], 9, false⟩, ⟨[], 35, false⟩],
    [⟨[], 31, false⟩]]
  fwdBack := [
    [], [], [], [⟨[], 24, false⟩], [⟨[], 26, false⟩], [⟨[], 21, false⟩], [⟨[], 19, false⟩], []]
  bwdBack := [
    [], [], [], []]

/-- The presented group is Higman's group. -/
def higmanEquiv : presentation.Group ≃* higmanPres.Group :=
  Tietze.mulEquiv (T := certificate) (DP := derivation) (DQ := higmanDerivation)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

assert_standard_axioms higmanEquiv

end Case4ee85b34

namespace Caseb2ac2b6b

/-- The simplified edge presentation of candidate b2ac2b6b. -/
def presentation : Pres := ⟨8, [[13, 13], [10, 6, 11, 7, 7], [6, 9, 9, 7, 8], [13, 9, 12, 8, 13],
    [13, 10, 10, 12, 11], [15, 1, 14, 0, 15], [4, 3, 5, 2, 2], [2, 1, 3, 0, 0], [14, 12, 15, 15,
      12, 14], [14, 13, 15, 15, 12, 14], [15, 3, 4, 3, 4, 14, 5, 2]]⟩

private def derivation : Derivation := ⟨[
    [
      [13, 13], [10, 6, 11, 7, 7], [6, 9, 9, 7, 8], [13, 9, 12, 8, 13], [13, 10, 10, 12, 11],
      [15, 1, 14, 0, 15], [4, 3, 5, 2, 2], [2, 1, 3, 0, 0], [14, 12, 15, 15, 12, 14],
      [14, 13, 15, 15, 12, 14], [15, 3, 4, 3, 4, 14, 5, 2], [13, 13], [12, 12], [9, 9, 7, 8, 6],
      [7, 9, 6, 8, 8], [12, 9, 12, 8, 12]],
    [
      [12, 9, 12, 8, 13], [9, 12, 8], [12], [13], [10], [11], [6, 6, 7], [6], [7], [9, 9, 8], [9],
      [1, 14, 0, 15, 15], [3, 3, 4, 2, 5], [2, 4, 3, 5, 2], [3, 4, 2, 5, 3],
      [3, 4, 3, 4, 2, 5, 5, 3]],
    [
      [15, 2, 4, 4, 3, 14, 5, 2], [14, 3, 4, 15, 2, 5, 5, 3]]],
  [
    [⟨[12], 0, false⟩], [⟨[12], 11, true⟩], [⟨[7], 2, false⟩], [⟨[], 13, true⟩],
    [⟨[12, 9, 12, 8], 11, true⟩, ⟨[], 11, true⟩, ⟨[], 3, false⟩],
    [⟨[12, 9, 12, 8], 12, true⟩, ⟨[], 15, false⟩],
    [⟨[], 12, true⟩, ⟨[12], 16, false⟩, ⟨[], 12, false⟩], [⟨[8], 17, false⟩],
    [⟨[], 11, false⟩, ⟨[], 18, false⟩], [⟨[10, 10], 18, true⟩, ⟨[], 19, true⟩, ⟨[], 4, false⟩],
    [⟨[], 20, true⟩], [⟨[], 1, true⟩, ⟨[], 20, false⟩, ⟨[6], 21, false⟩], [⟨[], 22, false⟩],
    [⟨[], 23, true⟩], [⟨[], 14, true⟩, ⟨[], 24, false⟩, ⟨[9], 23, false⟩], [⟨[8], 25, false⟩],
    [⟨[14], 5, false⟩], [⟨[], 6, true⟩], [⟨[2], 28, true⟩], [⟨[], 29, true⟩],
    [⟨[], 29, true⟩, ⟨[2, 4], 28, false⟩], [⟨[15], 31, true⟩, ⟨[], 10, false⟩], [⟨[14], 32, true⟩]]⟩

private def certificate : Tietze where
  fwd := [
    [1], [2], [2, 4], [], [], [], [], [6]]
  bwd := [
    [1], [2], [3, 4], [14]]
  fwdRels := [
    [], [], [], [], [], [⟨[6, 0, 7, 1], 3, false⟩], [⟨[3], 1, true⟩], [⟨[], 0, false⟩], [], [],
    [⟨[4, 7, 5, 5], 2, true⟩]]
  bwdRels := [
    [⟨[], 7, false⟩], [⟨[], 30, false⟩], [⟨[], 33, false⟩, ⟨[2, 4], 6, false⟩, ⟨[], 29, false⟩],
    [⟨[], 27, false⟩]]
  fwdBack := [
    [], [], [], [⟨[], 24, false⟩], [⟨[], 26, false⟩], [⟨[], 21, false⟩], [⟨[], 19, false⟩], []]
  bwdBack := [
    [], [], [], []]

/-- The presented group is Higman's group. -/
def higmanEquiv : presentation.Group ≃* higmanPres.Group :=
  Tietze.mulEquiv (T := certificate) (DP := derivation) (DQ := higmanDerivation)
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

assert_standard_axioms higmanEquiv

end Caseb2ac2b6b

end TopologyByExample.GroupCert.RecoveredHigman
