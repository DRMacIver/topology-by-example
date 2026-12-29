/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.LabelCovers.Criteria
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Combinatorics.UncountableFamilies
import TopologyByExample.Forcing.Combinatorics.Club
import TopologyByExample.Forcing.HechlerIteration.Cond

/-!
# Separating supports at a limit

Thin an unbounded family to a Δ-system of supports. A stage below the
limit contains the root. Beyond that stage, a fixed condition can meet
only finitely many of the remaining supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers.Limit

open TransitiveModel

variable {M : CTM.{u}} {T : Book M} {α β J p : ZFSet.{u}}

/-- Distinct conditions in the list have disjoint supports beyond stage `β`. -/
def Separate (J p β : ZFSet.{u}) : Prop :=
  ∀ i ∈ J, ∀ j ∈ J, i ≠ j → dom (apply p i) ∩ dom (apply p j) ⊆ β

theorem separate_supports (hα : T.Index α) (h0 : α ≠ ∅) (hl : ∀ γ ∈ α, insert γ γ ∈ α)
    (hJ : J ∈ M.carrier) (hs : J ⊆ aleph1In M.carrier) (hu : IsCofinalAleph1In M.carrier J)
    (hp : p ∈ M.carrier) (hf : ZFSet.IsFunc J (T.poset hα).P p) :
    ∃ I ∈ M.carrier, I ⊆ J ∧ IsCofinalAleph1In M.carrier I ∧ ∃ β ∈ α, Separate I p β := by
  have hc : ¬ IsCountableIn M.carrier J := by
    intro h
    obtain ⟨b, hb, hh⟩ := exists_bound_of_isCountableIn_aleph1 hJ hs h
    obtain ⟨i, hi, hbi⟩ := hu b hb
    exact ZFSet.mem_irrefl _ ((isOrdinal_aleph1In.mem hb).subset_of_mem (hh i hi) hbi)
  have hm := T.index_mem hα
  obtain ⟨I, hi, hij, hin, R, _, hr, hra, hd⟩ := exists_delta_subset_of_definable hJ hm hc
    (E := fun i ↦ dom (apply p i)) (by zfdef) fun i hi ↦ by
      have h := apply_mem_codomain hf hi
      have h' := ((mem_fsDomain hm).mp h).2.2.2
      exact mem_finSubsetsIn_of_finite hm h'.finite fun _ hx ↦ FSCond.mem_dom_or_lt hα h hx
  obtain ⟨β, hβ, hb⟩ := exists_bound_finite_subset_limit (T.index_ordinal hα) h0 hl hra hr
  refine ⟨I, hi, hij, unbounded_of_uncountable_aleph1 hi (fun _ h ↦ hs (hij h)) hin,
    β, hβ, fun i h j h' he ↦ ?_⟩
  rw [hd i h j h' he]
  exact hb

theorem Separate.conflicts (h : Separate J p β) (hα : T.Index α)
    (hs : J ⊆ aleph1In M.carrier) {t : ZFSet.{u}} (ht : t ∈ (T.poset hα).P) :
    ∃ F ∈ finSubsetsIn M.carrier (aleph1In M.carrier), ∀ j ∈ J, j ∉ F →
      dom t ∩ dom (apply p j) ⊆ β := by
  let E := {j | j ∈ J ∧ ∃ x ∈ dom t, x ∉ β ∧ x ∈ dom (apply p j)}
  have hf := ((mem_fsDomain (T.index_mem hα)).mp ht).2.2.2.finite
  have he : E.Finite := by
    refine finite_of_relation hf (fun x j ↦ j ∈ J ∧ x ∉ β ∧ x ∈ dom (apply p j))
      (fun x _ i j hi hj ↦ ?_) (fun i hi ↦ ?_)
    · by_contra hn
      exact hi.2.1 (h i hi.1 j hj.1 hn (ZFSet.mem_inter.mpr ⟨hi.2.2, hj.2.2⟩))
    obtain ⟨hi, x, hx, hb, hv⟩ := hi
    exact ⟨x, hx, hi, hb, hv⟩
  obtain ⟨F, hF, hu⟩ := exists_mem_finSubsetsIn aleph1In_mem he fun _ hx ↦ hs hx.1
  refine ⟨F, hF, fun j hj hn x hx ↦ ?_⟩
  by_contra hb
  obtain ⟨hl, hr⟩ := ZFSet.mem_inter.mp hx
  exact hn ((hu j).mpr ⟨hj, x, hl, hb, hr⟩)

end TopologyByExample.Forcing.LabelCovers.Limit
