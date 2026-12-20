/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.DangerDef
import TopologyByExample.Forcing.Miller.ReadTable
import TopologyByExample.Forcing.TreeIteration.PrefixSuccessful

/-!
# Reading a ground relation on approximation codes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox.Site

open TransitiveModel

variable (a : Site.{u}) {G : Set ZFSet.{u}} {x q : ZFSet.{u}}

/-- A choice of prefix and codes giving a quiet continuation. -/
def Entry (x q s r U V l : ZFSet.{u}) : Prop :=
  a.P.Le r (restrict q a.α) ∧ a.Quiet x s U V l (csIterConcat r a.α q)

theorem entry_def (hq : q ∈ a.R.P) (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x) :
    DefinablePred a.M.carrier (fun ρ ↦ a.Entry x q (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hqm := trans a.R.P_mem hq
  have hle := ((a.P.delta0_le 2 0).spec (restrict_mem hqm a.hm)).toDefinable
  have hc := (((TreeIterPrefix.concat_formula 4 0 1 2).toDefinablePred.spec a.hm).spec hqm)
  have ht := (a.quiet_def hxm hxn).reindex
    (fun | 0 => 1 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 0)
  refine hle.and ((DefinablePred.ex (hc.and ht)).of_iff fun ρ hρ ↦ ?_)
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
    fun h ↦ ⟨_, csIterConcat_mem_M (hρ 1) a.hm hqm, rfl, h⟩⟩

/-- Relation read at the cut. The entries are ground assertions,
and the values u and v are computed in the initial extension. -/
def ReadCode (G : Set ZFSet.{u}) (x q s u v l : ZFSet.{u}) : Prop :=
  ∃ r ∈ a.cut G, ∃ U ∈ a.pool, ∃ V ∈ a.pool, s ∈ finSeqs ZFSet.omega ∧ l ∈ ZFSet.omega ∧
    a.Entry x q s r U V l ∧ val (a.cut G) U = u ∧ val (a.cut G) V = v

/-- Read a ground table and the two valuations without needing
absoluteness of the ground assertion between the models. -/
theorem readCode_def (hG : IsGeneric a.R G) (hq : q ∈ G)
    (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x) :
    DefinablePred (a.M.extend _ (a.cut_generic hG)).carrier (fun ρ ↦
      a.ReadCode G x q (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hK := a.cut_generic hG
  let N := (a.M.extend _ hK).carrier
  have hsub : a.M.carrier ⊆ N := subset_genericExtension a.P hK.one_mem
  have hg : genericSet a.P (a.cut G) ∈ N := genericSet_mem_genericExtension a.P hK.toIsFilter
  have hs := lift_five hsub (finSeqs_mem_of_mem omega_mem) a.P.P_mem a.pool_mem a.pool_mem
    omega_mem (a.entry_def (hG.subset hq) hxm hxn)
  have hv : Definable2 N (fun U u ↦ U ∈ a.pool ∧ val (a.cut G) U = u) :=
    MillerReflect.code_eval_def a.P hK (fun _ h ↦ h) (prod_mem omega_mem omega_mem)
  have hp := hsub a.pool_mem
  have h := DefinablePred.bex_const trans hg
    (DefinablePred.bex_const trans hp (DefinablePred.bex_const trans hp
      ((hs.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | _ => 6)).and
        ((hv.reindex (fun | 0 => 1 | _ => 4)).and (hv.reindex (fun | 0 => 0 | _ => 5))))))
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, mem_genericSet hK.subset]
  constructor
  · rintro ⟨r, hr, U, hu, V, hv, ⟨hs, _, _, _, hl, he⟩, ⟨_, hU⟩, _, hV⟩
    exact ⟨r, hr, U, hu, V, hv, hs, hl, he, hU, hV⟩
  rintro ⟨r, hr, U, hu, V, hv, hs, hl, he, hU, hV⟩
  exact ⟨r, hr, U, hu, V, hv, ⟨hs, hK.subset hr, hu, hv, hl, he⟩, ⟨hu, hU⟩, hv, hV⟩

end TopologyByExample.Forcing.MillerApprox.Site
