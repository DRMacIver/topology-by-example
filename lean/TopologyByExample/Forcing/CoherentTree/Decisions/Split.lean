/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Antichains
public import TopologyByExample.Forcing.Cardinals.CountableCovers
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Splitting uncountable sets in a tree order

In a tree order with countable predecessors, chains and antichains, every uncountable
set splits into two uncountable sets of mutually incomparable elements. Choose a point with
uncountably many successors and uncountably many incomparable elements. Only its countable
set of predecessors and the point itself are lost.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

/-- A strict tree order with uncountably many elements and no uncountable chain
or antichain. Gaps in the levels and terminal nodes are allowed. -/
structure SouslinOrder (V : Set ZFSet.{u}) [TransitiveModel V] (X D : ZFSet.{u}) : Prop
    extends ThinOrder V X D where
  points : X ∈ V
  order : D ∈ V
  large : ¬ IsCountableIn V X
  ccc : ∀ A ∈ V, A ⊆ X → (∀ x ∈ A, ∀ y ∈ A, ZFSet.pair x y ∉ D) → IsCountableIn V A

namespace SouslinOrder

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X D x y z Y A : ZFSet.{u}}

/-- The two points are incomparable. -/
def Apart (D x y : ZFSet.{u}) :=
  x ≠ y ∧ ZFSet.pair x y ∉ D ∧ ZFSet.pair y x ∉ D

theorem Apart.symm (h : Apart D x y) : Apart D y x := ⟨h.1.symm, h.2.2, h.2.1⟩

/-- The predicate holds on an uncountable subset of Y. -/
def Many (V : Set ZFSet.{u}) (Y : ZFSet.{u}) (P : ZFSet.{u} → Prop) :=
  ∀ C ∈ V, IsCountableIn V C → ∃ y ∈ Y, y ∉ C ∧ P y

theorem many_iff (hY : Y ∈ V) {P : ZFSet.{u} → Prop} (hd : Definable1 V P) :
    Many V Y P ↔ ¬ IsCountableIn V (ZFSet.sep P Y) := by
  have hs := sep_mem_of_definable hd hY
  refine ⟨fun h hc ↦ ?_, fun h C hC hc ↦ ?_⟩
  · obtain ⟨_, hy, hn, hp⟩ := h _ hs hc
    exact hn (ZFSet.mem_sep.mpr ⟨hy, hp⟩)
  by_contra hn
  push Not at hn
  exact h (isCountableIn_of_subset hs hC (fun y hy ↦ by
    obtain ⟨hy, hp⟩ := ZFSet.mem_sep.mp hy
    exact by_contra fun hn' ↦ hn y hy hn' hp) hc)

/-- Points which have uncountably many successors in the indicated set. -/
def Wide (V : Set ZFSet.{u}) (D Y x : ZFSet.{u}) :=
  Many V Y fun y ↦ ZFSet.pair x y ∈ D

variable (h : SouslinOrder V X D)
include h

theorem above_apart (ha : Apart D x y) (hz : ZFSet.pair y z ∈ D) : Apart D x z := by
  refine ⟨fun he ↦ ha.2.2 (he ▸ hz), fun hx ↦ ?_, fun hx ↦ ha.2.2 (h.trans _ _ _ hz hx)⟩
  exact (h.tree _ _ _ hx hz).elim ha.1 fun hh ↦ hh.elim ha.2.1 ha.2.2

/-- All but countably many points of Y have uncountably many successors in Y. -/
theorem countable_narrow (hY : Y ∈ V) (hYX : Y ⊆ X) :
    IsCountableIn V (ZFSet.sep (fun x ↦ ¬ Wide V D Y x) Y) := by
  have hD := h.order
  let B := ZFSet.sep (fun x ↦ ¬ Wide V D Y x) Y
  have hb : B ∈ V := sep_mem_of_definable (by
    unfold Wide Many
    zfdef [definable1_isCountableIn (M := V)]) hY
  have hsub : B ⊆ X := fun _ he ↦ hYX (ZFSet.mem_sep.mp he).1
  obtain ⟨A, ha, -, hab, hap, hmax⟩ := exists_maximal_pairwise hb (empty_mem V)
    (R := Apart D) (by unfold Apart; zfdef) (fun _ _ e ↦ e.symm) (ZFSet.empty_subset _)
    (fun _ he ↦ (ZFSet.notMem_empty _ he).elim)
  have hac := h.ccc _ ha (fun _ he ↦ hsub (hab he)) fun x hx y hy ↦ by
    by_cases he : x = y
    · exact he ▸ h.irrefl x
    exact (hap x hx y hy he).2.1
  refine isCountableIn_of_cover ha hb hac (R := fun x y ↦ ¬ Apart D x y)
    (by unfold Apart; zfdef) (fun x hx ↦ ?_) fun y hy ↦ ?_
  · have hxv := trans ha hx
    have hxB := hab hx
    have hu := not_not.mp (mt (many_iff hY (P := fun y ↦ ZFSet.pair x y ∈ D)
      (by zfdef)).mpr (ZFSet.mem_sep.mp hxB).2)
    have hv := h.points
    have hd : ZFSet.sep (fun y ↦ ZFSet.pair y x ∈ D) X ∈ V :=
      sep_mem_of_definable (by zfdef) hv
    have he : ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ D) Y ∈ V :=
      sep_mem_of_definable (by zfdef) hY
    refine isCountableIn_of_subset (sep_mem_of_definable (by unfold Apart; zfdef) hb)
      (insert_mem hxv (union_mem hd he)) ?_ (isCountableIn_insert hxv (union_mem hd he)
        (isCountableIn_union hd he (h.preds _ (hsub hxB)) hu))
    intro y hy
    obtain ⟨hy, hn⟩ := ZFSet.mem_sep.mp hy
    by_contra he'
    rw [ZFSet.mem_insert_iff, ZFSet.mem_union] at he'
    exact hn ⟨fun he ↦ he' (.inl he.symm),
      fun hz ↦ he' (.inr (.inr (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hy).1, hz⟩))),
      fun hz ↦ he' (.inr (.inl (ZFSet.mem_sep.mpr ⟨hsub hy, hz⟩)))⟩
  rcases hmax y hy with hy | ⟨x, hx, hn⟩
  · exact ⟨_, hy, fun ha ↦ ha.1 rfl⟩
  exact ⟨_, hx, fun ha ↦ hn ha.symm⟩

