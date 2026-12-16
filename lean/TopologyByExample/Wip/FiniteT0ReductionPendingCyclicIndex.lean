/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionCyclicCosetTable
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# A finite-index cyclic subgroup in the presentation for sample c1dac3dc

A checked coset table and permutation action give index ten. The action is nonabelian, so
virtual cyclicity forces torsion. The weighted action also proves that the group is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert.Examples

private def cyclicDeriv : Derivation :=
  ⟨[
    [
      [2, 1, 1, 1, 1, 1, 1, 2], [0, 0, 0, 2, 2, 0], [0, 0, 2, 2, 0, 0], [1, 1, 1, 3, 3, 1],
      [1, 1, 3, 3, 1, 1], [1, 3, 3, 1, 1, 1], [0, 2, 2, 0, 0, 0], [2, 2, 0, 3, 3, 1],
      [0, 2, 2, 1, 3, 3], [2, 2, 1, 3, 3, 0], [0, 0, 0, 0, 2, 2], [3, 3, 1, 1, 1, 1],
      [3, 3, 0, 2, 2, 1], [3, 0, 2, 2, 1, 3], [3, 1, 1, 1, 1, 3], [3, 1, 2, 2, 0, 3]],
    [
      [2, 0, 0, 0, 0, 2], [2, 0, 3, 3, 1, 2], [2, 1, 1, 2, 2, 2], [3, 3, 3, 0, 0, 3],
      [2, 1, 1, 3, 0, 0], [3, 3, 3, 3, 0, 0], [2, 2, 2, 2, 1, 1], [2, 0, 0, 3, 1, 1],
      [3, 1, 1, 3, 1, 1], [3, 0, 3, 3, 0, 3], [3, 0, 0, 2, 1, 1], [1, 1, 2, 2, 2, 2],
      [1, 2, 2, 2, 2, 1], [2, 2, 1, 2, 2, 1], [1, 3, 0, 0, 2, 1], [1, 3, 1, 1, 3, 1]],
    [
      [1, 2, 0, 0, 3, 1], [2, 0, 2, 2, 1, 2, 1, 1], [1, 1, 2, 1, 1, 2, 1, 1], [0, 0, 3, 1, 1, 2],
      [0, 0, 2, 0, 0, 2], [1, 2, 1, 3, 3, 1, 3, 1], [0, 0, 0, 3, 0, 0, 3, 0]]],
  [
    [⟨[1], 1, false⟩], [⟨[1], 2, true⟩], [⟨[], 2, true⟩], [⟨[], 1, true⟩], [⟨[], 3, true⟩],
    [⟨[1], 6, false⟩, ⟨[], 3, false⟩], [⟨[], 3, true⟩, ⟨[1], 3, false⟩], [⟨[1], 8, false⟩],
    [⟨[0], 5, true⟩], [⟨[], 10, true⟩], [⟨[], 10, true⟩, ⟨[0], 10, false⟩], [⟨[3], 7, true⟩],
    [⟨[3], 2, true⟩, ⟨[3, 0], 7, true⟩, ⟨[], 13, false⟩], [⟨[3], 9, true⟩], [⟨[2], 11, true⟩],
    [⟨[2], 12, true⟩],
    [⟨[2, 1], 9, true⟩, ⟨[2], 9, true⟩, ⟨[2, 0], 9, true⟩, ⟨[2], 3, true⟩, ⟨[], 0, false⟩],
    [⟨[], 18, true⟩], [⟨[], 19, true⟩, ⟨[3], 18, true⟩], [⟨[], 19, false⟩, ⟨[], 20, false⟩],
    [⟨[0], 9, true⟩, ⟨[], 3, true⟩, ⟨[], 2, true⟩, ⟨[0, 0, 2], 18, false⟩],
    [⟨[2], 4, true⟩, ⟨[2, 1, 1], 18, true⟩, ⟨[], 18, false⟩, ⟨[], 11, false⟩],
    [⟨[], 14, false⟩, ⟨[], 23, false⟩], [⟨[3, 3], 13, true⟩, ⟨[], 19, false⟩],
    [⟨[3, 3], 14, true⟩, ⟨[], 19, false⟩, ⟨[2], 3, false⟩, ⟨[2, 0], 9, false⟩, ⟨[], 22, false⟩],
    [⟨[3], 18, false⟩], [⟨[0], 27, false⟩], [⟨[], 9, false⟩, ⟨[], 28, false⟩],
    [⟨[1], 17, true⟩, ⟨[1, 2], 29, true⟩, ⟨[], 28, false⟩], [⟨[1, 1], 30, true⟩, ⟨[], 3, false⟩],
    [⟨[0], 21, true⟩, ⟨[], 29, true⟩, ⟨[2, 2], 30, false⟩, ⟨[], 7, false⟩],
    [⟨[2], 3, true⟩, ⟨[2, 1, 1, 2], 16, true⟩, ⟨[], 18, false⟩, ⟨[], 26, false⟩],
    [⟨[], 20, true⟩, ⟨[2], 3, false⟩, ⟨[], 33, false⟩],
    [⟨[], 22, true⟩, ⟨[2], 9, false⟩, ⟨[2], 28, false⟩, ⟨[], 17, false⟩],
    [⟨[], 23, true⟩, ⟨[], 16, false⟩], [⟨[1], 15, true⟩, ⟨[], 31, false⟩],
    [⟨[], 11, true⟩, ⟨[3, 3], 30, false⟩, ⟨[], 12, false⟩, ⟨[0], 21, false⟩]]⟩

