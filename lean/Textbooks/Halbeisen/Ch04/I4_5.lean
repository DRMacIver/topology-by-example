/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04
import Halbeisen.Ch04.I4_0

/-!
# Halbeisen 4.5: large homogeneous sets in finite intervals

The corollary says that for fixed `n`, `k` and a positive number of colours `r`, there is a bound `m` such that
every `r`-colouring of the `k`-element subsets of the interval `[n, m]` has a large set that is homogeneous. The
colourings are total functions on finite sets; only their values on the `k`-element subsets of `[n, m]` matter,
and the homogeneous set is required to lie inside `[n, m]`, so that its colouring is one of the colourings of
`[[n, m]]^k`. Largeness is the glossary notion `IsLarge`, and the statement is about the finite set `[n, m]`.

The book's remark that the corollary is not provable in Peano arithmetic is a remark about provability, not part
of this item, and is not formalized here.

The proof used here has two steps. First, the infinite Ramsey theorem (item 4.0) gives an infinite homogeneous set
above `n`; its first `a + 1` elements, where `a` is its least element, form a finite large homogeneous set. Second,
the bound `m` is found by compactness: if no bound worked, the colourings that defeat every finite interval would
form a decreasing sequence of nonempty closed sets in the compact space of all colourings, and a colouring in their
intersection would defeat the large set just constructed. The compactness is applied to the discrete finite colour
set, where each condition on finitely many values of a colouring is clopen.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- The colourings that have no large homogeneous set inside `[n, m]`: for every finite `H ⊆ [n, m]` that is
large, the colouring is not homogeneous on `H`. An intersection of these sets over `m` is the target of the
compactness argument. -/
private def badSet (n k r m : ℕ) : Set (Finset ℕ → Fin r) :=
  ⋂ (H : Set ℕ) (_ : H ⊆ Set.Icc n m ∧ H.Finite ∧ IsLarge H), {π | ¬ IsHomogeneous π k H}

private lemma mem_badSet {n k r m : ℕ} {π : Finset ℕ → Fin r} :
    π ∈ badSet n k r m ↔
      ∀ H : Set ℕ, H ⊆ Set.Icc n m → H.Finite → IsLarge H → ¬ IsHomogeneous π k H := by
  simp only [badSet, Set.mem_iInter, Set.mem_ofPred_eq, and_imp]

