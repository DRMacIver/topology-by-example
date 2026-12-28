/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Codes
public import TopologyByExample.Forcing.Cichon.MeagreOrder.Prefixes

/-!
# Names for dense tests after words

Every word test is countable. Extracting the auxiliary code, waiting times
and the proposed upper bound therefore commutes with point evaluation on
the filter of evaluations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory.Order

open Point Preparation Filter

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem readable_initial (x : RealName B) (n : ℕ) :
    Readable (fun w => initial (real w x) n) := by
  have h : Readable (fun w => fun i : Fin n => real w x i) :=
    Readable.function fun i => readable_read (x i)
  exact h.map List.ofFn

theorem good_rep (c : MeagreCode B) (i : ℕ) (t : Word) :
    Represented (fun w => Good (c.atPoint w) i t) :=
  Represented.some fun v => (c.represented i v).conj (Represented.const _)

theorem front_named (c : MeagreCode B) :
    Code.Named (fun w => front (c.atPoint w)) :=
  fun _ t => Represented.all fun i => (Represented.const _).imp (good_rep c i t)

/-- The first challenge, a code for the meagre set defined by the finite tests. -/
def frontName (c : MeagreCode B) : MeagreCode B :=
  Code.toBoolean (front_named c) (c.eventually_dense.mono fun _ => dense_front)

theorem front_eval (c : MeagreCode B) :
    ∀ᶠ w in evaluations B, (frontName c).atPoint w = front (c.atPoint w) :=
  Code.atPoint_toBoolean (front_named c) _

theorem readable_wait (c : MeagreCode B) (x : RealName B) (i : ℕ) :
    Readable (fun w => wait (c.atPoint w) (real w x) i) :=
  Readable.first (p := fun w l => Good (c.atPoint w) i (initial (real w x) l)) fun l =>
    Represented.along (readable_initial x l) (fun t w => Good (c.atPoint w) i t) (good_rep c i)

/-- The second challenge, the waiting times for the point x. -/
def waitName (c : MeagreCode B) (x : RealName B) : RealName B :=
  (real_name (f := fun w => wait (c.atPoint w) (real w x)) (readable_wait c x)).choose

theorem wait_eval (c : MeagreCode B) (x : RealName B) :
    ∀ᶠ w in evaluations B, real w (waitName c x) = wait (c.atPoint w) (real w x) :=
  (real_name (f := fun w => wait (c.atPoint w) (real w x)) (readable_wait c x)).choose_spec

theorem back_named (x f : RealName B) :
    Code.Named (fun w => back (real w x) (real w f)) := by
  intro n t
  refine Represented.some fun i => (Represented.const _).conj ?_
  exact ((readable_read (f i)).bind (fun l w => initial (real w x) l)
    (readable_initial x)).test fun u => t = repeated i ++ u

/-- The code constructed from the point and the proposed bound. -/
def backName (x f : RealName B) : MeagreCode B :=
  Code.toBoolean (back_named x f) (Eventually.of_forall fun _ => dense_back _ _)

theorem back_eval (x f : RealName B) :
    ∀ᶠ w in evaluations B, (backName x f).atPoint w = back (real w x) (real w f) :=
  Code.atPoint_toBoolean (back_named x f) _

end TopologyByExample.Forcing.BooleanCategory.Order
