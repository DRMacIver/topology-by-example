/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeMove
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Equivariance of the product decoder

The total decoder renames precisely the labels of the product.
It also sends an illegal code to another illegal code.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode

open Forcing Forcing.TransitiveModel Atoms

open SplitCopy

variable {V N N' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] [TransitiveModel N']
  {A I L g g' t K n u v p q x y T T' Y Y' : ZFSet.{u}} {m b : Equiv.Perm ZFSet.{u}}

omit [TransitiveModel N] [TransitiveModel N'] in
theorem match_move {R R' : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Match R x y) (he : ∀ a, m a ∈ m x ↔ a ∈ x)
    (ht : ∀ a ∈ x, ∀ c ∈ y, R a c → R' (m a) c) :
    Match R' (m x) y := by
  constructor
  · intro a ha
    obtain ⟨a, rfl⟩ := m.surjective a
    have h' := (he a).1 ha
    obtain ⟨c, hc, hi⟩ := h.1 a h'
    exact ⟨c, hc, ht _ h' _ hc hi⟩
  intro c hc
  obtain ⟨a, ha, hi⟩ := h.2 c hc
  exact ⟨_, (he a).2 ha, ht _ ha _ hc hi⟩

theorem exists_relabel (b : Equiv.Perm ZFSet.{u}) (hp : IsFunction p) :
    ∃ q, Relabel b p q := by
  refine ⟨mapset (fun i ↦ ZFSet.pair (b i) (apply p i)) (dom p), fun t ↦ ?_⟩
  rw [mem_mapset]
  constructor
  · rintro ⟨i, hi, rfl⟩
    exact ⟨_, _, pair_apply_mem hp hi, rfl⟩
  rintro ⟨i, v, hi, rfl⟩
  exact ⟨i, mem_dom.2 ⟨_, hi⟩, congrArg _ (apply_eq_of_mem hp hi)⟩

namespace Moves

variable (e : Moves V A L g g' m b)

include e

omit [TransitiveModel N] in
theorem leaf (hs : V ⊆ N') (hu : u ∈ Syntax.W V A)
    (hv : v ∈ N') (h : Leaf N g u v) : Leaf N' g' (m u) v := by
  obtain ⟨i, hi, t, _, K, _, rfl, rfl, h⟩ := h
  obtain ⟨hi', ht⟩ := pair_down e.mem e.large hu
  rw [e.pair _ hi' _ ht, e.ord _ (omega_subset_aleph1In hi)]
  exact ⟨i, hi, _, hs (trans (Syntax.W_mem e.mem) ((e.code _).2 ht)), _,
    (of_pair_mem hv).2, rfl, rfl, e.names ht h⟩

theorem slot (hs : V ⊆ N') (hu : u ∈ Syntax.W V A) (hv : v ∈ N')
    (h : Slot N g u v) (hvalid : v ∈ Factor.conditions N K) : Slot N' g' (m u) v := by
  obtain ⟨a, _, E, _, F, _, rfl, rfl, h⟩ := h
  obtain ⟨ha, hE⟩ := pair_down e.mem e.large hu
  have hn : E ∉ A := by
    intro he
    obtain ⟨_, _, _, _, _, _, _, _, h, _⟩ := h.1 _ (e.zero _ he)
    exact pair_ne _ _ h.symm
  obtain ⟨ha', hf⟩ := of_pair_mem hv
  rw [e.pair _ ha _ hE, e.fixes_stem (Factor.mem_conditions.1 hvalid).1]
  refine ⟨_, ha', _, hs (trans (Syntax.W_mem e.mem) ((e.code _).2 hE)), _, hf, rfl, rfl,
    match_move h (e.elem _ hE hn) fun z hz w hw hh ↦ ?_⟩
  exact e.leaf hs (Syntax.subset_of_not_atom e.mem hE hn hz) (trans hf hw) hh

theorem item (hs : V ⊆ N') (hu : u ∈ Syntax.W V A) (hv : ZFSet.pair (b n) v ∈ N')
    (h : Item N (aleph1In V) L g u (ZFSet.pair n v)) (hvalid : v ∈ Factor.conditions N K) :
    Item N' (aleph1In V) L g' (m u) (ZFSet.pair (b n) v) := by
  obtain ⟨i, hi, x, _, y, _, rfl, he, h⟩ := h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
  obtain ⟨hi', hx⟩ := pair_down e.mem e.large hu
  rw [e.pair _ hi' _ hx, e.point _ hi]
  exact ⟨_, (e.lab _).2 hi, _, hs (trans (Syntax.W_mem e.mem) ((e.code _).2 hx)), _,
    (of_pair_mem hv).2, rfl, rfl, e.slot hs hx (of_pair_mem hv).2 h hvalid⟩

theorem valid (hs : V ⊆ N') (hx : x ∈ Syntax.W V A)
    (h : Valid N (aleph1In V) L g T x p) (hrel : Relabel b p q)
    (hq : q ∈ N') (hl : Factor.Legal N' L T' q) :
    Valid N' (aleph1In V) L g' T' (m x) q := by
  have hn : x ∉ A := by
    intro he
    obtain ⟨_, _, _, _, _, _, _, _, h, _⟩ := h.1.1 _ (e.zero _ he)
    exact pair_ne _ _ h.symm
  have hu := Syntax.subset_of_not_atom e.mem hx hn
  have ha {a v} (hp : ZFSet.pair a v ∈ p) : v ∈ Factor.conditions N (apply T a) :=
    apply_eq_of_mem h.2.2.1 hp ▸ (h.2.2.2 a (mem_dom.2 ⟨_, hp⟩)).2
  refine ⟨⟨fun z hz ↦ ?_, fun t ht ↦ ?_⟩, hl⟩
  · obtain ⟨z, rfl⟩ := m.surjective z
    have hz' := (e.elem _ hx hn _).1 hz
    obtain ⟨t, ht, hh⟩ := h.1.1 z hz'
    obtain ⟨a, v, rfl⟩ := h.2.2.1.1 _ ht
    have ht' := hrel.pair_mem.2 ht
    exact ⟨_, ht', e.item hs (hu hz') (trans hq ht') hh (ha ht)⟩
  obtain ⟨a, v, ht', rfl⟩ := (hrel _).1 ht
  obtain ⟨z, hz, hh⟩ := h.1.2 _ ht'
  exact ⟨_, (e.elem _ hx hn _).2 hz, e.item hs (hu hz) (trans hq ht) hh (ha ht')⟩

end Moves

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode
