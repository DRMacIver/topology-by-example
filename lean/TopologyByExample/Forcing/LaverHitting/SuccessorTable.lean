/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.SuccessorOrder
public import TopologyByExample.Forcing.LaverHitting.Names
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Passing a successor table to the two-step order

Pull a table back by insertion of the last coordinate. Unboundedness
is preserved because every condition extending an inserted condition
is itself in the range of insertion.

The formula for insertion adapts the countable support proof written by
Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting.Successor

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N γ A D : ZFSet.{u}}

private def entry (γ A D z i : ZFSet.{u}) : Prop :=
  ∃ u σ, z = ZFSet.pair u σ ∧ ∃ p ∈ A, (∀ x ∈ p, x = ZFSet.pair γ σ ∨ x ∈ u) ∧
    ZFSet.pair γ σ ∈ p ∧ (∀ x ∈ u, x ∈ p) ∧ ZFSet.pair p i ∈ D

private theorem pullback_mem {B : ZFSet.{u}} (h : Model V θ N)
    (hg : γ ∈ N) (ha : A ∈ N) (hb : B ∈ N) (hd : D ∈ N) :
    ZFSet.pairSep (entry γ A D) B ZFSet.omega ∈ N := by
  have hf : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ entry (ρ 2) (ρ 3) (ρ 4) (ρ 1) (ρ 0)) :=
    PureDelta0.bex_pair 1 (PureDelta0.bex 5
      ((PureDelta0.ball 0 ((PureDelta0.isPair 6 2 0).or (PureDelta0.mem 0 3))).and
        ((PureDelta0.pair_mem 5 1 0).and ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
          (PureDelta0.pair_mem 0 3 7)))))
  have hd' : Definable2 V (entry γ A D) := by
    let f : ℕ → ℕ := fun | 0 => 4 | 1 => 3 | 2 => 0 | 3 => 1 | _ => 2
    exact (((hf.toDefinablePred.reindex f).spec (h.trans hg)).spec (h.trans ha)).spec (h.trans hd)
  let ρ : ℕ → ZFSet.{u} := fun | 0 => γ | 1 => A | _ => D
  have hρ (i) : ρ i ∈ N := by rcases i with _ | _ | _ <;> assumption
  have hw := elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, ha⟩
  exact reflect_relation h.mem h.regular h.omega h.elem.2.2 hb hw hd' hf.toPureFormula hρ
    fun _ _ _ _ ↦ Iff.rfl

variable {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ) (hγ : γ ∈ κ)
  (hγ1 : insert γ γ ∈ insert κ κ)

/-- Pull back an unbounded table along insertion of the last coordinate. -/
theorem pullback (h : Model M.carrier θ N) (hg : γ ∈ N) (ha : (P spec hγ1).P ∈ N)
    (hb : (steps spec hγ).P ∈ N) (hd : D ∈ N) (hu : UnboundedTable (P spec hγ1) D) :
    ∃ F ∈ N, F ⊆ ZFSet.prod (steps spec hγ).P ZFSet.omega ∧
      UnboundedTable (steps spec hγ) F ∧
      ∀ u σ i, ZFSet.pair (ZFSet.pair u σ) i ∈ F →
        ZFSet.pair (insert (ZFSet.pair γ σ) u) i ∈ D := by
  refine ⟨_, pullback_mem h hg ha hb hd, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  · intro z hz m hm
    obtain ⟨u, -, σ, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
      (show z ∈ twoStepP M (stage spec hγ) (csIterStageQ M spec hγ) from hz))
    obtain ⟨hp, -, -⟩ := csIter_succ_insert spec hγ hγ1 hz
    obtain ⟨i, hi, hmi, d, hd', hdp, hdi⟩ := hu _ hp m hm
    obtain ⟨hle, he⟩ := project spec hγ hγ1 hdp hz
    refine ⟨i, hi, hmi, _, hle.mem_left, hle,
      ZFSet.mem_pairSep.mpr ⟨_, hle.mem_left, _, hi, rfl, _, _, rfl,
        insert (ZFSet.pair γ (apply d γ)) (restrict d γ), by rwa [he], ?_⟩⟩
    exact ⟨fun _ hx ↦ ZFSet.mem_insert_iff.mp hx, ZFSet.mem_insert _ _,
      fun _ hx ↦ ZFSet.mem_insert_of_mem _ hx, by rwa [he]⟩
  intro u σ i hie
  obtain ⟨_, -, _, -, he, a, b, hr, p, -, hx, hb', ha', hpi⟩ := ZFSet.mem_pairSep.mp hie
  obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.trans hr)
  have hep : p = insert (ZFSet.pair γ σ) u := by
    ext x
    rw [ZFSet.mem_insert_iff]
    exact ⟨hx x, fun hor ↦ hor.elim (fun heq ↦ heq ▸ hb') (ha' x)⟩
  rwa [← hep]

end TopologyByExample.Forcing.LaverHitting.Successor
