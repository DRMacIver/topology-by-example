/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Transport
public import TopologyByExample.Forcing.Boolean.Reflector.Endpoints

/-!
# Truth along a regularly dense map in one ground

With the ground fixed, regular density gives equal endpoints after
generic pullback. Thus the Boolean truth values agree for every formula.
This applies in particular to arbitrary names transported along the
canonical embedding into the positive Boolean conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet

namespace CompleteEmbedding

open ForcingPoset

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  (hi : i.RegularDense) {p : ZFSet.{u}} (φ : ZFFormula)
  {ρ : ℕ → ZFSet.{u}} (hm : ∀ n, ρ n ∈ M.carrier) (hn : ∀ n, IsName P.P (ρ n))

include hi hn

/-- Within one countable transitive model, a regularly dense map preserves
the truth values of all formulas, including those with unbounded quantifiers. -/
theorem RegularDense.internalHom_truthValue :
    i.internalHom (P.truthValue φ hm) =
      Q.truthValue φ (ρ := i.mapName ∘ ρ) (fun n => i.mapName_mem (hm n)) := by
  apply eq_of_point
  intro H hh
  have he : val H ∘ (i.mapName ∘ ρ) = val (i.preimage H) ∘ ρ :=
    funext fun n => i.val_mapName (hn n)
  have hx : hh.point (i.internalHom (P.truthValue φ hm)) ↔
      (i.preimage_isGeneric hh).point (P.truthValue φ hm) :=
    i.evaluates_values hh _
  rw [hx, P.point_truthValue φ hm hn (i.preimage_isGeneric hh),
    Q.point_truthValue φ (ρ := i.mapName ∘ ρ) _ (fun n => i.isName_mapName (hn n)) hh,
    hi.extension_preimage hh, he]

include hm in
theorem RegularDense.forces_mapName_iff (hp : p ∈ P.P) :
    Forces P φ p ρ ↔ Forces Q φ (apply i.fn p) (i.mapName ∘ ρ) := by
  rw [← P.atCondition_le_truthValue φ hm hp,
    ← Q.atCondition_le_truthValue φ (ρ := i.mapName ∘ ρ) (fun n => i.mapName_mem (hm n))
      (i.apply_mem_P hp), ← hi.internalHom_truthValue φ hm hn]
  exact ((show i.values (P.atCondition hp).val ≤ i.values (P.truthValue φ hm).val ↔ _
    from i.values_le_iff).symm.trans (by rw [atCondition, i.values_cond hp]; rfl))

end CompleteEmbedding

namespace ForcingPoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {p : ZFSet.{u}} (φ : ZFFormula)
  {ρ : ℕ → ZFSet.{u}} (hm : ∀ n, ρ n ∈ M.carrier) (hn : ∀ n, IsName P.P (ρ n))

include hm hn in
theorem forces_booleanEmbedding_iff (hp : p ∈ P.P) :
    Forces P φ p ρ ↔
      Forces P.booleanPoset φ (P.basicOpen p) (P.booleanEmbedding.mapName ∘ ρ) := by
  rw [← booleanEmbedding_apply hp]
  exact P.booleanEmbedding_dense.regularDense.forces_mapName_iff φ hm hn hp

end ForcingPoset

end TopologyByExample.Forcing
