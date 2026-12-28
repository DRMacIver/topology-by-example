/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Requests
import TopologyByExample.Forcing.Definability.Choice

/-!
# A ground table of stage choices

The table can be chosen before constructing the iteration. Every request
with a solution using earlier names is answered, and every answer belongs
to the corresponding transitive bound. The proof uses ordinary choice on
a set after recursion on the bounds.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R : ZFSet.{u} → ZFSet.{u} → Prop}
  {κ α x y f : ZFSet.{u}}

/-- The transitive bound at a given stage. -/
def level (κ : ZFSet.{u}) (hR : Definable2 V R) (α : ZFSet.{u}) :=
  wfRec (grow κ hR) α

/-- The bound at each index in the model is itself in the model. -/
theorem level_mem (hk : κ ∈ V) (hR : Definable2 V R) (ha : α ∈ V) : level κ hR α ∈ V :=
  wfRec_mem (grow_mem hk hR) (def_grow hk hR) ha

/-- Every element of an object already bounded at this level is bounded there. -/
theorem level_trans (κ : ZFSet.{u}) (hR : Definable2 V R) (α : ZFSet.{u}) :
    (level κ hR α).IsTransitive := by
  rw [level, wfRec_eq]
  exact isTransitive_tc _

/-- The choice function is partial. It answers exactly the requests with possible inputs
and a solution, always by a least-rank witness. -/
structure Table (κ : ZFSet.{u}) (hR : Definable2 V R) where
  /-- The graph of the choices. -/
  graph : ZFSet.{u}
  /-- It belongs to the ground model. -/
  mem : graph ∈ V
  /-- It is single valued. -/
  func : IsFunction graph
  /-- Every chosen value has the required property and least rank. -/
  spec : ∀ x y, ZFSet.pair x y ∈ graph → Least V R x y
  /-- Every possible request with a solution receives a value. -/
  domain : ∀ x ∈ inputs V κ (wfRecGraph (grow κ hR) κ), (∃ y ∈ V, R x y) → x ∈ dom graph

/-- One set-sized choice after constructing the bounds suffices. -/
theorem exists_table (hk : κ ∈ V) (hR : Definable2 V R) : Nonempty (Table κ hR) := by
  let D := inputs V κ (wfRecGraph (grow κ hR) κ)
  have hd : D ∈ V := inputs_mem hk (wfRecGraph_mem (grow_mem hk hR) (def_grow hk hR) hk)
  let E := ZFSet.sep (fun x ↦ ∃ y ∈ V, R x y) D
  have he : E ∈ V := sep_mem_of_definable (by zfdef [hR]) hd
  obtain ⟨f, hf, hff, hs⟩ := exists_selector_of_definable he (pool_mem hR hd)
    (definable_least hR) fun x hx ↦ by
      obtain ⟨hx', h⟩ := ZFSet.mem_sep.mp hx
      obtain ⟨y, hy, hl⟩ := exists_least h
      exact ⟨_, (mem_pool hR hd hy).mpr ⟨x, hx', hl⟩, hl⟩
  refine ⟨f, hf, isFunction_of_isFunc hff, fun x y h ↦ ?_, fun x hx h ↦ ?_⟩
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hff) h]
    exact hs _ (ZFSet.pair_mem_prod.mp (hff.1 h)).1
  rw [dom_eq_of_isFunc hff]
  exact ZFSet.mem_sep.mpr ⟨hx, h⟩

/-- A request using only names at earlier levels belongs to the smaller domain. -/
theorem input_of_bounded (hk : κ ∈ V) (hR : Definable2 V R) (ha : α ∈ κ)
    {P L : ZFSet.{u}} (hp : P ∈ V) (hl : L ∈ V) (hs : L ⊆ ZFSet.prod P P)
    (hb : ∀ p ∈ P, ∀ z ∈ p, ∃ i ∈ α, ∃ t ∈ level κ hR i, z = ZFSet.pair i t)
    (ho : ZFSet.IsOrdinal κ) :
    request α P L ∈ inputs V κ (wfRecGraph (grow κ hR) α) := by
  have hr := wfRecGraph_mem (grow_mem hk hR) (def_grow hk hR) (trans hk ha)
  refine (mem_inputs hk hr).mpr ⟨α, ha, P, hp, L, hl, rfl, ?_, fun z hz ↦ ?_⟩
  · intro p h z hz
    obtain ⟨i, hi, t, ht, rfl⟩ := hb p h z hz
    have hiv := trans (trans hk ha) hi
    have hm := level_mem hk hR hiv
    exact ⟨i, ho.isTransitive _ ha hi, _, trans hm ht, rfl, i, hiv, _, hm,
      mem_wfRecGraph.mpr ⟨i, hi, rfl⟩, ht⟩
  exact ZFSet.mem_prod.mp (hs hz)

/-- Earlier requests are included in the final domain. -/
theorem inputs_mono (hk : κ ∈ V) (hR : Definable2 V R) (ha : α ∈ κ)
    (ho : ZFSet.IsOrdinal κ) :
    inputs V κ (wfRecGraph (grow κ hR) α) ⊆ inputs V κ (wfRecGraph (grow κ hR) κ) := by
  intro x hx
  have hgraph {a} (h : a ∈ V) := wfRecGraph_mem (grow_mem hk hR) (def_grow hk hR) h
  obtain ⟨β, hβ, P, hp, L, hl, rfl, hs, hu⟩ :=
    (mem_inputs hk (hgraph (trans hk ha))).mp hx
  refine (mem_inputs hk (hgraph hk)).mpr ⟨β, hβ, P, hp, L, hl, rfl, ?_, hu⟩
  intro p h z hz
  obtain ⟨i, hi, t, ht, hz', j, hj, U, hm, hr, htu⟩ := hs p h z hz
  obtain ⟨s, hs, he⟩ := mem_wfRecGraph.mp hr
  exact ⟨_, hi, _, ht, hz', _, hj, _, hm, mem_wfRecGraph.mpr
    ⟨s, ho.isTransitive _ ha hs, he⟩, htu⟩

/-- The chosen response belongs to the earlier transitive bound as soon as the request
uses only the corresponding earlier names. -/
theorem Table.bounded {hR : Definable2 V R} (d : Table κ hR) (hk : κ ∈ V)
    (ha : α ∈ κ) (hx : x ∈ inputs V κ (wfRecGraph (grow κ hR) α))
    (hy : ZFSet.pair x y ∈ d.graph) : y ∈ level κ hR α := by
  have hr := wfRecGraph_mem (grow_mem hk hR) (def_grow hk hR) (trans hk ha)
  have hym := trans (ran_mem d.mem) (mem_ran.mpr ⟨x, hy⟩)
  rw [level, wfRec_eq]
  exact subset_tc _ ((mem_pool hR (inputs_mem hk hr) hym).mpr ⟨x, hx, d.spec x y hy⟩)

end TopologyByExample.Forcing.StageChoice
