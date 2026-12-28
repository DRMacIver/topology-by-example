/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Joint.Observe
public import TopologyByExample.Forcing.Boolean.Joint.Recipe
public import TopologyByExample.Forcing.Boolean.Joint.ForcingDiagram

/-!
# One master generic for questions at several vertices

For each selected vertex of a forcing diagram, transport its joint
truth value along the specified embedding to the common target.
Testing the meet there asks for one generic inducing all of the required
answers in the original vertex models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingDiagram

open ZFSet

universe v

open Joint

variable {M : CTM.{u}} {I : Type v} [Preorder I] (D : ForcingDiagram M I)
  (qs : ∀ i, List (Request (D.obj i))) (sites : List I) {H : Set ZFSet.{u}}

/-- One bounded question at the common target for each selected vertex. -/
def observations : List (Request D.full) :=
  sites.map fun i => observe (D.incl i) (qs i)

theorem observations_bounded :
    ∀ r ∈ D.observations qs sites, ZFFormula.IsDelta0Formula r.formula := by
  intro r hr
  obtain ⟨i, _, rfl⟩ := List.mem_map.mp hr
  exact Request.detect_delta0 _

theorem observations_holds (hh : IsGeneric D.full H) :
    Holds (D.observations qs sites) H ↔ ∀ i ∈ sites, Holds (qs i) (D.part H i) := by
  constructor
  · intro he i hi
    exact (observe_holds (D.incl i) (qs i) hh).mp (he _ (List.mem_map.mpr ⟨i, hi, rfl⟩))
  · intro he r hr
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hr
    exact (observe_holds (D.incl i) (qs i) hh).mpr (he i hi)

/-- The value of the observation list is the meet of the vertex values
after applying the cocone maps. -/
theorem le_observations_iff (a : D.full.completion) :
    a ≤ value (D.observations qs sites) ↔
      ∀ i ∈ sites, a ≤ (D.incl i).internalHom (value (qs i)) := by
  rw [le_value_iff]
  constructor
  · intro he i hi
    rw [← observe_value]
    exact he _ (List.mem_map.mpr ⟨i, hi, rfl⟩)
  · intro he r hr
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hr
    rw [observe_value]
    exact he i hi

/-- Exact simultaneous realizability along the given cocone. -/
theorem observations_ne_bot_iff :
    value (D.observations qs sites) ≠ ⊥ ↔
      ∃ H, IsGeneric D.full H ∧ ∀ i ∈ sites, Holds (qs i) (D.part H i) := by
  rw [value_ne_bot_iff_exists_generic]
  exact exists_congr fun _ => and_congr_right (D.observations_holds qs sites)

theorem observations_forced_iff {p : ZFSet.{u}} (hp : p ∈ D.full.P) :
    Forced (D.observations qs sites) p ↔
      ∀ i ∈ sites, D.full.atCondition hp ≤ (D.incl i).internalHom (value (qs i)) := by
  rw [forced_iff _ hp, le_observations_iff]

/-- A strict one-step recipe for the prescribed intermediate answers
exists exactly when one master filter realizes all of them and gives
a proper extension at the top. -/
theorem observations_next_iff :
    M.Next (Endpoint (D.observations qs sites)) ↔
      ∃ H, ∃ hh : IsGeneric D.full H, M.carrier ⊂ (M.extend D.full hh).carrier ∧
        ∀ i ∈ sites, Holds (qs i) (D.part H i) := by
  rw [next_iff, strict_value_iff]
  exact exists_congr fun _ => exists_congr fun hh =>
    and_congr_right fun _ => D.observations_holds qs sites hh

/-- Continue using the original common filter and the answers at every
specified vertex. The filters agree on all arrows by part_map. -/
def continueObservations {φ : CTM.{u} → Prop} {n : ℕ}
    (h : value (strict D.full :: D.observations qs sites) ≠ ⊥)
    (next : ∀ H, ∀ hh : IsGeneric D.full H, (∀ i ∈ sites, Holds (qs i) (D.part H i)) →
      CTM.Recipe φ n (M.extend D.full hh)) : CTM.Recipe φ (n + 1) M :=
  continueWith _ h fun H hh he => next H hh ((D.observations_holds qs sites hh).mp he)

end TopologyByExample.Forcing.ForcingDiagram
