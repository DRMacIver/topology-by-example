/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Step
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Sets to avoid in the order for directed ideals

Suppose we are choosing extensions in a countable submodel. We can require that all
new points avoid any set concentrated on finitely many coordinates and meeting the
points of each condition of the submodel only finitely. Finite unions of such sets can
also be avoided. This applies both to dense sets and to certain sets of simultaneous
masters for shorter chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {U B C x S x' S' F p q D K θ : ZFSet.{u}}

/-- A set of points of `U` to be avoided when adding new points. -/
structure Mask (V : Set ZFSet.{u}) [TransitiveModel V] (U B : ZFSet.{u}) : Prop where
  mem : B ∈ V
  sub : B ⊆ U
  sub_points : B ⊆ RandomTrees.points V
  finite : Set.Finite {I | I ∈ dom B}
  meets : ∀ x S, ZFSet.pair x S ∈ idealConds V → ZFSet.pair x S ∈ U →
    Set.Finite {z | z ∈ x ∧ z ∈ B}

/-- The extension adds no points of `B`. -/
@[expose] def Avoids (q p B : ZFSet.{u}) : Prop :=
  ∃ x' S', q = ZFSet.pair x' S' ∧ ∃ x S, p = ZFSet.pair x S ∧ ∀ z ∈ x', z ∈ B → z ∈ x

theorem avoids_pair : Avoids (ZFSet.pair x' S') (ZFSet.pair x S) B ↔
    ∀ z ∈ x', z ∈ B → z ∈ x := by
  constructor
  · rintro ⟨_, _, h, _, _, h', h₁⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact h₁
  · exact fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩

theorem pureDelta0_avoids (q p B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Avoids (ρ q) (ρ p) (ρ B)) :=
  (.bex_pair q (.bex_pair (p + 2) (.ball 3
    ((PureDelta0.mem 0 (B + 5)).imp (.mem 0 2)))) : PureDelta0 _)

theorem Mask.empty : Mask V U ∅ where
  mem := empty_mem _
  sub := ZFSet.empty_subset _
  sub_points := ZFSet.empty_subset _
  finite := Set.finite_empty.subset fun _ h ↦ by
    obtain ⟨_, h⟩ := mem_dom.mp h
    exact (ZFSet.notMem_empty _ h).elim
  meets _ _ _ _ := Set.finite_empty.subset fun _ h ↦ (ZFSet.notMem_empty _ h.2).elim

