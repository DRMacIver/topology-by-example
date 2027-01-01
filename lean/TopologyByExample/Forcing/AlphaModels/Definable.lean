/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.RandomGuess.PureArith
import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic

/-!
# Uniform choices and definable relations

* `exists_uniform`: one countable ordinal serves for countably many statements which become true at
  some countable ordinal and remain true.
* `exists_definable`: relations given by bounded formulas are definable over all transitive models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight RandomGuess Encodable

/-- One countable ordinal serves for countably many statements which become true at some
countable ordinal and remain true. -/
theorem exists_uniform {N : Set ZFSet.{u}} [TransitiveModel N] {I : ZFSet.{u}} (hI : I ∈ N)
    (hc : IsCountableIn N I) {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 N P)
    (h : ∀ i ∈ I, ∃ ξ ∈ aleph1In N, P i ξ)
    (hm : ∀ i ∈ I, ∀ ξ ∈ aleph1In N, ∀ ξ' ∈ aleph1In N, ξ ∈ ξ' → P i ξ → P i ξ') :
    ∃ ξ ∈ aleph1In N, ∀ i ∈ I, P i ξ := by
  have h1 : aleph1In N ∈ N := aleph1In_mem
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_definable h1 omega_mem
    (fun K hK hc hs ↦ exists_bound_of_isCountableIn_aleph1 hK hs hc) hI hc hP h
  refine ⟨β, hβ, fun i hi ↦ ?_⟩
  obtain ⟨ξ, hξ, hP⟩ := hb i hi
  exact hm i hi ξ (isOrdinal_aleph1In.isTransitive _ hβ hξ) β hβ hξ hP

/-- A relation given by a bounded formula is definable over all transitive models. -/
theorem exists_definable {α : Type} [Primcodable α] {R : Set ℕ → Set ℕ → α → Prop}
    (h : PAr.{u} R) : ∃ D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ (N : Set ZFSet.{u}) [TransitiveModel N], Definable3 N D) ∧
      ∀ (n : ℕ) (G U : Set ℕ), D (zfNat n) (natSet G) (natSet U) ↔
        ∃ a, decode n = some a ∧ R G U a := by
  obtain ⟨F, hF, h⟩ := h
  let ρ (n p q : ZFSet.{u}) : ℕ → ZFSet.{u}
    | 0 => n
    | 1 => p
    | 2 => q
    | 3 => primSet
    | _ => ZFSet.omega
  refine ⟨fun n p q ↦ F (ρ n p q), fun N _ ↦ ?_, fun n G U ↦
    h _ rfl rfl G U n rfl rfl rfl⟩
  have hpr : primSet.{u} ∈ N := primSet_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  refine ((hF.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4).toDefinable3 (M := N)
    [primSet, ZFSet.omega] (by simp [hpr, hw])).of_iff fun ρ _ ↦ iff_of_eq (congrArg F ?_)
  funext i
  match i with
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
  | 3 => rfl
  | _ + 4 => rfl

end TopologyByExample.Forcing.SummableLaver
