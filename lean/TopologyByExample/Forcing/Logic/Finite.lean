/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NaturalOrder
public import TopologyByExample.Forcing.Logic.Graphs

/-!
# Internal finiteness

Finiteness means injection into a member of the model's ω. The lemmas
below add and remove an element without enumerating a set externally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


open Topology

variable {w a b x f n m : M.Domain}

theorem BoundedBy.zero (h : M.BoundedBy a n) (hn : M.IsZero n) : M.IsZero a := by
  obtain ⟨_, hf⟩ := h.witness
  intro t ht
  obtain ⟨_, hy, _⟩ := hf.1.total ht
  exact hn _ hy

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem BoundedBy.insert (h : M.BoundedBy a n) (hn : n ∉ n) (hm : M.Next n m)
    (x : M.Domain) : M.BoundedBy (M.insert x a) m := by
  by_cases hx : x ∈ a
  · refine h.mono ?_ hm.subset
    intro y hy
    exact (mem_insert.mp hy).elim (fun e => e.symm ▸ hx) id
  obtain ⟨f, hf⟩ := h.witness
  have hd : M.RelDef (fun y z => y = x ∧ z = n ∨ M.Edge f y z) := by set_definable
  refine hd.injection (M.insert x a) m ?_ ?_ ?_
  · intro y hy
    rcases mem_insert.mp hy with rfl | ha
    · exact ⟨n, hm.mem, .inl ⟨rfl, rfl⟩⟩
    · obtain ⟨z, hz, he⟩ := hf.1.total ha
      exact ⟨z, hm.subset _ hz, .inr he⟩
  · rintro u _ v _ t _ (⟨rfl, rfl⟩ | hv) (⟨e, rfl⟩ | ht)
    · rfl
    · exact (hx (hf.1.source ht)).elim
    · exact (hx (e ▸ hf.1.source hv)).elim
    · exact hf.1.unique hv ht
  · rintro u _ v _ t _ (⟨rfl, rfl⟩ | hv) (⟨rfl, e⟩ | ht)
    · rfl
    · exact (hn (hf.1.target ht)).elim
    · exact (hn (e ▸ hf.1.target hv)).elim
    · exact hf.unique hv ht

theorem BoundedBy.cases_next (h : M.BoundedBy a m) (hm : M.Next n m) :
    M.BoundedBy a n ∨
      ∃ x ∈ a, ∃ b, b ⊆ a ∧ x ∉ b ∧ M.BoundedBy b n ∧ a = M.insert x b := by
  obtain ⟨f, hf⟩ := h.witness
  by_cases he : ∃ x, M.Edge f x n
  · obtain ⟨x, hx⟩ := he
    let b := M.cut a fun t => t ≠ x
    have eb (t) : t ∈ b ↔ t ∈ a ∧ t ≠ x := mem_cut
    have hs : b ⊆ a := fun t ht => ((eb t).mp ht).1
    refine .inr ⟨x, hf.1.source hx, b, hs, fun ht => ((eb x).mp ht).2 rfl,
      hf.restrict hs ?_, ?_⟩
    · intro t ht z hz
      rcases hm.cases (hf.1.target hz) with rfl | he
      · exact (((eb t).mp ht).2 (hf.unique hz hx)).elim
      · exact he
    · apply eq_of_subsets
      · intro t ht
        apply mem_insert.mpr
        exact (Classical.em (t = x)).imp_right fun e => (eb t).mpr ⟨ht, e⟩
      · intro t ht
        exact (mem_insert.mp ht).elim (fun e => e.symm ▸ hf.1.source hx) (hs _)
  · refine .inl (hf.restrict (subset_refl _) ?_)
    intro t _ z hz
    exact (hm.cases (hf.1.target hz)).elim (fun e => (he ⟨t, e ▸ hz⟩).elim) id

namespace Topology.Finite

theorem zero (hw : M.Naturals w) (h : M.IsZero a) : Finite M w a := by
  obtain ⟨e, he, _⟩ := hw.zero
  exact ⟨e, he, BoundedBy.of_subset (h.subset e)⟩

theorem subset (h : Finite M w a) (hb : b ⊆ a) : Finite M w b := by
  obtain ⟨n, hn, hf⟩ := h
  exact ⟨n, hn, hf.mono hb (subset_refl _)⟩

theorem insert (h : Finite M w a) (hw : M.Naturals w) (x : M.Domain) :
    Finite M w (M.insert x a) := by
  obtain ⟨n, hn, hf⟩ := h
  obtain ⟨m, hm, hs⟩ := hw.step n hn
  exact ⟨m, hm, hf.insert (hw.irrefl hn) hs x⟩

theorem single (hw : M.Naturals w) (x : M.Domain) : Finite M w (M.single x) := by
  obtain ⟨e, _, he⟩ := hw.zero
  exact ((zero hw he).insert hw x).subset fun t ht =>
    mem_insert.mpr (.inl ((mem_single x t).mp ht))

end Topology.Finite

end TopologyByExample.Forcing.MembershipModel
