/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Transport

/-!
# Which Boolean truth values agree after a change of ground?

Over a countable transitive target model, evaluation at all generics
jointly detects the order on its internal algebra. This gives an exact
criterion for the two Boolean truth values to agree. In particular all
bounded formulas pass the test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ZFSet ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {N : CTM.{u}}
  {P : ForcingPoset M} {Q : ForcingPoset N.carrier} {h : M ⊆ N.carrier}
  (i : CompleteEmbedding (P.over h) Q) {p : ZFSet.{u}} {φ : ZFFormula}
  {ρ : ℕ → ZFSet.{u}} (hm : ∀ n, ρ n ∈ M) (hn : ∀ n, IsName P.P (ρ n))

include hn

/-- Upward preservation of truth in the pair of extensions is equivalent
to a Boolean inequality. -/
theorem transport_truthValue_le_iff :
    i.transport (P.truthValue φ hm) ≤ Q.truthValue φ (i.mapName_env_mem hm) ↔
      ∀ H, IsGeneric Q H →
        Realize (genericExtension M P.P (i.preimage H)) φ (val (i.preimage H) ∘ ρ) →
        Realize (genericExtension N.carrier Q.P H) φ (val (i.preimage H) ∘ ρ) := by
  rw [le_iff_point]
  exact forall_congr' fun _ => forall_congr' fun hh =>
    imp_congr (i.point_transport_truthValue φ hm hn hh) (i.point_truthValue_mapName φ hm hn hh)

/-- A transported truth value agrees with the recomputed one precisely
when the formula on the evaluated parameters is absolute between every
corresponding pair of extensions. -/
theorem transport_truthValue_iff :
    i.transport (P.truthValue φ hm) = Q.truthValue φ (i.mapName_env_mem hm) ↔
      ∀ H, IsGeneric Q H →
        (Realize (genericExtension M P.P (i.preimage H)) φ (val (i.preimage H) ∘ ρ) ↔
          Realize (genericExtension N.carrier Q.P H) φ (val (i.preimage H) ∘ ρ)) := by
  constructor
  · intro he H hh
    rw [← i.point_transport_truthValue φ hm hn hh, he, i.point_truthValue_mapName φ hm hn hh]
  · intro ha
    apply eq_of_point
    intro H hh
    rw [i.point_transport_truthValue φ hm hn hh, i.point_truthValue_mapName φ hm hn hh]
    exact ha H hh

/-- All bounded formulas pass the comparison, with no density assumption
on the embedding and no elementarity assumption on the ground inclusion. -/
theorem transport_truthValue_delta0 (hφ : ZFFormula.IsDelta0Formula φ) :
    i.transport (P.truthValue φ hm) = Q.truthValue φ (i.mapName_env_mem hm) := by
  apply (i.transport_truthValue_iff hm hn).mpr
  intro H _
  exact realize_delta0_iff
    (isTransitiveClass_genericExtension TransitiveModel.trans _ _)
    (isTransitiveClass_genericExtension TransitiveModel.trans _ _)
    (i.genericExtension_subset_transport H) hφ (fun n => ⟨_, hm n, hn n, rfl⟩)

include hm in
theorem forces_delta0_iff (hφ : ZFFormula.IsDelta0Formula φ) (hp : p ∈ P.P) :
    Forces P φ p ρ ↔ Forces Q φ (apply i.fn p) (i.mapName ∘ ρ) :=
  i.forces_iff_of_truthValue φ hm hp (i.transport_truthValue_delta0 hm hn hφ)

end TopologyByExample.Forcing.CompleteEmbedding
