/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Composition
public import TopologyByExample.Forcing.Definability.Choice

/-!
# Factoring complete embeddings through presentations

Suppose a map of conditions factors through a complete embedding. To
obtain a complete embedding into its domain it suffices to lift conditions
monotonically and preserve the top. A definable choice of possible lifts
allows us to select a factor in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q R : ForcingPoset V}

/-- A definable family of lifts through a complete embedding, with every choice
preserving the order and top, gives an internal factorization. -/
theorem exists_factor (i : CompleteEmbedding P R) (j : CompleteEmbedding Q R)
    {F : ZFSet.{u} → ZFSet.{u} → Prop} (hF : Definable2 V F)
    (total : ∀ p ∈ P.P, ∃ q ∈ Q.P, F p q)
    (lift : ∀ p ∈ P.P, ∀ q ∈ Q.P, F p q → apply j.fn q = apply i.fn p)
    (top : ∀ q ∈ Q.P, F P.one q → q = Q.one)
    (mono : ∀ ⦃p p' q q'⦄, P.Le p p' → q ∈ Q.P → q' ∈ Q.P →
      F p q → F p' q' → Q.Le q q') :
    ∃ k : CompleteEmbedding P Q, j.comp k = i ∧ ∀ p ∈ P.P, F p (apply k.fn p) := by
  obtain ⟨f, hf, hfn, h⟩ := exists_selector_of_definable P.P_mem Q.P_mem hF total
  have hm {p} (hp : p ∈ P.P) := apply_mem_codomain hfn hp
  have he {p} (hp : p ∈ P.P) := lift p hp _ (hm hp) (h p hp)
  let k : CompleteEmbedding P Q :=
    { fn := f
      fn_mem := hf
      isFunc := hfn
      map_one := top _ (hm P.one_mem_P) (h _ P.one_mem_P)
      mono := fun _ hp _ hp' hl ↦ mono hl (hm hp) (hm hp') (h _ hp) (h _ hp')
      incompat := by
        rintro p hp p' hp' hne ⟨q, hq, hl, hl'⟩
        apply i.incompat _ hp _ hp' hne
        rw [← he hp, ← he hp']
        exact ⟨_, j.apply_mem_P hq, j.mono _ hq _ (hm hp) hl, j.mono _ hq _ (hm hp') hl'⟩
      reduction := by
        intro q hq
        obtain ⟨p, hp, hr⟩ := i.reduction _ (j.apply_mem_P hq)
        refine ⟨p, hp, fun p' hp' hl ↦ j.compat_of_apply (hm hp') hq ?_⟩
        rw [he hp']
        exact hr _ hp' hl }
  exact ⟨k, ext fun p hp ↦ (j.comp_apply k hp).trans (he hp), h⟩

end TopologyByExample.Forcing.CompleteEmbedding
