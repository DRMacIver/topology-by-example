/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ScheduleStep
public import TopologyByExample.Forcing.Miller.HitsGenericActive
public import TopologyByExample.Forcing.TreeIteration.Schedule

/-!
# A single Miller condition witnessing all finite-node requirements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerApprox.Site

open TransitiveModel

attribute [local instance] millerTreeIteration

/-- Arrange success for every finite node in a splice with one fixed tail.
Each replacement prefix belongs to the restricted generic. -/
theorem schedule (a : Site.{u}) (G : Set ZFSet.{u}) (hG : IsGeneric a.R G)
    (x : ZFSet.{u}) (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x) (hstep : Step a x) :
    ∃ q ∈ G, ∀ s ∈ finSeqs ZFSet.omega, ∃ r ∈ a.cut G,
      a.P.Le r (restrict q a.α) ∧ a.Success x s (csIterConcat r a.α q) := by
  obtain ⟨p, hp, ha⟩ := a.exists_active hG
  have hw : ZFSet.omega ∈ a.M.carrier := omega_mem
  have hf := finSeqs_mem_of_mem hw
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hf hw
    empty_mem_finSeqs_omega isCountableIn_finSeqs_omega
  let D (i _b q : ZFSet.{u}) := ∀ s ∈ finSeqs ZFSet.omega,
    ZFSet.pair i s ∈ e → a.Success x s q
  have hd : Definable3 a.M.carrier D :=
    DefinablePred.ball_const trans hf
      ((Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable.imp
        ((a.success_def hxm hxn).reindex (fun | 0 => 0 | _ => 3)))
  let R := TreePrefixDense a.M a.lo D
  have hr : Definable3 a.M.carrier R := TreePrefixDense.definable a.M a.lo hd
  have hm (i) (_ : i ∈ ZFSet.omega) (b) (_ : b ∈ ZFSet.omega)
      (q r) (hle : a.R.Le r q) (h : R i b q) : R i b r :=
    TreePrefixDense.mono h hle (fun _ _ hv h s hs he ↦ (h s hs he).mono hv)
  have hh (n : ℕ) (u) (hu : a.R.Le u p) (F : Finset ZFSet.{u})
      (hF : ∀ ξ ∈ F, ξ ∈ dom u) :
      ∃ q, a.R.Le q u ∧
        (∀ ξ (hξ : ξ ∈ a.κ), ξ ∈ F → TreeIterKeep a.M hξ (zfNat n) q u) ∧
        ∃ b ∈ ZFSet.omega, R (zfNat n) b q := by
    obtain ⟨q, hq, h⟩ := a.prefix_step hxm hxn hstep
      (apply_mem_codomain hef (zfNat_mem_omega n)) n hu.mem_left (active hu ha) F hF
    refine ⟨q, hq.1, hq.2, ∅, ZFSet.omega_zero, fun r _ hr ↦ ?_⟩
    obtain ⟨t, ht, ht'⟩ := h r hr
    exact ⟨t, ht.mem_left, ht, fun s _ hpair ↦
      apply_eq_of_mem (isFunction_of_isFunc hef) hpair ▸ ht'⟩
  obtain ⟨q, hq, _, w, hwm, h⟩ := treeIter_schedule_generic a.M a.top hG hp hr hm hh
  refine ⟨q, hq, fun s hs ↦ ?_⟩
  obtain ⟨i, hi, his⟩ := hes s hs
  have hb := trans hw (apply_mem_codomain (mem_omegaFunsIn.mp hwm).2 hi)
  obtain ⟨r, hr, hle, _, hd⟩ := TreePrefixDense.meet (h i hi) hd (trans hw hi) hb hG hq
  exact ⟨r, hr, hle, hd s hs his⟩

end TopologyByExample.Forcing.MillerApprox.Site
