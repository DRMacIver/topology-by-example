/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Basic

/-!
# Partial automorphisms

The graph is a relation on subsets of the natural numbers closed under
Boolean operations. Distinct representatives of the same class modulo finite
sets are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {F x y a b c d : ZFSet.{u}}

/-- A Boolean relation respecting the order modulo finite sets in both directions. -/
structure Iso (V : Set ZFSet.{u}) [TransitiveModel V] (F : ZFSet.{u}) : Prop where
  sub : F ⊆ ZFSet.prod (subsets V) (subsets V)
  zero : ZFSet.pair ∅ ∅ ∈ F
  compl : ∀ {a b}, ZFSet.pair a b ∈ F → ZFSet.pair (ZFSet.omega \ a) (ZFSet.omega \ b) ∈ F
  join : ∀ {a b c d}, ZFSet.pair a b ∈ F → ZFSet.pair c d ∈ F → ZFSet.pair (a ∪ c) (b ∪ d) ∈ F
  iff : ∀ {a b c d}, ZFSet.pair a b ∈ F → ZFSet.pair c d ∈ F →
    (AlmostSubset a c ↔ AlmostSubset b d)

theorem Iso.left (h : Iso V F) (he : ZFSet.pair x y ∈ F) : x ∈ subsets V :=
  (ZFSet.pair_mem_prod.mp (h.sub he)).1

theorem Iso.right (h : Iso V F) (he : ZFSet.pair x y ∈ F) : y ∈ subsets V :=
  (ZFSet.pair_mem_prod.mp (h.sub he)).2

theorem Iso.dom (h : Iso V F) : dom F ⊆ subsets V := by
  intro x hx
  obtain ⟨_, he⟩ := mem_dom.mp hx
  exact h.left he

theorem Iso.ran (h : Iso V F) : ran F ⊆ subsets V := by
  intro y hy
  obtain ⟨_, he⟩ := mem_ran.mp hy
  exact h.right he

theorem Iso.top (h : Iso V F) : ZFSet.pair ZFSet.omega ZFSet.omega ∈ F := by
  have he := h.compl h.zero
  have hz : ZFSet.omega.{u} \ ∅ = ZFSet.omega := by
    ext x
    simp [ZFSet.mem_sdiff]
  rwa [hz] at he

private theorem double (ha : a ⊆ ZFSet.omega) :
    ZFSet.omega \ ((ZFSet.omega \ a) ∪ b) = a \ b := by
  ext k
  simp only [ZFSet.mem_sdiff, ZFSet.mem_union]
  by_cases h : k ∈ a
  · simp [h, ha h]
  · simp [h]
    tauto

theorem Iso.diff (h : Iso V F) (hab : ZFSet.pair a b ∈ F) (hcd : ZFSet.pair c d ∈ F) :
    ZFSet.pair (a \ c) (b \ d) ∈ F := by
  have he := h.compl (h.join (h.compl hab) hcd)
  rwa [double (mem_subsets.mp (h.left hab)).2, double (mem_subsets.mp (h.right hab)).2] at he

/-- Data needed on each side for the next extension step. -/
def Ready (V : Set ZFSet.{u}) [TransitiveModel V] (F : ZFSet.{u}) : Prop :=
  Iso V F ∧ Cuts V (dom F) (subsets V) ∧ Cuts V (ran F) (subsets V)

/-- Matching the cuts at a real and its complement suffices for adjoining a pair. -/
def Matches (F x y : ZFSet.{u}) : Prop :=
  ∀ {a b}, ZFSet.pair a b ∈ F →
    (AlmostSubset a x ↔ AlmostSubset b y) ∧
    (AlmostSubset a (ZFSet.omega \ x) ↔ AlmostSubset b (ZFSet.omega \ y))

/-- Exchange the roles of domain and range. -/
def rev (F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ ZFSet.pair y x ∈ F) (ran F) (dom F)

theorem rev_mem (hf : F ∈ V) : rev F ∈ V :=
  pairSep_mem (by zfdef) (ran_mem hf) (dom_mem hf)

@[simp] theorem mem_rev : ZFSet.pair x y ∈ rev F ↔ ZFSet.pair y x ∈ F :=
  pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨mem_ran.mpr ⟨_, h⟩,
    mem_dom.mpr ⟨_, h⟩, h⟩⟩

@[simp] theorem dom_rev : dom (rev F) = ran F := by
  ext x
  simp only [mem_dom, mem_rev, mem_ran]

@[simp] theorem ran_rev : ran (rev F) = dom F := by
  ext x
  simp only [mem_dom, mem_rev, mem_ran]

theorem Iso.rev (h : Iso V F) : Iso V (rev F) := by
  refine ⟨fun p hp ↦ ?_, mem_rev.mpr h.zero,
    fun he ↦ mem_rev.mpr (h.compl (mem_rev.mp he)),
    fun ha hb ↦ mem_rev.mpr (h.join (mem_rev.mp ha) (mem_rev.mp hb)),
    fun ha hb ↦ (h.iff (mem_rev.mp ha) (mem_rev.mp hb)).symm⟩
  obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
  exact ZFSet.pair_mem_prod.mpr ⟨h.ran hx, h.dom hy⟩

theorem Ready.rev (h : Ready V F) : Ready V (rev F) :=
  ⟨h.1.rev, dom_rev.symm ▸ h.2.2, ran_rev.symm ▸ h.2.1⟩

end TopologyByExample.Forcing.TraceAut
