/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FullTheory
public import TopologyByExample.Forcing.Logic.Reinterpret

/-!
# Changing the membership relation

Relabel only the objects on the right of the membership relation, so
the old empty set can become its own singleton. This keeps extensionality,
all small families, and hence both choice functions and Collection.
It gives an explicit check on the boundary between the two model APIs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

/-- An involution preserves the external closure properties. -/
theorem full_twist (M : MembershipModel.{u + 1}) [Full M] {f : M.Domain → M.Domain}
    (hf : ∀ x, f (f x) = x) : Full (M.twist f) where
  ext := by
    intro a b h
    have he : f a = f b := Full.ext h
    exact (hf a).symm.trans ((congrArg f he).trans (hf b))
  small a := by
    obtain ⟨I, e, he⟩ := Full.list M (f a)
    exact ⟨⟨I, e, he⟩⟩
  ranges g := by
    obtain ⟨a, ha⟩ := Full.ranges (M := M) g
    refine ⟨f a, fun x => ?_⟩
    change M.mem x (f (f a)) ↔ _
    rw [hf]
    exact ha x

/-- This test theory retains both Collection and choice functions. -/
def testTheory : AxiomSystem :=
  (AxiomSystem.zfWithoutFoundation.add .choice).add .collection

/-- Every full universe gives a model of the test theory with a self-singleton. -/
theorem exists_nonregular (M : MembershipModel.{u + 1}) [Full M] :
    ∃ N : MembershipModel.{u + 1}, N.Models testTheory.theory ∧ ¬ N.Holds zfcFoundation ∧
      ∃ x, ∀ y, N.mem y x ↔ y = x := by
  classical
  let a := Full.empty M
  let b := upair M a a
  have he : a ≠ b := fun h => Full.not_mem_empty a
    (Eq.mpr (congrArg (M.mem a) h) ((mem_upair a a a).mpr (.inl rfl)))
  let f (x : M.Domain) := if x = a then b else if x = b then a else x
  have ha : f a = b := by simp [f]
  have hb : f b = a := by simp [f, Ne.symm he]
  have hf (x) : f (f x) = x := by
    by_cases h : x = a
    · rw [h, ha, hb]
    by_cases k : x = b
    · rw [k, hb, ha]
    have ht : f x = x := by simp [f, h, k]
    rw [ht, ht]
  let N := M.twist f
  let _ : Full N := full_twist M hf
  have hs : ∀ y, N.mem y a ↔ y = a := by
    intro y
    change M.mem y (f a) ↔ _
    rw [ha]
    exact (mem_upair a a y).trans ⟨fun h => h.elim id id, Or.inl⟩
  exact ⟨N, Full.models_withChoice N, (self_singleton hs).1, a, hs⟩

/-- A full well-founded universe supplies both models for the same theory. -/
theorem foundation_independent (M : MembershipModel.{u + 1}) [Full M]
    (h : WellFounded M.mem) :
    ¬ Provable testTheory.theory zfcFoundation ∧
      ¬ Provable testTheory.theory (.not zfcFoundation) := by
  obtain ⟨N, hn, hf, _⟩ := exists_nonregular M
  exact ⟨hn.not_provable hf, (foundation_of_wf h).not_provable_neg (Full.models_withChoice M)⟩

end TopologyByExample.Forcing.MembershipModel
