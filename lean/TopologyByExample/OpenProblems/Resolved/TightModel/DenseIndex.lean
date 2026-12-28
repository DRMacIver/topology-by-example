/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Reflect
public import TopologyByExample.OpenProblems.Resolved.TightModel.StationaryMarks
import TopologyByExample.Forcing.LaverHitting.Names

/-!
# Numbering a predense family from inside a ground submodel

The ℵ₂ chain condition gives a predense part of any dense set
indexed by countable ordinals. In a larger hull containing a
successful index, the corresponding condition belongs to the hull.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open ENS PartitionTight PPointLimit TreePromises

variable {θ K D R z δ S W₀ : ZFSet.{u}} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Prefix


/-- The set of possible lists of conditions. -/
def lists (Q : ForcingPoset V) := powersetIn V (ZFSet.prod Q.P (aleph1In V))

/-- The lists belong to the ground model. -/
theorem lists_mem (Q : ForcingPoset V) : lists Q ∈ V :=
  powersetIn_mem (prod_mem Q.P_mem aleph1In_mem)

/-- A relation that indexes a predense subset, allowing unused indices. -/
def Covers (Q : ForcingPoset V) (D f : ZFSet.{u}) : Prop :=
  (∀ p ∈ Q.P, ∃ q ∈ D, Q.Compat p q ∧ ∃ i ∈ aleph1In V, ZFSet.pair q i ∈ f) ∧
    ∀ i ∈ aleph1In V, ∀ q ∈ D, ∀ r ∈ D, ZFSet.pair q i ∈ f → ZFSet.pair r i ∈ f → q = r

/-- A maximal antichain supplies a list. -/
theorem list_exists (hc : HasAleph2CC M.carrier P) (hd : D ∈ M.carrier)
    (hs : D ⊆ P.P) (h : P.IsDense D) : ∃ f ∈ lists P, Covers P D f := by
  obtain ⟨E, he, heD, hm⟩ := exists_max_antichain_in_subset P hd hs
  obtain ⟨hem, ha⟩ := (mem_antichainsIn P).mp he
  obtain ⟨f, hf, hfn, hinj⟩ := hc E hem ha
  refine ⟨f, (mem_powersetIn (prod_mem P.P_mem aleph1In_mem)).mpr ⟨hf, ?_⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨p, hp, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨ha.1 hp, hi⟩
  · intro p hp
    obtain ⟨q, hq, hqp⟩ := h _ hp
    obtain ⟨r, hr, t, ht, htq, htr⟩ := hm _ hq
    exact ⟨r, heD hr, ⟨t, ht, htq.trans hqp, htr⟩, _, apply_mem_codomain hfn hr,
      pair_apply_mem (isFunction_of_isFunc hfn) ((dom_eq_of_isFunc hfn).symm ▸ hr)⟩
  intro i hi p _ q _ hp hq
  exact hinj p (ZFSet.pair_mem_prod.mp (hfn.1 hp)).1 q
    (ZFSet.pair_mem_prod.mp (hfn.1 hq)).1 i hi hp hq

/-- A member of the filter recovered from a single ordinal index. -/
theorem hit_index (hg : IsGeneric P G) (hc : HasAleph2CC M.carrier P)
    (H : Model M.carrier θ K) (hp : P.P ∈ K) (hl : P.le ∈ K) (ha : lists P ∈ K)
    (hd : D ∈ K) (hs : D ⊆ P.P) (h : P.IsDense D) :
    ∃ i ∈ aleph1In M.carrier, ∃ p ∈ G, p ∈ D ∧
      ∀ L, Model M.carrier θ L → K ⊆ L → i ∈ L → p ∈ L := by
  have hn : ∃ x, x ∈ K := ⟨_, hp⟩
  have ho := H.aleph1 hp
  obtain ⟨f, hf, _, h₁, h₂⟩ := pick_bounded H ha (R := Covers P D)
    (by unfold Covers ForcingPoset.Compat ForcingPoset.Le; bdef hn)
    (list_exists hc (H.trans hd) hs h)
  let E := ZFSet.sep (fun p ↦ ∃ i ∈ aleph1In M.carrier, ZFSet.pair p i ∈ f) D
  have he : E ∈ M.carrier := by
    have hf' := H.trans hf
    have ho' := H.trans ho
    exact sep_mem_of_definable (by zfdef) (H.trans hd)
  obtain ⟨p, hpg, he'⟩ := LaverHitting.generic_meets hg hg.one_mem he
    (fun _ h ↦ hs (ZFSet.sep_subset h)) (by
      intro p h
      obtain ⟨q, hq, h', hi⟩ := h₁ p h.mem_left
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hi⟩, h'⟩)
  obtain ⟨hpd, i, hi, hpi⟩ := ZFSet.mem_sep.mp he'
  refine ⟨i, hi, p, hpg, hpd, fun L HL hKL hiL ↦ ?_⟩
  have hfL := hKL hf
  have hnL : ∃ x, x ∈ L := ⟨_, hiL⟩
  obtain ⟨q, hqL, hq, hqi⟩ := pick_bounded HL (hKL hd)
    (R := fun q ↦ ZFSet.pair q i ∈ f) (by bdef hnL) ⟨p, hpd, hpi⟩
  exact h₂ i hi q hq p hpd hqi hpi ▸ hqL

end Prefix

end TopologyByExample.Forcing.TightIteration
