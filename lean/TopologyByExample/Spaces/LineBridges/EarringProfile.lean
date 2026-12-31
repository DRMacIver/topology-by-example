/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Earring
public import TopologyByExample.Spaces.LineBridges.EarringArcs
public import TopologyByExample.Theorems.LineBridges.Compact
public import TopologyByExample.Theorems.LineBridges.Local
public import TopologyByExample.Theorems.LineBridges.Meta
public import TopologyByExample.Theorems.LineBridges.Tail
public import TopologyByExample.Theorems.HomotopyMoreCross
import TopologyByExample.Theorems.OpenLoops

/-!
# Local properties of the bridged Hawaiian earring

The open copy of the earring gives a dense compact subspace. Its
small essential loops witness failure of local simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

theorem second_countable : SecondCountableTopology Space := by
  have := HawaiianEarring.metrizableSpace
  exact row.second_countable

theorem locally_compact : LocallyCompactSpace Space := by
  have := HawaiianEarring.metrizableSpace
  exact row.locally_compact

theorem local_metric : LocallyMetrizableSpace Space := by
  have := HawaiianEarring.metrizableSpace
  exact row.local_metric

theorem not_lc_one : ¬ LocalHomotopy.LCOne Space := by
  intro h
  exact HomotopyMore.earring
    ((LocalHomotopy.SemiSimple.congr row.open_base.isEmbedding.toHomeomorph).mpr
      (h.semiSimple_open row.open_base.isOpen_range))

theorem no_cut : ¬ HasCutPoint Space := row.no_cut dense

end BridgedEarring

end TopologyByExample.LineBridges
