/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeEquivariant
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Actions on the decoder from actions on atoms

The compatibility statement applies to external renamings and to flips
of any internal set of Cohen bits.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode.Moves

open Forcing Forcing.TransitiveModel Atoms

open SplitCopy

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
  {I A L g g' p q x T Y : ZFSet.{u}} {m b : Equiv.Perm ZFSet.{u}}
  {f : ZFSet.{u} → ZFSet.{u}}

theorem of_syntax (hi : I ∈ V) (hl : L ∈ V)
    (he : A = alphabet (aleph1In V) I L)
    (hf : Syntax.Local V A f) (hfa : ∀ a ∈ A, f a ∈ A)
    (hc : ∀ x, m x ∈ Syntax.W V A ↔ x ∈ Syntax.W V A)
    (hm : ∀ x ∈ Syntax.W V A, m x = Syntax.move A f x)
    (hb : ∀ i, b i ∈ L ↔ i ∈ L)
    (hf' : ∀ i ∈ L, f (label (aleph1In V) i) = label (aleph1In V) (b i))
    (hs : g ⊆ Syntax.W V A) (hg : ∀ p, m p ∈ g' ↔ p ∈ g) : Moves V A L g g' m b := by
  subst A
  have ha := alphabet_mem aleph1In_mem hi hl
  have hla := Atoms.large hi hl
  have he := fun i (h : i ∈ L) ↦ (mem_label (I := I) (isOrdinal_aleph1In (M := V))).2 h
  refine ⟨ha, hla, fun _ h ↦ atom_zero h, he, hb, hc, ?_, ?_, ?_, ?_, ?_, hs, hg⟩
  · intro w hw
    rw [hm w hw]
    by_cases ht : w ∈ alphabet (aleph1In V) I L
    · rw [Syntax.move_atom ht]
      exact iff_of_true (hfa _ ht) ht
    exact iff_of_false (fun h ↦ hla _ h (hf.node ha hw ht)) ht
  · intro i h
    rw [hm _ (Syntax.atom_mem ha (he i h)), Syntax.move_atom (he i h), hf' i h]
  · intro i h
    rw [hm _ (Syntax.ordinal_mem ha h), Syntax.move_ordinal hla h]
  · intro x hx y hy
    rw [hm _ (Syntax.pair ha hx hy), hm _ hx, hm _ hy, Syntax.move_pair hla
      (trans (Syntax.W_mem ha) hx) (trans (Syntax.W_mem ha) hy)]
  · intro y hy hn z
    rw [hm _ hy, Syntax.mem_move hn]
    constructor
    · rintro ⟨u, hu, h⟩
      have h' := hm u (Syntax.subset_of_not_atom ha hy hn hu)
      exact m.injective (h'.trans h.symm) ▸ hu
    exact fun h ↦ ⟨z, h, hm z (Syntax.subset_of_not_atom ha hy hn h)⟩

/-- When no label moves, values of corresponding codes are equal. -/
theorem fixed_value (e : Moves V A L g g' m (Equiv.refl _)) (hs : V ⊆ N) (hx : x ∈ Syntax.W V A)
    (hl : L ∈ N) (ht : T ∈ N) (hf : ZFSet.IsFunc L Y T)
    (hv : Value N (aleph1In V) L g T x p) :
    Value N (aleph1In V) L g' T (m x) p := by
  obtain ⟨q, _, hr, hq⟩ := e.value hl ht hf hl ht hf (fun _ _ ↦ Iff.rfl) (fun _ _ ↦ rfl)
    hs hs hx hv
  have he : q = p := by
    ext z
    rw [hr]
    constructor
    · rintro ⟨a, w, ha, rfl⟩
      exact ha
    intro hz
    rcases hv with h | ⟨rfl, _⟩
    · obtain ⟨i, w, rfl⟩ := h.2.2.1.1 _ hz
      exact ⟨_, _, hz, rfl⟩
    exact (ZFSet.notMem_empty _ hz).elim
  exact he ▸ hq

theorem fixed_eq (e : Moves V A L g g' m (Equiv.refl _)) (hs : V ⊆ N) (hx : x ∈ Syntax.W V A)
    (hl : L ∈ N) (ht : T ∈ N) (hf : ZFSet.IsFunc L Y T)
    (hp : p ∈ N) (hq : q ∈ N)
    (hv : Value N (aleph1In V) L g T x p) (hv' : Value N (aleph1In V) L g' T (m x) q) :
    p = q :=
  Value.unique isOrdinal_aleph1In hp hq (e.fixed_value hs hx hl ht hf hv) hv'

assert_standard_axioms of_syntax
assert_standard_axioms fixed_eq

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode.Moves
