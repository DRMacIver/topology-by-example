/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPowers
public import Mathlib.SetTheory.Cardinal.Continuum
import all TopologyByExample.Theorems.ReznichenkoUltrafilter
import TopologyByExample.Theorems.LeafBundle006
import TopologyByExample.Theorems.ChainBases

/-!
# Reading arbitrary binary sequences in a single row

Either the even or the odd coordinates can be chosen arbitrarily in
each row. Reading them gives a surjection onto the Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open Cardinal CoverGames

variable (p : Ultrafilter ℕ) (J : Type) [Nonempty J]

private theorem small_range :
    ∃ e : ℕ → ℕ, Injective e ∧ (range e)ᶜ ∈ p := by
  let a (n : ℕ) := 2 * n
  let b (n : ℕ) := 2 * n + 1
  rcases p.mem_or_compl_mem (range a) with h | h
  · refine ⟨b, fun i j hij ↦ by unfold b at hij; omega, ?_⟩
    apply mem_of_superset (f := p.toFilter) h
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    unfold a b at hj
    omega
  · exact ⟨a, fun i j hij ↦ by unfold a at hij; omega, h⟩

/-- Reading an infinite small set of coordinates realizes any binary sequence. -/
theorem onto_cantor : ∃ f : Power p J → Bits, Continuous f ∧ Surjective f := by
  classical
  obtain ⟨e, he, hp⟩ := small_range p
  obtain ⟨j⟩ := ‹Nonempty J›
  refine ⟨fun x n ↦ (x j).val (e n), continuous_pi fun n ↦
    (continuous_apply _).comp (continuous_subtypeVal.comp (continuous_apply _)), fun b ↦ ?_⟩
  let y : Bits := fun k ↦ if k ∈ range e then b (invFun e k) else true
  have hy : ones y ∈ p := by
    apply mem_of_superset (f := p.toFilter) hp
    intro k hk
    exact ite_eq_right hk
  refine ⟨fun _ ↦ ⟨y, hy⟩, funext fun n ↦ ?_⟩
  change y (e n) = b n
  simp [y, leftInverse_invFun he n]

/-- Cantor space supplies the lower bound, while the full array gives the upper one. -/
theorem cardinality [Countable J] : #(Power p J) = 𝔠 := by
  obtain ⟨f, -, hf⟩ := onto_cantor p J
  refine le_antisymm ?_ ?_
  · let g (x : Power p J) (d : J × ℕ) := (x d.1).val d.2
    have hi : Injective g := fun _ _ he ↦
      funext fun j ↦ Subtype.ext (funext fun k ↦ congrFun he (j, k))
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_arrow, lift_id, lift_id, mk_bool, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero (show #(J × ℕ) ≤ ℵ₀ from mk_le_aleph0)
  · have h := mk_le_of_surjective hf
    rwa [Bits, mk_arrow, lift_id, lift_id, mk_bool, mk_nat, two_power_aleph0] at h

/-- A continuous image already fails the Rothberger property. -/
theorem not_rothberger : ¬ Wins .point .one .sequence (Power p J) := by
  obtain ⟨f, hc, hf⟩ := onto_cantor p J
  exact fun h ↦ cantor_not_rothberger (SatX3.wins_of_surjective hc hf h)

end TopologyByExample.Canjar
