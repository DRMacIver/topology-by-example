/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.Formula

/-!
# Pane bridges and generic lifting (re-export)

Re-exports `PaneBridge`, `souslin_tree_size_aleph1`, `isNGenericIn_one_of_aleph2CC`,
`lift_pane`, `lift_bridge`, and `hullGen_inter_kappa_eq` from
`Forcing.Boolean.Elementary.PaneBridge`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureFinal

export Elementary (PaneBridge souslin_tree_size_aleph1 isNGenericIn_one_of_aleph2CC
  lift_pane lift_bridge hullGen_inter_kappa_eq isCardinalIn_omega
  finite_isCountableIn finite_hasInjectionIn_aleph1 mem_list_foldr_insert
  list_foldr_insert_mem list_foldr_insert_mem_space)

end TopologyByExample.Forcing.CaptureFinal
