/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Wip.FiniteT0FullPi1CertBridge
public import TopologyByExample.Slices.FiniteT0.MapSearchCode
public import TopologyByExample.Slices.FiniteT0.WitnessCode
public import TopologyByExample.Slices.FiniteT0.HomologyBridge
public import TopologyByExample.Theorems.CWComplexExclusions

/-!
# A rigid simply connected space that is not contractible (TBE-OP-11139)

There is a rigid, simply connected space that is not contractible.

The witness is a nine-point finite T₀ space: the six-point model of the 2-sphere (two minimal
points, two points above both, two points above those) with three beat points attached, one below
the first minimal point, one below the first middle point only and one above the first maximal
point. These decorations make the poset rigid, which a search certificate checks.

* Its fundamental group is computed from the edge-path presentation of the poset and a Tietze
  certificate reducing it to the trivial group (the certificate was produced by
  `tools/finite_t0_pi1_certificates.py`, here without passing to the core).
* It is not contractible: a contractible finite T₀ space is rationally acyclic and hence has the
  fixed-point property, but retracting onto the sphere model and applying its antipodal symmetry
  gives a continuous self-map without fixed points.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.FinitePoset TopologyByExample.FinitePoset.Pi1Cert
open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples
open TopologyByExample.FinitePoset.MapSearch

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11139

/-- The trivial group, with no generators. -/
def trivialPres : Pres := ⟨0, []⟩

/-- The space: a decorated sphere. -/
def decoCode : Code :=
  ⟨[
    1, 3, 4, 8, 31, 39, 127, 191, 383], by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `decoCode`. -/
def decoTree : TreeData :=
  ⟨0,
  [
    0, 0, 4, 4, 0, 0, 0, 0, 0],
  [
    0, 1, 2, 2, 1, 1, 1, 1, 1]⟩

theorem decoTree_check : decoTree.check decoCode = true := by decide +kernel

/-- The strictly comparable pairs of `decoCode`. -/
def decoPairs : List (ℕ × ℕ) :=
  [
    (0, 1), (0, 4), (1, 4), (2, 4), (3, 4), (0, 5), (1, 5), (2, 5), (0, 6), (1, 6), (2, 6), (3, 6),
    (4, 6), (5, 6), (0, 7), (1, 7), (2, 7), (3, 7), (4, 7), (5, 7), (0, 8), (1, 8), (2, 8), (3, 8),
    (4, 8), (5, 8), (6, 8)]

theorem decoPairs_eq : edgeList decoCode = decoPairs := by decide +kernel

/-- The generator indices of `decoPairs`, packed. -/
def decoIndex : IdxTable :=
  ⟨5, ofChunks [
      22480027648000, 736549645352651140, 3313241388220506, 9223372043451367424,
        468374361246544694]⟩

theorem decoIndex_check : decoIndex.checkFrom decoCode.n 0 decoPairs = true := by
  decide +kernel

/-- The edge-path presentation of `decoCode`. -/
def decoEdge : Pres :=
  ⟨27, [
    [0, 4, 3], [0, 12, 11], [0, 18, 17], [0, 30, 29], [0, 42, 41], [2, 24, 17], [2, 36, 29],
    [2, 48, 41], [4, 24, 19], [4, 36, 31], [4, 48, 43], [6, 24, 21], [6, 36, 33], [6, 48, 45],
    [8, 24, 23], [8, 36, 35], [8, 48, 47], [10, 26, 17], [10, 38, 29], [10, 50, 41], [12, 26, 19],
    [12, 38, 31], [12, 50, 43], [14, 26, 21], [14, 38, 33], [14, 50, 45], [16, 52, 41],
    [18, 52, 43], [20, 52, 45], [22, 52, 47], [24, 52, 49], [26, 52, 51], [0], [6], [8], [2], [10],
    [16], [28], [40]]⟩