theorem Mask.union (h : Mask V U B) (h' : Mask V U C) : Mask V U (B ∪ C) where
  mem := union_mem h.mem h'.mem
  sub := fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (fun t ↦ h.sub t) fun t ↦ h'.sub t
  sub_points :=
    fun _ hx ↦ (ZFSet.mem_union.mp hx).elim (fun t ↦ h.sub_points t) fun t ↦ h'.sub_points t
  finite := (h.finite.union h'.finite).subset fun I hI ↦ by
    obtain ⟨a, ha⟩ := mem_dom.mp hI
    exact (ZFSet.mem_union.mp ha).imp (fun hb ↦ mem_dom.mpr ⟨_, hb⟩) fun hc ↦ mem_dom.mpr ⟨_, hc⟩
  meets x S hp hpU :=
    ((h.meets x S hp hpU).union (h'.meets x S hp hpU)).subset fun _ hx ↦
      (ZFSet.mem_union.mp hx.2).imp (fun hb ↦ ⟨hx.1, hb⟩) fun hc ↦ ⟨hx.1, hc⟩

theorem Mask.dom_subset (h : Mask V U B) : dom B ⊆ goods V := by
  intro I hI
  obtain ⟨a, ha⟩ := mem_dom.mp hI
  exact (ZFSet.pair_mem_prod.mp (h.sub_points ha)).1

theorem definable_mask (hU : U ∈ V) : Definable1 V (Mask V U) := by
  have hP : idealConds V ∈ V := idealConds_mem
  have hX : points V ∈ V := points_mem
  have hG := finSubsetsIn_mem (goods_mem (V := V))
  have hF := finSubsetsIn_mem hX
  have h : Definable1 V (fun B ↦ B ⊆ U ∧ B ⊆ points V ∧ dom B ∈ finSubsetsIn V (goods V) ∧
      ∀ x ∈ V, ∀ S ∈ V, ZFSet.pair x S ∈ idealConds V → ZFSet.pair x S ∈ U →
        x ∩ B ∈ finSubsetsIn V (points V)) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨?_, ?_⟩
  · rintro ⟨hs, hx, hd, hm⟩
    refine ⟨hρ 0, hs, hx, ((mem_finSubsetsIn_iff goods_mem).mp hd).2, fun x S hp hpU ↦ ?_⟩
    obtain ⟨hx, hS⟩ := of_pair_mem (trans hP hp)
    exact ((mem_finSubsetsIn_iff hX).mp (hm _ hx _ hS hp hpU)).2.subset fun z hz ↦
      ZFSet.mem_inter.mpr hz
  · intro h
    refine ⟨h.sub, h.sub_points, (mem_finSubsetsIn_iff goods_mem).mpr ⟨h.dom_subset, h.finite⟩,
      fun x _ S _ hp hpU ↦ (mem_finSubsetsIn_iff hX).mpr ⟨?_, ?_⟩⟩
    · exact fun _ hx ↦ h.sub_points (ZFSet.mem_inter.mp hx).2
    · exact (h.meets x S hp hpU).subset fun _ hx ↦ ZFSet.mem_inter.mp hx

private theorem cond_of_product (hF : F ⊆ goods V) (hFV : F ∈ V)
    {z : ZFSet.{u}} (hz : z ∈ prodIdeal V F) :
    ZFSet.pair z ∅ ∈ idealConds V := by
  obtain ⟨⟨hzV, hzs, hzc⟩, hfit⟩ := (mem_prodIdeal hFV).mp hz
  refine mem_idealConds.mpr ⟨⟨hzV, fun b hb ↦ ?_, hzc⟩,
    ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩, fun I hI ↦ ?_,
    fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  · obtain ⟨I, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hzs hb)
    exact ZFSet.pair_mem_prod.mpr ⟨hF hi, ha⟩
  · by_cases h : I ∈ F
    · exact hfit _ h
    · exact ⟨∅, (mem_goods.mp hI).1.empty_mem, fun _ _ hz ↦
        (h (ZFSet.pair_mem_prod.mp (hzs hz)).1).elim⟩

/-- The reflected extension lemma with an avoidable set of points. -/
theorem Mask.step (hb : Mask V U B) (hK : Model V θ K) (hKU : K ⊆ U)
    (hP : idealConds V ∈ K) (hF : dom B ∈ K)
    (hp : ZFSet.pair x S ∈ idealConds V) (hpK : ZFSet.pair x S ∈ K) (hD : D ∈ K)
    (hd : ∀ Y, ZFSet.pair (dom B) Y ∈ promises V → Holds V x (dom B) Y →
      ∃ x' S', ZFSet.pair x' S' ∈ D ∧ CondLe (ZFSet.pair x' S') (ZFSet.pair x S) ∧
        Holds V x' (dom B) Y) :
    ∃ q ∈ D, q ∈ K ∧ CondLe q (ZFSet.pair x S) ∧ Avoids q (ZFSet.pair x S) B := by
  have hbound (z) (hz : z ∈ prodIdeal V (dom B)) (hzK : z ∈ K) :
      Almost z (points V \ B) := by
    have hzP := cond_of_product hb.dom_subset (hK.trans hF) hz
    have h0 := elemSubmodel_empty_mem hK.mem hK.regular hK.omega hK.elem.2.2 ⟨_, hP⟩
    exact (hb.meets z ∅ hzP (hKU (hK.pair hzK h0))).subset fun a ha ↦
      ⟨ha.1, Classical.byContradiction fun hn ↦ ha.2 (ZFSet.mem_sdiff.mpr
        ⟨(mem_idealConds.mp hzP).1.2.1 ha.1, hn⟩)⟩
  obtain ⟨x', S', hq, hqK, hle, h⟩ := exists_step_of_room hK hP hp hpK hD hd hb.dom_subset
    hb.finite hF hbound
  refine ⟨_, hq, hqK, hle, avoids_pair.mpr fun z hz hzB ↦ ?_⟩
  obtain ⟨I, -, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hb.sub_points hzB)
  exact (h I (mem_dom.mpr ⟨_, hzB⟩) a ha hz).resolve_right fun h ↦ (ZFSet.mem_sdiff.mp h).2 hzB

theorem Mask.dom_mem (hb : Mask V K B) (hK : Model V θ K) (hP : idealConds V ∈ K) :
    dom B ∈ K := by
  refine hK.finite_mem hP hb.finite fun I hI ↦ ?_
  obtain ⟨a, ha⟩ := mem_dom.mp hI
  exact (hK.unpair (hb.sub ha)).1

/-- A dense set can be met while avoiding a prescribed set. -/
theorem Mask.dense (hb : Mask V K B) (hK : Model V θ K) (hP : idealConds V ∈ K)
    (hp : p ∈ idealConds V) (hpK : p ∈ K) (hD : D ∈ K) (hd : (idealPoset V).IsDense D) :
    ∃ q ∈ D, q ∈ K ∧ CondLe q p ∧ Avoids q p B := by
  obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds hp
  refine hb.step hK (fun _ h ↦ h) hP (hb.dom_mem hK hP) hp hpK hD ?_
  intro Y hY hh
  obtain ⟨q, hq, hqp⟩ := hd _ (insert_promise hp hY hh)
  obtain ⟨hqP, -, hle⟩ := idealPoset_le_iff.mp hqp
  obtain ⟨x', S', rfl⟩ := exists_of_mem_idealConds hqP
  obtain ⟨hxx, hSS⟩ := condLe_pair.mp hle
  exact ⟨_, _, hq, condLe_pair.mpr ⟨hxx, fun _ h ↦ hSS (ZFSet.mem_insert_of_mem _ h)⟩,
    (mem_idealConds.mp hqP).2.2.2 _ _ (hSS (ZFSet.mem_insert _ _))⟩

end TopologyByExample.Forcing.RandomTrees.IdealChains
