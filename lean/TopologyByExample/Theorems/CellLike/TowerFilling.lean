/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.TowerExtension
public import TopologyByExample.Theorems.CellLike.ProjectiveLifting
public import TopologyByExample.Theorems.CellLike.SuspensionLift

/-!
# Compatible extensions at every level

After one further lift, all choices below the preceding
stage are fixed. Read the value at each level one step
after its construction. In particular the tower admits
fillings from the degree-one classifier into every acyclic
ambient space containing it.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams.Tower

variable {m : ℕ} (hm : 2 ≤ m) {T : Tower m} {X B : SSet.{0}} {e : X ⟶ B}
  [Mono e] (hb : Acyclic B) (hx : Resolves X) (a : T.Assignment X)

/-- Advance to the next level, adjusting just the immediately preceding level. -/
def advance : ∀ i, Attempt e a i → Attempt e a (i + 1)
  | 0, t => (successor hb hx a hm T.start_restricts t).choose
  | i + 1, t => (successor hb hx a hm (T.restricts_next i) t).choose

theorem advance_stable (i : ℕ) (t : Attempt e a (i + 1)) :
    ((advance hm hb hx a _ t).map ≫ T.proj (i + 1)) ≫ T.proj i = t.map ≫ T.proj i :=
  (successor hb hx a hm (T.restricts_next i) t).choose_spec

/-- The choices prior to their last possible adjustment. -/
def attempts : ∀ i, Attempt e a i :=
  Nat.rec (first_extension hb hx a).some (advance hm hb hx a)

include hm hb hx in
theorem extends_acyclic : ∃ w : T.Assignment B, w.pre e = a := by
  let v (i : ℕ) := (attempts (e := e) hm hb hx a (i + 1)).map ≫ T.proj i
  have hv (i : ℕ) : v (i + 1) ≫ T.proj i = v i :=
    advance_stable hm hb hx a i (attempts hm hb hx a (i + 1))
  refine ⟨⟨v, hv⟩, Assignment.ext fun i ↦ ?_⟩
  change e ≫ v i = _
  unfold v
  rw [← Category.assoc, Attempt.restrict, a.compatible]

include hm hb in
theorem projective_filling (j : Space 1 ⟶ B) [Mono j] (a : T.Assignment (Space 1)) :
    ∃ w : T.Assignment B, w.pre j = a :=
  extends_acyclic hm hb Space.projective_resolves a

end Adams.Tower

end TopologyByExample.CellLike
