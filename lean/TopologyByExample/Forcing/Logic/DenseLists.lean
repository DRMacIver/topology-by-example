/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Conditions

/-!
# Meeting finitely many persistent requirements

When the data supplied by each dense requirement persist after
strengthening, a finite list of independent requirements can be
met at a single strengthening. No countable choice is involved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


namespace ForcingOrder

variable {P : ForcingOrder.{u}} {p : P.Condition}

/-- An assertion already true below every strengthening holds densely. -/
theorem DenseBelow.of_forall {D : P.Condition → Prop} (h : ∀ q, P.le q p → D q) :
    P.DenseBelow p D := fun q hq => ⟨q, P.refl q, h q hq⟩

/-- Combine a finite list of dense requirements. -/
theorem DenseBelow.list {ι : Type v} (l : List ι) {D : P.Condition → ι → Prop}
    (mono : ∀ {q r i}, D q i → P.le r q → D r i)
    (h : ∀ i ∈ l, P.DenseBelow p fun q => D q i) :
    P.DenseBelow p (fun q => ∀ i ∈ l, D q i) := by
  induction l with
  | nil => exact .of_forall fun _ _ _ hi => (List.not_mem_nil hi).elim
  | cons i l ih =>
    apply (h i List.mem_cons_self).bind
    intro q hq hi
    apply ((ih (fun j hj => h j (List.mem_cons_of_mem _ hj))).mono hq).map
    intro r hr hl j hj
    rcases List.mem_cons.mp hj with rfl | hj
    · exact mono hi hr
    exact hl j hj

end ForcingOrder

end TopologyByExample.Forcing