/-- For a finite `H`, the colourings with no monochromatic `[H]^k` form a closed set, since the condition
depends only on the finitely many values on `[H]^k`, which are all clopen in a discrete colour set. -/
private lemma isClosed_not_homogeneous {r k : ℕ} [TopologicalSpace (Fin r)] [DiscreteTopology (Fin r)]
    {H : Set ℕ} (hH : H.Finite) :
    IsClosed {π : Finset ℕ → Fin r | ¬ IsHomogeneous π k H} := by
  have hF : (finSubsets H k).Finite := by
    refine (hH.toFinset.powerset.finite_toSet).subset fun x hx => ?_
    rw [Finset.mem_coe, Finset.mem_powerset]
    intro a ha
    rw [Set.Finite.mem_toFinset]
    exact hx.1 ha
  have hset : {π : Finset ℕ → Fin r | ¬ IsHomogeneous π k H} =
      ⋂ c : Fin r, ⋃ x ∈ finSubsets H k, {π : Finset ℕ → Fin r | π x ≠ c} := by
    ext π
    simp [IsHomogeneous, IsMonochromatic]
  rw [hset]
  refine isClosed_iInter fun c => hF.isClosed_biUnion fun x _ => ?_
  show IsClosed ((fun p : Finset ℕ → Fin r => p x) ⁻¹' ({c}ᶜ : Set (Fin r)))
  exact (isClosed_discrete ({c}ᶜ : Set (Fin r))).preimage (continuous_apply x)

private lemma isClosed_badSet {n k r m : ℕ} [TopologicalSpace (Fin r)] [DiscreteTopology (Fin r)] :
    IsClosed (badSet n k r m) :=
  isClosed_iInter fun _H => isClosed_iInter fun hH => isClosed_not_homogeneous hH.2.1

private lemma badSet_succ_subset (n k r m : ℕ) : badSet n k r (m + 1) ⊆ badSet n k r m := by
  intro π hπ
  rw [mem_badSet] at hπ ⊢
  intro H hH hHfin hlarge
  exact hπ H (hH.trans (Set.Icc_subset_Icc_right (Nat.le_succ m))) hHfin hlarge

/-- Halbeisen 4.5. For all `n, k` and every positive number `r` of colours there is `m` such that, for every
`r`-colouring of the `k`-element subsets of `[n, m]`, some large set `H ⊆ [n, m]` is homogeneous for it. -/
theorem exists_large_homogeneous_in_interval (n k r : ℕ) (hr : 0 < r) :
    ∃ m : ℕ, ∀ π : Finset ℕ → Fin r,
      ∃ H : Set ℕ, H ⊆ Set.Icc n m ∧ IsLarge H ∧ IsHomogeneous π k H := by
  by_contra hcon
  push Not at hcon
  let _ : TopologicalSpace (Fin r) := ⊥
  have : DiscreteTopology (Fin r) := ⟨rfl⟩
  -- Every bad set is nonempty: a colouring defeating every large homogeneous subset of `[n, m]`.
  have hne : ∀ m, (badSet n k r m).Nonempty := by
    intro m
    obtain ⟨π, hπ⟩ := hcon m
    exact ⟨π, mem_badSet.2 fun H h1 _ h3 => hπ H h1 h3⟩
  -- Compactness gives one colouring that is bad for every bound at once.
  obtain ⟨π, hπ⟩ : (⋂ m, badSet n k r m).Nonempty :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed (badSet n k r)
      (fun m => badSet_succ_subset n k r m) hne (isClosed_badSet (m := 0)).isCompact
      (fun m => isClosed_badSet)
  have hπ' : ∀ m, π ∈ badSet n k r m := fun m => Set.mem_iInter.1 hπ m
  -- The infinite Ramsey theorem gives an infinite homogeneous set inside `[n, ∞)`.
  have hIci : Set.Ici n ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, Set.Ici_infinite n⟩
  obtain ⟨H, hHinf, hHhom⟩ := exists_infSubset_homogeneous k r hr (Set.Ici n) hIci π
  obtain ⟨hHsub, hHinf'⟩ := (mem_infSubsets_nat _ _).1 hHinf
  obtain ⟨c, hc⟩ : ∃ c, ∀ x ∈ finSubsets H k, π x = c := hHhom
  -- Let `a` be the least element of `H`, and take `a + 1` elements of `H` including `a`.
  have haH : sInf H ∈ H := Nat.sInf_mem hHinf'.nonempty
  obtain ⟨T, hTsub, hTcard⟩ :=
    (hHinf'.sdiff (Set.finite_singleton (sInf H))).exists_subset_card_eq (sInf H)
  have haT : sInf H ∉ T := fun h => (hTsub h).2 rfl
  set S : Finset ℕ := insert (sInf H) T with hS_def
  have hScard : S.card = sInf H + 1 := by
    rw [hS_def, Finset.card_insert_of_notMem haT, hTcard]
  have hSH : (S : Set ℕ) ⊆ H := by
    rw [hS_def, Finset.coe_insert]
    exact Set.insert_subset_iff.2 ⟨haH, fun x hx => (hTsub hx).1⟩
  have hSlarge : IsLarge (S : Set ℕ) := by
    rw [isLarge_coe_finset_iff]
    refine ⟨sInf H, Finset.mem_insert_self _ _, fun x hx => Nat.sInf_le (hSH hx), ?_⟩
    rw [hScard]
    omega
  have hSIcc : (S : Set ℕ) ⊆ Set.Icc n (S.sup id) := by
    intro x hx
    exact ⟨hHsub (hSH hx), Finset.le_sup (f := id) hx⟩
  have hShom : IsHomogeneous π k (S : Set ℕ) :=
    ⟨c, fun x hx => hc x ⟨hx.1.trans hSH, hx.2⟩⟩
  exact (mem_badSet.1 (hπ' (S.sup id))) (S : Set ℕ) hSIcc (Finset.finite_toSet S) hSlarge hShom

end Halbeisen
