/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Steps
public import TopologyByExample.Forcing.Logic.CohenWitnesses

/-!
# Working inside the symmetric Cohen domain

The external sequence of columns is indexed by Lean naturals. An internal
injection requires a hereditarily symmetric name for its graph.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations.Examples.Cohen

open BinaryCohen NameModel MembershipModel.Topology

/-- All columns occur, but the internal graph of an injection cannot be supplied. -/
theorem columns (p : Condition) :
    (∀ i : Nat, system.model.mem p (real i) reals) ∧
      ¬ BoundedBy.forcing system.model p omega reals :=
  ⟨real_mem p, dedekind_finite⟩

/-- Sequentiality would supply precisely such an injection. -/
theorem no_sequentiality (p : Condition) :
    system.model.Forces p CantorSequential.formula.not := by
  have hw : Naturals.forcing system.model p omega := ground.omega (system.extensional p)
  have hz := system.forces_zf p
  apply (forces_not CantorSequential.closed).mpr
  intro q hq claimed
  carry_forcing hq with [hw, hz]
  have hs := (CantorSequential.forced _ _).mp claimed
  apply (columns q).2
  exact hs.injection (A := reals) hw (fun _ _ _ => subset) (fun _ _ _ => nonempty_real)
    (fun _ _ _ => every_least) hz.named

/-- Sequential compactness and failure of sequentiality hold together. -/
theorem both (p : Condition) :
    system.model.Forces p CantorSeqCompact.formula ∧
      system.model.Forces p CantorSequential.formula.not :=
  ⟨(system.closed.zermelo p).sound CantorSeqCompact.proof, no_sequentiality p⟩

/-- Both counterexamples use the same name for ω and retain both Cantor facts. -/
theorem simultaneous (p : Condition) :
    order.DenseBelow p fun q => ∃ X τ Y σ,
      Naturals.forcing system.model q omega ∧
      J.Counterexample.forcing system.model q omega X τ ∧
      Hp.Counterexample.forcing system.model q omega Y σ ∧
      system.model.Forces q CantorSeqCompact.formula ∧
      system.model.Forces q CantorSequential.formula.not := by
  have hw : Naturals.forcing system.model p omega := ground.omega (system.extensional p)
  obtain ⟨compact, negative⟩ := both p
  have names := (row p).showRowAt hw ((system.closed.zermelo p).canFind_of_no_F (by decide))
  dense_map names with q hq seen
  carry_forcing hq with [hw, compact, negative]
  obtain ⟨X, τ, hx⟩ := seen.no .J
  obtain ⟨Y, σ, hy⟩ := seen.no .Hp
  exact ⟨X, τ, Y, σ, hw, hx, hy, compact, negative⟩

/-- A raw name needs admissibility evidence in this domain. -/
example (_x : order.Name) : True := by
  fail_if_success have _ : system.Name := _x
  trivial

end TopologyByExample.Foundations.Examples.Cohen
