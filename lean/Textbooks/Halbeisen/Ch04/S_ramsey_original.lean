/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04
import Halbeisen.Ch04.I4_0

/-!
# Halbeisen 4 (unnumbered: ramsey_original): Ramsey's original theorem

This item states Ramsey's original theorem, in which the set being coloured is an arbitrary infinite set `A`
rather than a subset of `ω`: for every `n`, every positive number `r` of colours and every `r`-colouring of the
`n`-element subsets of `A`, there is an infinite `H ⊆ A` whose `n`-element subsets all have one colour. The
statement is universe-polymorphic in the type of `A`, and the colouring is a total function on finite sets whose
values on `[A]^n` alone matter, as in the chapter glossary. The infinite set `H` is written out as `H ⊆ A` with
`H.Infinite`, because the glossary's `infSubsets` requires countability, which the book's statement does not.
No degenerate-case hypothesis is added: for `n = 0` every set is homogeneous, and the statement holds as written.

The second theorem records the book's remark that, under the Axiom of Choice, every infinite set has a countably
infinite subset, so that Ramsey's theorem for subsets of `ω` (Halbeisen 4.0) implies the original version. Lean
works with classical logic and choice throughout, so the first result is what the choice remark gives; the
second is stated with the countable case as an explicit hypothesis. The remark that the original theorem cannot
be proved without some choice principle is a metamathematical claim (the book's Proposition 8.9 is cited there)
and is not formalized here.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- A subset of `ω` is a membership in `fin(S)` precisely when it is a subset of `S` of the right size. -/
private theorem mem_finSubsets_iff' {α : Type u} (S : Set α) (n : ℕ) (x : Finset α) :
    x ∈ finSubsets S n ↔ (x : Set α) ⊆ S ∧ x.card = n :=
  Iff.rfl

/-- An embedding of `ℕ` into the infinite set `A`, viewed as a map into `α`. -/
private noncomputable def infEmbedding {α : Type u} (A : Set α) (hA : A.Infinite) : ℕ ↪ α :=
  (Set.Infinite.natEmbedding A hA).trans (Function.Embedding.subtype (· ∈ A))

/-- The image of `ℕ` under `infEmbedding` lies in `A`. -/
private theorem infEmbedding_mem {α : Type u} (A : Set α) (hA : A.Infinite) (k : ℕ) :
    infEmbedding A hA k ∈ A :=
  (Set.Infinite.natEmbedding A hA k).2

/-- Transfer of Ramsey's theorem for `ℕ` to an infinite set `A`: pull the colouring back along an
embedding of `ℕ` into `A`, take an infinite homogeneous set of naturals, and push it forward. -/
private theorem transfer_to_infinite {α : Type u} (A : Set α) (hA : A.Infinite) (n r : ℕ)
    (π : Finset α → Fin r)
    (hω : ∀ π' : Finset ℕ → Fin r, ∃ H : Set ℕ, H.Infinite ∧ IsHomogeneous π' n H) :
    ∃ H : Set α, H ⊆ A ∧ H.Infinite ∧ IsHomogeneous π n H := by
  classical
  set g : ℕ ↪ α := infEmbedding A hA with hgdef
  obtain ⟨H', hH'inf, hH'hom⟩ := hω (fun s => π (s.map g))
  obtain ⟨c, hc⟩ := hH'hom
  have hginj : Function.Injective g := g.injective
  refine ⟨g '' H', ?_, ?_, ?_⟩
  · rintro _ ⟨k, _, rfl⟩
    exact infEmbedding_mem A hA k
  · exact (Set.infinite_image_iff hginj.injOn).2 hH'inf
  · unfold IsHomogeneous IsMonochromatic
    refine ⟨c, fun y hy => ?_⟩
    obtain ⟨hyH, hycard⟩ := (mem_finSubsets_iff' _ _ _).1 hy
    have hx : (y.preimage g hginj.injOn).map g = y := by
      ext a
      rw [Finset.mem_map]
      constructor
      · rintro ⟨k, hk, rfl⟩
        exact Finset.mem_preimage.1 hk
      · intro ha
        obtain ⟨k, _, rfl⟩ := hyH (Finset.mem_coe.2 ha)
        exact ⟨k, Finset.mem_preimage.2 ha, rfl⟩
    have hxH : ((y.preimage g hginj.injOn : Finset ℕ) : Set ℕ) ⊆ H' := by
      intro k hk
      have hk' : g k ∈ y := Finset.mem_preimage.1 (Finset.mem_coe.1 hk)
      obtain ⟨k', hk'H, hk'eq⟩ := hyH (Finset.mem_coe.2 hk')
      rw [hginj hk'eq] at hk'H
      exact hk'H
    have hxc : (y.preimage g hginj.injOn).card = n := by
      rw [← Finset.card_map g, hx, hycard]
    have hcx := hc (y.preimage g hginj.injOn) ((mem_finSubsets_iff' _ _ _).2 ⟨hxH, hxc⟩)
    rw [← hx]
    exact hcx

/-- Halbeisen 4.S.ramsey_original. Ramsey's original theorem: for any infinite set `A`, any number `n`,
any positive number `r` of colours and any colouring of the `n`-element subsets of `A` with `r` colours,
there is an infinite `H ⊆ A` on which the colouring is constant on the `n`-element subsets of `H`. -/
theorem ramsey_original {α : Type u} (A : Set α) (hA : A.Infinite) (n r : ℕ) (hr : 0 < r)
    (π : Finset α → Fin r) :
    ∃ H : Set α, H ⊆ A ∧ H.Infinite ∧ IsHomogeneous π n H := by
  have hUniv : (Set.univ : Set ℕ) ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.Subset.rfl, Set.infinite_univ⟩
  refine transfer_to_infinite A hA n r π fun π' => ?_
  obtain ⟨H, hH, hHom⟩ := exists_infSubset_homogeneous n r hr Set.univ hUniv π'
  exact ⟨H, ((mem_infSubsets_nat _ _).1 hH).2, hHom⟩

/-- Halbeisen 4.S.ramsey_original (choice remark). Under the Axiom of Choice every infinite set has a
countably infinite subset; the choice principle used is Lean's classical choice. -/
theorem exists_countably_infinite_subset {α : Type u} (A : Set α) (hA : A.Infinite) :
    ∃ B : Set α, B ⊆ A ∧ B.Infinite ∧ B.Countable := by
  refine ⟨Set.range (infEmbedding A hA), ?_, Set.infinite_range_of_injective (infEmbedding A hA).injective,
    Set.countable_range _⟩
  rintro _ ⟨k, rfl⟩
  exact infEmbedding_mem A hA k

/-- Halbeisen 4.S.ramsey_original (choice remark). Assuming Ramsey's theorem for subsets of `ω` in the
form of Halbeisen 4.0 (the hypothesis `hR`), Ramsey's original theorem holds for every infinite set `A`: a
countably infinite subset of `A` is coloured, and the countable case gives the required infinite set. -/
theorem ramsey_original_of_countable_ramsey
    (hR : ∀ (n r : ℕ), 0 < r → ∀ S : Set ℕ, S ∈ infSubsets (Set.univ : Set ℕ) →
      ∀ π : Finset ℕ → Fin r, ∃ H ∈ infSubsets S, IsHomogeneous π n H)
    {α : Type u} (A : Set α) (hA : A.Infinite) (n r : ℕ) (hr : 0 < r) (π : Finset α → Fin r) :
    ∃ H : Set α, H ⊆ A ∧ H.Infinite ∧ IsHomogeneous π n H := by
  have hUniv : (Set.univ : Set ℕ) ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.Subset.rfl, Set.infinite_univ⟩
  refine transfer_to_infinite A hA n r π fun π' => ?_
  obtain ⟨H, hH, hHom⟩ := hR n r hr Set.univ hUniv π'
  exact ⟨H, ((mem_infSubsets_nat _ _).1 hH).2, hHom⟩

end Halbeisen
