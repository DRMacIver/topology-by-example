/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchClassification
public import TopologyByExample.Spaces.FibrePatchExamples
public import TopologyByExample.Theorems.FibrePatchZero

/-!
# Two diagonal tests for a rich carrier

A regular Gδ diagonal is automatic. A zero-set diagonal requires
precisely that the labels admit a coarser metrizable topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology TopologicalSpace

namespace Carrier

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  (D : Carrier Y)
variable [Countable Y] [T25Space Y]

theorem zero_iff (h : D.system.Rich) :
    SquareExtent.ZeroDiagonal D.Space ↔ SubmetrizableSpace Y :=
  (SquareExtent.zero_iff_submetrizable (D.square h)).trans (D.submetrizable_iff h)

theorem criteria (h : D.system.Rich) :
    (SubmetrizableSpace D.Space ↔ SubmetrizableSpace Y) ∧
    (SquareExtent.ZeroDiagonal D.Space ↔ SubmetrizableSpace Y) ∧
    (CountablyParacompactSpace D.Space ↔ RegularSpace Y) ∧
    (NormalSpace D.Space ↔ RegularSpace Y) ∧
    (UltranormalSpace D.Space ↔ RegularSpace Y) :=
  ⟨D.submetrizable_iff h, D.zero_iff h, D.paracompact_iff h, D.normal_iff h,
    D.ultranormal_iff h⟩

end Carrier

theorem nonregular_of_nonsubmetrizable {Y : Type} [TopologicalSpace Y] [T2Space Y]
    [Countable Y] [FirstCountableTopology Y] (h : ¬SubmetrizableSpace Y) :
    ¬RegularSpace Y := fun _ ↦ h inferInstance

end TopologyByExample.FibrePatches