/-- The choices needed at a binary split. -/
def Splits (V : Set ZFSet.{u}) (D Y x : ZFSet.{u}) :=
  x ∈ Y ∧ Wide V D Y x ∧ Many V Y (Apart D x)

/-- One element yields two uncountable sides. -/
theorem split (hY : Y ∈ V) (hYX : Y ⊆ X) (hu : ¬ IsCountableIn V Y) :
    ∃ x ∈ X, Splits V D Y x := by
  have hD := h.order
  have hd : Definable1 V (Wide V D Y) := by
    unfold Wide Many
    zfdef [definable1_isCountableIn (M := V)]
  let W := ZFSet.sep (Wide V D Y) Y
  have hw : W ∈ V := sep_mem_of_definable hd hY
  have hu' : ¬ IsCountableIn V W := by
    have hn : ZFSet.sep (fun x ↦ ¬ Wide V D Y x) Y ∈ V :=
      sep_mem_of_definable (by exact hd.not) hY
    refine fun hc ↦ hu (isCountableIn_of_subset hY (union_mem hw hn) (fun y hy ↦ ?_)
      (isCountableIn_union hw hn hc (h.countable_narrow hY hYX)))
    simp only [ZFSet.mem_union, W, ZFSet.mem_sep]
    exact (em (Wide V D Y y)).imp (And.intro hy) (And.intro hy)
  have hsub : W ⊆ X := fun _ he ↦ hYX (ZFSet.mem_sep.mp he).1
  have hex : ∃ x ∈ W, ∃ y ∈ W, Apart D x y := by
    by_contra hn
    refine hu' (h.chain _ hw hsub fun x hx y hy he ↦ ?_)
    by_contra hn'
    exact hn ⟨_, hx, _, hy, he, fun hz ↦ hn' (.inl hz), fun hz ↦ hn' (.inr hz)⟩
  obtain ⟨x, hx, y, hy, ha⟩ := hex
  refine ⟨_, hsub hx, (ZFSet.mem_sep.mp hx).1, (ZFSet.mem_sep.mp hx).2, fun C hc hcc ↦ ?_⟩
  obtain ⟨_, hz, hn, hyz⟩ := (ZFSet.mem_sep.mp hy).2 C hc hcc
  exact ⟨_, hz, hn, h.above_apart ha hyz⟩

/-- Fix one splitter for each uncountable subset and choose arbitrarily otherwise. -/
theorem selector :
    ∃ r ∈ V, ZFSet.IsFunc (powersetIn V X) X r ∧
      ∀ Y ∈ powersetIn V X, ¬ IsCountableIn V Y → Splits V D Y (apply r Y) := by
  have hD := h.order
  have hx := h.points
  refine exists_selector_of_definable (powersetIn_mem hx) hx
    (P := fun Y x ↦ ¬ IsCountableIn V Y → Splits V D Y x) (by
    unfold Splits Wide Many Apart
    zfdef [definable1_isCountableIn (M := V)]) fun Y hY ↦ ?_
  by_cases hc : IsCountableIn V Y
  · obtain ⟨_, hz⟩ := (ZFSet.eq_empty_or_nonempty X).resolve_left
      (fun he ↦ h.large (he.symm ▸ isCountableIn_empty))
    exact ⟨_, hz, fun hn ↦ (hn hc).elim⟩
  obtain ⟨hY, hs⟩ := (mem_powersetIn hx).mp hY
  exact (h.split hY hs hc).imp fun _ hy ↦ ⟨hy.1, fun _ ↦ hy.2⟩

end SouslinOrder

end TopologyByExample.Forcing.CoherentTree
