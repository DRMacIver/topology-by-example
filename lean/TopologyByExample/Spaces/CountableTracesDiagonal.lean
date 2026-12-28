/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableTraces
import TopologyByExample.Operators.KatetovDiagonal

/-!
# Gδ diagonal in the countably supported Katětov extension

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.CountableTraces

theorem gdeltaDiagonal : IsGδ (diagonal Space) := by
  have hi : Injective (fun x : Ground ↦ x.ofTopology) := fun _ _ e ↦
    congrArg (WithTopology.toTopology ⊥) e
  have hc : #Ground ≤ 𝔠 := by
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq, mk_real]
  have h := KatetovExtension.gdeltaDiagonal_discrete.mpr hc
  exact gdeltaDiagonal_of_local_injection continuous_subtypeVal
    (fun x ↦ ⟨univ, isOpen_univ, mem_univ x, Subtype.val_injective.injOn⟩) h

end TopologyByExample.CountableTraces
