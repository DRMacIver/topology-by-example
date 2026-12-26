/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Semantics
public import TopologyByExample.Forcing.Boolean.ChangeGround.Absolute
public import TopologyByExample.Forcing.Boolean.ChangeGround.Dense

/-!
# Transporting joint certificates

Maps preserve finite meets. Consequently a change of dense
presentation preserves certificates on arbitrary names, and any
complete embedding after enlarging the ground transports certificates
for bounded questions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Joint

open ZFSet

open CompleteEmbedding

namespace Request

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {P : ForcingPoset M} {Q : ForcingPoset N} {h : M ⊆ N}

/-- Push the names of a signed question across the indicated map of
conditions. The ground may be enlarged at the same time. -/
def transport (i : CompleteEmbedding (P.over h) Q) (r : Request P) : Request Q where
  sign := r.sign
  formula := r.formula
  env := i.mapName ∘ r.env
  mem := i.mapName_env_mem r.mem
  name n := i.isName_mapName (r.name n)

theorem signed_delta0 {r : Request P} (hr : ZFFormula.IsDelta0Formula r.formula) :
    ZFFormula.IsDelta0Formula r.signed := by
  unfold signed
  split
  · exact hr
  exact .not hr

end Request

variable {M N : CTM.{u}} {P Q : ForcingPoset M.carrier} {R : ForcingPoset N.carrier}
  {h : M.carrier ⊆ N.carrier} (rs : List (Request P))

/-- Bounded questions can cross any complete embedding into a larger ground. -/
theorem transport_value_delta0 (i : CompleteEmbedding (P.over h) R)
    (hb : ∀ r ∈ rs, ZFFormula.IsDelta0Formula r.formula) :
    i.transport (value rs) = value (rs.map (Request.transport i)) := by
  induction rs with
  | nil => exact map_top _
  | cons r rs ih =>
    rw [List.map_cons, value_cons, value_cons, map_inf,
      ih (fun s hs => hb s (List.mem_cons_of_mem _ hs))]
    exact congrArg (· ⊓ _) (i.transport_truthValue_delta0 r.mem r.name
      (Request.signed_delta0 (hb r (List.mem_cons_self ..))))

/-- In one CTM a regularly dense map preserves the entire certificate,
including questions with arbitrary quantifiers. -/
theorem map_value {i : CompleteEmbedding P Q} (hi : i.RegularDense) :
    i.internalHom (value rs) =
      value (rs.map (Request.transport (h := Set.Subset.refl M.carrier) (P := P) i)) := by
  induction rs with
  | nil => exact map_top _
  | cons r rs ih =>
    rw [List.map_cons, value_cons, value_cons, map_inf, ih]
    exact congrArg (· ⊓ _) (hi.internalHom_truthValue r.signed r.mem r.name)

/-- A change of dense presentation preserves existence of a simultaneous
answer, without choosing the answers for individual questions. -/
theorem map_ne_bot_iff {i : CompleteEmbedding P Q} (hi : i.RegularDense) :
    value (rs.map (Request.transport (h := Set.Subset.refl M.carrier) (P := P) i)) ≠ ⊥ ↔
      value rs ≠ ⊥ := by
  rw [← map_value rs hi, ← map_bot i.internalHom, Ne, i.internalHom_injective.eq_iff]

end TopologyByExample.Forcing.Joint
