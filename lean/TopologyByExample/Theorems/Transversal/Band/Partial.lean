/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Band.Finite

/-!
# The partial transversal dichotomy for the band tests

A single good set captures every row with infinite projection in an
infinite set. For the remaining rows, choose one pair with infinite
section. If no first coordinate recurs infinitely often, a single
test defeats every partial transversal after thinning.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Alpha.Transversal.Band

open CardinalCharacteristics

variable {f : BoundingIndex → ℕ → ℕ} {s : ℕ → Set D}

/-- Keep a graph over each projection and amalgamate the graphs. -/
theorem infinite_projections (hf : Fast f) (hg : ∀ r, Good f (s r)) :
    ∃ B, Good f B ∧ ∀ r, (Prod.fst '' s r).Infinite → (s r ∩ B).Infinite := by
  have ex (r) (x : ℕ × ℕ) (hx : x ∈ Prod.fst '' s r) : ∃ m, (x, m) ∈ s r := by
    obtain ⟨⟨_, m⟩, hm, rfl⟩ := hx
    exact ⟨m, hm⟩
  choose! g h using ex
  let t (r) := {z ∈ s r | z.2 = g r z.1}
  have ht (r) : Good f (t r) := by
    intro i
    apply (hg r i).subset
    rintro n ⟨k, m, hm, hk, he⟩
    exact ⟨k, m, hm.1, hk, he⟩
  obtain ⟨B, hb, he⟩ := finite_sections hf t ht fun r n k ↦
    (finite_singleton (g r (n, k))).subset fun _ hm ↦ hm.2
  refine ⟨B, hb, fun r hr ↦ ?_⟩
  have hi : (t r).Infinite := Set.Infinite.of_image Prod.fst
    (hr.mono fun x hx ↦ ⟨(x, g r x), ⟨h r x hx, rfl⟩, rfl⟩)
  apply (hi.sdiff (he r)).mono
  rintro z ⟨hz, hn⟩
  exact ⟨hz.1, by_contra fun h ↦ hn ⟨hz, h⟩⟩

private theorem choose_pair {A : Set D} (ha : A.Infinite) :
    ∃ x : ℕ × ℕ, (Prod.fst '' A).Finite → {m | (x, m) ∈ A}.Infinite := by
  by_cases h : (Prod.fst '' A).Finite
  · by_contra! hn
    have he := h.biUnion fun x _ ↦ ((hn x).2.image (Prod.mk x))
    exact ha (he.subset fun z hz ↦ mem_iUnion₂.mpr ⟨z.1, mem_image_of_mem _ hz, z.2, hz, rfl⟩)
  exact ⟨(0, 0), fun he ↦ (h he).elim⟩

private theorem slab (f : BoundingIndex → ℕ → ℕ) (n : ℕ) :
    Good f {z | z.1.1 = n} := by
  intro i
  apply (finite_singleton n).subset
  rintro _ ⟨_, _, he, -, -⟩
  exact he

private theorem thin (hf : Fast f) (hs : ∀ r, (s r).Infinite)
    {I : Set ℕ} (hi : I.Finite) (x : ℕ → ℕ × ℕ)
    (hx : ∀ r, r ∉ I → {m | (x r, m) ∈ s r}.Infinite)
    (hp : ∀ n, {r | (x r).1 = n}.Finite) :
    ∃ t : ℕ → Set D, (∀ r, t r ⊆ s r ∧ (t r).Infinite) ∧
      ∀ A, Good f A → {r | (t r ∩ A).Nonempty}.Finite := by
  choose b hb using fun n ↦ ((hp n).image fun r ↦ (x r).2).bddAbove
  obtain ⟨_, ⟨i, rfl⟩, he⟩ := hf.dominating b
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  have ex (r) : ∃ T ⊆ s r, T.Infinite ∧
      (r ∉ I → ∀ z ∈ T, z.1 = x r ∧ f i ((x r).1 + 1) < z.2) := by
    by_cases hr : r ∈ I
    · exact ⟨s r, Subset.rfl, hs r, fun hn ↦ (hn hr).elim⟩
    have hu := (hx r hr).sdiff (finite_Iic (f i ((x r).1 + 1)))
    refine ⟨_, ?_, hu.image (Prod.mk_right_injective (x r)).injOn, ?_⟩
    · rintro _ ⟨m, hm, rfl⟩
      exact hm.1
    rintro _ _ ⟨m, hm, rfl⟩
    exact ⟨rfl, lt_of_not_ge hm.2⟩
  choose t ht hin hm using ex
  refine ⟨t, fun r ↦ ⟨ht r, hin r⟩, fun A ha ↦ ?_⟩
  apply (hi.union (((finite_Iio N).union (ha i)).biUnion fun n _ ↦ hp n)).subset
  rintro r ⟨z, hz, hA⟩
  by_cases hr : r ∈ I
  · exact .inl hr
  refine .inr (mem_iUnion₂.mpr ⟨(x r).1, ?_, rfl⟩)
  rcases lt_or_ge (x r).1 N with h | h
  · exact .inl h
  obtain ⟨he, hl⟩ := hm r hr z hz
  have hk : (x r).2 ≤ b (x r).1 := hb _ ⟨r, rfl, rfl⟩
  exact .inr ⟨(x r).2, z.2, he ▸ hA, hk.trans (hN _ h), hl⟩

/-- If every thinning admits a good set hitting infinitely many rows,
a good set meets infinitely many of the original rows in infinite sets. -/
theorem partial_of_fast (hf : Fast f) (s : ℕ → Set D) (hs : ∀ r, (s r).Infinite)
    (hg : ∀ r, Good f (s r))
    (ht : ∀ t : ℕ → Set D, (∀ r, t r ⊆ s r ∧ (t r).Infinite) →
      ∃ A, Good f A ∧ {r | (t r ∩ A).Nonempty}.Infinite) :
    ∃ B, Good f B ∧ {r | (s r ∩ B).Infinite}.Infinite := by
  by_contra! hn
  obtain ⟨B, hb, he⟩ := infinite_projections hf hg
  have hi : {r | (Prod.fst '' s r).Infinite}.Finite :=
    (hn B hb).subset fun r hr ↦ he r hr
  choose x hx using fun r ↦ choose_pair (hs r)
  have hp (n) : {r | (x r).1 = n}.Finite := by
    apply (hi.union (hn _ (slab f n))).subset
    intro r hr
    by_cases h : (Prod.fst '' s r).Finite
    · right
      apply ((hx r h).image (Prod.mk_right_injective (x r)).injOn).mono
      rintro _ ⟨m, hm, rfl⟩
      exact ⟨hm, hr⟩
    exact .inl h
  obtain ⟨t, hsub, hm⟩ := thin hf hs hi x (fun r hr ↦ hx r (not_infinite.mp hr)) hp
  obtain ⟨A, ha, h⟩ := ht t hsub
  exact h (hm A ha)

end TopologyByExample.Alpha.Transversal.Band
