/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Hits

/-!
# Avoiding trees where a prescribed child cannot be forced present

Replace the prefix of a full condition while keeping its tree name at the
chosen coordinate. If no such replacement can rule out membership, the
prefix forces membership by density.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace MillerApprox.Site

variable (a : Site.{u}) {G : Set ZFSet.{u}}

/-- Conditions whose coordinate name has no strengthening of the earlier
prefix forcing membership of σ. -/
def misses (σ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ τ ∈ a.B.B, ZFSet.pair a.α τ ∈ w ∧
    ∃ r ∈ a.P.P, r = restrict w a.α ∧
      ∀ t ∈ a.P.P, a.P.Le t r → ¬ ForcesMem a.P t σ τ) a.R.P

theorem misses_mem {σ : ZFSet.{u}} (hσ : σ ∈ a.M.carrier) : a.misses σ ∈ a.M.carrier := by
  have ht := a.M.model.trans
  have hn := nonempty (M := a.M.carrier)
  refine sep_mem_of_definable ?_ a.R.P_mem
  exact DefinablePred.bex_const ht a.B.B_mem
    (((Delta0Pred.pair_mem ht hn 0 1 2).spec a.hm).toDefinable.and
      (DefinablePred.bex_const ht a.P.P_mem
        (((Delta0Pred.isRestrict ht hn 3 0 1).spec a.hm).toDefinable.and
          (DefinablePred.ball_const ht a.P.P_mem ((a.P.delta0_le 0 1).toDefinable.imp
            (((definable3_forcesMem a.P).reindex (fun | 0 => 1 | 1 => 0 | _ => 3)).spec
              hσ).not)))))

/-- If the selected coordinate contains σ at every active condition in the
generic, the internal set of misses is disjoint from that generic. -/
theorem misses_none (hG : IsGeneric a.R G) {σ : ZFSet.{u}} (hσ : σ ∈ a.M.carrier)
    (hname : IsName a.P.P σ) (hact : ∀ w ∈ G, a.α ∈ dom w →
      val (a.cut G) σ ∈ val (a.cut G) (apply w a.α)) :
    ∀ w ∈ a.misses σ, w ∉ G := by
  intro w hw hwG
  obtain ⟨hwr, τ, hτ, hp, r, -, rfl, hbad⟩ := ZFSet.mem_sep.mp hw
  have hk := a.cut_generic hG
  have hv := hact w hwG (mem_dom.mpr ⟨τ, hp⟩)
  rw [apply_eq_of_mem ((mem_csIterP a.S a.top).mp hwr).2.1 hp] at hv
  obtain ⟨t, ht, hf⟩ := (truth_mem hk hσ (a.M.model.trans a.B.B_mem hτ)
    hname (a.B.B_names _ hτ)).mp hv
  obtain ⟨u, hu, hur, hut⟩ := hk.directed (a.in_cut hG hwG) ht
  exact hbad u (hk.subset hu) hur (hf.mono hut)

/-- After avoiding misses, every active stronger condition forces the
child to be present at its own earlier prefix. -/
theorem hits_of_avoid {s i v w : ZFSet.{u}} (ha : a.α ∈ dom v)
    (hav : ∀ p ∈ a.misses (check a.P.one (snoc s i)), a.R.Incompat v p)
    (hw : a.R.Le w v) : a.Hits s i (restrict w a.δ) := by
  have hac := active hw ha
  have hwr := (mem_csIterP a.S a.top).mp hw.mem_left
  have hτ : apply w a.α ∈ a.B.B := (hwr.2.2.2.2 _ a.hα hac).1
  have hp := pair_apply_mem hwr.2.1 hac
  refine ⟨_, hτ, pair_mem_restrict.mpr ⟨hp, a.lt⟩, ?_⟩
  rw [restrict_restrict_of_subset a.sub]
  refine ForcesMem.of_dense (a.prev_mem hw.mem_left) fun r hr hrl ↦ ?_
  obtain ⟨hu, he, huw, -⟩ := csIterConcat_props a.S a.lo a.top a.lower hr hw.mem_left hrl
  have hc : ZFSet.pair a.α (apply w a.α) ∈ csIterConcat r a.α w :=
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hp, _, _, rfl, ZFSet.mem_irrefl _⟩))
  by_contra hn
  exact hav _ (ZFSet.mem_sep.mpr ⟨hu, _, hτ, hc, r, hr, he.symm,
    fun t ht htr hf ↦ hn ⟨t, ht, htr, hf⟩⟩) (ForcingPoset.Compat.of_le (huw.trans hw)).symm

end MillerApprox.Site

end TopologyByExample.Forcing
