/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch18

/-!
# Halbeisen 18.1: the four Cohen posets are equivalent

The item asserts that the four posets `C̄`, `C(ω)` and `C̄(ω)`, together with the literal Cohen
forcing `C`, are all equivalent. The equivalence `≈` is defined through generic extensions and is
not formalized here. What the proof establishes, and what is stated
here, are the three dense embeddings it uses: the inclusion of finite sequences of zeros and ones
into `Fn(ω, 2)`, the inclusion of finite sequences of naturals into `Fn(ω, ω)`, and a dense
embedding from finite sequences of naturals to finite sequences of zeros and ones. Each is a
claim about a named map, given as a local definition, and the existentials follow from them. The
chain `C ≈ C̄ ≈ C(ω) ≈ C̄(ω)` then gives the equivalence of all four by transitivity of `≈`, which
is not restated.

The sequence code of a finite sequence of naturals `p : n₀ → ω` is the book's construction: the
positions `b_k = (p(0) + ⋯ + p(k)) + k` are collected in a finite set, and the code is the
indicator sequence of that set up to `b_{n₀-1}`, with the empty sequence coded by itself. The
inclusion maps send a finite sequence to the finite partial function with the same values at the
initial segment of positions.

The item's two-clause dense embedding definition is the glossary's `IsDenseEmbedding`. The book's
word "equivalent" is read as "related by a dense embedding in one direction" for each pair; this
is the reading the book's own proof uses (a dense embedding suffices, by Fact 15.3).

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 18.1 (auxiliary). The finite partial function with the same values as the finite
sequence `l`, defined on the initial segment of `ℕ` of length `l.length`. -/
-- LOCAL DEF
def prefixFn (α : Type) (l : List α) : FnPoset ℕ α :=
  ⟨fun i => l[i]?, by
    refine (Set.finite_Iio l.length).subset ?_
    intro i hi
    by_contra h
    have hle : l.length ≤ i := not_lt.mp h
    have hnone : l[i]? = none := List.getElem?_eq_none hle
    have hi' : (l[i]?).isSome = true := hi
    rw [hnone] at hi'
    simp at hi'⟩

/-- Halbeisen 18.1 (the inclusion `ι₁` of `C̄` into `C`). The finite sequence of zeros and ones is
viewed as a finite partial function from `ℕ` to `Fin 2`. -/
-- LOCAL DEF
def cohenBarToFn (s : CohenBar) : CohenFn :=
  prefixFn (Fin 2) s

/-- Halbeisen 18.1 (the inclusion `ι_ω` of `C̄(ω)` into `C(ω)`). The finite sequence of naturals is
viewed as a finite partial function from `ℕ` to `ℕ`. -/
-- LOCAL DEF
def cohenBarOmegaToFn (s : CohenBarOmega) : CohenOmega :=
  prefixFn ℕ s

/-- Halbeisen 18.1 (auxiliary). The set of positions `b_k = (p 0 + ⋯ + p k) + k` for `k < length p`,
where `p` is a finite sequence of naturals. -/
-- LOCAL DEF
def omegaIndexSet (p : List ℕ) : Finset ℕ :=
  (Finset.range p.length).image fun k => (p.take (k + 1)).sum + k

/-- Halbeisen 18.1 (the map `h` from `C̄(ω)` to `C̄`). The empty sequence is sent to the empty
sequence. A non-empty sequence `p` of naturals is sent to the sequence of zeros and ones of length
`p.sum + p.length`, whose entry at `j` is one exactly when `j` is a position of `omegaIndexSet p`. -/
-- LOCAL DEF
def cohenBarOmegaCode (p : CohenBarOmega) : CohenBar :=
  let q : List ℕ := p
  if q = [] then ([] : List (Fin 2))
  else
    List.ofFn fun j : Fin (q.sum + q.length) =>
      if (j : ℕ) ∈ omegaIndexSet q then (1 : Fin 2) else 0

/-- Halbeisen 18.1. The inclusion of finite sequences of zeros and ones into the finite partial
functions from `ℕ` to `2` is a dense embedding, so `C̄` and `C` are equivalent. -/
theorem cohenBarToFn_isDenseEmbedding : IsDenseEmbedding cohenBarToFn := by
  sorry

/-- Halbeisen 18.1. The inclusion of finite sequences of naturals into the finite partial functions
from `ℕ` to `ℕ` is a dense embedding, so `C̄(ω)` and `C(ω)` are equivalent. -/
theorem cohenBarOmegaToFn_isDenseEmbedding : IsDenseEmbedding cohenBarOmegaToFn := by
  sorry

/-- Halbeisen 18.1. The map from finite sequences of naturals to finite sequences of zeros and ones
is a dense embedding, so `C̄(ω)` and `C̄` are equivalent. -/
theorem cohenBarOmegaCode_isDenseEmbedding : IsDenseEmbedding cohenBarOmegaCode := by
  sorry

/-- Halbeisen 18.1. The poset `C̄` admits a dense embedding into `C`, the existential form of the
first of the three dense embeddings. -/
theorem exists_dense_embedding_cohenBar_cohenFn :
    ∃ h : CohenBar → CohenFn, IsDenseEmbedding h :=
  ⟨cohenBarToFn, cohenBarToFn_isDenseEmbedding⟩

/-- Halbeisen 18.1. The poset `C̄(ω)` admits a dense embedding into `C(ω)`, the existential form of
the second of the three dense embeddings. -/
theorem exists_dense_embedding_cohenBarOmega_cohenOmega :
    ∃ h : CohenBarOmega → CohenOmega, IsDenseEmbedding h :=
  ⟨cohenBarOmegaToFn, cohenBarOmegaToFn_isDenseEmbedding⟩

/-- Halbeisen 18.1. The poset `C̄(ω)` admits a dense embedding into `C̄`, the existential form of the
third of the three dense embeddings. -/
theorem exists_dense_embedding_cohenBarOmega_cohenBar :
    ∃ h : CohenBarOmega → CohenBar, IsDenseEmbedding h :=
  ⟨cohenBarOmegaCode, cohenBarOmegaCode_isDenseEmbedding⟩

end Halbeisen
