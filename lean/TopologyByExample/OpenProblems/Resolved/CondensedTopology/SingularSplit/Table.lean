/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ArrayStep
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Closure
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A symmetric successor step for any seed table

Each label gets the least symmetric family of promises extending its
seeds. The whole table has a name, and its product is a ccc iterand
which admits the lifted action on the two-step forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Promises

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (A : Symmetries P)
  {I B i : ZFSet.{u}}

theorem def_generated : Definable2 M.carrier fun b c ↦ c = generated A b := by
  have hP := P.P_mem
  have hc := A.mem
  have hw : ZFSet.omega ∈ M.carrier := omega_mem
  have ht := pool_mem P
  have hb := bound_mem P
  have hd : Definable2 M.carrier (Closed A) := by
    unfold Closed
    zfdef [def_union M.carrier, Translate.def_rel P, def_tail A, definable_le P]
  have he : Definable2 M.carrier fun b c ↦ ∀ z ∈ M.carrier, z ∈ c ↔
      z ∈ bound P ∧ ∀ C ∈ M.carrier, Closed A b C → z ∈ C := by zfdef [hd]
  refine he.of_iff fun ρ hρ ↦ ?_
  exact (forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_sep.symm).trans
    (eq_iff_forall_mem (hρ 1) (generated_mem A (hρ 0))).symm

/-- One ground name holds all the generated promise families. -/
theorem exists_table (hI : I ∈ M.carrier) (hB : B ∈ M.carrier) :
    ∃ T : P.Name, ∀ G, ∀ hg : IsGeneric P G, ∀ z, z ∈ T.eval hg ↔
      ∃ i ∈ I, z = ZFSet.pair i (val G (generated A (apply B i))) := by
  let R (i z : ZFSet.{u}) := ∃ a ∈ M.carrier, a = check P.one i ∧ ∃ b ∈ M.carrier,
    b = generated A (apply B i) ∧ ∃ c ∈ M.carrier, c = opairName P.one a b ∧ z = ZFSet.pair c P.one
  have ho := P.one_mem
  have hd : Definable2 M.carrier R := by
    unfold R
    zfdef [definable2_check ho, def_generated A, definable3_opairName ho]
  let c (i : ZFSet.{u}) := opairName P.one (check P.one i) (generated A (apply B i))
  have hR (i) (hi : i ∈ I) : ∃! z, z ∈ M.carrier ∧ R i z := by
    have ha := check_mem ho (trans hI hi)
    have hb := generated_mem A (apply_mem hB (trans hI hi))
    have hc := opairName_mem ho ha hb
    refine ⟨_, ⟨pair_mem hc ho, _, ha, rfl, _, hb, rfl, _, hc, rfl, rfl⟩, ?_⟩
    rintro _ ⟨_, _, _, rfl, _, _, rfl, _, _, rfl, rfl⟩
    rfl
  obtain ⟨t, ht, he⟩ := replacement_of_definable hd hI hR
  have hm (z) : z ∈ t ↔ ∃ i ∈ I, z = ZFSet.pair (c i) P.one := by
    rw [he]
    constructor
    · rintro ⟨_, i, hi, _, _, rfl, _, _, rfl, _, _, rfl, rfl⟩
      exact ⟨i, hi, rfl⟩
    rintro ⟨i, hi, rfl⟩
    have ha := check_mem ho (trans hI hi)
    have hb := generated_mem A (apply_mem hB (trans hI hi))
    have hc := opairName_mem ho ha hb
    exact ⟨pair_mem hc ho, i, hi, _, ha, rfl, _, hb, rfl, _, hc, rfl, rfl⟩
  have hn : IsName P.P t := by
    refine isName_iff.2 fun z hz ↦ ?_
    obtain ⟨i, hi, rfl⟩ := (hm _).1 hz
    exact ⟨_, _, rfl, P.one_mem_P,
      isName_opairName P.one_mem_P (isName_check P.one_mem_P _) (generated_name A _)⟩
  refine ⟨⟨t, ht, hn⟩, fun G hg z ↦ ?_⟩
  have hv (i) : val G (c i) = ZFSet.pair i (val G (generated A (apply B i))) := by
    unfold c
    rw [val_opairName hg.one_mem, val_check hg.one_mem]
  constructor
  · intro hz
    obtain ⟨σ, p, hp, _, rfl⟩ := mem_val.1 hz
    obtain ⟨i, hi, h⟩ := (hm _).1 hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
    exact ⟨i, hi, hv i⟩
  rintro ⟨i, hi, rfl⟩
  exact mem_val.2 ⟨c i, P.one, (hm _).2 ⟨i, hi, rfl⟩, hg.one_mem, hv i⟩

