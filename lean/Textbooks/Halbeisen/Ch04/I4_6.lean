/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04
import Halbeisen.Ch04.I4_2

/-!
# Halbeisen 4.6: monochromatic products of finite sets

The theorem is a product form of the finite Ramsey theorem. Given `r ≥ 1` colours and exponents `n₁, …, nₗ`,
for every bound `m` at least each `nᵢ` there is a finite `N` such that every `r`-colouring of the product of the
families `[N]^{nᵢ}` has, for each `i`, a set `Mᵢ ∈ [N]^m` whose product `[M₁]^{n₁} × ⋯ × [Mₗ]^{nₗ}` is
monochromatic. Colourings of products are total functions on tuples of finite sets, and monochromatic products are
the glossary notion `IsMonochromaticProduct`. The book's `N` and `Mᵢ` are natural numbers and finite subsets of
`ω`, rendered as `ℕ` and `Finset ℕ` with `[N]^m` given by `finSubsets (Set.Iio N) m`. The statement has no extra
hypotheses: the case `l = 0` is covered vacuously by the bound on `m`.

The proof is by induction on `l`, peeling off the first coordinate. The induction step is a product argument:
the colour of a first entry records the tuple of sets given by the induction hypothesis together with the
colour of the remaining product, and the finite Ramsey theorem (Corollary 4.2) applied to these combined colours
yields a set whose first-coordinate sets all share one such tuple and one colour. The colour count is finite
because the candidate tuples are `m`-element subsets of a fixed finite range.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Membership in `finSubsets` unfolded. -/
private lemma mem_finSubsets_iff' {S : Set ℕ} {x : Finset ℕ} {m : ℕ} :
    x ∈ finSubsets S m ↔ (x : Set ℕ) ⊆ S ∧ x.card = m :=
  Iff.rfl

