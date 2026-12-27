/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SuspensionValues

/-!
# Lifting is invariant under positive suspension

Desuspend a given realization, lift along the looped complex,
then suspend the solution. The looped complex has bounded
homology at every position by the exact sequence for looping.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Generators

namespace Suspension

variable {X Y : SSet.{0}} {P Q R : Generators} {T : Suspension X Y}
  {A : Q.loop.Values X} {B : Q.Values Y}

theorem Pair.kills (h : T.Pair A B) {u : P.Map Q} (hk : B.Kills u) :
    A.Kills u.loop := by
  intro n x
  obtain ⟨y, rfl⟩ := P.down_surjective _ x
  rw [u.loop_down]
  have he := h n (u.atDegree (n + 1) y)
  rw [hk _ _] at he
  exact T.left he (T.zero n)

theorem Pair.transfer (h : T.Pair A B) (hb : B.Based)
    {U : R.loop.Values X} {V : R.Values Y} (h' : T.Pair U V) (hv : V.Based)
    {v : Q.Map R} (he : ∀ n x, U.val n (v.loop.atDegree n x) = A.val n x) :
    ∀ n x, V.val n (v.atDegree n x) = B.val n x := by
  intro n x
  cases n with
  | zero => rw [hv _, hb _]
  | succ n =>
    have ht := h' n (v.atDegree (n + 1) x)
    rw [← v.loop_down, he] at ht
    exact T.right ht (h n x)

include T in
theorem resolves (hx : Resolves X) : Resolves Y := by
  intro D hd i B hb hk
  obtain ⟨A, ha, h⟩ := T.lower hb
  obtain ⟨U, hu, he⟩ := hx D.loop (D.eventually_loop hd) i A ha (h.kills hk)
  obtain ⟨V, hv, h'⟩ := T.upper (P := D.obj i) hu
  exact ⟨V, hv, h.transfer hb h' hv (v := D.delta i) he⟩

end Suspension

end TopologyByExample.CellLike
