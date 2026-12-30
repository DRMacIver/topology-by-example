/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.ReadModel
public import TopologyByExample.Forcing.LaverBlocks.Codes
public import TopologyByExample.Forcing.LaverHitting.Elementary
import all TopologyByExample.Forcing.LaverHitting.Elementary

/-!
# A pure decision for a block test

For each possible block in a test, consider the trees forcing its code to be in
the test. Membership in the relation of pure decisions is absolute for the elementary
submodel. The rank induction turns these decisions into a tree supported on the
submodel and forcing a hit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel IndexedRows PPointLimit LaverHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N T D L C H s : ZFSet.{u}}

/-- The pure decisions in a table for the given tree and coding. -/
private theorem leaves (M : Model V θ N)
    (hP : (laverPoset V).P ∈ N) (hle : (laverPoset V).le ∈ N)
    (ht : T ∈ N) (hd : D ∈ N) (hc : C ∈ N) (hl : L ∈ N) :
    ∃ U ∈ N, ∀ t ∈ T, ∀ b ∈ D, ZFSet.pair t b ∈ U ↔
      ∃ i ∈ ZFSet.omega, ZFSet.pair b i ∈ C ∧
        LaverHasColor V T (column (laverPoset V) L i) t := by
  let Q := laverPoset V
  let R (t b) := ∃ i ∈ ZFSet.omega, ZFSet.pair b i ∈ C ∧ LaverHasColor V T (column Q L i) t
  let U := ZFSet.pairSep R T D
  have hw := M.omega_mem hd
  refine ⟨U, ?_, fun _ hu _ hb ↦ pair_mem_pairSep.trans
    ⟨And.right ∘ And.right, fun h ↦ ⟨hu, hb, h⟩⟩⟩
  obtain ⟨P, hp, he⟩ := Context.color_formula (M := V) (T := T) (D := L)
  let f : ℕ → ℕ := fun | 0 => 0 | 1 => 2 | 2 => 4 | n + 3 => n + 7
  let params := [T, D, C, L, ZFSet.omega, Q.P, Q.le]
  have hf (z t b i) : envCons i (envCons b (envCons t (envCons z (envOfList params)))) ∘ f =
      envCons i (envOfList [t, T, L, ZFSet.omega, Q.P, Q.le]) := by
    funext j
    rcases j with _ | _ | _ | _ | _ | _ | _ | j <;> rfl
  have eq : U = ZFSet.sep (fun z ↦ ∃ t ∈ T, ∃ b ∈ D, z = ZFSet.pair t b ∧ R t b)
      (ZFSet.prod T D) := by
    ext z
    rw [ZFSet.mem_sep]
    refine ⟨fun hz ↦ ?_, fun hz ↦ ZFSet.mem_pairSep.mpr hz.2⟩
    obtain ⟨t, ht, b, hb, rfl, hr⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩, t, ht, b, hb, rfl, hr⟩
  rw [eq]
  refine M.sep (M.prod_mem ht hd)
    (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 6).and (hp.reindex f))))))
    params (by
      simp only [params, List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl) <;> assumption) ?_
  intro z _
  constructor
  · rintro ⟨t, ht', b, hb, hz, i, hi, hbi, hp'⟩
    exact ⟨t, ht', b, hb, hz, i, hi, hbi, (he i t).mp
      ((congrArg P (hf z t b i)).mp hp')⟩
  rintro ⟨t, ht', b, hb, hz, i, hi, hbi, hp'⟩
  exact ⟨t, ht', b, hb, hz, i, hi, hbi, (congrArg P (hf z t b i)).mpr ((he i t).mpr hp')⟩

/-- Each block test in the submodel has a pure extension forcing a hit. -/
theorem table (M : Model V θ N) (hP : (laverPoset V).P ∈ N) (hle : (laverPoset V).le ∈ N)
    (h : Blocks D) (hc : IsInjection D ZFSet.omega C)
    (hD : D ∈ N) (hC : C ∈ N) (hh : H ∈ V)
    (hit : Hits N D (decode D C H)) (hj : Joins D (decode D C H))
    (hl : L ∈ N) (htab : SetTable ZFSet.omega (laverPoset V) (rows D C) L)
    (ht : T ∈ N) (hT : IsLaverTree V T) (hs : IsLaverStem T s) :
    Good V (ready V N (choices (laverPoset V) L H)) T s := by
  have hm : Context V θ N := ⟨M.mem, M.regular, M.omega, M.elem, hP, hle⟩
  have hr := ready_mem M.elem.1 (choices_mem (laverPoset V) (M.trans hl) hh)
  obtain ⟨U, hu, he⟩ := leaves M hP hle ht hD hC hl
  refine read_in_model M hT hs h ht hD hu hit hj ?_ ?_ (fun _ hv ↦ Good.of_succ hT hr hv)
  · intro S hST m hw
    obtain ⟨i, hi, hmi, A, ha, hAS, hai⟩ := htab S hST.mem_left m hw
    obtain ⟨-, -, b, hb, hbi, hi'⟩ := mem_rows.mp hmi
    obtain ⟨hA, hS, hsub⟩ := laverPoset_le_iff.mp hAS
    obtain ⟨t, htt⟩ := hA.2.2.2
    have hst := hsub htt.1
    have h' := hAS.trans hST
    refine ⟨t, hst, htt.subset_of_tree_subset hT.2.1 (laverPoset_le_iff.mp h').2.2 hs,
      b, hb, hi', (he t ((laverPoset_le_iff.mp hST).2.2 hst) b hb).mpr
        ⟨i, hi, hbi, A, h', htt, fun q hq ↦ ?_⟩⟩
    exact ⟨A, ZFSet.mem_sep.mpr ⟨ha, hai⟩, ForcingPoset.Compat.of_le hq⟩
  intro t ht' b hb hH hu'
  obtain ⟨i, hi, hbi, hp⟩ := (he t ht' b hb).mp hu'
  have hhi := code_in hc hH hbi
  obtain ⟨S, hSN, hS, hs', hq⟩ := hm.color_witness ht (hm.node_mem hT ht ht') hl hi hp
  refine ⟨S, hS, hs', Supported.of_mem (ZFSet.mem_sep.mpr ⟨hSN, fun R hr' ↦ ?_⟩)⟩
  obtain ⟨a, ha, hc'⟩ := hq R hr'
  exact ⟨a, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp ha).1, i, hhi,
    (ZFSet.mem_sep.mp ha).2⟩, hc'⟩

end TopologyByExample.Forcing.LaverBlocks
