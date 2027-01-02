/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeOrder
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxPair
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyProduct
import TopologyByExample.Forcing.Model.Elements

/-!
# Renaming the labels in a coded product

The action is determined on ordinal leaves, labels and entry sets.
In particular the renaming need not be an internal permutation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode

open Forcing Forcing.TransitiveModel Atoms

open SplitCopy

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A x y z I L g g' t K n : ZFSet.{u}} {m b : Equiv.Perm ZFSet.{u}}

theorem pair_ne (x y : ZFSet.{u}) : ZFSet.pair x y ≠ ∅ := by
  intro h
  have he : ({x} : ZFSet.{u}) ∈ ZFSet.pair x y := ZFSet.mem_pair.2 (.inl rfl)
  exact ZFSet.notMem_empty _ (h ▸ he)

theorem pair_down (hA : A ∈ V) (hl : Syntax.Large V A)
    (h : ZFSet.pair x y ∈ Syntax.W V A) : x ∈ Syntax.W V A ∧ y ∈ Syntax.W V A := by
  obtain ⟨hx, hy⟩ := of_pair_mem (trans (Syntax.W_mem hA) h)
  have hm := insert_mem hx (singleton_mem hy)
  have hu := Syntax.subset_of_not_atom hA h (fun he ↦ hl _ he
    (isCountableIn_upair (singleton_mem hx) hm))
  have hk := Syntax.subset_of_not_atom hA (hu (ZFSet.mem_pair.2 (.inr rfl)))
    (fun he ↦ hl _ he (isCountableIn_upair hx hy))
  exact ⟨hk (ZFSet.mem_pair.2 (.inl rfl)), hk (ZFSet.mem_pair.2 (.inr rfl))⟩

theorem atom_zero (h : x ∈ alphabet (aleph1In V) I L) : ∅ ∈ x := by
  rcases mem_alphabet.1 h with ⟨_, _, rfl⟩ | ⟨_, _, rfl⟩ <;>
    exact ZFSet.mem_insert_of_mem _ (omega_subset_aleph1In ZFSet.omega_zero)

