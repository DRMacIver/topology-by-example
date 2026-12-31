/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Reach
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Reading within an elementary submodel

The rank calculation need not be performed in the submodel. Its output is a
relation of hereditary size at most ℵ₁. The requirements on it are bounded formulas,
so a suitable relation belongs to the submodel as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel PPointLimit Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N T D U H s : ZFSet.{u}}

private theorem witness (M : Model V θ N) {P : (ℕ → ZFSet.{u}) → Prop} (hp : PureDelta0 P)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ N) (hn : ∃ x, x ∈ N) {d : ZFSet.{u}}
    (hd : d ∈ heredCardLtIn V θ) (h : P (envCons d (envOfList l))) :
    ∃ x ∈ N, P (envCons x (envOfList l)) := by
  obtain ⟨φ, -, hφ⟩ := hp
  have ht := heredCardLtIn_isTransitive M.mem M.regular.1
  have he (x) (hx : x ∈ heredCardLtIn V θ) := hφ
    {z | z ∈ heredCardLtIn V θ} (fun _ _ hu hv ↦ ht _ hu hv) (envCons x (envOfList l))
      (fun i ↦ by
        cases i with
        | zero => exact hx
        | succ i => exact M.hered (M.envOfList_mem hl hn i))
  obtain ⟨x, hx, hh⟩ := elemSubmodel_witness M.elem.2.2 (φ := φ) (M.envOfList_mem hl hn)
    ⟨d, hd, (he d hd).mpr h⟩
  exact ⟨x, hx, (he x (M.hered hx)).mp hh⟩

/-- Read a label in a submodel test at the stem and at every required child. -/
theorem read_in_model (M : Model V θ N) (hT : IsLaverTree V T) (hs : IsLaverStem T s)
    (h : Blocks D) (ht : T ∈ N) (hD : D ∈ N) (hU : U ∈ N)
    (hit : Hits N D H) (join : Joins D H)
    (hd : ∀ S, (laverPoset V).Le S T → ∀ m ∈ ZFSet.omega,
      ∃ t ∈ S, s ⊆ t ∧ ∃ a ∈ D, (∀ i ∈ a, m ∈ i) ∧ ZFSet.pair t a ∈ U)
    {P : ZFSet.{u} → Prop}
    (hp : ∀ t ∈ T, ∀ b ∈ D, b ∈ H → ZFSet.pair t b ∈ U → P t)
    (hj : ∀ t ∈ T, Often (fun k ↦ snoc t k ∈ T ∧ P (snoc t k)) → P t) : P s := by
  obtain ⟨R, hR, hr, hv, hc⟩ := read_labels hT hs h (M.trans hD) (M.trans hU) hd
  have hω := M.omega_mem hD
  have hO := elemSubmodel_aleph1In_mem M.mem M.regular M.large M.elem.2.2 ⟨D, hD⟩
  have hsN := M.countable_subset ht (isCountableIn_of_subset hT.1
    (finSeqs_mem_of_mem omega_mem) hT.2.1 isCountableIn_finSeqs_omega) hs.1
  have hh := subset_mem_heredCardLtIn_of_mem M.mem M.regular.1 hR
    (M.hered (M.prod_mem (M.prod_mem ht hD) hO)) hr
  obtain ⟨Y, hy, hv', hc'⟩ := witness M
    ((valid_formula 1 2 3 4 5 0).and (PureDelta0.ball 1 (above_formula 4 6 1 7 0)))
    [ZFSet.omega, T, D, U, aleph1In V, s] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl) <;> assumption)
    ⟨D, hD⟩ hh ⟨hv, hc⟩
  exact reaches M hT h ht hD hy hit join hv' hp hj hs hc'

end TopologyByExample.Forcing.LaverBlocks