private theorem cyclicDeriv_check : cyclicDeriv.check samplec1dac3dc = true := by
  decide +kernel

private def cyclicTable : CyclicCosetTable :=
  ⟨[
    [], [0], [1], [2], [0, 0], [0, 3], [1, 1], [2, 1], [0, 0, 0], [0, 3, 0]],
    [[(1, 0, []),
      (2, 0, []),
      (3, 0, []),
      (1, -1, [])],
    [(4, 0, []),
      (0, 0, []),
      (0, 1, []),
      (5, 0, [])],
    [(0, 0, []),
      (6, 0, []),
      (6, 1, [⟨[], 32, false⟩]),
      (4, 1, [⟨[], 31, false⟩])],
    [(6, -1, [⟨[], 23, false⟩, ⟨[], 36, false⟩]),
      (7, 0, []),
      (7, 1, [⟨[], 7, false⟩]),
      (0, 0, [])],
    [(8, 0, []),
      (1, 0, []),
      (2, -1, [⟨[], 36, false⟩]),
      (8, -1, [⟨[], 35, false⟩])],
    [(9, 0, []),
      (8, 1, [⟨[0], 24, false⟩, ⟨[], 1, false⟩, ⟨[], 31, false⟩]),
      (1, 0, []),
      (9, -1, [⟨[0], 11, false⟩, ⟨[], 10, false⟩])],
    [(2, 0, []),
      (3, 1, [⟨[], 3, false⟩]),
      (9, -2, [⟨[], 34, false⟩, ⟨[0, 0], 13, false⟩, ⟨[], 36, false⟩, ⟨[3], 31, false⟩, ⟨[], 13,
        false⟩, ⟨[2, 0], 26, false⟩, ⟨[], 23, false⟩, ⟨[], 36, false⟩]),
      (2, -1, [⟨[], 4, false⟩, ⟨[], 36, false⟩])],
    [(3, 0, []),
      (9, -2, [⟨[], 20, false⟩, ⟨[], 34, false⟩, ⟨[0, 0], 13, false⟩, ⟨[], 36, false⟩, ⟨[3], 31,
        false⟩, ⟨[], 13, false⟩, ⟨[2, 0], 26, false⟩, ⟨[], 23, false⟩, ⟨[], 36, false⟩]),
      (8, -2, [⟨[2, 1], 20, false⟩, ⟨[], 20, false⟩, ⟨[], 34, false⟩, ⟨[0, 0], 13, false⟩, ⟨[],
        36, false⟩, ⟨[3], 31, false⟩, ⟨[], 13, false⟩, ⟨[2, 0], 26, false⟩, ⟨[], 23, false⟩, ⟨[],
          36, false⟩]),
      (3, -1, [⟨[2], 5, false⟩, ⟨[], 23, false⟩, ⟨[], 36, false⟩])],
    [(5, -1, [⟨[], 10, false⟩]),
      (4, 0, []),
      (4, 1, [⟨[], 1, false⟩, ⟨[], 31, false⟩]),
      (7, 2, [⟨[], 38, false⟩, ⟨[], 37, false⟩])],
    [(7, 2, [⟨[0], 26, false⟩, ⟨[], 38, false⟩, ⟨[], 37, false⟩]),
      (5, 0, []),
      (5, 1, [⟨[0], 13, false⟩]),
      (6, 2, [⟨[0], 25, false⟩, ⟨[0, 2], 32, false⟩])]]⟩

private theorem cyclicTable_check :
    cyclicTable.check samplec1dac3dc cyclicDeriv [0, 2] = true := by
  decide +kernel

private def cosetAction : PermRep := ⟨10, 4, [
    363251987970, 443230454865], [
    503360020545, 363076941315]⟩

private theorem cosetAction_check : cosetAction.check samplec1dac3dc = true := by
  decide +kernel

/-- The cyclic subgroup generated by the product of the generators has index ten. -/
theorem samplec1dac3dc_cyclicIndex :
    (Subgroup.zpowers (samplec1dac3dc.elem [0, 2])).index = 10 :=
  CyclicCosetTable.index_eq cyclicDeriv_check cyclicTable_check cosetAction_check
    (tree := [(0, 1), (0, 0), (0, 3), (2, 2), (1, 2), (2, 0), (3, 0), (4, 1), (6, 3)])
    (by decide +kernel) (by decide +kernel) rfl

/-- The two generator images in the coset action fail to commute. -/
theorem samplec1dac3dc_noncommutative :
    ¬ (∀ x y : samplec1dac3dc.Group, x * y = y * x) := by
  intro h
  exact PermRep.not_commute cosetAction_check (u := [0]) (v := [2]) (i := 0)
    (by decide +kernel) (by decide +kernel) (h _ _)

/-- The group has torsion since it is virtually cyclic and its coset action is nonabelian. -/
theorem samplec1dac3dc_hasTorsion : ¬ TorsionFree samplec1dac3dc.Group := by
  let : Group.IsVirtuallyCyclic samplec1dac3dc.Group :=
    cyclicTable.isVirtuallyCyclic cyclicDeriv_check cyclicTable_check
  refine not_torsionFree_of_virtuallyCyclic fun h => samplec1dac3dc_noncommutative ?_
  exact h.isMulCommutative.is_comm.comm

assert_standard_axioms samplec1dac3dc_cyclicIndex
assert_standard_axioms samplec1dac3dc_hasTorsion

end TopologyByExample.GroupCert.Examples