theorem decoEdge_eq : edgePres decoCode decoTree = decoEdge := by
  rw [edgePres_eq_edgePresT decoPairs_eq decoIndex_check decoTree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

/-- A derivation over `decoEdge`. -/
def decoDeriv : Derivation :=
  ⟨[
    [
      [0, 4, 3], [0, 12, 11], [0, 18, 17], [0, 30, 29], [0, 42, 41], [2, 24, 17], [2, 36, 29],
      [2, 48, 41], [4, 24, 19], [4, 36, 31], [4, 48, 43], [6, 24, 21], [6, 36, 33], [6, 48, 45],
      [8, 24, 23], [8, 36, 35]],
    [
      [8, 48, 47], [10, 26, 17], [10, 38, 29], [10, 50, 41], [12, 26, 19], [12, 38, 31],
      [12, 50, 43], [14, 26, 21], [14, 38, 33], [14, 50, 45], [16, 52, 41], [18, 52, 43],
      [20, 52, 45], [22, 52, 47], [24, 52, 49], [26, 52, 51]],
    [
      [0], [6], [8], [2], [10], [16], [28], [40], [4, 3], [12, 11], [18, 17], [30, 29], [42, 41],
      [24, 21], [36, 33], [48, 45]],
    [
      [24, 23], [36, 35], [48, 47], [4], [24, 17], [36, 29], [48, 41], [12], [26, 17], [38, 29],
      [50, 41], [18], [24], [26], [52, 41], [21]],
    [
      [23], [20], [14, 26], [22], [14], [30], [36], [38], [33], [35], [32], [34], [42], [48], [50],
      [52]],
    [
      [45], [47], [44], [46]]],
  [
    [⟨[], 32, true⟩, ⟨[], 0, false⟩], [⟨[], 32, true⟩, ⟨[], 1, false⟩],
    [⟨[], 32, true⟩, ⟨[], 2, false⟩], [⟨[], 32, true⟩, ⟨[], 3, false⟩],
    [⟨[], 32, true⟩, ⟨[], 4, false⟩], [⟨[], 33, true⟩, ⟨[], 11, false⟩],
    [⟨[], 33, true⟩, ⟨[], 12, false⟩], [⟨[], 33, true⟩, ⟨[], 13, false⟩],
    [⟨[], 34, true⟩, ⟨[], 14, false⟩], [⟨[], 34, true⟩, ⟨[], 15, false⟩],
    [⟨[], 34, true⟩, ⟨[], 16, false⟩], [⟨[4, 3], 35, false⟩, ⟨[], 40, false⟩],
    [⟨[], 35, true⟩, ⟨[], 5, false⟩], [⟨[], 35, true⟩, ⟨[], 6, false⟩],
    [⟨[], 35, true⟩, ⟨[], 7, false⟩], [⟨[12, 11], 36, false⟩, ⟨[], 41, false⟩],
    [⟨[], 36, true⟩, ⟨[], 17, false⟩], [⟨[], 36, true⟩, ⟨[], 18, false⟩],
    [⟨[], 36, true⟩, ⟨[], 19, false⟩], [⟨[18, 17], 37, false⟩, ⟨[], 42, false⟩],
    [⟨[24, 17], 37, false⟩, ⟨[], 52, false⟩], [⟨[26, 17], 37, false⟩, ⟨[], 56, false⟩],
    [⟨[], 37, true⟩, ⟨[], 26, false⟩], [⟨[], 60, true⟩, ⟨[], 45, false⟩],
    [⟨[], 60, true⟩, ⟨[], 48, false⟩], [⟨[], 63, true⟩],
    [⟨[14, 26, 21], 65, false⟩, ⟨[], 23, false⟩], [⟨[], 64, true⟩],
    [⟨[14], 61, true⟩, ⟨[], 66, false⟩], [⟨[30, 29], 38, false⟩, ⟨[], 43, false⟩],
    [⟨[36, 29], 38, false⟩, ⟨[], 53, false⟩], [⟨[38, 29], 38, false⟩, ⟨[], 57, false⟩],
    [⟨[], 70, true⟩, ⟨[], 46, false⟩], [⟨[], 70, true⟩, ⟨[], 49, false⟩], [⟨[], 72, true⟩],
    [⟨[], 73, true⟩], [⟨[42, 41], 39, false⟩, ⟨[], 44, false⟩],
    [⟨[48, 41], 39, false⟩, ⟨[], 54, false⟩], [⟨[50, 41], 39, false⟩, ⟨[], 58, false⟩],
    [⟨[52, 41], 39, false⟩, ⟨[], 62, false⟩], [⟨[], 77, true⟩, ⟨[], 47, false⟩],
    [⟨[], 77, true⟩, ⟨[], 50, false⟩], [⟨[], 80, true⟩], [⟨[], 81, true⟩]]⟩

theorem decoDeriv_check : decoDeriv.check decoEdge = true := by decide +kernel

theorem decoTargetDeriv_check : (Derivation.ofRels trivialPres).check trivialPres = true := by
  decide +kernel

/-- A Tietze isomorphism from `decoEdge` to `trivialPres`. -/
def decoTietze : Tietze :=
  ⟨[
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], []],
  [],
  [
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [],
  [
    [⟨[], 32, true⟩], [⟨[], 35, true⟩], [⟨[], 51, true⟩], [⟨[], 33, true⟩], [⟨[], 34, true⟩],
    [⟨[], 36, true⟩], [⟨[], 55, true⟩], [⟨[], 68, true⟩], [⟨[], 37, true⟩], [⟨[], 59, true⟩],
    [⟨[], 65, true⟩], [⟨[], 67, true⟩], [⟨[], 60, true⟩], [⟨[], 61, true⟩], [⟨[], 38, true⟩],
    [⟨[], 69, true⟩], [⟨[], 74, true⟩], [⟨[], 75, true⟩], [⟨[], 70, true⟩], [⟨[], 71, true⟩],
    [⟨[], 39, true⟩], [⟨[], 76, true⟩], [⟨[], 82, true⟩], [⟨[], 83, true⟩], [⟨[], 77, true⟩],
    [⟨[], 78, true⟩], [⟨[], 79, true⟩]],
  []⟩

theorem decoTietze_check :
    decoTietze.check decoEdge trivialPres decoDeriv (Derivation.ofRels trivialPres) = true := by
  decide +kernel

/-- The space of `decoCode` is path-connected. -/
theorem deco_pathConnectedSpace : PathConnectedSpace decoCode.Space :=
  pathConnectedSpace decoTree decoTree_check

/-- The fundamental group of `decoCode` is presented by `trivialPres`. -/
noncomputable def decoPi1 :
    FundamentalGroup decoCode.Space (decoTree.rootPoint decoTree_check) ≃* trivialPres.Group :=
  (fundamentalGroupMulEquiv decoTree decoTree_check).trans <|
    (Pres.congrMulEquiv decoEdge_eq).trans <|
      Tietze.mulEquiv decoDeriv_check decoTargetDeriv_check decoTietze_check

/-- The four fundamental-group coordinates of `decoCode`. -/
theorem deco_pi1Values : (⟨true, true, true, true⟩ : Pi1Values).Agrees decoCode.Space :=
  haveI := deco_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv decoPi1 _
    (iff_of_true (subsingleton_of_trivialCheck decoTargetDeriv_check (cl := []) (by
      decide +kernel)) rfl)
    (iff_of_true (comm_of_subsingleton (subsingleton_of_trivialCheck decoTargetDeriv_check (cl :=
      []) (by decide +kernel))) rfl)
    (iff_of_true (finite_of_subsingleton (subsingleton_of_trivialCheck decoTargetDeriv_check (cl :=
      []) (by decide +kernel))) rfl)
    (iff_of_true (torsionFree_of_subsingleton (subsingleton_of_trivialCheck decoTargetDeriv_check
      (cl := []) (by decide +kernel))) rfl)

/-- The automorphism search problem of `decoCode`. -/
def decoAut : Problem where
  n := 9
  downs := 1810430316201045973272065
  ups := 1210112192763317542184435
  edges := [(0, 1), (1, 4), (2, 4), (3, 4), (1, 5), (2, 5), (4, 6), (5, 6), (4, 7), (5, 7), (6, 8)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8]]
  fuel := 64

