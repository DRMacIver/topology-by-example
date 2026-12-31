/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Descent.Step

/-!
# Definability of one step in the compact point order

All restrictions and responses can be tested in the model in which
the sequence of names is constructed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Presentation

open FarRelationRows FarRelationRows.Joint TransitiveModel TreePoset PPointLimit
open PointProduct.Single (Represents)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {K X E N J : ZFSet.{u}}

theorem definable_indexLe : Definable2 V IndexLe := by
  unfold IndexLe
  zfdef [definable_fst, definable_snd] <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ snd_mem

theorem definable_task (U : Presentation Q) (h : Represents V K X E)
    (hK : K ∈ V) (hN : N ∈ V) (hJ : J ∈ V) : Definable3 V (U.Task K X E N J) := by
  have hX := h.names
  have hE := h.eval
  have hp := Q.P_mem
  have hl := Q.le_mem
  have hπ := U.coding.copy.mem
  have hk := U.S.filt_mem
  have hi := labels_mem hK
  have h1 := aleph1In_mem (M := V)
  have hr := realsIn_mem (V := V)
  have h0 := empty_mem V
  have hu := Cells.definable_usable U.S hK
  have hc := definable_cell U.S hK
  unfold Task Action Response Request entry support In ForcingPoset.IsDense ForcingPoset.Le
  zfdef [hu, hc, definable_indexLe, definable_sup] <;> exact fun _ ↦ sup_mem

end TopologyByExample.Forcing.CompactPoints.Cells.Presentation
