/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FiniteInduction
public import TopologyByExample.Forcing.Logic.Sequences

/-!
# Tails of internal sets of indices

A finite bound can be moved past all the elements of a model-finite
set. Uniformity over such a set requires a definable dependence on
the index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Topology

open ZFFormula

variable (M : MembershipModel.{u})


/-- Eventually along the indices in A, using strict upper bounds in ω. -/
def OnTail (w A : M.Domain) (P : M.Domain → Prop) : Prop :=
  ∃ k ∈ w, ∀ n ∈ A, k ∈ n → P n

variable {M} {w A B F : M.Domain} {P Q : M.Domain → Prop}

theorem OnTail.weaken (h : OnTail M w A P) (k : ∀ n ∈ A, P n → Q n) : OnTail M w A Q := by
  obtain ⟨m, hm, hp⟩ := h
  exact ⟨m, hm, fun n hn hmn => k n hn (hp n hn hmn)⟩

theorem OnTail.restrict (h : OnTail M w A P) (hb : B ⊆ A) : OnTail M w B P := by
  obtain ⟨m, hm, hp⟩ := h
  exact ⟨m, hm, fun n hn => hp n (hb _ hn)⟩

theorem OnTail.of_all (hw : M.Naturals w) (h : ∀ n ∈ A, P n) : OnTail M w A P := by
  obtain ⟨e, he, _⟩ := hw.zero
  exact ⟨e, he, fun n hn _ => h n hn⟩

theorem OnTail.exists (h : OnTail M w A P) (ha : Cofinal M w A) : ∃ n ∈ A, P n := by
  obtain ⟨m, hm, hp⟩ := h
  obtain ⟨n, hn, hmn⟩ := ha m hm
  exact ⟨n, hn, hp n hn hmn⟩

theorem Cofinal.mono (h : Cofinal M w A) (hs : A ⊆ B) : Cofinal M w B := by
  intro n hn
  obtain ⟨k, hk, hnk⟩ := h n hn
  exact ⟨k, hs _ hk, hnk⟩

theorem cofinal_self (hw : M.Naturals w) : Cofinal M w w := by
  intro n hn
  obtain ⟨k, hk, hnk⟩ := hw.step n hn
  exact ⟨k, hk, hnk.mem⟩

variable [M.Has .extensionality] [M.Has .separation]

theorem OnTail.and (h : OnTail M w A P) (k : OnTail M w A Q)
    (hw : M.Naturals w) (ha : A ⊆ w) : OnTail M w A fun n => P n ∧ Q n := by
  obtain ⟨i, hi, hp⟩ := h
  obtain ⟨j, hj, hq⟩ := k
  obtain ⟨m, hm, him, hjm⟩ := hw.upper hi hj
  refine ⟨m, hm, fun n hn hmn => ?_⟩
  have ht := hw.transitive (ha n hn) hmn
  exact ⟨hp n hn (ht _ him), hq n hn (ht _ hjm)⟩

variable [M.Has .pairing] [M.Has .union] [M.Has .powerset]

theorem Finite.bounded (h : Finite M w A) (hw : M.Naturals w) (ha : A ⊆ w) :
    ∃ n ∈ w, A ⊆ n := by
  refine h.induction hw (P := fun s => ∃ n ∈ w, s ⊆ n) ?_ ?_
  · intro e he
    obtain ⟨k, hk, _⟩ := hw.zero
    exact ⟨k, hk, he.subset k⟩
  · rintro s _ _ ⟨n, hn, hs⟩ x hx _
    obtain ⟨k, hk, hnk, hxk⟩ := hw.upper hn (ha _ hx)
    refine ⟨k, hk, fun t ht => ?_⟩
    exact (mem_insert.mp ht).elim (fun e => e.symm ▸ hxk)
      fun ts => hw.transitive hk hnk _ (hs _ ts)

theorem cofinal_iff (hw : M.Naturals w) (ha : A ⊆ w) : Cofinal M w A ↔ ¬ Finite M w A := by
  constructor
  · intro hc hf
    obtain ⟨k, hk, h⟩ := hf.bounded hw ha
    obtain ⟨n, hn, hkn⟩ := hc k hk
    exact hw.irrefl hk (hw.transitive hk (h _ hn) _ hkn)
  · intro hf n hn
    apply Classical.byContradiction
    intro hc
    obtain ⟨m, hm, hnm⟩ := hw.step n hn
    refine hf ⟨m, hm, BoundedBy.of_subset ?_⟩
    intro k hk
    rcases hw.compare (ha _ hk) hn with e | e | e
    · exact hnm.subset _ e
    · exact e.symm ▸ hnm.mem
    · exact (hc ⟨k, hk, e⟩).elim

theorem Finite.onTail (h : Finite M w F) (hw : M.Naturals w) (ha : A ⊆ w)
    {R : M.Domain → M.Domain → Prop} (hp : ∀ i ∈ F, OnTail M w A (R i))
    (hd : M.RelDef R := by set_definable) :
    OnTail M w A fun n => ∀ i ∈ F, R i n := by
  obtain ⟨g, hg⟩ := hd.code F A
  have e (i) (hi : i ∈ F) (n) (hn : n ∈ A) : M.Edge g i n ↔ R i n :=
    (edge_iff.trans (hg.edge i n)).trans
      ⟨fun t => t.2.2, fun t => ⟨hi, hn, t⟩⟩
  suffices OnTail M w A (fun n => ∀ i ∈ F, M.Edge g i n) from
    this.weaken (fun n hn p i hi => (e i hi n hn).mp (p i hi))
  refine h.induction hw (P := fun s => OnTail M w A fun n => ∀ i ∈ s, M.Edge g i n)
    ?_ ?_ (by set_definable unfolding OnTail)
  · exact fun _ he => OnTail.of_all hw fun _ _ i hi => (he i hi).elim
  · intro s _ _ ih x hx _
    refine (ih.and (hp x hx) hw ha).weaken ?_
    intro n hn h i hi
    rcases mem_insert.mp hi with rfl | eis
    · exact (e _ hx _ hn).mpr h.2
    · exact h.1 i eis

end TopologyByExample.Forcing.MembershipModel.Topology
