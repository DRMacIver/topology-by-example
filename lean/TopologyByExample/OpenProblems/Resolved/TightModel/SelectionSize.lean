/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PiecesAt
public import TopologyByExample.OpenProblems.Resolved.TightModel.SpaceStep

/-!
# The size of the space iterand

The actual rows across the levels have an index in ω₁. Tests
are relations on the tree and these rows. A table has a small
graph because its arguments are finite sets of rows.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


open LevelSelection CoherentTree TreePromises

namespace SelectionSize

variable {D : Chart V} (Q : D.Selection) {α g : ZFSet.{u}}

/-- Every input to a table is a finite subset of the common row space. -/
theorem block (ha : α ∈ aleph1In V) :
    D.blocks α ⊆ b3FinSubsetsIn V D.allRows := by
  intro X hx
  obtain ⟨hv, hs, hf⟩ := (mem_b3FinSubsetsIn (D.rows_mem ha)).mp hx
  exact (mem_b3FinSubsetsIn D.allRows_mem).mpr
    ⟨hv, fun _ h ↦ D.to_all ha (hs h), hf⟩

/-- The graph of each actual table is a small subset of one product. -/
theorem table (ha : α ∈ aleph1In V) (hg : g ∈ Q.filters.tables α) :
    g ∈ pieces V (ZFSet.prod (b3FinSubsetsIn V D.allRows)
      (powersetIn V (ZFSet.prod D.T D.allRows))) := by
  have hm := trans (Q.filters.tables_mem (trans aleph1In_mem ha)) hg
  have hf := Q.filters.table_func ha hg
  have hr : Sized V 1 D.allRows := ⟨D.allRows_mem, _, Q.index.graph, Q.index.inj⟩
  have hs := hr.fin.sub (D.blocks_mem (trans aleph1In_mem ha)) (block ha)
  have hu : dom g = D.blocks α := dom_eq_of_isFunc hf
  have hd := graph_size hm (isFunction_of_isFunc hf)
  rw [hu] at hd
  refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn (prod_mem hr.fin.mem
    (powersetIn_mem (prod_mem D.tree hr.mem)))).mpr ⟨hm, fun p hp ↦ ?_⟩, (hs.of_inj hm hd).inj⟩
  obtain ⟨X, hx, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  have hs' := (mem_powersetIn (prod_mem D.tree (D.rows_mem ha))).mp
    (ZFSet.mem_sep.mp ((Q.filters.full ha).sub hF)).1
  refine ZFSet.pair_mem_prod.mpr ⟨block ha hx, (mem_powersetIn (prod_mem D.tree hr.mem)).mpr
    ⟨hs'.1, fun y hy ↦ ?_⟩⟩
  obtain ⟨t, ht, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hs'.2 hy)
  exact ZFSet.pair_mem_prod.mpr ⟨ht, D.to_all ha hz⟩

/-- All tagged arrays and their finite lists fit in the length of the iteration. -/
theorem bound (hb : PowBound V) : HasInjectionIn V Q.poset.P (aleph2In V) := by
  have ht : Sized V 1 D.T := ⟨D.tree, (souslinTree_empty_and_inj D.tree D.souslin).2⟩
  have hr : Sized V 1 D.allRows := ⟨D.allRows_mem, _, Q.index.graph, Q.index.inj⟩
  have ho := Sized.initial V 1
  have hc := (ho.prod (hr.prod ht)).sub D.cards_mem D.cards_sub
  have hs : Sized V 2 Q.filters.stock := by
    have hp := (hr.fin.up.prod ((ht.prod hr).power hb)).parts hb
    refine (ho.up.prod hp).sub Q.filters.stock_mem fun x hx ↦ ?_
    obtain ⟨a, ha, g, hg, rfl⟩ := Q.filters.mem_stock.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, table Q ha hg⟩
  have ha : Sized V 2 Q.data.raw := (hc.up.prod hs).sequences hb
  have hx : Sized V 2 Q.deck.X :=
    ((Sized.tag 2 Q.mem).prod ha).sub (Q.data.tokens_mem Q.mem) (by
      change Q.data.tokens Q.tag ⊆ Q.data.tagged Q.tag
      exact ZFSet.sep_subset)
  exact (hx.fin.sub Q.poset.P_mem (by
    change Q.deck.lists ⊆ b3FinSubsetsIn V Q.deck.X
    exact ZFSet.sep_subset)).inj

end SelectionSize

end TopologyByExample.Forcing.TightIteration