theorem decoAut_matches : decoAut.Matches decoCode = true := by decide +kernel

theorem decoAut_run : decoAut.run decoAut.degreeState [1, 0] = true := by decide +kernel

theorem rigidSpace : RigidSpace decoCode.Space :=
  Code.rigidSpace_of_orderRigid
    (Code.orderRigid_of_run decoAut_matches decoAut_run rfl (by decide +kernel))

/-- The fixed-point search problem of `decoCode`. -/
def decoFix : Problem where
  n := 9
  downs := 1810430316201045973272065
  ups := 1210112192763317542184435
  edges := [(0, 1), (1, 4), (2, 4), (3, 4), (1, 5), (2, 5), (4, 6), (5, 6), (4, 7), (5, 7), (6, 8)]
  strict := false
  accepted := []
  fuel := 64

theorem decoFix_matches : decoFix.Matches decoCode = true := by decide +kernel

theorem not_orderFixedPointProperty : ¬OrderFixedPointProperty decoCode.Space :=
  Code.not_orderFixedPointProperty_of_isFreeMap decoFix_matches (g := [2, 2, 0, 0, 5, 4, 7, 6, 7])
    (by decide +kernel)

theorem not_contractibleSpace : ¬ContractibleSpace decoCode.Space := fun _ ↦
  have : RationallyAcyclicSpace decoCode.Space := CWComplexes.contractible_rationallyAcyclic
  not_orderFixedPointProperty
    (fixedPointProperty_iff.1 (FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace _))

/-- TBE-OP-11139: a rigid, simply connected space that is not contractible. -/
theorem curated100Frontier11139 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11139 :=
  ⟨decoCode.Space, inferInstance, rigidSpace, deco_pi1Values.simplyConnected.2 rfl,
    not_contractibleSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp11139
