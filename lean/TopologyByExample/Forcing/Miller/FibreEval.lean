/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.FibreBasic
import TopologyByExample.Forcing.Miller.ReflectCodes

/-!
# The candidate fibre and its evaluation graph

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable (a : Site.{u}) {K : Set ZFSet.{u}} {p I c v : ZFSet.{u}}

/-- Collect the candidates whose restriction to the coordinate is in
the given generic. -/
theorem candidate_fibre (hK : IsGeneric a.P K) (hp : p ∈ a.R.P)
    (n : ℕ) (L : Finset ZFSet.{u}) (hl : ∀ ξ ∈ L, ξ ∈ dom p) :
    ∃ I ∈ (a.M.extend _ hK).carrier, ∀ c,
      c ∈ I ↔ Candidate a n L p c ∧ restrict c a.α ∈ K := by
  let N := (a.M.extend _ hK).carrier
  have : TransitiveModel N := (a.M.extend _ hK).model
  have hsub : a.M.carrier ⊆ N := subset_genericExtension a.P hK.one_mem
  have hm := hsub (sep_mem_of_definable (candidate_def a hp n L hl) a.R.P_mem)
  have hΓ : genericSet a.P K ∈ N := genericSet_mem_genericExtension _ hK.toIsFilter
  have hd : Definable1 N (fun c ↦ restrict c a.α ∈ K) := by
    refine ((Delta0Pred.bex_const trans hΓ
      (Delta0Pred.isRestrict trans nonempty 2 1 0)).spec (hsub a.hm)).toDefinable.of_iff
        fun ρ _ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun ⟨r, hr, he⟩ ↦ he ▸ (mem_genericSet hK.subset).mp hr,
      fun h ↦ ⟨_, (mem_genericSet hK.subset).mpr h, rfl⟩⟩
  refine ⟨_, sep_mem_of_definable hd hm, fun c ↦ ?_⟩
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  exact ⟨fun ⟨⟨_, hc⟩, hg⟩ ↦ ⟨hc, hg⟩, fun ⟨hc, hg⟩ ↦ ⟨⟨hc.1.mem_left, hc⟩, hg⟩⟩

/-- The graph of evaluation on the fibre of any ground family of active conditions
is an internal function in the initial extension. -/
theorem fibre_graph (hK : IsGeneric a.P K) (hi : I ∈ (a.M.extend _ hK).carrier)
    (h : ∀ c ∈ I, c ∈ a.R.P ∧ a.α ∈ dom c ∧ restrict c a.α ∈ K) :
    ∃ E ∈ (a.M.extend _ hK).carrier, ZFSet.IsFunc I (millerP (a.M.extend _ hK).carrier) E ∧
      ∀ c ∈ I, apply E c = val K (apply c a.α) := by
  let N := (a.M.extend _ hK).carrier
  have : TransitiveModel N := (a.M.extend _ hK).model
  have hsub : a.M.carrier ⊆ N := subset_genericExtension a.P hK.one_mem
  let R (c v : ZFSet.{u}) := ∃ σ ∈ a.B.B, ZFSet.pair a.α σ ∈ c ∧
    σ ∈ a.B.B ∧ IsName a.P.P σ ∧ val K σ = v
  have hr : Definable2 N R := DefinablePred.bex_const trans (hsub a.B.B_mem)
    (((PureDelta0.pair_mem 0 1 2).toDefinablePred.spec (hsub a.hm)).and
      ((MillerReflect.eval_def a.P hK (N := N) (fun _ h ↦ h) a.B.B_mem).reindex
        (fun | 0 => 0 | _ => 2)))
  let E := ZFSet.pairSep R I (millerP N)
  have hm : E ∈ N := pairSep_mem hr hi millerP_mem
  have hv (c) (hc : c ∈ I) : ZFSet.pair c (val K (apply c a.α)) ∈ E := by
    obtain ⟨hcm, ha, hg⟩ := h c hc
    have ht := mem_millerP.mpr (a.eval_tree hK hcm ha hg)
    have hx := a.entry_name hcm ha
    exact ZFSet.mem_pairSep.mpr ⟨c, hc, _, ht, rfl, _, hx,
      pair_apply_mem ((mem_csIterP a.S a.top).mp hcm).2.1 ha, hx, a.B.B_names _ hx, rfl⟩
  have hf : ZFSet.IsFunc I (millerP N) E := by
    refine ⟨fun y hy ↦ ?_, fun c hc ↦ ⟨_, hv c hc, fun v he ↦ ?_⟩⟩
    · obtain ⟨c, hc, v, hv, rfl, _⟩ := ZFSet.mem_pairSep.mp hy
      exact ZFSet.pair_mem_prod.mpr ⟨hc, hv⟩
    · obtain ⟨c', _, v', _, heq, σ, _, hσ, _, _, he⟩ := ZFSet.mem_pairSep.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rw [apply_eq_of_mem ((mem_csIterP a.S a.top).mp (h c hc).1).2.1 hσ]
      exact he.symm
  exact ⟨E, hm, hf, fun c hc ↦ apply_eq_of_mem (isFunction_of_isFunc hf) (hv c hc)⟩

end TopologyByExample.Forcing.MillerApprox
