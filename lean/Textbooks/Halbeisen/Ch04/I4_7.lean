/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04
import Halbeisen.Ch04.I4_0

/-!
# Halbeisen 4.7: almost homogeneous sets for countably many colourings

The proposition says that, given a sequence of positive numbers of colours `r k` and a sequence of positive
arities `n k`, together with a colouring `π k` of the `n k`-element subsets of `ω` with `r k` colours for each
`k`, there is an infinite set `H ⊆ ω` that is almost homogeneous for every `π k` at once. The colourings are
total functions on finite sets with values in `Fin (r k)`, and only their values on `[ω]^(n k)` matter. Almost
homogeneity is the glossary notion `IsAlmostHomogeneous`, and the infinite set is stated with `Set.Infinite`.

The book's remark that the index sets may be finite is covered by indexing with all of `ω`: a finite family of
colourings can be padded to an infinite one, so the sequences `r`, `n` and `π` are taken on `ℕ`. The book's proof
is by diagonalisation and uses Ramsey's Theorem 4.0 (Halbeisen 4.0), which is not restated here. The proof below
follows it: a decreasing sequence of infinite sets `H k`, each homogeneous for `π k`, is chosen by Ramsey's
theorem, the least element of each is taken, and the set of these least elements is almost homogeneous for every
colouring.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A homogeneous set is homogeneous for any subset of it. -/
private theorem isHomogeneous_of_subset {κ : Type*} {π : Finset ℕ → κ} {n : ℕ} {H H' : Set ℕ}
    (hsub : H' ⊆ H) (h : IsHomogeneous π n H) : IsHomogeneous π n H' := by
  obtain ⟨c, hc⟩ := h
  refine ⟨c, fun x hx => hc x ?_⟩
  simp only [finSubsets, Set.mem_ofPred_eq] at hx ⊢
  exact ⟨hx.1.trans hsub, hx.2⟩

/-- The diagonal sequence: `diagSeq hom k` is the `k`-th set chosen by repeatedly applying `hom` to the
previous set with its least element removed. -/
private noncomputable def diagSeq (hom : ℕ → Set ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => hom 0 Set.univ
  | k + 1 => hom (k + 1) (diagSeq hom k \ {sInf (diagSeq hom k)})

/-- The least element of the `k`-th set of the diagonal sequence. -/
private noncomputable def diagPt (hom : ℕ → Set ℕ → Set ℕ) (k : ℕ) : ℕ :=
  sInf (diagSeq hom k)

private theorem diagSeq_infinite (hom : ℕ → Set ℕ → Set ℕ)
    (hinf : ∀ k S, S.Infinite → (hom k S).Infinite) : ∀ k, (diagSeq hom k).Infinite := by
  intro k
  induction k with
  | zero => exact hinf 0 _ Set.infinite_univ
  | succ k ih => exact hinf (k + 1) _ (ih.sdiff (Set.finite_singleton _))

private theorem diagSeq_succ_subset (hom : ℕ → Set ℕ → Set ℕ)
    (hsub : ∀ k S, S.Infinite → hom k S ⊆ S) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite)
    (k : ℕ) : diagSeq hom (k + 1) ⊆ diagSeq hom k \ {diagPt hom k} :=
  hsub (k + 1) _ ((diagSeq_infinite hom hinf k).sdiff (Set.finite_singleton _))

private theorem diagSeq_anti (hom : ℕ → Set ℕ → Set ℕ)
    (hsub : ∀ k S, S.Infinite → hom k S ⊆ S) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite) :
    Antitone (diagSeq hom) := by
  refine antitone_nat_of_succ_le fun k => ?_
  exact (diagSeq_succ_subset hom hsub hinf k).trans Set.sdiff_subset

private theorem diagPt_mem (hom : ℕ → Set ℕ → Set ℕ) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite)
    (k : ℕ) : diagPt hom k ∈ diagSeq hom k :=
  Nat.sInf_mem (diagSeq_infinite hom hinf k).nonempty

