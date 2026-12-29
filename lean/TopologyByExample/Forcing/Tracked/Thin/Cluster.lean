/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Thin.Decision
public import TopologyByExample.Forcing.Tracked.Separable
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Cluster points of decisions with prescribed support

Use countable compactness on an exhaustion of a countable support. The
resulting cluster point can be approached by decisions avoiding any fixed
finite set. A single support then suffices near an entire fibre by countable
tightness, the P-ideal property and saturation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Thin

open TransitiveModel ThinSets
open FarRelationRows (fst definable_fst fst_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {X I : ZFSet.{u}}
  {D p q c b : ZFSet.{u}}

variable (S : IsPIdeal V X I)

private theorem exists_limit (hT : T.Good V) (hD : D ∈ V) (hq : q ∈ S.poset.P)
    (hb : b ∈ T.B) (hc : c ∈ I)
    (ht : ∀ f ∈ finSubsetsIn V X, ∃ x ∈ T.X, x ∈ b ∧ Decision S D q c f x) :
    ∃ x ∈ T.X, x ∈ b ∧ Limit T S D q x c := by
  have hP := S.poset.P_mem
  have hL := definable_le S.poset
  have hqV := trans hP hq
  have hbV := trans hT.b_mem hb
  have hcV := trans S.mem hc
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn (finSubsetsIn_mem hcV)
    omega_mem (empty_mem_finSubsetsIn hcV) (isCountableIn_finSubsetsIn hcV (S.countable hc))
  let P (n x : ZFSet.{u}) := x ∈ b ∧ ∃ s ∈ S.poset.P, S.poset.Le s q ∧
    ZFSet.pair s x ∈ D ∧ ∀ i ∈ fst s, i ∉ fst q → i ∈ c ∧ ∀ j ∈ n, i ∉ apply e j
  have hd : Definable2 V P := by
    unfold P
    zfdef [hL, definable_fst] <;> exact fun _ ↦ fst_mem
  obtain ⟨t, htV, htf, hts⟩ := exists_selector_of_definable omega_mem hT.x_mem hd fun n hn ↦ by
    let E := ⋃ j ∈ {j | j ∈ n}, {i | i ∈ apply e j}
    have hsub (j) (hj : j ∈ n) := apply_mem_codomain hef (isOrdinal_omega.isTransitive _ hn hj)
    have hE : E.Finite := (finite_of_mem_omega hn).biUnion fun j hj ↦
      finite_of_mem_finSubsetsIn hcV (hsub j hj)
    obtain ⟨f, hf, heq⟩ := exists_mem_finSubsetsIn S.space hE fun i hi ↦ by
      obtain ⟨j, hj, hi⟩ := Set.mem_iUnion₂.mp hi
      exact S.sub hc (subset_of_mem_finSubsetsIn hcV (hsub _ hj) hi)
    obtain ⟨x, hx, hxb, s, hs, hsq, hsx, ha⟩ := ht f hf
    refine ⟨x, hx, hxb, s, hs, hsq, hsx, fun i hi hn ↦ ?_⟩
    obtain ⟨hic, hin⟩ := ha i hi hn
    exact ⟨hic, fun j hj hij ↦ hin ((heq i).mpr (Set.mem_iUnion₂.mpr ⟨j, hj, hij⟩))⟩
  obtain ⟨x, hx, hcluster⟩ := hT.cluster t htV htf
  refine ⟨x, hx, (hT.clopen b hb).1.2 _ (hT.x_sub hx) ?_, ?_⟩
  · intro U hU hxU
    obtain ⟨m, hm, -, hu⟩ := hcluster U hU hxU _ ZFSet.omega_zero
    exact ⟨_, (hts m hm).1, hu⟩
  intro U hU hxU f hf
  have hf' : c ∩ f ∈ finSubsetsIn V c := mem_finSubsetsIn_of_finite hcV
    ((finite_of_mem_finSubsetsIn S.space hf).subset fun _ hx ↦ zfInter_subset_right hx)
    zfInter_subset_left
  obtain ⟨n, hn, hen⟩ := hes _ hf'
  obtain ⟨m, hm, hnm, hu⟩ := hcluster U hU hxU n hn
  obtain ⟨-, s, hs, hsq, hsx, ha⟩ := hts m hm
  refine ⟨_, apply_mem_codomain htf hm, hu, s, hs, hsq, hsx, fun i hi hn ↦ ?_⟩
  obtain ⟨hic, hh⟩ := ha i hi hn
  have hn := hh n hnm
  rw [apply_eq_of_mem (isFunction_of_isFunc hef) hen] at hn
  exact ⟨hic, fun hif ↦ hn (ZFSet.mem_inter.mpr ⟨hic, hif⟩)⟩

theorem exists_support (hT : T.Good V) (hC : T.Close V) (hp : p ∈ T.R) (hD : D ∈ V)
    (hq : q ∈ S.poset.P) (hl : ∀ s ∈ S.poset.P, T.Reaches S.poset p D s) :
    ∃ β ∈ aleph1In V, ∃ c ∈ I, ∀ x ∈ T.X, T.At p β x → Limit T S D q x c := by
  let Y := ZFSet.sep (fun x ↦ ∃ c ∈ I, Limit T S D q x c) T.X
  have hd := definable_limit S hT.toInternal hD hq
  have hI := S.mem
  have hY : Y ∈ V := sep_mem_of_definable (by zfdef [hd]) hT.x_mem
  have ha : T.Adh Y p := by
    intro b hb hpb
    obtain ⟨c, hc, ht⟩ := exists_tail S hT hp hD hq hl hb hpb
    obtain ⟨x, hx, hxb, hh⟩ := exists_limit S hT hD hq hb hc ht
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, c, hc, hh⟩, hxb⟩
  obtain ⟨d, hm, hs, hc, ha⟩ := Space.tight_of_close hT hC hY ZFSet.sep_subset ha
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable hm hI hd
    fun _ hy ↦ (ZFSet.mem_sep.mp (hs hy)).2
  obtain ⟨c, hc', hu⟩ := S.upper (ran_mem hg) (ran_subset_of_isFunc hgf)
    (isCountableIn_ran hm hc hg hgf)
  obtain ⟨β, hβ, hh⟩ := hT.sat d hm (fun _ hy ↦ ZFSet.sep_subset (hs hy)) hc p hp ha
  refine ⟨β, hβ, c, hc', fun x hx hax U hU hxU ↦ ?_⟩
  obtain ⟨y, hy, hyU⟩ := hh x hx hax U hU hxU
  exact (hgs y hy).mono (hu _ (apply_mem_ran_of_isFunc hgf hy)) U hU hyU

end TopologyByExample.Forcing.Tracked.Thin
