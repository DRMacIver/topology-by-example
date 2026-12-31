/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Club.Model

/-!
# Relations for reflection in the marked club forcing

We use the ancestor relation and tables of conditions carrying membership
of an ordinal. The latter can be closed downwards in the forcing order by
a bounded definition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree.Club

open TransitiveModel PPointLimit PartitionTight

/-- The relation of proper ancestry restricted to `κ`. -/
def tree (κ T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ b ∈ κ, ∃ a ∈ b, z = ZFSet.pair a b ∧
    apply T a ⊆ apply T b) (ZFSet.prod κ κ)

/-- A table carrying membership at all stronger conditions. -/
def down (κ P D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p ∈ P, ∃ d ∈ κ, z = ZFSet.pair p d ∧
    ∃ q ∈ P, ZFSet.pair q d ∈ D ∧ ∀ x ∈ q, x ∈ p) (ZFSet.prod P κ)

/-- The condition component of the table is closed downwards. -/
def ClosedDown (P D : ZFSet.{u}) : Prop :=
  ∀ ⦃p q d⦄, p ∈ P → q ∈ P → q ⊆ p → ZFSet.pair q d ∈ D → ZFSet.pair p d ∈ D

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N κ T P D p a b d : ZFSet.{u}}

theorem mem_tree (ho : ZFSet.IsOrdinal κ) (hb : b ∈ κ) :
    ZFSet.pair a b ∈ tree κ T ↔ Below T a b := by
  rw [tree, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, b', -, a', ha, he, hs⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hs⟩
  · exact fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ho.isTransitive _ hb h.1, hb⟩, b, hb,
      a, h.1, rfl, h.2⟩

theorem tree_mem (hκ : κ ∈ V) (hT : T ∈ V) : tree κ T ∈ V :=
  sep_mem_of_definable (by zfdef) (prod_mem hκ hκ)

theorem tree_mem_model (h : Model V θ N) (hκ : κ ∈ N) (ho : ZFSet.IsOrdinal κ)
    (hT : T ∈ N) (ht : Labels κ T) : tree κ T ∈ N := by
  let U := ZFSet.sUnion (ZFSet.sUnion T)
  have hU : U ∈ N := h.sUnion_mem (h.sUnion_mem hT)
  have hne : ∃ x, x ∈ N := ⟨_, hT⟩
  have he : tree κ T = ZFSet.sep (fun z ↦ ∃ b ∈ κ, ∃ a ∈ b, z = ZFSet.pair a b ∧
      ∃ u ∈ U, ∃ v ∈ U, ZFSet.pair a u ∈ T ∧ ZFSet.pair b v ∈ T ∧
        ∀ x ∈ u, x ∈ v) (ZFSet.prod κ κ) := by
    ext z
    rw [tree, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ exists_congr fun b ↦ and_congr_right fun hb ↦
      exists_congr fun a ↦ and_congr_right fun ha ↦ and_congr_right fun _ ↦ ?_
    have hua := pair_apply_mem ht.1 (ht.2.1.symm ▸ ho.isTransitive _ hb ha)
    have hvb := pair_apply_mem ht.1 (ht.2.1.symm ▸ hb)
    constructor
    · exact fun hs ↦ ⟨_, snd_mem_sUnion_sUnion hua, _, snd_mem_sUnion_sUnion hvb,
        hua, hvb, fun _ hx ↦ hs hx⟩
    · rintro ⟨u, -, v, -, hau, hbv, hs⟩
      rw [apply_eq_of_mem ht.1 hau, apply_eq_of_mem ht.1 hbv]
      exact fun _ hx ↦ hs _ hx
  rw [he]
  exact sep_mem_model h (h.prod_mem hκ hκ) (by bdef hne)

theorem mem_down :
    ZFSet.pair p d ∈ down κ P D ↔
      p ∈ P ∧ d ∈ κ ∧ ∃ q ∈ P, ZFSet.pair q d ∈ D ∧ q ⊆ p := by
  rw [down, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, p', hp, d', hd, he, q, hq, hqd, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hd, q, hq, hqd, fun _ hx ↦ h _ hx⟩
  · rintro ⟨hp, hd, q, hq, hqd, h⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hd⟩, p, hp, d, hd, rfl, q, hq, hqd,
      fun _ hx ↦ h hx⟩

theorem down_closed : ClosedDown P (down κ P D) := by
  intro p q d hp _ hqp h
  obtain ⟨-, hd, r, hr, hrd, hrq⟩ := mem_down.mp h
  exact mem_down.mpr ⟨hp, hd, r, hr, hrd, hrq.trans hqp⟩

theorem down_mem_model (h : Model V θ N) (hκ : κ ∈ N) (hP : P ∈ N) (hD : D ∈ N) :
    down κ P D ∈ N := by
  have hne : ∃ x, x ∈ N := ⟨_, hD⟩
  exact sep_mem_model h (h.prod_mem hP hκ) (by bdef hne)

end TopologyByExample.Forcing.MarkedTree.Club
