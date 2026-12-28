/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Unbounded
public import TopologyByExample.Forcing.QSetIteration.Stage
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Keep

/-!
# Countable traces and unbounded families

On any cofinal sequence of conditions one trace occurs cofinally often. Thus a ccc poset
with countable traces keeps an increasing unbounded family, in the form required for
finite support iterations with Canjar forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {Q : ForcingPoset N}

/-- Trace representatives on any given countable set supply uniform families. -/
theorem HasCountableTraces.hasUniformFamilies (ht : HasCountableTraces N Q) :
    HasUniformFamilies N Q := by
  intro C hC hCQ hc q hq hf J hJ hJs hJu
  obtain ⟨L, hL, hLQ, hLc, hrep⟩ := ht C hC hCQ hc
  have hcomp : Definable2 N Q.Compat := (Q.delta0_compat 0 1).toDefinable
  have hd : Definable2 N fun ξ p ↦ ∀ z ∈ C, Q.Compat z p → Q.Compat z (apply q ξ) :=
    DefinablePred.ball' (P := fun z ρ ↦ Q.Compat z (ρ 1) → Q.Compat z (apply q (ρ 0)))
      (.const hC) (.imp (hcomp.app (.var 0) (.var 2))
        (hcomp.app (.var 0) (.apply (.const hq) (.var 1))))
  obtain ⟨p, hp, hu⟩ := hJu.exists_fibre hJ hJs hL hLc hd fun ξ hξ ↦ by
    obtain ⟨p, hp, he⟩ := hrep _ (apply_mem_codomain hf (hJs hξ))
    exact ⟨p, hp, fun z hz ↦ (he z hz).mpr⟩
  exact ⟨_, CanjarIteration.sep_mem' hJ (hd.app (.var 0) (.const (trans hL hp))),
    ZFSet.sep_subset, hu, p,
    hLQ hp, fun z hz h _ hξ ↦ (ZFSet.mem_sep.mp hξ).2 z hz h⟩

/-- Convert the poset version of preservation into the relation version used at a stage of
a finite support iteration. -/
theorem KeepsFamily.rel {B : ZFSet.{u}} (h : KeepsFamily N Q B) :
    CanjarIteration.KeepsFamily N Q.P Q.le (aleph1In N) B := by
  intro D hD hd
  exact h D hD fun p hp n hn ↦ by
    obtain ⟨r, -, hr, hv⟩ := hd p hp n hn
    exact ⟨r, hr, hv⟩

open CanjarIteration in
/-- In the iteration theorem for an unbounded family it suffices to check preservation at
those active stages which do not already have countable traces. -/
theorem Book.unbounded_of_traces_or_keep {M : CTM.{u}} (B : Book M) {A : ZFSet.{u}}
    (hA : A ∈ M.carrier) (hi : Increasing (aleph1In M.carrier) A)
    (hu : Unbounded M.carrier (aleph1In M.carrier) A)
    (hstep : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β →
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
        Unbounded (M.extend _ hK).carrier (aleph1In M.carrier) A →
          CountableTraces (aleph1In M.carrier) (B.rel hβ K) ∨
          CanjarIteration.KeepsFamily (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K)
            (aleph1In M.carrier) A)
    ⦃α : ZFSet.{u}⦄ (hα : B.Index α) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset hα) G) :
    Unbounded (M.extend _ hG).carrier (aleph1In M.carrier) A := by
  have hccc := fsIter_hasCCC M B.mem B.func
  refine (fsFrame M.carrier).unbounded (hb := B.mem) (hbf := B.func) hccc hA
    aleph1In_mem isOrdinal_aleph1In (fun _ ↦ succ_mem_aleph1) hi hu ?_ hα hG ?_
  · intro β hβ hg K hK hu'
    rcases hstep β hβ hg K hK hu' with ht | hkeep
    · have hc := hccc β (B.index_lt hβ)
      let K' := (M.extend _ hK).carrier
      have h1 : aleph1In K' = aleph1In M.carrier := ccc_aleph1In_eq M _ hc hK
      let P := fsStagePoset M B.mem B.func (B.index_lt hβ) (B.name_mem hβ) hg.1 hK
      have hp : HasCCC K' P :=
        (fsIter_isCCC_iff M B.mem B.func _ (B.name_mem hβ) hg.1 hc).mp hg.2 _ hK
      have htr : HasCountableTraces K' P :=
        CountableTraces.hasCountableTraces h1.symm (by rw [h1]; exact ht)
      have hkeep := keepsFamily_of_hasUniformFamilies (N := K') (Q := P)
        (subset_genericExtension _ hK.one_mem hA)
        (h1.symm ▸ hi) (h1.symm ▸ hu') hp htr.hasUniformFamilies
      have h := hkeep.rel
      rw [h1] at h
      exact h
    · exact hkeep
  · rw [← ccc_aleph1In_eq M _ (hccc α hα) hG]
    exact fun _ hK hc hs ↦ exists_bound_of_isCountableIn_aleph1 hK hs hc

end TopologyByExample.Forcing
