/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.Inclusion
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Preservation.Closed

/-!
# Countable approximations to a dominating function on ω₁

A condition is a countable set of pairs. The first coordinate is either
a countable ordinal or ω₁. A pair of the latter kind commits all future
pairs of the former kind to lie above a function. We allow several values
at an argument, as any choice among them will work.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceForest

open TransitiveModel

namespace Dom

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {p q r D : ZFSet.{u}}

local notation "W" => aleph1In V

/-- New suggestions for the function respect earlier commitments. -/
def Extends (V : Set ZFSet.{u}) [TransitiveModel V] (q p : ZFSet.{u}) : Prop :=
  p ⊆ q ∧ ∀ a ∈ aleph1In V, ∀ b ∈ aleph1In V, ZFSet.pair a b ∈ q → ZFSet.pair a b ∉ p →
    ∀ f ∈ funsIn V (aleph1In V) (aleph1In V), ZFSet.pair (aleph1In V) f ∈ p →
      ∀ y ∈ aleph1In V, ZFSet.pair a y ∈ f → y ∈ b

theorem Extends.trans (h : Extends V r q) (k : Extends V q p) : Extends V r p := by
  refine ⟨fun _ ht ↦ h.1 (k.1 ht), fun a ha b hb h₀ h₁ f hf hp ↦ ?_⟩
  by_cases h₂ : ZFSet.pair a b ∈ q
  · exact k.2 a ha b hb h₂ h₁ f hf hp
  exact h.2 a ha b hb h₀ h₂ f hf (k.1 hp)

/-- All possible records. -/
def records (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.prod (aleph1In V) (aleph1In V) ∪
    ZFSet.prod {aleph1In V} (funsIn V (aleph1In V) (aleph1In V))

theorem records_mem : records V ∈ V :=
  union_mem (prod_mem aleph1In_mem aleph1In_mem)
    (prod_mem (singleton_mem aleph1In_mem) (funsIn_mem aleph1In_mem aleph1In_mem))

/-- The order adding an eventually dominating function. -/
def poset (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V :=
  ForcingPoset.ofRelation (R := Extends V) (cntSubsetsIn_mem records_mem)
    (o := ∅) ((mem_cntSubsetsIn records_mem).mpr
      ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩)
    (by
      have hw : aleph1In V ∈ V := aleph1In_mem
      have hF := funsIn_mem hw hw
      unfold Extends
      zfdef)
    (fun _ _ ↦ ⟨subset_rfl, fun _ _ _ _ h hn ↦ (hn h).elim⟩)
    (fun _ _ _ _ _ _ h k ↦ h.trans k) (fun _ _ ↦
      ⟨ZFSet.empty_subset _, fun _ _ _ _ _ _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)

theorem mem : p ∈ (poset V).P ↔ p ∈ V ∧ p ⊆ records V ∧ IsCountableIn V p :=
  mem_cntSubsetsIn records_mem

theorem le : (poset V).Le p q ↔ p ∈ (poset V).P ∧ q ∈ (poset V).P ∧ Extends V p q :=
  ForcingPoset.mem_relation

/-- A directed family in the forcing. -/
structure Directed (V : Set ZFSet.{u}) [TransitiveModel V] (D : ZFSet.{u}) : Prop where
  /-- The family consists of conditions. -/
  sub : D ⊆ (poset V).P
  /-- A common extension in the family. -/
  directed : ∀ p ∈ D, ∀ q ∈ D, ∃ r ∈ D, (poset V).Le r p ∧ (poset V).Le r q

theorem Directed.lower (h : Directed V D) (hm : D ∈ V) (hc : IsCountableIn V D) :
    ZFSet.sUnion D ∈ (poset V).P ∧ ∀ p ∈ D, (poset V).Le (ZFSet.sUnion D) p := by
  have hu : ZFSet.sUnion D ∈ (poset V).P := by
    refine mem.mpr ⟨sUnion_mem hm, fun z hz ↦ ?_,
      isCountableIn_sUnion_of_isCountableIn hm hc fun _ hp ↦ (mem.mp (h.sub hp)).2.2⟩
    obtain ⟨p, hp, hz⟩ := ZFSet.mem_sUnion.mp hz
    exact (mem.mp (h.sub hp)).2.1 hz
  refine ⟨hu, fun p hp ↦ le.mpr ⟨hu, h.sub hp,
    fun _ hz ↦ ZFSet.mem_sUnion.mpr ⟨_, hp, hz⟩, ?_⟩⟩
  intro a ha b hb hab
  obtain ⟨q, hq, hab⟩ := ZFSet.mem_sUnion.mp hab
  obtain ⟨r, -, hrp, hrq⟩ := h.directed _ hp _ hq
  exact (le.mp hrp).2.2.2 _ ha _ hb ((le.mp hrq).2.2.1 hab)

/-- The order is countably closed. -/
theorem closed : IsCountablyClosedIn V (poset V) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro f hf hfun hd
  have hle {i j : ℕ} (hij : i ≤ j) :
      (poset V).Le (apply f (zfNat j)) (apply f (zfNat i)) := by
    induction j, hij using Nat.le_induction with
    | base => exact (poset V).le_refl _ (hd i).mem_right
    | succ j _ ih => exact (hd j).trans ih
  have hm {a} (ha : a ∈ ran f) : ∃ i : ℕ, apply f (zfNat i) = a := by
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfun.1 hi)).1
    exact ⟨m, apply_eq_of_mem (isFunction_of_isFunc hfun) hi⟩
  have hr (n : ℕ) : apply f (zfNat n) ∈ ran f :=
    mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hfun (zfNat_mem_omega n)⟩
  have h : Directed V (ran f) := by
    refine ⟨fun a ha ↦ ?_, fun a ha b hb ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := hm ha
      exact (hd i).mem_right
    obtain ⟨i, rfl⟩ := hm ha
    obtain ⟨j, rfl⟩ := hm hb
    exact ⟨_, hr (max i j), hle (le_max_left _ _), hle (le_max_right _ _)⟩
  have hc := hasInjectionIn_ran_of_func omega_mem hf hfun
  obtain ⟨hu, hh⟩ := h.lower (ran_mem hf) hc
  exact ⟨_, hu, fun n ↦ hh _ (hr n)⟩

end Dom

end TopologyByExample.Forcing.TraceForest
