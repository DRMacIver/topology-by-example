/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.LimitMap
public import TopologyByExample.Forcing.Internal.Relations

/-!
# From definable prefix embeddings to an internal table

One may give a family of complete embeddings indexed by the proper
cuts and a common definition of their graphs. The boundedness of the
condition sets suffices to collect them in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LimitMap

open TransitiveModel CapturePatterns

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
  {i δ f g : ZFSet.{u}} {K : C.Iter f δ} {L : C.Iter g δ}
  (hi : i ∈ δ)
  (e : ∀ j, ∀ hj : j ∈ δ, i ⊆ j →
    CompleteEmbedding (K.stage j hj).poset (L.stage j hj).poset)
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable3 V R)
  (he : ∀ j, ∀ hj : j ∈ δ, ∀ hij : i ⊆ j, ∀ p ∈ C.pool j, ∀ q ∈ C.reservoir,
    R j p q ↔ apply (e j hj hij).fn p = q)

include hi hd he in
/-- The graphs have a single ground-model code whenever the evaluation
relation has a uniform ground-model definition. -/
theorem exists_table :
    ∃ book ∈ V, ∀ j, ∀ hj : j ∈ δ, ∀ hij : i ⊆ j, (e j hj hij).fn = apply book j := by
  let J := ZFSet.sep (fun j ↦ i ⊆ j) δ
  have hi' := trans K.mem hi
  have hJ : J ∈ V := sep_mem_of_definable (by zfdef) K.mem
  let stage (j) (hj : j ∈ J) := e j (ZFSet.mem_sep.mp hj).1 (ZFSet.mem_sep.mp hj).2
  have sub : ∀ j, ∀ hj : j ∈ J, (stage j hj).fn ⊆ ZFSet.prod C.reservoir C.reservoir := by
    intro j hj z hz
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp ((stage j hj).isFunc.1 hz)
    change p ∈ C.pool j at hp
    change q ∈ C.pool j at hq
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.sep_subset hp, ZFSet.sep_subset hq⟩
  have hr : Definable3 V (fun j p q ↦ p ∈ C.pool j ∧ R j p q) := by
    zfdef [C.pool_def, C.pool_internal, hd]
  have graph : ∀ j, ∀ hj : j ∈ J, ∀ p ∈ C.reservoir, ∀ q ∈ C.reservoir,
      ZFSet.pair p q ∈ (stage j hj).fn ↔ p ∈ C.pool j ∧ R j p q := by
    intro j hj p _ q hq
    have h := he j (ZFSet.mem_sep.mp hj).1 (ZFSet.mem_sep.mp hj).2 p
    have hf := (stage j hj).isFunc
    constructor
    · intro hpq
      have hp := (ZFSet.pair_mem_prod.mp (hf.1 hpq)).1
      exact ⟨hp, (h hp q hq).mpr (apply_eq_of_mem (isFunction_of_isFunc hf) hpq)⟩
    rintro ⟨hp, hr⟩
    obtain ⟨a, ha, -⟩ := hf.2 _ hp
    have eq := (apply_eq_of_mem (isFunction_of_isFunc hf) ha).symm.trans ((h hp q hq).mp hr)
    exact eq ▸ ha
  obtain ⟨book, hb, hv⟩ := exists_relation_table hJ C.reservoir_mem C.reservoir_mem
    (fun j hj ↦ (stage j hj).fn) (fun _ hj ↦ (stage _ hj).fn_mem) sub hr graph
  exact ⟨book, hb, fun _ hj hij ↦ (hv _ (ZFSet.mem_sep.mpr ⟨hj, hij⟩)).symm⟩

/-- Construct the gluing data directly from uniformly definable prefix maps.
Neither a table nor an embedding at the limit has to be supplied. -/
def ofFamily (hl : ∀ j ∈ δ, insert j j ∈ δ)
    (cut : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ hk : k ∈ δ, ∀ hij : i ⊆ j, ∀ hjk : j ⊆ k,
      ∀ p ∈ C.pool k, restrict (apply (e k hk (fun _ ha ↦ hjk (hij ha))).fn p) j =
        apply (e j hj hij).fn (restrict p j))
    (letter : ∀ j, ∀ hj : j ∈ δ, ∀ hij : i ⊆ j, ∀ p ∈ C.pool j, ∀ k ∉ i, ∀ n,
      ZFSet.pair k n ∈ guide (apply (e j hj hij).fn p) C.indices ↔
        ZFSet.pair k n ∈ guide p C.indices) :
    LimitMap K L i where
  first := hi
  limit := hl
  book := (exists_table (K := K) (L := L) hi e hd he).choose
  mem := (exists_table (K := K) (L := L) hi e hd he).choose_spec.1
  stage := e
  graph := (exists_table (K := K) (L := L) hi e hd he).choose_spec.2
  cut := by
    intro j hj k hk hij hjk p hp
    have h := (exists_table (K := K) (L := L) hi e hd he).choose_spec.2
    rw [← h _ hk (fun _ ha ↦ hjk (hij ha)), ← h _ hj hij]
    exact cut j hj k hk hij hjk p hp
  letter := by
    intro j hj hij p hp k hk n
    rw [← (exists_table (K := K) (L := L) hi e hd he).choose_spec.2 _ hj hij]
    exact letter j hj hij p hp k hk n

end TopologyByExample.Forcing.CaptureIteration.Plan.LimitMap