/-- Compatibility of a permutation of codes with one of labels and
the two generic filters. -/
structure Moves (V : Set ZFSet.{u}) [TransitiveModel V] (A L g g' : ZFSet.{u})
    (m b : Equiv.Perm ZFSet.{u}) : Prop where
  mem : A ∈ V
  large : Syntax.Large V A
  zero : ∀ a ∈ A, ∅ ∈ a
  has : ∀ i ∈ L, label (aleph1In V) i ∈ A
  lab : ∀ i, b i ∈ L ↔ i ∈ L
  code : ∀ w, m w ∈ Syntax.W V A ↔ w ∈ Syntax.W V A
  atom : ∀ w ∈ Syntax.W V A, m w ∈ A ↔ w ∈ A
  point : ∀ i ∈ L, m (label (aleph1In V) i) = label (aleph1In V) (b i)
  ord : ∀ i ∈ aleph1In V, m i = i
  pair : ∀ x ∈ Syntax.W V A, ∀ y ∈ Syntax.W V A,
    m (ZFSet.pair x y) = ZFSet.pair (m x) (m y)
  elem : ∀ y ∈ Syntax.W V A, y ∉ A → ∀ x, m x ∈ m y ↔ x ∈ y
  sub : g ⊆ Syntax.W V A
  image : ∀ p, m p ∈ g' ↔ p ∈ g

namespace Moves

variable (e : Moves V A L g g' m b)

include e

theorem inv_code (h : x ∈ Syntax.W V A) : m.symm x ∈ Syntax.W V A :=
  (e.code _).1 (by rwa [m.apply_symm_apply])

theorem symm : Moves V A L g' g m.symm b.symm where
  mem := e.mem
  large := e.large
  zero := e.zero
  has := e.has
  lab i := by simpa using (e.lab (b.symm i)).symm
  code w := by simpa using (e.code (m.symm w)).symm
  atom w hw := by simpa using (e.atom _ (e.inv_code hw)).symm
  point i hi := by
    have h : b.symm i ∈ L := (e.lab _).1 (by rwa [b.apply_symm_apply])
    rw [Equiv.symm_apply_eq, e.point _ h, b.apply_symm_apply]
  ord i hi := by rw [Equiv.symm_apply_eq, e.ord i hi]
  pair x hx y hy := by
    rw [Equiv.symm_apply_eq, e.pair _ (e.inv_code hx) _ (e.inv_code hy)]
    simp
  elem y hy hn x := by
    have h := e.inv_code hy
    have h' : m.symm y ∉ A := fun u ↦ hn (by simpa using (e.atom _ h).2 u)
    simpa using (e.elem _ h h' (m.symm x)).symm
  sub := by
    intro p hp
    obtain ⟨p, rfl⟩ := m.surjective p
    exact (e.code _).2 (e.sub ((e.image _).1 hp))
  image p := by simpa using (e.image (m.symm p)).symm


theorem fixes_digit (hz : z ∈ ZFSet.prod ZFSet.omega (zfNat 2)) : m z = z := by
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.1 hz
  have hi' : i ∈ aleph1In V := omega_subset_aleph1In hi
  have hj' : j ∈ aleph1In V :=
    isOrdinal_aleph1In.isTransitive _ (omega_subset_aleph1In (zfNat_mem_omega 2)) hj
  rw [e.pair _ (Syntax.ordinal_mem e.mem hi') _ (Syntax.ordinal_mem e.mem hj'),
    e.ord i hi', e.ord j hj']

theorem fixes_set (hx : x ∈ Syntax.W V A) (hn : x ∉ A) (hf : ∀ z ∈ x, m z = z) :
    m x = x := by
  ext y
  obtain ⟨z, rfl⟩ := m.surjective y
  rw [e.elem _ hx hn]
  constructor
  · exact fun hz ↦ by rwa [hf z hz]
  intro hz
  rwa [m.injective (hf _ hz)] at hz

theorem fixes_seq (hx : x ∈ rndBinSeqs) : m x = x := by
  have hm := seq_codes e.mem hx
  have hc : IsCountableIn V (ZFSet.prod ZFSet.omega (zfNat 2)) :=
    isCountableIn_prod omega_mem zfNat_two_mem isCountableIn_omega
      (isCountableIn_of_mem_aleph1In (omega_subset_aleph1In (zfNat_mem_omega _)))
  have hn : x ∉ A := fun h ↦ e.large x h
    (isCountableIn_of_subset (trans (Syntax.W_mem e.mem) hm) (prod_mem omega_mem zfNat_two_mem)
      (seq_sub hx) hc)
  exact e.fixes_set hm hn fun _ h ↦ e.fixes_digit (seq_sub hx h)

theorem fixes_stem {N : Set ZFSet.{u}} [TransitiveModel N] (hx : x ∈ sepA N) :
    m x = x := by
  have hm := stem_codes e.mem hx
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (M := N) (prod_mem omega_mem rndBinSeqs_mem)).1 hx
  have hn : x ∉ A := fun h ↦ e.large x h
    (isCountableIn_of_finite (trans (Syntax.W_mem e.mem) hm) hf)
  refine e.fixes_set hm hn fun z hz ↦ ?_
  obtain ⟨i, hi, s, hs, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
  have hi' : i ∈ aleph1In V := omega_subset_aleph1In hi
  rw [e.pair _ (Syntax.ordinal_mem e.mem hi') _ (seq_codes e.mem hs), e.ord _ hi', e.fixes_seq hs]

theorem has_iff (ht : t ∈ Syntax.W V A) (hn : t ∉ A) (hi : n ∈ ZFSet.omega)
    (hz : z ∈ ZFSet.prod ZFSet.omega (zfNat 2)) :
    Has g' (m t) n z ↔ Has g t n z := by
  have hi' : n ∈ aleph1In V := omega_subset_aleph1In hi
  have hiw := Syntax.ordinal_mem e.mem hi'
  have hzw := point_mem_codes e.mem hz
  have hiff (p) (hp : p ∈ g) :
      ZFSet.pair (m p) (ZFSet.pair n z) ∈ m t ↔ ZFSet.pair p (ZFSet.pair n z) ∈ t := by
    rw [← e.elem t ht hn (ZFSet.pair p (ZFSet.pair n z)), e.pair _ (e.sub hp) _
      (Syntax.pair e.mem hiw hzw), e.pair _ hiw _ hzw, e.ord _ hi', e.fixes_digit hz]
  constructor
  · rintro ⟨p, hp, h⟩
    obtain ⟨p, rfl⟩ := m.surjective p
    have h' := (e.image p).1 hp
    exact ⟨p, h', (hiff p h').1 h⟩
  rintro ⟨p, hp, h⟩
  exact ⟨_, (e.image _).2 hp, (hiff p hp).2 h⟩

theorem names (ht : t ∈ Syntax.W V A) (h : Names g t K) : Names g' (m t) K := by
  have hn : t ∉ A := fun he ↦ h.1 (e.zero _ he)
  have hg {x n} (hi : n ∈ ZFSet.omega) (hh : Graph g t n x) : Graph g' (m t) n x :=
    ⟨hh.1, fun z hz ↦ (hh.2 _ hz).trans (e.has_iff ht hn hi hz).symm⟩
  refine ⟨?_, fun n hi z hz hu ↦ ?_, fun x hx ↦ ?_⟩
  · rw [← e.ord _ (omega_subset_aleph1In ZFSet.omega_zero), e.elem t ht hn]
    exact h.1
  · obtain ⟨x, hx, hh⟩ := h.2.1 _ hi _ hz ((e.has_iff ht hn hi hz).1 hu)
    exact ⟨x, hx, hg hi hh⟩
  obtain ⟨hne, n, hi, hh⟩ := h.2.2 _ hx
  exact ⟨hne, n, hi, hg hi hh⟩

end Moves

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode
