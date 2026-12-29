/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Embeds
public import TopologyByExample.Forcing.PnRows.SouslinCode
import TopologyByExample.Forcing.CoveredNodes.Delta
import TopologyByExample.Forcing.RandomSouslin.Unrelated

/-!
# A common forest from a common thin relation

Keep only edges ending at vertices whose predecessors are ordered as
in a tree. This is inherited by the predecessors themselves. An uncountable
chain in the resulting forest would be bounded in the original relation.
A branch embedding preserves the tree condition on predecessors, so all
the tree orders in the family still embed into the forest.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeTower

open TransitiveModel FreeBranches FreePoset CoherentTree

/-- Every predecessor has as its own predecessors exactly the earlier ones. -/
def OrderedBelow (W U y : ZFSet.{u}) : Prop :=
  ∀ x ∈ W, ∀ z ∈ W, x ∈ z → ZFSet.pair z y ∈ U →
    (ZFSet.pair x z ∈ U ↔ ZFSet.pair x y ∈ U)

/-- Retain the incoming edges where the tree condition holds. -/
def prune (W U : ZFSet.{u}) :=
  ZFSet.pairSep (fun x y ↦ ZFSet.pair x y ∈ U ∧ OrderedBelow W U y) W W

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W S U e y : ZFSet.{u}}

theorem prune_mem (hw : W ∈ V) (hu : U ∈ V) : prune W U ∈ V :=
  pairSep_mem (by unfold OrderedBelow; zfdef) hw hw

theorem prune_sub : prune W U ⊆ ZFSet.prod W W := by
  intro z hz
  obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

local notation "O" => aleph1In V

private theorem OrderedBelow.down (hy : OrderedBelow O U y) (hu : Thin V U)
    {z : ZFSet.{u}} (hz : z ∈ O) (hzy : ZFSet.pair z y ∈ U) : OrderedBelow O U z := by
  intro x hx w hw hxw hwz
  have hwz' := hu.lt _ _ hwz
  have hwy := (hy w hw z hz hwz' hzy).mp hwz
  exact (hy x hx w hw hxw hwy).trans
    (hy x hx z hz ((isOrdinal_aleph1In.mem hz).isTransitive _ hwz' hxw) hzy).symm

theorem prune_tree (hu : Thin V U) : IndexTree V O (prune O U) := by
  refine ⟨fun p hp ↦ ?_, fun x hx z hz y hy hxz hzy ↦ ?_, fun x hx z hz y _ hxy hzy ↦ ?_,
    fun A ha hs h ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, rfl, he, -⟩ := ZFSet.mem_pairSep.mp hp
    exact ⟨_, hx, _, hy, rfl, hu.lt _ _ he⟩
  · obtain ⟨-, -, hxz, -⟩ := pair_mem_pairSep.mp hxz
    obtain ⟨-, -, hzy, ho⟩ := pair_mem_pairSep.mp hzy
    exact pair_mem_pairSep.mpr ⟨hx, hy, (ho x hx z hz (hu.lt _ _ hxz) hzy).mp hxz, ho⟩
  · obtain ⟨-, -, hxy, ho⟩ := pair_mem_pairSep.mp hxy
    obtain ⟨-, -, hzy, -⟩ := pair_mem_pairSep.mp hzy
    rcases (isOrdinal_aleph1In.mem hx).mem_trichotomous (isOrdinal_aleph1In.mem hz) with
      h | h | h
    · exact .inr (.inl (pair_mem_pairSep.mpr
        ⟨hx, hz, (ho x hx z hz h hzy).mpr hxy, ho.down hu hz hzy⟩))
    · exact .inl h
    exact .inr (.inr (pair_mem_pairSep.mpr
      ⟨hz, hx, (ho z hz x hx h hxy).mpr hzy, ho.down hu hx hxy⟩))
  by_contra hn
  have hc := PnRows.isCofinal_of_uncountable ha (fun _ h ↦ hs _ h) hn
  refine hn (hu.bounded A ha (fun _ h ↦ hs _ h) fun c hc' hf ↦ ?_)
  obtain ⟨hs', hf'⟩ := (finitePartIn_iff hc').mp hf
  obtain ⟨δ, hδ, hb⟩ := exists_bound_finset (M := V) hf'.toFinset id fun i hi ↦
    hs _ (hs' (hf'.mem_toFinset.mp hi))
  obtain ⟨y, hy, hδy⟩ := hc _ hδ
  refine ⟨_, hs y hy, fun x hx ↦ ?_⟩
  have hxy : x ∈ y := hb _ (hs y hy) hδy x (hf'.mem_toFinset.mpr hx)
  exact ⟨hxy, (pair_mem_pairSep.mp (h x (hs' hx) y hy hxy)).2.2.1⟩

private theorem reflects (h : Embeds V S e U) {α β x z : ZFSet.{u}}
    (ha : ZFSet.pair α x ∈ e) (hb : ZFSet.pair β z ∈ e) (hxz : x ∈ z) : α ∈ β := by
  have hα := (ZFSet.pair_mem_prod.mp (h.sub ha)).1
  have hβ := (ZFSet.pair_mem_prod.mp (h.sub hb)).1
  rcases (isOrdinal_aleph1In.mem hα).mem_trichotomous (isOrdinal_aleph1In.mem hβ) with
    h' | rfl | h'
  · exact h'
  · exact (ZFSet.mem_irrefl _ (h.func.2 _ _ _ ha hb ▸ hxz : z ∈ z)).elim
  exact (ZFSet.mem_asymm hxz (h.step hb ha h').1).elim

private theorem ordered_image (h : Embeds V S e U) (hs : Thin V S)
    (ho : ∀ γ ∈ O, OrderedBelow O S γ) {γ : ZFSet.{u}} (hy : ZFSet.pair γ y ∈ e) :
    OrderedBelow O U y := by
  intro x hx z hz hxz hzy
  obtain ⟨hγ, hy'⟩ := ZFSet.pair_mem_prod.mp (h.sub hy)
  obtain ⟨β, hβ, hb, hbc⟩ := h.pull _ hγ _ hy' _ hz hy hzy
  constructor
  · intro hxz'
    obtain ⟨α, hα, ha, hab⟩ := h.pull _ hβ _ hz _ hx hb hxz'
    have hac := (ho γ hγ α hα β hβ (hs.lt _ _ hab) hbc).mp hab
    exact (h.step ha hy (hs.lt _ _ hac)).2 hac
  intro hxy
  obtain ⟨α, hα, ha, hac⟩ := h.pull _ hγ _ hy' _ hx hy hxy
  have hab := reflects h ha hb hxz
  exact (h.step ha hb hab).2 ((ho γ hγ α hα β hβ hab hbc).mpr hac)

/-- An embedding of a thin tree order remains an embedding after pruning. -/
theorem embeds_prune (h : Embeds V S e U) (hs : Thin V S)
    (ho : ∀ γ ∈ O, OrderedBelow O S γ) : Embeds V S e (prune O U) := by
  refine ⟨h.sub, h.func, fun ha hb hab ↦ ?_, fun β hβ y hy x hx he hxy ↦
    h.pull _ hβ _ hy _ hx he (pair_mem_pairSep.mp hxy).2.2.1, fun t ht hf γ hγ ↦ ?_⟩
  · obtain ⟨hl, he⟩ := h.step ha hb hab
    exact ⟨hl, fun h' ↦ pair_mem_pairSep.mpr ⟨(ZFSet.pair_mem_prod.mp (h.sub ha)).2,
      (ZFSet.pair_mem_prod.mp (h.sub hb)).2, he h', ordered_image h hs ho hb⟩⟩
  obtain ⟨β, hb, y, hy, he, hγβ, hγy, hz⟩ := h.above t ht hf γ hγ
  exact ⟨_, hb, _, hy, he, hγβ, hγy, fun x hx hxy ↦ hz x hx (pair_mem_pairSep.mp hxy).2.2.1⟩

end TopologyByExample.Forcing.FreeTower
