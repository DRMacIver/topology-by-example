/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Wip.Conj5BridgeFinite

/-!
# Two disjoint closed discrete dispersion sets in Lipham's existence question

Specialize the finite packing theorem to a pair of sets, obtaining the
two-core equivalence from the connectedness study. The two-coordinate
construction can change the space. Neither existence nor nonexistence
is asserted.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Conj5Bridge

open OpenProblems.FrontierMined

/-- The candidate in the existence question can be required to carry a pair
of disjoint closed discrete countable dispersion sets. -/
def TwoDiscrete : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), PolishSpace Y ∧ Nontrivial Y ∧
    BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧ ∃ D E : Set Y,
      Disjoint D E ∧ D.Countable ∧ E.Countable ∧ IsClosed D ∧ IsClosed E ∧
      IsDiscrete D ∧ IsDiscrete E ∧
      IsTotallyDisconnected Dᶜ ∧ IsTotallyDisconnected Eᶜ

/-- TBE-OP-0169 is equivalent to the existence of a witness with two disjoint
closed discrete countable dispersion sets. -/
theorem lipham_iff_two_discrete : LiphamPolishBiconnectedNoDispersion ↔ TwoDiscrete := by
  constructor
  · intro h
    obtain ⟨W, _, _, hn, hb, hd, D, hp, hc, hcl, hdis, ht⟩ :=
      lipham_iff_finite_discrete.mp h 2
    have closed (i) : IsClosed (D i) := by
      obtain ⟨R, hr, he⟩ :=
        isDiscrete_iff_forall_mem_exists_isClosed.mp hdis (D i) (subset_iUnion D i)
      rw [← he]
      exact hr.inter hcl
    exact ⟨W, inferInstance, inferInstance, hn, hb, hd,
      D 0, D 1, hp (by decide), hc.mono (subset_iUnion D 0), hc.mono (subset_iUnion D 1),
      closed 0, closed 1, hdis.mono (subset_iUnion D 0), hdis.mono (subset_iUnion D 1),
      ht 0, ht 1⟩
  · rintro ⟨X, _, _, hn, hb, hd, _⟩
    exact ⟨X, inferInstance, hn, inferInstance, inferInstance, hb, hd⟩

end TopologyByExample.Conj5Bridge
