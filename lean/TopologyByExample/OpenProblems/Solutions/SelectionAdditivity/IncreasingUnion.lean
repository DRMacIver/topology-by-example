/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SelectionAdditivity.ClosedHeredity
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.Order.SetAccumulate

/-!
# Increasing countable unions and `F_σ` subsets for `S_fin(Γ, Ω)` and `S₁(Γ, Ω)`

Let `Z` be a space and `A : ℕ → Set Z` a sequence of subsets such that every finite subset of
`Z` lies in some `A n` (for instance, an increasing sequence with union `Z`). If every subspace
`A n` has the selection property `S_fin(Γ, Ω)`, then so does `Z`; likewise for `S₁(Γ, Ω)`.

Given open `γ`-covers `𝒰 k` of `Z`, split the indices into the infinitely many infinite blocks
`{Nat.pair n j | j : ℕ}`. In block `n`, either some member of some `𝒰 (Nat.pair n j)` contains
all of `A n`, and we select it; or no member does, so the traces of the covers of block `n` on
`A n` are open `γ`-covers of `A n`, and the property of `A n` gives selections whose traces form
an `ω`-cover of `A n`. Either way, every finite subset of `A n` lies in a selected set. Since
every finite subset of `Z` lies in some `A n`, all the selected sets together form an
`ω`-cover of `Z`.

Combined with heredity for closed subsets, this shows that both properties are hereditary for
`F_σ` subsets: an `F_σ` subset is the increasing union of the closed sets
`F 0 ∪ ⋯ ∪ F n`.

## Main results

* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_forall_finset_subset` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_forall_finset_subset`.
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_monotone` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_monotone`: increasing
  countable unions.
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_iUnion_isClosed` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_iUnion_isClosed`: heredity for
  `F_σ` subsets.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*,
  Trans. Amer. Math. Soc. 363 (2011), Section 2.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.SelectionPrinciples

variable {Z : Type*} [TopologicalSpace Z]

