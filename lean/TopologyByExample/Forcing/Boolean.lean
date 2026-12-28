/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Boolean.Choice
public import TopologyByExample.Forcing.Boolean.Preservation
public import TopologyByExample.Forcing.Boolean.Quotient.Quantifiers
public import TopologyByExample.Forcing.Boolean.Reading.NiceName
public import TopologyByExample.Forcing.Boolean.SetOrder

/-!
# Working with forcing

Open `TopologyByExample.Forcing` and `TransitiveModel`. For a countable transitive
model `M : CTM` and an order `P : ForcingPoset M.carrier`, use `P.Name` for names
and `P.completion` for truth values. The completion contains exactly the regular
opens coded in the model. Its order and finite Boolean operations use the ordinary
Mathlib notation. With `hg : IsGeneric P G`, read a name by `σ.eval hg` and a
Boolean value by `hg.point a`.

## Writing a forcing argument

* Introduce parameters with `P.checkName hx` for `hx : x ∈ M.carrier`, or use
  `P.genericName` for the generic filter. A raw name and its proofs can be
  bundled as `⟨τ, hτ, ht⟩ : P.Name`.
* Form expressions such as `σ.pair τ`, `σ.subset τ` and `σ.belongs τ.powerset`.
  Use `forcing% P [x := σ, y := τ] in V => x ∈ powersetIn V y` for a general
  predicate, or `name% P [x := σ] in V => powersetIn V x` for a term.
* To prove a Boolean inequality, equality or disjointness, write
  `forcing_ext G hg`. The new goal concerns the interpretations in one
  arbitrary extension. For example, to prove `P.atCondition hp ≤ σ.belongs τ`
  it suffices to show `p ∈ G → σ.eval hg ∈ τ.eval hg`.
* To pass from a true assertion to a condition in the generic use `cone%`.
  Use `maximum%` to choose a witness wherever one exists. Use `witness%`
  when you have a proof of existence everywhere, on a condition or on a
  Boolean value. See `ForcingPoset.Name.subset_counterexample`,
  `ForcingPoset.Name.exists_preimage` and `ForcingPoset.Name.exists_member`.

## Moving between orders

For a complete embedding `i : CompleteEmbedding P Q`, transport names by
`σ.map i` and truth values by `i.internalHom a`. In the other direction
`i.internalRetract b` asks whether some generic lift satisfies `b`, and
`i.internalAll b` whether every lift does. Both commute with passing to a
quotient over an earlier stage.

## Reading names and events

* `σ.exists_nice hX` represents membership in a named subset of a ground
  set by a single table of conditions and labels.
* `P.event hD` is the value of meeting a ground set of conditions.
* `ForcingPoset.SetOrder.filter` provides Mathlib's eventuality calculus for
  forcing by nonempty sets ordered by inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/
