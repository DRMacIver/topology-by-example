/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Names

/-!
# Evaluation of a selected stage

The uniform specification gives a forcing order in every extension by the prefix.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

variable {M : CTM.{u}} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
  {D : Presentation Φ} {P : ForcingPoset M.carrier} {B σ τ : ZFSet.{u}}

/-- Recover the fields of a record. -/
theorem Valid.fields (h : Valid M.carrier D.formula P.P P.le (record B σ τ)) :
    σ ∈ M.carrier ∧ τ ∈ M.carrier ∧ B = niceNamePool M.carrier P.P σ ∧
    IsName P.P σ ∧ IsName P.P τ ∧ UniformForces M.carrier P.P P.le D.formula ∅
      (assignment σ τ) := by
  obtain ⟨_, hs, _, ht, _, _, he, hh⟩ := h
  simp only [record, ZFSet.pair_inj] at he
  rcases he with ⟨rfl, rfl, rfl⟩
  exact ⟨hs, ht, hh⟩

/-- Every generic evaluation satisfies the specification. -/
theorem Valid.evaluate (ho : P.one = ∅)
    (h : Valid M.carrier D.formula P.P P.le (record B σ τ))
    {G : Set ZFSet.{u}} (hg : IsGeneric P G) :
    ∃ Q : ForcingPoset (M.extend P hg).carrier,
      Q.P = val G σ ∧ Q.le = val G τ ∧ Q.one = ∅ ∧ Φ (M.extend P hg) Q := by
  obtain ⟨hs, ht, _, hsn, htn, hf⟩ := h.fields
  have hm (i : ℕ) : assignment σ τ i ∈ M.carrier := by
    rcases i with _ | _ | i
    exacts [ht, hs, empty_mem _]
  have hn (i : ℕ) : IsName P.P (assignment σ τ i) := by
    rcases i with _ | _ | i
    exacts [htn, hsn, isName_empty _]
  have h' := (uniformForces_iff_forces P _ (empty_mem _) hm).mp hf
  rw [← ho] at h'
  have hu := (forces_iff_forall_generic M P _ P.one_mem_P hm hn).mp h' G hg hg.one_mem
  have he : val G ∘ assignment σ τ = assignment (val G σ) (val G τ) := by
    funext i
    rcases i with _ | _ | i
    exacts [rfl, rfl, val_empty G]
  rw [he] at hu
  exact D.sound _ _ _ ⟨σ, hs, hsn, rfl⟩ ⟨τ, ht, htn, rfl⟩ hu

/-- A selected record supplies all fields required by countable support iteration. -/
theorem Valid.forced (ho : P.one = ∅)
    (h : Valid M.carrier D.formula P.P P.le (record B σ τ)) :
    ∃ Q : ForcedPosetData M P, Q.B = B ∧ Q.qP = σ ∧ Q.qLe = τ ∧ Q.qOne = ∅ := by
  obtain ⟨hs, ht, rfl, hsn, htn, _⟩ := h.fields
  have hb := niceNamePool_mem P.P_mem hs
  refine ⟨⟨_, _, _, _, hb, hs, ht, empty_mem _, ?_, hsn, htn, isName_empty _, ?_, ?_,
    niceNamePool_full M P hs hsn⟩, rfl, rfl, rfl, rfl⟩
  · exact fun _ hu ↦ ((mem_niceNamePool P.P_mem hs).mp hu).2.2
  · exact (mem_niceNamePool P.P_mem hs).mpr
      ⟨empty_mem _, fun _ he ↦ (ZFSet.notMem_empty _ he).elim, isName_empty _⟩
  intro G hg
  obtain ⟨Q, hp, hl, he, _⟩ := h.evaluate ho hg
  exact ⟨Q, hp, hl, he.trans (val_empty G).symm⟩

/-- A forcing order is determined by its carrier, relation and top. -/
theorem order_ext {V : Set ZFSet.{u}} [TransitiveModel V] {Q R : ForcingPoset V}
    (hp : Q.P = R.P) (hl : Q.le = R.le) (ho : Q.one = R.one) : Q = R := by
  cases Q
  cases R
  simp only at hp hl ho
  subst_vars
  rfl

/-- Evaluation is independent of the proofs used by the iteration. -/
theorem Valid.property (ho : P.one = ∅)
    (h : Valid M.carrier D.formula P.P P.le (record B σ τ))
    (Q : ForcedPosetData M P) (hp : Q.qP = σ) (hl : Q.qLe = τ) (he : Q.qOne = ∅)
    {G : Set ZFSet.{u}} (hg : IsGeneric P G) : Φ (M.extend P hg) (Q.eval hg) := by
  obtain ⟨R, hr, hs, ht, hu⟩ := h.evaluate ho hg
  have eq : Q.eval hg = R := order_ext (by rw [Q.eval_P, hp, hr])
    (by rw [Q.eval_le, hl, hs]) (by rw [Q.eval_one, he, ht, val_empty])
  exact eq.symm ▸ hu

end TopologyByExample.Forcing.StageChoice