/-- If no member of an open `γ`-cover of `Z` contains `A`, the traces of its members on `A` form
an open `γ`-cover of `A`. -/
theorem image_preimage_val_mem_gammaCovers {A : Set Z} {𝒰 : Set (Set Z)}
    (h𝒰 : 𝒰 ∈ gammaCovers Z) (hA : ∀ U ∈ 𝒰, ¬ A ⊆ U) :
    ((Subtype.val : A → Z) ⁻¹' ·) '' 𝒰 ∈ gammaCovers A :=
  image_preimage_mem_gammaCovers continuous_subtypeVal h𝒰 fun U hU h =>
    hA U hU (by simpa [preimage_eq_univ_iff] using h)

/-- One block of the union argument for `S_fin(Γ, Ω)`: from a sequence of open `γ`-covers of `Z`
we can select finite subfamilies such that every finite subset of `A` lies in a selected set,
provided `A` has `S_fin(Γ, Ω)`. -/
theorem exists_sfin_selection_covering_finsets {A : Set Z}
    (hA : SelectionSfin (gammaCovers A) (omegaCovers A)) {𝒱 : ℕ → Set (Set Z)}
    (h𝒱 : ∀ j, 𝒱 j ∈ gammaCovers Z) :
    ∃ ℱ : ℕ → Set (Set Z), (∀ j, (ℱ j).Finite ∧ ℱ j ⊆ 𝒱 j) ∧
      ∀ F : Finset Z, (↑F : Set Z) ⊆ A → ∃ U ∈ ⋃ j, ℱ j, (↑F : Set Z) ⊆ U := by
  classical
  by_cases hex : ∃ j, ∃ U ∈ 𝒱 j, A ⊆ U
  · obtain ⟨j, U, hU, hAU⟩ := hex
    refine ⟨fun i => if i = j then {U} else ∅, fun i => ?_,
      fun F hF => ⟨U, mem_iUnion.2 ⟨j, by simp⟩, hF.trans hAU⟩⟩
    dsimp only
    split_ifs with h
    · subst h
      exact ⟨finite_singleton U, singleton_subset_iff.2 hU⟩
    · exact ⟨finite_empty, empty_subset _⟩
  · push Not at hex
    obtain ⟨𝒢, h𝒢, hω⟩ := hA _ fun j => image_preimage_val_mem_gammaCovers (h𝒱 j) (hex j)
    have hlift : ∀ j, ∃ ℱ ⊆ 𝒱 j, ℱ.Finite ∧ 𝒢 j = ((Subtype.val : A → Z) ⁻¹' ·) '' ℱ :=
      fun j => exists_subset_image_finite_and.1 ⟨𝒢 j, (h𝒢 j).2, (h𝒢 j).1, rfl⟩
    choose ℱ hℱsub hℱfin hℱeq using hlift
    refine ⟨ℱ, fun j => ⟨hℱfin j, hℱsub j⟩, fun F hF => ?_⟩
    obtain ⟨T, hT, hFT⟩ := hω.2.finite_subset (F.subtype (· ∈ A))
    obtain ⟨j, hj⟩ := mem_iUnion.1 hT
    rw [hℱeq j] at hj
    obtain ⟨U, hU, rfl⟩ := hj
    refine ⟨U, mem_iUnion.2 ⟨j, hU⟩, fun z hz => ?_⟩
    exact hFT (show (⟨z, hF hz⟩ : A) ∈ (↑(F.subtype (· ∈ A)) : Set A) by simpa using hz)

/-- One block of the union argument for `S₁(Γ, Ω)`: from a sequence of open `γ`-covers of `Z`
we can select one member of each such that every finite subset of `A` lies in a selected set,
provided `A` has `S₁(Γ, Ω)`. -/
theorem exists_s1_selection_covering_finsets {A : Set Z}
    (hA : SelectionS1 (gammaCovers A) (omegaCovers A)) {𝒱 : ℕ → Set (Set Z)}
    (h𝒱 : ∀ j, 𝒱 j ∈ gammaCovers Z) :
    ∃ U : ℕ → Set Z, (∀ j, U j ∈ 𝒱 j) ∧
      ∀ F : Finset Z, (↑F : Set Z) ⊆ A → ∃ j, (↑F : Set Z) ⊆ U j := by
  classical
  by_cases hex : ∃ j, ∃ U ∈ 𝒱 j, A ⊆ U
  · obtain ⟨j, U, hU, hAU⟩ := hex
    choose W hW using fun i => (h𝒱 i).1.nonempty
    refine ⟨fun i => if i = j then U else W i, fun i => ?_, fun F hF => ⟨j, ?_⟩⟩
    · dsimp only
      split_ifs with h
      · exact h ▸ hU
      · exact hW i
    · simpa using hF.trans hAU
  · push Not at hex
    obtain ⟨T, hT, hω⟩ := hA _ fun j => image_preimage_val_mem_gammaCovers (h𝒱 j) (hex j)
    choose U hU hUT using hT
    refine ⟨U, hU, fun F hF => ?_⟩
    obtain ⟨_, ⟨j, rfl⟩, hFT⟩ := hω.2.finite_subset (F.subtype (· ∈ A))
    refine ⟨j, fun z hz => ?_⟩
    have := hFT (show (⟨z, hF hz⟩ : A) ∈ (↑(F.subtype (· ∈ A)) : Set A) by simpa using hz)
    rw [← hUT j] at this
    exact this

/-- If every finite subset of `Z` lies in one of the subspaces `A n`, and each `A n` has
`S_fin(Γ, Ω)`, then `Z` has `S_fin(Γ, Ω)`. -/
theorem selectionSfin_gamma_omega_of_forall_finset_subset {A : ℕ → Set Z}
    (hA : ∀ n, SelectionSfin (gammaCovers (A n)) (omegaCovers (A n)))
    (hcov : ∀ F : Finset Z, ∃ n, (↑F : Set Z) ⊆ A n) :
    SelectionSfin (gammaCovers Z) (omegaCovers Z) := by
  intro 𝒰 h𝒰
  choose ℱ hℱ hcovn using fun n =>
    exists_sfin_selection_covering_finsets (hA n) (𝒱 := fun j => 𝒰 (Nat.pair n j))
      fun j => h𝒰 _
  have hsub : ∀ k : ℕ, ℱ k.unpair.1 k.unpair.2 ⊆ 𝒰 k := fun k => by
    simpa only [Nat.pair_unpair] using (hℱ k.unpair.1 k.unpair.2).2
  refine ⟨fun k : ℕ => ℱ k.unpair.1 k.unpair.2, fun k => ⟨(hℱ _ _).1, hsub k⟩, ?_⟩
  have hmem : ∀ U ∈ ⋃ k : ℕ, ℱ k.unpair.1 k.unpair.2, ∃ k, U ∈ 𝒰 k := fun U hU => by
    obtain ⟨k, hk⟩ := mem_iUnion.1 hU
    exact ⟨k, hsub k hk⟩
  refine mem_omegaCovers_of_finite_subset (fun U hU => ?_) (fun hU => ?_) fun F => ?_
  · obtain ⟨k, hk⟩ := hmem U hU
    exact (h𝒰 k).1.isOpen U hk
  · obtain ⟨k, hk⟩ := hmem univ hU
    exact (h𝒰 k).1.not_univ hk
  · obtain ⟨n, hn⟩ := hcov F
    obtain ⟨U, hU, hFU⟩ := hcovn n F hn
    obtain ⟨j, hj⟩ := mem_iUnion.1 hU
    exact ⟨U, mem_iUnion.2 ⟨Nat.pair n j, by simpa only [Nat.unpair_pair] using hj⟩, hFU⟩

/-- If every finite subset of `Z` lies in one of the subspaces `A n`, and each `A n` has
`S₁(Γ, Ω)`, then `Z` has `S₁(Γ, Ω)`. -/
theorem selectionS1_gamma_omega_of_forall_finset_subset {A : ℕ → Set Z}
    (hA : ∀ n, SelectionS1 (gammaCovers (A n)) (omegaCovers (A n)))
    (hcov : ∀ F : Finset Z, ∃ n, (↑F : Set Z) ⊆ A n) :
    SelectionS1 (gammaCovers Z) (omegaCovers Z) := by
  intro 𝒰 h𝒰
  choose U hU hcovn using fun n =>
    exists_s1_selection_covering_finsets (hA n) (𝒱 := fun j => 𝒰 (Nat.pair n j))
      fun j => h𝒰 _
  have hsel : ∀ k : ℕ, U k.unpair.1 k.unpair.2 ∈ 𝒰 k := fun k => by
    simpa only [Nat.pair_unpair] using hU k.unpair.1 k.unpair.2
  refine ⟨fun k : ℕ => U k.unpair.1 k.unpair.2, hsel, ?_⟩
  refine mem_omegaCovers_of_finite_subset ?_ ?_ fun F => ?_
  · rintro _ ⟨k, rfl⟩
    exact (h𝒰 k).1.isOpen _ (hsel k)
  · rintro ⟨k, hk⟩
    exact (h𝒰 k).1.not_univ (hk ▸ hsel k)
  · obtain ⟨n, hn⟩ := hcov F
    obtain ⟨j, hFU⟩ := hcovn n F hn
    exact ⟨_, ⟨Nat.pair n j, rfl⟩, by simpa only [Nat.unpair_pair] using hFU⟩

omit [TopologicalSpace Z] in
/-- Every finite subset of the union of an increasing sequence of sets lies in one of them. -/
theorem exists_finset_subset_of_monotone {A : ℕ → Set Z} (hmono : Monotone A)
    (hunion : ⋃ n, A n = univ) (F : Finset Z) : ∃ n, (↑F : Set Z) ⊆ A n := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert a s _ ih =>
    obtain ⟨n, hn⟩ := ih
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hunion.symm ▸ mem_univ a : a ∈ ⋃ n, A n)
    refine ⟨max m n, ?_⟩
    rw [Finset.coe_insert]
    exact insert_subset (hmono (le_max_left m n) hm) (hn.trans (hmono (le_max_right m n)))

/-- `S_fin(Γ, Ω)` is preserved by increasing countable unions. -/
theorem selectionSfin_gamma_omega_of_monotone {A : ℕ → Set Z} (hmono : Monotone A)
    (hunion : ⋃ n, A n = univ)
    (hA : ∀ n, SelectionSfin (gammaCovers (A n)) (omegaCovers (A n))) :
    SelectionSfin (gammaCovers Z) (omegaCovers Z) :=
  selectionSfin_gamma_omega_of_forall_finset_subset hA
    (exists_finset_subset_of_monotone hmono hunion)

/-- `S₁(Γ, Ω)` is preserved by increasing countable unions. -/
theorem selectionS1_gamma_omega_of_monotone {A : ℕ → Set Z} (hmono : Monotone A)
    (hunion : ⋃ n, A n = univ)
    (hA : ∀ n, SelectionS1 (gammaCovers (A n)) (omegaCovers (A n))) :
    SelectionS1 (gammaCovers Z) (omegaCovers Z) :=
  selectionS1_gamma_omega_of_forall_finset_subset hA
    (exists_finset_subset_of_monotone hmono hunion)

/-- For closed sets `F n`, the partial unions `F 0 ∪ ⋯ ∪ F n`, viewed inside `⋃ n, F n`, are
closed-embedded in `Z` through the two subtype inclusions. -/
theorem isClosedEmbedding_accumulate_val {F : ℕ → Set Z} (hF : ∀ n, IsClosed (F n)) (n : ℕ) :
    IsClosedEmbedding (fun x : ((Subtype.val : (⋃ m, F m) → Z) ⁻¹' accumulate F n) =>
      (x : (⋃ m, F m)).val) := by
  refine ⟨IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal, ?_⟩
  have : range (fun x : ((Subtype.val : (⋃ m, F m) → Z) ⁻¹' accumulate F n) =>
      (x : (⋃ m, F m)).val) = accumulate F n := by
    ext z
    refine ⟨?_, fun hz => ?_⟩
    · rintro ⟨x, rfl⟩
      exact x.property
    · exact ⟨⟨⟨z, accumulate_subset_iUnion n hz⟩, hz⟩, rfl⟩
  rw [this, accumulate_def]
  exact (finite_le_nat n).isClosed_biUnion fun m _ => hF m

omit [TopologicalSpace Z] in
/-- The partial unions `F 0 ∪ ⋯ ∪ F n`, as subsets of `⋃ n, F n`, increase to the whole
space. -/
theorem iUnion_preimage_val_accumulate (F : ℕ → Set Z) :
    ⋃ n, ((Subtype.val : (⋃ m, F m) → Z) ⁻¹' accumulate F n) = univ := by
  rw [← preimage_iUnion, iUnion_accumulate, Subtype.coe_preimage_self]

/-- `S_fin(Γ, Ω)` is hereditary for `F_σ` subsets. -/
theorem selectionSfin_gamma_omega_iUnion_isClosed {F : ℕ → Set Z} (hF : ∀ n, IsClosed (F n))
    (hZ : SelectionSfin (gammaCovers Z) (omegaCovers Z)) :
    SelectionSfin (gammaCovers (⋃ n, F n)) (omegaCovers (⋃ n, F n)) :=
  selectionSfin_gamma_omega_of_monotone (fun _ _ h => preimage_mono (monotone_accumulate h))
    (iUnion_preimage_val_accumulate F) fun n =>
      selectionSfin_gamma_omega_of_isClosedEmbedding (isClosedEmbedding_accumulate_val hF n) hZ

/-- `S₁(Γ, Ω)` is hereditary for `F_σ` subsets. -/
theorem selectionS1_gamma_omega_iUnion_isClosed {F : ℕ → Set Z} (hF : ∀ n, IsClosed (F n))
    (hZ : SelectionS1 (gammaCovers Z) (omegaCovers Z)) :
    SelectionS1 (gammaCovers (⋃ n, F n)) (omegaCovers (⋃ n, F n)) :=
  selectionS1_gamma_omega_of_monotone (fun _ _ h => preimage_mono (monotone_accumulate h))
    (iUnion_preimage_val_accumulate F) fun n =>
      selectionS1_gamma_omega_of_isClosedEmbedding (isClosedEmbedding_accumulate_val hF n) hZ

end TopologyByExample.SelectionPrinciples
