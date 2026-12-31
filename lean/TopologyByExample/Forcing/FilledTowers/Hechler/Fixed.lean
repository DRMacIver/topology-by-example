/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Stage
public import TopologyByExample.Forcing.FreeHechler.Submodel
import TopologyByExample.Forcing.Definability.PurePairs
import TopologyByExample.Forcing.Model.Elements

/-!
# Paired filters agree on the elementary submodel

A tower code in the submodel has finitely many promises, and agreement on earlier conditions
in the submodel suffices to evaluate their names. Hechler bounds use only countably many
conditions and those too belong to the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.WithHechler

open TransitiveModel Hechler Book Tower

variable {M : CTM.{u}} {B : Book M} {D : MixedTower.Code.{u}} {A J α β i K θ : ZFSet.{u}}
  {G H : Set ZFSet.{u}} (h : WithHechler D B A) (k : B.Submodel A θ K)
  (hA : A ∈ K) (hE : D.E ∈ K) (hX : ZFSet.sUnion D.X ∈ K) (hJ : ∀ β ∈ K, β ∉ J)

include k hA hE hX hJ

/-- The local fixed point argument uses only the listings and membership of the
stage and code in the submodel. -/
theorem fixed (ok : D.Ok M.carrier) (ha : Listing M.carrier A)
    (hβ : β ∈ aleph2In M.carrier) (hk : β ∈ K) (hki : i ∈ K)
    (hi : i ∈ aleph1In M.carrier) (hg : IsGeneric (B.poset (B.index_lt hβ)) G)
    (hh : IsGeneric (B.poset (B.index_lt hβ)) H) (he : ∀ p ∈ K, p ∈ G ↔ p ∈ H) :
    Pair D B A J β G H i i := by
  unfold Pair
  split_ifs with ht ho
  · have hp : D.pr β i ∈ K := k.sep (pair_pair_mem 1 2 0 3) [β, i, D.E]
      (by simp [hk, hki, hE]) hX fun _ _ ↦ Iff.rfl
    have hs := k.countable_sub hp (isCountableIn_of_isFiniteIn (k.inside hp)
      (isFiniteIn_of_finite (k.inside hp) (ok.finite _ (ok.prom β hβ i hi).1)))
    have eq (ζ ν) (hx : ZFSet.pair ζ ν ∈ D.pr β i) : ev G ν = ev H ν := by
      have hn := (k.unpair (hs hx)).2
      refine Set.ext fun n ↦ ?_
      have hnk := k.omega_sub (zfNat_mem_omega n)
      have hf := k.stage β hk (B.index_lt hβ)
      have hd : ZFSet.sep (fun p ↦ ZFSet.pair (zfNat n) p ∈ ν) (B.poset (B.index_lt hβ)).P ∈ K :=
        k.sep (PureDelta0.pair_mem 1 0 2) [zfNat n, ν] (by simp [hn, hnk]) hf.points
          fun _ _ ↦ Iff.rfl
      have e := k.hits hk (B.index_lt hβ) hg hh he hd
      constructor
      · rintro ⟨p, hp, hx⟩
        obtain ⟨q, hq, hq'⟩ := e.mp ⟨p, hp, ZFSet.mem_sep.mpr ⟨hg.subset hp, hx⟩⟩
        exact ⟨q, hq, (ZFSet.mem_sep.mp hq').2⟩
      rintro ⟨p, hp, hx⟩
      obtain ⟨q, hq, hq'⟩ := e.mpr ⟨p, hp, ZFSet.mem_sep.mpr ⟨hh.subset hp, hx⟩⟩
      exact ⟨q, hq, (ZFSet.mem_sep.mp hq').2⟩
    exact ⟨rfl, fun ζ ν hx ↦ ⟨ν, hx, eq ζ ν hx⟩, fun ζ ν hx ↦ ⟨ν, hx, (eq ζ ν hx).symm⟩⟩
  · exact Coin.Match.refl (hJ β hk) i
  have hl := k.lookup (k.lookup hA hk) hki
  obtain ⟨s, -, ν, hn, hν⟩ := ha.total β hβ i hi
  rw [hν] at hl
  have hm := ((mem_cntSubsetsIn (prod_mem (fsDomain_mem (trans aleph2In_mem hβ))
    (prod_mem natSeqs_mem omega_mem))).mp hn).2.2
  have hsub := k.countable_sub (k.unpair hl).2 hm
  have hgr : graph (B.gset β G) ν = graph (B.gset β H) ν := by
    refine ZFSet.ext fun _ ↦ ZFSet.mem_sep.trans (Iff.trans (and_congr_right fun _ ↦ ?_)
      ZFSet.mem_sep.symm)
    exact exists_congr fun p ↦ and_congr_left fun hx ↦
      (mem_gset _ hg).trans ((he p (k.unpair (hsub hx)).1).trans (mem_gset _ hh).symm)
  exact ⟨rfl, by rw [nameAt, hν, FSFrame.pairSnd_pair, readBound, hgr]; rfl⟩

include h

/-- Conditions in the submodel belong to the two filters simultaneously. -/
theorem transfer (hi : B.Index α) (hg : IsGeneric (B.poset hi) G)
    (hh : IsGeneric (B.poset hi) H) (hp : Paired D B A J α G H) : ∀ p ∈ K, p ∈ G ↔ p ∈ H := by
  induction α using ZFSet.inductionOn generalizing G H with
  | _ α ih =>
  have eq (β) (hβ : β ∈ α) (hk : β ∈ K) (i) (hki : i ∈ K ∩ aleph1In M.carrier) :
      i ∈ B.coord G β ↔ i ∈ B.coord H β := by
    have hj := B.index_of_mem hi hβ
    have hs := B.subset_of_mem hi hβ
    have hg' := res_generic hi hj hs hg
    have hh' := res_generic hi hj hs hh
    have he := ih β hβ hj hg' hh' ((paired_res hi hj hs hg hh).mpr fun _ hδ ↦ hp _ (hs hδ))
    obtain ⟨hki, hv⟩ := ZFSet.mem_inter.mp hki
    exact hp β hβ i hv i hv (fixed k hA hE hX hJ h.ok h.list
      (B.index_subset hi hβ) hk hki hv hg' hh' he)
  exact fun p hk ↦ ⟨k.transfer hi hg hh (fun _ hβ hk i hi ↦ (eq _ hβ hk i hi).mp) p hk,
    k.transfer hi hh hg (fun _ hβ hk i hi ↦ (eq _ hβ hk i hi).mpr) p hk⟩

end TopologyByExample.Forcing.MixedTower.WithHechler
