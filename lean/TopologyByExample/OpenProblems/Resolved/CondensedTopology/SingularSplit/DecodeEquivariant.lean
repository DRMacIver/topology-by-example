/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeRelabel
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Equivariance, including invalid codes

Applying the inverse action detects all illegal codes.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode.Moves

open Forcing Forcing.TransitiveModel Atoms

open SplitCopy

variable {V N N' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] [TransitiveModel N']
  {A L g g' p q x T T' Y Y' : ZFSet.{u}} {m b : Equiv.Perm ZFSet.{u}}
  (e : Moves V A L g g' m b) (hL : L ∈ N) (hT : T ∈ N) (hf : ZFSet.IsFunc L Y T)
  (hL' : L ∈ N') (hT' : T' ∈ N') (hf' : ZFSet.IsFunc L Y' T')
  (h : SameReals N N') (ht : ∀ i ∈ L, apply T' (b i) = apply T i)

include e hL hT hf hL' hT' hf' h ht

theorem exists_valid (hs : V ⊆ N') (hx : x ∈ Syntax.W V A)
    (hv : Valid N (aleph1In V) L g T x p) :
    ∃ q ∈ N', Relabel b p q ∧ Valid N' (aleph1In V) L g' T' (m x) q := by
  obtain ⟨q, hr⟩ := exists_relabel b hv.2.2.1
  have hq : q ∈ (Factor.array hL' hT' hf').product.P :=
    Relabel.mem_product h e.lab ht hr ((Factor.legal_iff hL hT hf).1 hv.2)
  have hm := trans (Factor.array hL' hT' hf').product.P_mem hq
  exact ⟨q, hm, hr, e.valid hs hx hv hr hm ((Factor.legal_iff hL' hT' hf').2 hq)⟩

theorem value (hs : V ⊆ N) (hs' : V ⊆ N') (hx : x ∈ Syntax.W V A)
    (hv : Value N (aleph1In V) L g T x p) :
    ∃ q ∈ N', Relabel b p q ∧ Value N' (aleph1In V) L g' T' (m x) q := by
  rcases hv with hv | ⟨rfl, hbad⟩
  · obtain ⟨q, hq, hr, hv'⟩ := e.exists_valid hL hT hf hL' hT' hf' h ht hs' hx hv
    exact ⟨q, hq, hr, .inl hv'⟩
  refine ⟨∅, empty_mem _, fun _ ↦ by simp, .inr ⟨rfl, ?_⟩⟩
  rintro ⟨q, _, hv⟩
  have h' : ∀ i ∈ L, apply T (b.symm i) = apply T' i := by
    intro i hi
    obtain ⟨i, rfl⟩ := b.surjective i
    rw [b.symm_apply_apply, ht i ((e.lab i).1 hi)]
  obtain ⟨p, hp, _, hpp⟩ := e.symm.exists_valid hL' hT' hf' hL hT hf h.symm h' hs
    ((e.code _).2 hx) hv
  rw [m.symm_apply_apply] at hpp
  exact hbad ⟨p, hp, hpp⟩

theorem relabel (hs : V ⊆ N) (hs' : V ⊆ N') (hx : x ∈ Syntax.W V A)
    (hv : Value N (aleph1In V) L g T x p) (hq : q ∈ N')
    (hv' : Value N' (aleph1In V) L g' T' (m x) q) : Relabel b p q := by
  obtain ⟨q', hq', hr, hh⟩ := e.value hL hT hf hL' hT' hf' h ht hs hs' hx hv
  exact Value.unique isOrdinal_aleph1In hq' hq hh hv' ▸ hr

assert_standard_axioms relabel

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode.Moves
