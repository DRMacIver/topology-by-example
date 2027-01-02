/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Scenario
import TopologyByExample.Forcing.Internal.Cube.Models
import TopologyByExample.Forcing.Internal.Compacta.DiamondSigns
import TopologyByExample.Forcing.Internal.Compacta.FullnessSigns
import TopologyByExample.Forcing.Internal.Reals.MpTr
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Examples with all four combinations of Choice and Foundation

For each of six sentences, ordinary forcing gives both answers. A
symmetric extension and a change of membership let us keep the answer
while varying Choice and Foundation. DC holds throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace Internal

open InternalCube

/-- For each fixed combination of axioms, each of these individual
assertions is independent. This does not assert arbitrary joint signs. -/
theorem independent_with_signs (c r : Bool) :
    (AxiomSystem.withSigns c r).Independent Principle.A.formula ∧
    (AxiomSystem.withSigns c r).Independent Principle.B.formula ∧
    (AxiomSystem.withSigns c r).Independent Principle.T.formula ∧
    (AxiomSystem.withSigns c r).Independent Principle.V.formula ∧
    (AxiomSystem.withSigns c r).Independent Principle.Mp.formula ∧
    (AxiomSystem.withSigns c r).Independent Principle.Tr.formula := by
  obtain ⟨P, ha, hb, _, ht, hv⟩ := exists_ctm_fullness_signs.{0}
  obtain ⟨Q, ha', hb', _⟩ := exists_ctm_diamond_signs.{0}
  obtain ⟨C, ht', hv'⟩ := exists_ctm_not_T_and_V.{0}
  obtain ⟨R, _, hm, hn⟩ := (Mp.exists_pair_iff.{0} true false).mpr (by decide)
  obtain ⟨S, _, hm', hn'⟩ := (Mp.exists_pair_iff.{0} false true).mpr (by decide)
  exact ⟨Comparison.independent (k := .A) (M := P) (W := Q) (by decide) ha ha' c r,
    Comparison.independent (k := .B) (M := P) (W := Q) (by decide) hb hb' c r,
    Comparison.independent (k := .T) (M := P) (W := C) (by decide) ht ht' c r,
    Comparison.independent (k := .V) (M := C) (W := P) (by decide) hv' hv c r,
    Comparison.independent (k := .Mp) (M := R) (W := S) (by decide) (hm.mpr rfl)
      (fun h ↦ Bool.false_ne_true (hm'.mp h)) c r,
    Comparison.independent (k := .Tr) (M := S) (W := R) (by decide) (hn'.mpr rfl)
      (fun h ↦ Bool.false_ne_true (hn.mp h)) c r⟩

assert_standard_axioms independent_with_signs

end Internal

end TopologyByExample.Forcing
