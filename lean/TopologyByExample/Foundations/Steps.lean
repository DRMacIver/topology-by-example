/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SubstitutionForcing
public meta import Lean.Elab.Tactic

/-!
# Local proof steps at a stronger condition

The tactics reduce to `DenseBelow.bind`, `DenseBelow.map` and the named
monotonicity lemmas. They never eliminate density at the initial condition.
Use `Regular.of_dense` with an explicit regularity proof to do that.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public meta section

namespace TopologyByExample.Foundations

open Lean Elab Tactic
open TopologyByExample.Forcing

/-- Continue a dense proof at a strengthening with the supplied witnesses. -/
macro "dense_bind " h:term " with " q:ident hq:ident pat:rintroPat : tactic =>
  `(tactic| (apply ForcingOrder.DenseBelow.bind $h; rintro $q $hq $pat))

/-- Finish a dense proof pointwise at the strengthening. -/
macro "dense_map " h:term " with " q:ident hq:ident pat:rintroPat : tactic =>
  `(tactic| (apply ForcingOrder.DenseBelow.map $h; rintro $q $hq $pat))

/-- Carry just the named hypotheses across an order proof. Use `as [..]`
to retain access to both versions. -/
syntax "carry_forcing " term " with " "[" ident,+ "]" (" as " "[" ident,+ "]")? : tactic

elab_rules : tactic
| `(tactic| carry_forcing $step with [$hs:ident,*] $[as [$ns:ident,*]]?) => do
  let old := hs.getElems
  let out := ns.map (·.getElems) |>.getD old
  unless old.size == out.size do
    throwError "give one new name per hypothesis"
  for h in old, n in out do
    try
      evalTactic (← `(tactic| have $n := ($h).mono $step))
    catch _ =>
      throwErrorAt h "cannot carry {h.getId}. Expected {h.getId}.mono applied to {step}."

end TopologyByExample.Foundations
