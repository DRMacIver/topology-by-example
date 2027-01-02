/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Finite

/-!
# Finite-set induction with internal predicates

A definable property true of the empty set and preserved by adjoining
one element holds for every internally finite set. A bound on the
original finite set lets us use one Separation instance to name the
good subsets for the subsequent induction on natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


open Topology

/-- A relational spelling of binary union for first-order definitions. -/
def IsJoin (M : MembershipModel.{u}) (a b c : M.Domain) : Prop :=
  ∀ x, x ∈ c ↔ x ∈ a ∨ x ∈ b

derive_membership IsJoin

variable {a b c x w : M.Domain}

theorem isJoin [M.Has .pairing] [M.Has .union] (a b : M.Domain) :
    M.IsJoin a b (M.join a b) := fun _ => mem_join

theorem IsJoin.eq [M.Has .pairing] [M.Has .union] [M.Has .extensionality]
    (h : M.IsJoin a b c) : c = M.join a b := ext fun x => (h x).trans mem_join.symm

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

namespace Topology.Finite

theorem induction (h : Finite M w a) (hw : M.Naturals w) {P : M.Domain → Prop}
    (hz : ∀ e, M.IsZero e → P e)
    (hs : ∀ b, b ⊆ a → Finite M w b → P b → ∀ x ∈ a, x ∉ b → P (M.insert x b))
    (hd : M.ClassDef P := by set_definable) : P a := by
  let G := M.cut (M.power a) P hd
  have mem (b) : b ∈ G ↔ b ⊆ a ∧ P b := mem_cut.trans (and_congr mem_power Iff.rfl)
  obtain ⟨n, hn, ha⟩ := h
  suffices ∀ s, s ⊆ a → M.BoundedBy s n → s ∈ G from
    ((mem _).mp (this a (subset_refl _) ha)).2
  refine hw.induction (P := fun m => ∀ s, s ⊆ a → M.BoundedBy s m → s ∈ G)
    (by set_definable) ?_ ?_ n hn
  · intro e he s hsa hb
    exact (mem s).mpr ⟨hsa, hz s (hb.zero he)⟩
  · intro m hm ih k hk s hsa hb
    rcases hb.cases_next hk with h' | ⟨x, hx, b, hbs, hxb, hb', e⟩
    · exact ih s hsa h'
    · have hba := subset_trans hbs hsa
      have hp := ((mem b).mp (ih b hba hb')).2
      exact (mem s).mpr ⟨hsa, e.symm ▸ hs b hba ⟨m, hm, hb'⟩ hp x (hsa _ hx) hxb⟩

theorem join (h : Finite M w a) (k : Finite M w b) (hw : M.Naturals w) :
    Finite M w (M.join a b) := by
  suffices ∃ c, M.IsJoin a b c ∧ Finite M w c by
    obtain ⟨c, hc, hfin⟩ := this
    exact hc.eq ▸ hfin
  refine h.induction hw (P := fun s => ∃ c, M.IsJoin s b c ∧ Finite M w c) ?_ ?_
  · intro e he
    exact ⟨b, fun t => ⟨.inr, fun hs => hs.elim (fun et => (he t et).elim) id⟩, k⟩
  · rintro s _ _ ⟨c, hc, hfin⟩ x _ _
    refine ⟨M.insert x c, ?_, hfin.insert hw x⟩
    intro t
    rw [mem_insert, mem_insert, hc t, or_assoc]

end Topology.Finite

end TopologyByExample.Forcing.MembershipModel
