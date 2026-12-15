/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.VanMillEberlein.Basic

/-!
# Van Mill's space is Corson compact

The coordinates of the embedding are indexed by a level `n`, a prefix `q : Fin n → Cantor` and a
finite binary word `b`; the coordinate is the indicator of the clopen set of sequences with prefix
`q` whose `n`-th term begins with `b`, provided `b` contains a `true` (so that the cylinder misses
`zero`), and is zero otherwise. These clopen indicators separate points, so they give a continuous
injection of a compact space into a product of lines, hence an embedding. A sequence `t` can only
have a nonzero coordinate when the prefix is that of `t`, so every point has countable support.

## Main declarations

* `VanMillEberlein.corsonCompactSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VanMillEberlein

/-- The index type of the Corson embedding. -/
abbrev Index : Type := Σ n : ℕ, (Fin n → Cantor) × (Σ k : ℕ, Fin k → Bool)

/-- The clopen set attached to an index. -/
def piece (γ : Index) : Set Space :=
  {t | (∀ i : Fin γ.1, t i = γ.2.1 i) ∧ (∀ i : Fin γ.2.2.1, t γ.1 i = γ.2.2.2 i) ∧
    ∃ i : Fin γ.2.2.1, γ.2.2.2 i = true}

theorem isClopen_piece (γ : Index) : IsClopen (piece γ) := by
  obtain ⟨n, q, k, b⟩ := γ
  by_cases hb : ∃ i : Fin k, b i = true
  · let q' : ℕ → Cantor := fun i => if h : i < n then q ⟨i, h⟩ else zero
    let W : Set Cantor := {c | ∀ i : Fin k, c i = b i}
    have hWc : IsClopen W := by
      have : W = ⋂ i : Fin k, (fun c : Cantor => c i) ⁻¹' {b i} := by
        ext c
        simp [W]
      rw [this]
      exact isClopen_iInter_of_finite fun i =>
        (isClopen_discrete {b i}).preimage (continuous_apply (i : ℕ))
    have hW : Punctured W := by
      refine ⟨hWc, fun h => ?_⟩
      obtain ⟨i, hi⟩ := hb
      have := h i
      simp [zero, hi] at this
    have : piece ⟨n, q, k, b⟩ = gen n q' W := by
      ext t
      simp only [piece, mem_gen, mem_ofPred_eq, W]
      constructor
      · rintro ⟨h1, h2, -⟩
        refine ⟨fun i hi => ?_, h2⟩
        simp only [q', dite_eq_left hi]
        exact h1 ⟨i, hi⟩
      · rintro ⟨h1, h2⟩
        refine ⟨fun i => ?_, h2, hb⟩
        have := h1 i i.isLt
        simpa [q'] using this
    rw [this]
    exact isClopen_gen hW
  · have : piece ⟨n, q, k, b⟩ = ∅ := by
      ext t
      simp only [piece, mem_ofPred_eq, mem_empty_iff_false, iff_false]
      exact fun h => hb h.2.2
    rw [this]
    exact isClopen_empty

/-- The Corson embedding. -/
noncomputable def embed (t : Space) (γ : Index) : ℝ := by
  classical
  exact if t ∈ piece γ then 1 else 0

theorem continuous_embed : Continuous embed := by
  refine continuous_pi fun γ => ?_
  have h := (continuous_boolIndicator_iff_isClopen (piece γ)).2 (isClopen_piece γ)
  have : (fun t => embed t γ) = (fun b : Bool => if b then (1 : ℝ) else 0) ∘
      (piece γ).boolIndicator := by
    funext t
    classical
    by_cases ht : t ∈ piece γ
    · simp [embed, ht, (Set.mem_iff_boolIndicator _ _).1 ht]
    · simp [embed, ht, (Set.notMem_iff_boolIndicator _ _).1 ht]
  rw [this]
  exact continuous_of_discreteTopology.comp h

/-- If `s` and `t` differ at `n` and `s n ≠ zero`, some coordinate separates them. -/
theorem exists_piece_sep {s t : Space} {n : ℕ} (hn : s n ≠ t n)
    (hs : s n ≠ zero) : ∃ γ, s ∈ piece γ ∧ t ∉ piece γ := by
  obtain ⟨i, hi⟩ : ∃ i, s n i = true := by
    by_contra h
    push Not at h
    exact hs (funext fun i => by simpa [zero] using h i)
  obtain ⟨j, hj⟩ : ∃ j, s n j ≠ t n j := by
    by_contra h
    push Not at h
    exact hn (funext h)
  let k := max i j + 1
  refine ⟨⟨n, fun m => s m, k, fun m => s n m⟩, ⟨fun _ => rfl, fun _ => rfl,
    ⟨⟨i, show i < max i j + 1 by omega⟩, hi⟩⟩, fun h => hj ?_⟩
  have := h.2.1 ⟨j, show j < max i j + 1 by omega⟩
  exact this.symm

theorem embed_injective : Function.Injective embed := by
  intro s t hst
  by_contra hne
  obtain ⟨n, hn, -⟩ := exists_first_diff hne
  have key : ∀ {s t : Space}, embed s = embed t → s n ≠ t n → s n ≠ zero → False := by
    intro s t hst hn hs
    obtain ⟨γ, hsγ, htγ⟩ := exists_piece_sep hn hs
    have := congrFun hst γ
    classical
    simp [embed, hsγ, htγ] at this
  by_cases hs : s n = zero
  · exact key hst.symm (Ne.symm hn) fun ht => hn (hs.trans ht.symm)
  · exact key hst hn hs

theorem countable_support (t : Space) : {γ : Index | embed t γ ≠ 0}.Countable := by
  refine (countable_range fun p : Σ n : ℕ, Σ k : ℕ, Fin k → Bool =>
    (⟨p.1, fun i => t i, p.2⟩ : Index)).mono ?_
  rintro ⟨n, q, kb⟩ hγ
  classical
  have ht : t ∈ piece ⟨n, q, kb⟩ := by
    by_contra h
    simp [embed, h] at hγ
  refine ⟨⟨n, kb⟩, ?_⟩
  have : (fun i : Fin n => t i) = q := funext ht.1
  simp [this]

instance corsonCompactSpace : CorsonCompactSpace Space :=
  ⟨⟨inferInstance, inferInstance, Index, embed,
    (continuous_embed.isClosedEmbedding embed_injective).isEmbedding, countable_support⟩⟩

end TopologyByExample.VanMillEberlein