/-- The simultaneous product with all promises generated from B. -/
theorem successor (hI : I ∈ M.carrier) (hB : B ∈ M.carrier) :
    ∃ T : P.Name, ∃ Q : ForcedPosetData M P, ∃ D : Symmetries (twoStepPoset M P Q),
      (∀ n, ∀ p ∈ P.P, apply (D.move n).fn (apply (twoStepFstEmbedding M P Q).fn p) =
        apply (twoStepFstEmbedding M P Q).fn (apply (A.move n).fn p)) ∧
      (∀ G, ∀ hg : IsGeneric P G, HasCCC (M.extend P hg).carrier (Q.eval hg)) ∧
      ∀ G, ∀ hg : IsGeneric P G, (∀ i ∈ I,
        apply (T.eval hg) i = val G (generated A (apply B i))) ∧
        ∃ hf : ZFSet.IsFunc I (ran (T.eval hg)) (T.eval hg),
          Q.eval hg = (Factor.inExtension hg hI T hf).product := by
  obtain ⟨T, hv⟩ := exists_table A hI hB
  have hf (G) (hg : IsGeneric P G) : ZFSet.IsFunc I (ran (T.eval hg)) (T.eval hg) := by
    constructor
    · intro z hz
      obtain ⟨i, hi, rfl⟩ := (hv G hg _).1 hz
      exact ZFSet.pair_mem_prod.2 ⟨hi, mem_ran.2 ⟨i, hz⟩⟩
    intro i hi
    refine ⟨_, (hv G hg _).2 ⟨i, hi, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨j, _, hj⟩ := (hv G hg _).1 hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hj
    rfl
  have he (G) (hg : IsGeneric P G) (i) (hi : i ∈ I) :
      apply (T.eval hg) i = val G (generated A (apply B i)) :=
    (pair_mem_iff_apply_eq (hf G hg) hi).1 ((hv G hg _).2 ⟨i, hi, rfl⟩)
  obtain ⟨Q, hQ, hcc, hs⟩ := Factor.exists_iterand hI T fun G hg ↦ ⟨_, hf G hg⟩
  have hstable (n : ℕ) : Successor.Stable Q (A.move n) := by
    refine hs _ fun G hg ↦ ?_
    let e := (A.move n).toCompleteEmbedding
    have hh := e.preimage_isGeneric hg
    change val G (e.mapName T.code) = val G T.code
    rw [e.val_mapName T.isName]
    ext z
    exact (hv _ hh z).trans ((exists_congr fun i ↦ and_congr_right fun _ ↦ by
      have hm := e.val_mapName (G := G) (generated_name A (apply B i))
      change val G ((A.move n).autName _) = _ at hm
      rw [invariant A] at hm
      rw [hm]).trans (hv _ hg z).symm)
  have ha (G) (hg : IsGeneric P G) : Absorbs A G (Q.eval hg) := by
    rw [hQ G hg (hf G hg)]
    refine Factor.array_absorbs A hg hI (T.mem_extend hg) (hf G hg) fun i hi ↦ ?_
    rw [he _ hg _ hi]
    exact closed_tails A hg _
  obtain ⟨D, hd, _⟩ := Successor.exists_action A Q hstable ha
  exact ⟨T, Q, D, hd, hcc, fun G hg ↦ ⟨he G hg, hf G hg, hQ G hg (hf G hg)⟩⟩

assert_standard_axioms successor

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Promises
