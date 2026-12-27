/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchMetacompact
public import TopologyByExample.Spaces.FibrePatchParacompact
public import TopologyByExample.Spaces.FibrePatchUltranormal
public import TopologyByExample.Theorems.Subspaces.Closed
public import TopologyByExample.Theorems.NormalCountablyMetacompact

/-!
# Normality and covering criteria

Countable metacompactness together with normality gives countable
paracompactness. The label regularity test closes the cycle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.Carrier

open TopologicalSpace

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  (D : Carrier Y)
variable [Countable Y] [T2Space Y]

theorem countably_metacompact (h : D.system.Rich) : CountablyMetacompactSpace D.Space := by
  have := h.countably_metacompact
  exact D.embedding.countablyMetacompactSpace

theorem ultranormal (h : D.system.Rich) (hr : RegularSpace Y) : UltranormalSpace D.Space := by
  have := h.ultranormal
  exact Subspaces.ultranormal D.embedding

theorem paracompact_of_normal (h : D.system.Rich) (hn : NormalSpace D.Space) :
    CountablyParacompactSpace D.Space := by
  have := D.countably_metacompact h
  exact countablyParacompactSpace_of_normal_countablyMetacompact

theorem paracompact_iff (h : D.system.Rich) :
    CountablyParacompactSpace D.Space ↔ RegularSpace Y := by
  refine ⟨fun _ ↦ D.regular_of_paracompact h, fun hr ↦ ?_⟩
  have := D.ultranormal h hr
  exact D.paracompact_of_normal h normal_of_ultranormal

theorem normal_iff (h : D.system.Rich) : NormalSpace D.Space ↔ RegularSpace Y := by
  refine ⟨fun hn ↦ (D.paracompact_iff h).mp (D.paracompact_of_normal h hn), fun hr ↦ ?_⟩
  have := D.ultranormal h hr
  exact normal_of_ultranormal

theorem ultranormal_iff (h : D.system.Rich) : UltranormalSpace D.Space ↔ RegularSpace Y :=
  ⟨fun _ ↦ (D.normal_iff h).mp normal_of_ultranormal, D.ultranormal h⟩

end TopologyByExample.FibrePatches.Carrier
