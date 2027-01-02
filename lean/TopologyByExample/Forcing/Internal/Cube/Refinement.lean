/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.BadSequence
public import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Binary refinements below the tower number

At each stage of a branch choose a pseudointersection of the earlier index sets and
split it into two infinite pieces with no common cluster point. Both pieces strictly
refine every earlier index set. An internal selector makes the pair of successors
depend only on the previous history, before the next bit of the branch is read.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X τ f κ α r A B : ZFSet.{u}}

/-- No internal tower has length less than `κ`. -/
def BelowTower (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∀ r ∈ M, ¬ IsTowerIn M α r

/-- An infinite set strictly almost contained in every earlier choice. -/
def Refines (r A : ZFSet.{u}) : Prop :=
  IsInfiniteSubOmega A ∧ ∀ β ∈ dom r,
    AlmostSubset A (apply r β) ∧ ¬ AlmostSubset (apply r β) A

/-- The two successor sets refine their history and have no common cluster point. -/
def Siblings (X τ f r A B : ZFSet.{u}) : Prop :=
  Refines r A ∧ Refines r B ∧
    ∀ z ∈ X, ClusterAlong τ f A z → ¬ ClusterAlong τ f B z

/-- The pair `p` is a possible choice of successors for history `r`. -/
def PairAt (M : Set ZFSet.{u}) [TransitiveModel M] (X τ f r p : ZFSet.{u}) : Prop :=
  ∃ A ∈ powersetIn M ZFSet.omega, ∃ B ∈ powersetIn M ZFSet.omega,
    p = ZFSet.pair A B ∧ Siblings X τ f r A B

/-- A branch strictly decreasing modulo finite sets. -/
def Decreasing (α r : ZFSet.{u}) : Prop :=
  (∀ β ∈ α, IsInfiniteSubOmega (apply r β)) ∧
    ∀ β ∈ α, ∀ γ ∈ α, β ∈ γ →
      AlmostSubset (apply r γ) (apply r β) ∧ ¬ AlmostSubset (apply r β) (apply r γ)

/-- Every short decreasing history has a pair of successors. -/
theorem exists_pairAt (h : BadSequence M X τ f) (hk : κ.IsOrdinal) (ht : BelowTower M κ)
    (hα : α ∈ κ) (hr : r ∈ M) (hf : ZFSet.IsFunc α (powersetIn M ZFSet.omega) r)
    (hd : Decreasing α r) :
    ∃ p ∈ ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega),
      PairAt M X τ f r p := by
  have hex : ∃ S ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega S ∧
      ∀ β ∈ α, AlmostSubset S (apply r β) := by
    by_contra! hn
    exact ht α hα r hr ⟨hk.mem hα, hf, hd.1, hd.2, hn⟩
  obtain ⟨S, hs, hi, he⟩ := hex
  obtain ⟨A, ha, B, hb, has, hbs, hai, hbi, hab, hc⟩ := h.split hs hi
  have ha' (β) (hβ : β ∈ α) : AlmostSubset A (apply r β) :=
    (AlmostSubset.of_subset has).trans (he β hβ) hai.1
  have hb' (β) (hβ : β ∈ α) : AlmostSubset B (apply r β) :=
    (AlmostSubset.of_subset hbs).trans (he β hβ) hbi.1
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, A, ha, B, hb, rfl,
    ⟨hai, ?_⟩, ⟨hbi, ?_⟩, hc⟩
  · rw [dom_eq_of_isFunc hf]
    exact fun β hβ ↦ ⟨ha' β hβ, fun hn ↦ hbi.not_almostSubset_of_inter hab
      ((hb' β hβ).trans hn hbi.1) (AlmostSubset.of_subset fun _ h ↦ h)⟩
  · rw [dom_eq_of_isFunc hf]
    exact fun β hβ ↦ ⟨hb' β hβ, fun hn ↦ hai.not_almostSubset_of_inter hab
      (AlmostSubset.of_subset fun _ h ↦ h) ((ha' β hβ).trans hn hai.1)⟩

/-- A fixed internal rule making the same pair of choices at identical histories. -/
def Rule (M : Set ZFSet.{u}) [TransitiveModel M] (X τ f κ e : ZFSet.{u}) : Prop :=
  ∀ α ∈ κ, ∀ r ∈ M, ZFSet.IsFunc α (powersetIn M ZFSet.omega) r →
    Decreasing α r → PairAt M X τ f r (apply e r)

/-- A rule can be chosen once for the entire tree of branches. -/
theorem exists_rule (h : BadSequence M X τ f) (hκ : κ ∈ M) (hk : κ.IsOrdinal)
    (ht : BelowTower M κ) : ∃ e ∈ M, Rule M X τ f κ e := by
  have hR := powersetIn_mem (M := M) omega_mem
  have hP := prod_mem hR hR
  have hX := h.carrier_mem
  have hτ := h.opens_mem
  have hf := h.mem
  have hp : Definable2 M (PairAt M X τ f) := by
    unfold PairAt Siblings Refines ClusterAlong IsInfiniteSubOmega AlmostSubset
    zfdef
  let P := ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega)
  obtain ⟨e, he, -, hsel⟩ := exists_selector_of_definable
    (P := fun r p ↦ (∃ q ∈ P, PairAt M X τ f r q) → PairAt M X τ f r p)
    (powersetIn_mem (prod_mem hκ hR)) hP (by zfdef [hp]) (by
      intro r _
      by_cases hh : ∃ q ∈ P, PairAt M X τ f r q
      · obtain ⟨q, hq, h⟩ := hh
        exact ⟨q, hq, fun _ ↦ h⟩
      · have he : ∅ ∈ powersetIn M ZFSet.omega :=
          (mem_powersetIn omega_mem).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩
        exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨he, he⟩, fun h ↦ (hh h).elim⟩)
  refine ⟨e, he, fun α hα r hr hrf hd ↦ hsel r
    ((mem_powersetIn (prod_mem hκ hR)).mpr ⟨hr, ?_⟩) (exists_pairAt h hk ht hα hr hrf hd)⟩
  intro p hp
  obtain ⟨β, hβ, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hp)
  exact ZFSet.pair_mem_prod.mpr ⟨hk.mem_trans hβ hα, hA⟩

end TopologyByExample.Forcing.InternalCube
