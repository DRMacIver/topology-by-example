/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Codes
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A presentation on two braid generators

Identify the surviving relations with the braid relation and the full twist relation.

The original tables and proofs were prepared by Codex (OpenAI's AI model)
working under the direction of David R. MacIver and reorganized by the same
system under his direction.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open TopologyByExample.GroupCert Pi1Cert

set_option maxRecDepth 20000

/-- The surviving face relations. -/
def raw : Pres := ⟨2, [[2, 0, 3, 1, 3, 0], [3, 0, 2, 1, 1, 2, 0, 3, 3], [0, 0, 3, 1, 2, 2, 1, 3,
    0]]⟩

/-- A derivation for `raw`. -/
def rawDeriv : Derivation :=
  ⟨[
    [
      [2, 0, 3, 1, 3, 0], [3, 0, 2, 1, 1, 2, 0, 3, 3], [0, 0, 3, 1, 2, 2, 1, 3, 0],
      [1, 2, 0, 2, 1, 3], [2, 0, 2, 1, 3, 1], [3, 0, 2, 0, 3, 1], [2, 0, 0, 2, 1, 3, 1, 1, 3, 0],
      [0, 2, 1, 1, 1, 1, 1, 2, 0], [2, 1, 1, 1, 1, 1, 2, 0, 0], [1, 1, 1, 1, 1, 2, 0, 0, 2]]],
  [
    [⟨[], 0, true⟩], [⟨[0], 3, false⟩], [⟨[3], 4, true⟩], [⟨[2, 0], 5, true⟩, ⟨[], 0, false⟩],
    [⟨[0, 2, 1, 1, 1, 1], 0, true⟩, ⟨[0, 2, 1, 1, 1], 0, true⟩, ⟨[], 5, true⟩, ⟨[], 1, false⟩],
    [⟨[1], 7, false⟩], [⟨[3], 8, false⟩]]⟩

theorem rawDeriv_check : rawDeriv.check raw = true := by decide +kernel

/-- The braid relation and the central power relation. -/
def braid : Pres := ⟨2, [[0, 2, 0, 3, 1, 3], [0, 2, 0, 2, 0, 2, 1, 1, 1, 1, 1, 1, 1]]⟩

/-- A derivation for `braid`. -/
def braidDeriv : Derivation :=
  ⟨[
    [
      [0, 2, 0, 3, 1, 3], [0, 2, 0, 2, 0, 2, 1, 1, 1, 1, 1, 1, 1], [2, 0, 3, 1, 3, 0],
      [3, 1, 2, 0, 2, 1], [0, 3, 1, 3, 0, 2], [3, 1, 3, 0, 2, 0], [1, 2, 0, 2, 1, 3],
      [2, 0, 2, 1, 3, 1], [2, 0, 0, 3, 1, 3, 3, 0], [3, 0, 2, 0, 3, 1],
      [3, 1, 1, 3, 1, 2, 0, 0, 2, 0], [2, 0, 0, 2, 1, 3, 1, 1, 3, 0],
      [2, 0, 0, 0, 3, 1, 3, 3, 3, 0], [2, 0, 0, 0, 0, 3, 1, 3, 3, 3, 3, 0],
      [1, 1, 1, 1, 1, 2, 0, 0, 2], [1, 1, 1, 1, 1, 2, 0, 0, 2]],
    [
      [0, 0, 0, 0, 3, 1, 1, 3, 0]]],
  [
    [⟨[1], 0, false⟩], [⟨[3], 2, true⟩], [⟨[3], 2, false⟩], [⟨[1], 4, false⟩], [⟨[], 2, true⟩],
    [⟨[0], 6, false⟩], [⟨[], 6, true⟩, ⟨[1, 2, 0], 2, false⟩], [⟨[3], 7, true⟩],
    [⟨[3, 1], 5, true⟩, ⟨[], 5, false⟩], [⟨[2, 0], 9, true⟩, ⟨[], 2, false⟩],
    [⟨[2, 0, 0], 3, true⟩, ⟨[], 8, false⟩], [⟨[2, 0, 0, 0], 3, true⟩, ⟨[], 12, false⟩],
    [⟨[1, 1, 1, 1], 11, true⟩, ⟨[1, 1, 1], 11, true⟩, ⟨[1, 1], 11, true⟩, ⟨[1], 11, true⟩, ⟨[],
      11, true⟩, ⟨[0], 11, true⟩, ⟨[0, 0], 11, true⟩, ⟨[0], 7, true⟩, ⟨[], 1, false⟩],
    [⟨[1, 1, 1, 1], 10, true⟩, ⟨[1, 1, 1], 10, true⟩, ⟨[1, 1], 10, true⟩, ⟨[1], 10, true⟩, ⟨[],
      10, true⟩, ⟨[3, 1, 1, 3], 14, false⟩],
    [⟨[], 14, true⟩, ⟨[1, 1, 1, 1, 1, 2, 0, 0], 13, false⟩, ⟨[1, 1, 1, 1, 1], 7, false⟩, ⟨[1, 1,
      1, 1], 7, false⟩, ⟨[1, 1, 1], 7, false⟩, ⟨[1, 1], 7, false⟩]]⟩

theorem braidDeriv_check : braidDeriv.check braid = true := by decide +kernel

/-- A Tietze isomorphism between `raw` and `braid`. -/
def toBraid : Tietze :=
  ⟨[
    [0], [2]],
  [
    [0], [2]],
  [
    [⟨[], 2, false⟩],
    [⟨[], 9, false⟩, ⟨[0, 2, 1, 1, 1], 2, false⟩, ⟨[0, 2, 1, 1, 1, 1], 2, false⟩, ⟨[0, 2], 15,
      false⟩],
    [⟨[0, 0], 3, false⟩, ⟨[0, 0, 0], 3, false⟩, ⟨[], 16, false⟩]],
  [
    [⟨[0], 0, false⟩],
    [⟨[0], 4, false⟩, ⟨[0, 0], 6, false⟩, ⟨[0], 6, false⟩, ⟨[], 6, false⟩, ⟨[1], 6, false⟩, ⟨[1,
      1], 6, false⟩, ⟨[1, 1, 1], 6, false⟩, ⟨[1, 1, 1, 1], 6, false⟩, ⟨[], 9, false⟩]],
  [
    [], []],
  [
    [], []]⟩

theorem toBraid_check : toBraid.check raw braid rawDeriv braidDeriv = true := by
  decide +kernel

/-- The isomorphism `raw.Group ≃* braid.Group`. -/
def toBraidEquiv : raw.Group ≃* braid.Group :=
  Tietze.mulEquiv rawDeriv_check braidDeriv_check toBraid_check

end TopologyByExample.FinitePoset.SmallOrders.Seifert
