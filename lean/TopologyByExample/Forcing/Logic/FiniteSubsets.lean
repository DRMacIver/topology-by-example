/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.RankStages
public import TopologyByExample.Forcing.Logic.Images
public import TopologyByExample.Forcing.Logic.FiniteInduction

/-!
# Proper subsets and finite sets in chains

Support induction on arbitrary proper subsets of an internally finite
set. The size bound decreases by moving the last point into a vacated
position. Finite subsets of the union of a nonempty chain lie in a
single stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


open Topology

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {A B C x n m w : M.Domain}

theorem BoundedBy.shrink (h : M.BoundedBy A m) (s : M.Next n m)
    (hs : B ⊆ A) (hx : x ∈ A) (hn : x ∉ B) : M.BoundedBy B n := by
  rcases h.cases_next s with h | ⟨a, _, D, _, ha, hd, rfl⟩
  · exact h.mono hs (subset_refl n)
  by_cases e : x = a
  · subst x
    exact hd.mono (fun _ ht => (mem_insert.mp (hs _ ht)).resolve_left
      fun eq => hn (eq ▸ ht)) (subset_refl n)
  have hx' := (mem_insert.mp hx).resolve_left e
  have defR : M.RelDef fun t u => (t = a ∧ u = x) ∨ (t ≠ a ∧ u = t) := by set_definable
  refine BoundedBy.trans (B := D) ?_ hd
  apply defR.injection
  · intro t ht
    by_cases k : t = a
    · exact ⟨x, hx', .inl ⟨k, rfl⟩⟩
    exact ⟨t, (mem_insert.mp (hs _ ht)).resolve_left k, .inr ⟨k, rfl⟩⟩
  · rintro _ _ _ _ _ _ (⟨k, rfl⟩ | ⟨k, rfl⟩) (⟨l, rfl⟩ | ⟨l, rfl⟩)
    · rfl
    · exact (l k).elim
    · exact (k l).elim
    · rfl
  · rintro t ht u hu v _ (⟨k, rfl⟩ | ⟨_, rfl⟩) (⟨l, h⟩ | ⟨_, h⟩)
    · exact k.trans l.symm
    · exact (hn (h.symm ▸ hu)).elim
    · exact (hn (h ▸ ht)).elim
    · exact h

namespace Topology.Finite

theorem strong_induction (h : Finite M w A) (hw : M.Naturals w)
    {P : M.Domain → Prop}
    (step : ∀ B, B ⊆ A → Finite M w B →
      (∀ C, C ⊆ B → (∃ x ∈ B, x ∉ C) → P C) → P B)
    (hd : M.ClassDef P := by set_definable) : P A := by
  let D := M.cut (M.power A) P hd
  have e (B) : B ∈ D ↔ B ⊆ A ∧ P B := mem_cut.trans (and_congr mem_power Iff.rfl)
  obtain ⟨n, hn, hf⟩ := h
  suffices ∀ i ∈ w, ∀ B, B ⊆ A → M.BoundedBy B i → B ∈ D from
    ((e A).mp (this n hn A (subset_refl A) hf)).2
  apply hw.induction (P := fun i => ∀ B, B ⊆ A → M.BoundedBy B i → B ∈ D) (by set_definable)
  · intro i hi B hs hb
    have hz := hb.zero hi
    exact (e _).mpr ⟨hs, step B hs (zero hw hz) fun _ _ ⟨x, hx, _⟩ => (hz x hx).elim⟩
  · intro i hi ih j s B hs hb
    refine (e B).mpr ⟨hs, step B hs ⟨j, hw.toInductive.mem_next hi s, hb⟩ ?_⟩
    rintro C ht ⟨x, hx, hn⟩
    exact ((e _).mp (ih C (subset_trans ht hs) (hb.shrink s ht hx hn))).2

theorem in_chain (h : Finite M w A) (hw : M.Naturals w) (hc : M.Chain C)
    (ha : A ⊆ M.sUnion C) (hne : ∃ x, x ∈ A) : ∃ B ∈ C, A ⊆ B := by
  refine h.induction hw (P := fun s => ∃ B ∈ C, s ⊆ B) ?_ ?_
  · intro o ho
    obtain ⟨x, hx⟩ := hne
    obtain ⟨B, hb, _⟩ := mem_sUnion.mp (ha x hx)
    exact ⟨B, hb, ho.subset B⟩
  · rintro s _ _ ⟨B, hb, hs⟩ x hx _
    obtain ⟨D, hd, hxd⟩ := mem_sUnion.mp (ha x hx)
    rcases hc B hb D hd with k | k
    · exact ⟨D, hd, fun _ ht => (mem_insert.mp ht).elim (fun e => e.symm ▸ hxd)
        (fun h => k _ (hs _ h))⟩
    · exact ⟨B, hb, fun _ ht => (mem_insert.mp ht).elim (fun e => e.symm ▸ k _ hxd) (hs _)⟩

end Topology.Finite

end TopologyByExample.Forcing.MembershipModel