/-- Enlarging the ambient set keeps membership in `finSubsets`. -/
private lemma finSubsets_mono' {S T : Set ℕ} {x : Finset ℕ} {m : ℕ} (hx : x ∈ finSubsets S m)
    (hST : S ⊆ T) : x ∈ finSubsets T m :=
  mem_finSubsets_iff'.2 ⟨((mem_finSubsets_iff'.1 hx).1).trans hST, (mem_finSubsets_iff'.1 hx).2⟩

/-- An `m`-element subset of `Finset.range K` is an `m`-element subset of `Set.Iio N` when `K ≤ N`. -/
private lemma finSubsets_of_powersetCard {K m N : ℕ} {A : Finset ℕ}
    (hA : A ∈ (Finset.range K).powersetCard m) (hle : K ≤ N) : A ∈ finSubsets (Set.Iio N) m := by
  rw [Finset.mem_powersetCard] at hA
  refine mem_finSubsets_iff'.2 ⟨fun a ha => ?_, hA.2⟩
  have h := hA.1 (Finset.mem_coe.1 ha)
  exact Set.mem_Iio.2 (lt_of_lt_of_le (Finset.mem_range.1 h) hle)

/-- An `m`-element subset of `Set.Iio N` with `N ≤ K` is an `m`-element subset of `Finset.range K`. -/
private lemma mem_powersetCard_of_finSubsets {K m N : ℕ} {A : Finset ℕ}
    (hA : A ∈ finSubsets (Set.Iio N) m) (hle : N ≤ K) : A ∈ (Finset.range K).powersetCard m := by
  obtain ⟨h1, h2⟩ := mem_finSubsets_iff'.1 hA
  rw [Finset.mem_powersetCard]
  refine ⟨fun a ha => ?_, h2⟩
  have h := h1 (Finset.mem_coe.2 ha)
  exact Finset.mem_range.2 (lt_of_lt_of_le (Set.mem_Iio.1 h) hle)

/-- The colours of the product argument: a tuple of `m`-element subsets of `Finset.range K`, one for each
coordinate, together with one of `r` colours. -/
private abbrev ProdColour (l r K m : ℕ) : Type :=
  (Fin l → ↥((Finset.range K).powersetCard m)) × Fin r

/-- The induction on `l`, quantified over all `r` and all exponent vectors. -/
private theorem product_ramsey_aux (l : ℕ) : ∀ (r : ℕ), 0 < r → ∀ (n : Fin l → ℕ) (m : ℕ),
    (∀ i, n i ≤ m) →
      ∃ N : ℕ, ∀ π : (Fin l → Finset ℕ) → Fin r,
        ∃ M : Fin l → Finset ℕ, (∀ i, M i ∈ finSubsets (Set.Iio N) m) ∧
          IsMonochromaticProduct π n (fun i => (M i : Set ℕ)) := by
  induction l with
  | zero =>
    intro r _ n m _
    refine ⟨0, fun π => ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, ?_⟩⟩
    unfold IsMonochromaticProduct
    exact ⟨π (fun i => Fin.elim0 i), fun x _ => congrArg π (Subsingleton.elim _ _)⟩
  | succ l ih =>
    intro r hr n m hn
    obtain ⟨Nl, hNl⟩ := ih r hr (fun i => n i.succ) m (fun i => hn i.succ)
    obtain ⟨K, hKl, hKm⟩ : ∃ K, Nl ≤ K ∧ m ≤ K := ⟨Nl + m, by omega, by omega⟩
    have hPne : ((Finset.range K).powersetCard m).Nonempty := by
      obtain ⟨A, hAs, hA⟩ := Finset.exists_subset_card_eq (s := Finset.range K) (n := m)
        (by rw [Finset.card_range]; exact hKm)
      exact ⟨A, Finset.mem_powersetCard.2 ⟨hAs, hA⟩⟩
    have hκpos : 0 < Fintype.card (ProdColour l r K m) := by
      obtain ⟨A, hA⟩ := hPne
      exact Fintype.card_pos_iff.2 ⟨((fun _ => ⟨A, hA⟩), ⟨0, hr⟩)⟩
    obtain ⟨NR, _, hRam⟩ :=
      finite_ramsey_theorem m (n 0) (Fintype.card (ProdColour l r K m)) hκpos (hn 0)
    refine ⟨max K NR, fun π => ?_⟩
    have hchoice : ∀ F : Finset ℕ, ∃ M' : Fin l → ↥((Finset.range K).powersetCard m),
        ∃ c : Fin r, ∀ X : Fin l → Finset ℕ,
          (∀ i, X i ∈ finSubsets ((M' i : Finset ℕ) : Set ℕ) (n i.succ)) →
            π (Fin.cons F X : Fin (l + 1) → Finset ℕ) = c := by
      intro F
      obtain ⟨M, hMmem, hmono⟩ := hNl (fun X => π (Fin.cons F X : Fin (l + 1) → Finset ℕ))
      unfold IsMonochromaticProduct at hmono
      obtain ⟨c, hc⟩ := hmono
      exact ⟨fun i => ⟨M i, mem_powersetCard_of_finSubsets (hMmem i) hKl⟩, c,
        fun X hX => hc X hX⟩
    choose M' cF hF using hchoice
    let G : Finset ℕ → ProdColour l r K m := fun F => (M' F, cF F)
    obtain ⟨M0, hM0, hcol⟩ := hRam (fun F => (Fintype.equivFin (ProdColour l r K m)) (G F))
    unfold IsHomogeneous IsMonochromatic at hcol
    obtain ⟨c0, hc0⟩ := hcol
    obtain ⟨F0, hF0M0, hF0card⟩ := Finset.exists_subset_card_eq (s := M0) (n := n 0)
      (by rw [(mem_finSubsets_iff'.1 hM0).2]; exact hn 0)
    have hF0mem : F0 ∈ finSubsets (M0 : Set ℕ) (n 0) :=
      mem_finSubsets_iff'.2 ⟨Finset.coe_subset.2 hF0M0, hF0card⟩
    have hkey : ∀ x ∈ finSubsets (M0 : Set ℕ) (n 0), G x = G F0 := by
      intro x hx
      apply (Fintype.equivFin (ProdColour l r K m)).injective
      exact (hc0 x hx).trans (hc0 F0 hF0mem).symm
    refine ⟨(Fin.cons M0 (fun j => ((M' F0 j : Finset ℕ))) : Fin (l + 1) → Finset ℕ), ?_, ?_⟩
    · intro i
      induction i using Fin.cases with
      | zero =>
        simp only [Fin.cons_zero]
        exact finSubsets_mono' hM0 (Set.Iio_subset_Iio (le_max_right K _))
      | succ j =>
        simp only [Fin.cons_succ]
        exact finSubsets_of_powersetCard (M' F0 j).2 (le_max_left K _)
    · unfold IsMonochromaticProduct
      refine ⟨cF F0, fun x hx => ?_⟩
      have hx0 : x 0 ∈ finSubsets (M0 : Set ℕ) (n 0) := by
        have h := hx 0
        simpa using h
      have hG : G (x 0) = G F0 := hkey (x 0) hx0
      have hM'eq : M' (x 0) = M' F0 := congrArg Prod.fst hG
      have hc_eq : cF (x 0) = cF F0 := congrArg Prod.snd hG
      have hxt : ∀ j : Fin l,
          Fin.tail x j ∈ finSubsets (((M' (x 0) j : Finset ℕ)) : Set ℕ) (n j.succ) := by
        intro j
        rw [hM'eq]
        have h := hx j.succ
        simp only [Fin.cons_succ] at h
        exact h
      have hpi := hF (x 0) (Fin.tail x) hxt
      rw [Fin.cons_self_tail] at hpi
      rw [hpi, hc_eq]

/-- Halbeisen 4.6. For every `m` with `m ≥ nᵢ` for all `i`, there is `N` such that every `r`-colouring of
the product `[N]^{n₁} × ⋯ × [N]^{nₗ}` admits sets `Mᵢ ∈ [N]^m` with `[M₁]^{n₁} × ⋯ × [Mₗ]^{nₗ}`
monochromatic. -/
theorem finite_product_ramsey (r l : ℕ) (hr : 0 < r) (n : Fin l → ℕ) :
    ∀ m : ℕ, (∀ i, n i ≤ m) →
      ∃ N : ℕ, ∀ π : (Fin l → Finset ℕ) → Fin r,
        ∃ M : Fin l → Finset ℕ, (∀ i, M i ∈ finSubsets (Set.Iio N) m) ∧
          IsMonochromaticProduct π n (fun i => (M i : Set ℕ)) :=
  fun m hm => product_ramsey_aux l r hr n m hm

end Halbeisen