private theorem diagPt_strictMono (hom : ℕ → Set ℕ → Set ℕ)
    (hsub : ∀ k S, S.Infinite → hom k S ⊆ S) (hinf : ∀ k S, S.Infinite → (hom k S).Infinite) :
    StrictMono (diagPt hom) := by
  refine strictMono_nat_of_lt_succ fun k => ?_
  have hmem := diagSeq_succ_subset hom hsub hinf k (diagPt_mem hom hinf (k + 1))
  have hne : diagPt hom (k + 1) ≠ diagPt hom k := fun h => hmem.2 (Set.mem_singleton_iff.2 h)
  exact lt_of_le_of_ne (Nat.sInf_le hmem.1) hne.symm

private theorem diagSeq_homog {r n : ℕ → ℕ} (π : ∀ k, Finset ℕ → Fin (r k)) (hom : ℕ → Set ℕ → Set ℕ)
    (hinf : ∀ k S, S.Infinite → (hom k S).Infinite)
    (hhom : ∀ k S, S.Infinite → IsHomogeneous (π k) (n k) (hom k S)) (k : ℕ) :
    IsHomogeneous (π k) (n k) (diagSeq hom k) := by
  cases k with
  | zero => exact hhom 0 _ Set.infinite_univ
  | succ k => exact hhom (k + 1) _ ((diagSeq_infinite hom hinf k).sdiff (Set.finite_singleton _))

/-- Halbeisen 4.7. For positive numbers `r k` of colours and positive arities `n k`, and for colourings
`π k` of the `n k`-element subsets of `ω` with `r k` colours, there is an infinite `H ⊆ ω` which is almost
homogeneous for every `π k`. -/
theorem exists_infinite_almost_homogeneous_forall (r n : ℕ → ℕ) (hr : ∀ k, 0 < r k)
    (hn : ∀ k, 0 < n k) (π : ∀ k, Finset ℕ → Fin (r k)) :
    ∃ H : Set ℕ, H.Infinite ∧ ∀ k, IsAlmostHomogeneous (π k) (n k) H := by
  have _ := hn
  -- Ramsey's theorem (Halbeisen 4.0) gives, for each colour index and each infinite set, an infinite
  -- homogeneous subset.
  have key : ∀ k (S : Set ℕ), S.Infinite →
      ∃ H : Set ℕ, H ⊆ S ∧ H.Infinite ∧ IsHomogeneous (π k) (n k) H := by
    intro k S hS
    obtain ⟨H, hH, hHh⟩ := exists_infSubset_homogeneous (n k) (r k) (hr k) S
      ((mem_infSubsets_nat _ S).2 ⟨subset_univ S, hS⟩) (π k)
    exact ⟨H, ((mem_infSubsets_nat S H).1 hH).1, ((mem_infSubsets_nat S H).1 hH).2, hHh⟩
  choose! hom hsub hinf hhom using key
  have hanti := diagSeq_anti hom hsub hinf
  have hmono := diagPt_strictMono hom hsub hinf
  -- The set of least elements `H = {a k}` is infinite, and removing the first `k` of them leaves a subset
  -- of the `k`-th set of the diagonal sequence.
  refine ⟨Set.range (diagPt hom), Set.infinite_range_of_injective hmono.injective, fun k => ?_⟩
  unfold IsAlmostHomogeneous
  refine ⟨Set.infinite_range_of_injective hmono.injective, diagPt hom '' Set.Iio k,
    (Set.finite_Iio k).image _, ?_⟩
  refine isHomogeneous_of_subset ?_ (diagSeq_homog π hom hinf hhom k)
  rintro x ⟨⟨j, rfl⟩, hj⟩
  rcases le_or_gt k j with hkj | hjk
  · exact (hanti hkj : diagSeq hom j ⊆ diagSeq hom k) (diagPt_mem hom hinf j)
  · exact (hj ⟨j, hjk, rfl⟩).elim

end Halbeisen
