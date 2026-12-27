/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Submodels.Elementary

/-!
# Bounded separation in elementary submodels of H(θ)

Let `N` be a countable elementary submodel of `H(θ)` in a transitive model. If `A ∈ N` and a bounded
formula with parameters in `N` defines a subset of `A`, then this subset belongs to `N`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Separation by a bounded formula whose parameters belong to the submodel. -/
theorem elemSubmodel_sep_mem_of_pureDelta0 {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N A : ZFSet.{u}} (ht : θ ∈ M) (hr : IsRegularCardinalIn M θ) (hw : ZFSet.omega ∈ θ)
    (hn : IsCountableElemSubmodel M N (heredCardLtIn M θ))
    (ha : A ∈ N) {P : ZFSet.{u} → Prop} {R : (ℕ → ZFSet.{u}) → Prop} (hd : PureDelta0 R)
    (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ N)
    (he : ∀ x ∈ A, R (envCons x (envOfList l)) ↔ P x) : ZFSet.sep P A ∈ N := by
  have hm := hd.toDefinable1 (M := M) l fun x hx ↦ trans hn.1 (hl x hx)
  have heq : ZFSet.sep (fun x ↦ R (envCons x (envOfList l))) A = ZFSet.sep P A := by
    ext x
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right (he x)
  have hx : ZFSet.sep P A ∈ M := heq ▸ sep_mem_of_definable hm (trans hn.1 ha)
  have hh := heredCardLtIn_isTransitive ht hr.1
  have hs := subset_mem_heredCardLtIn_of_mem ht hr.1 hx (hn.2.2.1 ha) ZFSet.sep_subset
  obtain ⟨φ, _, hφ⟩ := hd
  have hρ (j) : envOfList l j ∈ N := by
    unfold envOfList
    by_cases hj : j < l.length
    · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
    simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_lt hj), Option.getD_none]
      using elemSubmodel_empty_mem ht hr hw hn.2.2 ⟨_, ha⟩
  refine elemSubmodel_sep_mem hn.2.2 hh (φ := φ) hρ ha hs ZFSet.sep_subset fun x h ↦ ?_
  rw [hφ {z | z ∈ heredCardLtIn M θ} (fun _ _ hu hv ↦ hh _ hu hv) _ (fun j ↦ by
    cases j with
    | zero => exact hh _ (hn.2.2.1 ha) h
    | succ j => exact hn.2.2.1 (hρ j))]
  rw [ZFSet.mem_sep, he x h, and_iff_right h]

end TopologyByExample.Forcing
