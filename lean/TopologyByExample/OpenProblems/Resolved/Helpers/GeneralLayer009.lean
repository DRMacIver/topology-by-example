/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Logic.Equiv.Nat
public import Mathlib.Order.SetAccumulate
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer007
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
public import TopologyByExample.Theorems.Consolidated.GeneralLayer017
public import TopologyByExample.Theorems.Consolidated.GeneralLayer037

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer009`

DAG-level domain-clustered bundle of 7 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SakaiReflection.lean
section _Consolidated_001

/-!
# Countable approximations in the finite powers of Sakai's space

For each ordinal cutoff choose countably many tuples whose projections are dense in
the projections of the prescribed sets. Take a sequence of cutoffs with all the chosen
coordinates below the next cutoff. At its supremum the retracted tuples belong to the
closures of the countable samples, by compactness of the auxiliary stages.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Set Topology Function TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinal
open SakaiOrdinalStages

private abbrev Tuples (φ : ℝ → OmegaOne) (n : ℕ) := Fin (n + 1) → X φ

/-- A single retraction onto a space with a countable network reflects every member
of a countable family of sets of finite tuples into the closure of a countable sample. -/
theorem exists_reflection (φ : ℝ → OmegaOne) (F : (n j : ℕ) → Set (Fin (n + 1) → X φ)) :
    ∃ r : X φ → X φ, Continuous r ∧ HasCountableNetwork (range r) ∧
      ∃ E : (n j : ℕ) → Set (Fin (n + 1) → X φ), ∀ n j, (E n j).Countable ∧ E n j ⊆ F n j ∧
        ∀ p ∈ F n j, r ∘ p ∈ closure (E n j) := by
  classical
  let st (a : OmegaOne) (n : ℕ) (p : Tuples φ n) : Fin (n + 1) → P a := trunc a ∘ p
  choose D hc hDF hd using fun a n j ↦ SakaiStages.countable_image_approx (st a n) (F n j)
  let heights (a : OmegaOne) := ⋃ n : ℕ, ⋃ j : ℕ, ⋃ p ∈ D a n j,
    range (fun i ↦ ((p i).val.2 : OmegaOne))
  have hct (a : OmegaOne) : (heights a).Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun j ↦
      (hc a n j).biUnion fun p _ ↦ countable_range _
  choose b hb using fun a ↦ OmegaOne.bddAbove_of_countable (hct a)
  let β : ℕ → OmegaOne := Nat.rec ⊥ (fun _ a ↦ max a (b a))
  have hm : Monotone β := monotone_nat_of_le_succ (fun n ↦ le_max_left _ _)
  let α := ⨆ n, β n
  have hB : BddAbove (range β) := OmegaOne.bddAbove_of_countable (countable_range β)
  have hβα (k : ℕ) : β k ≤ α := le_ciSup hB k
  let E (n j : ℕ) := ⋃ k : ℕ, D (β k) n j
  have bound {n j : ℕ} {d : Tuples φ n} (hd : d ∈ E n j) (i : Fin (n + 1)) :
      (d i).val.2 ≤ α := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp hd
    have hh : (d i).val.2 ∈ heights (β k) :=
      mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨j, mem_iUnion₂.mpr ⟨d, hk, mem_range_self i⟩⟩⟩
    exact (hb (β k) hh).trans ((le_max_right _ _).trans (hβα (k + 1)))
  refine ⟨retract φ α, continuous_retract _ _, countableNetwork_range_retract _ _, E, fun n j ↦
    ⟨countable_iUnion fun k ↦ hc _ _ _, iUnion_subset fun k ↦ hDF _ _ _, ?_⟩⟩
  intro p hp
  let q (k : ℕ) (v : Fin (n + 1) → P α) := link (β k) α ∘ v
  let D' := st α n '' E n j
  have ht (k : ℕ) : q k (st α n p) ∈ closure (q k '' D') := by
    have eqv (v : Tuples φ n) : q k (st α n v) = st (β k) n v := by
      funext i
      exact link_trunc (hβα k) _
    rw [eqv]
    apply closure_mono _ (hd (β k) n j (mem_image_of_mem _ hp))
    rintro _ ⟨v, hv, rfl⟩
    exact ⟨st α n v, mem_image_of_mem _ (mem_iUnion.mpr ⟨k, hv⟩), eqv v⟩
  have ht' : st α n p ∈ closure D' := by
    refine SakaiStages.mem_closure_of_stages q (fun k ↦
      continuous_pi fun i ↦ (continuous_link _ _).comp (continuous_apply i)) ?_ ?_ ht
    · intro k x y he
      funext i
      exact link_succ_refines β hm α k _ _ (congrFun he i)
    · intro x y he
      funext i
      exact links_separate β rfl _ _ (fun k ↦ congrFun (he k) i)
  let amb (v : Tuples φ n) := ambient ∘ v
  let liftStage (v : Fin (n + 1) → P α) := stageIncl α ∘ v
  have he : IsEmbedding amb := IsEmbedding.piMap (fun _ ↦ isEmbedding_ambient)
  have hlift : Continuous liftStage := continuous_pi fun i ↦
    (isEmbedding_stageIncl α).continuous.comp (continuous_apply i)
  rw [he.closure_eq_preimage_closure_image]
  change liftStage (st α n p) ∈ closure (amb '' E n j)
  apply closure_mono _ (mem_closure_image hlift.continuousAt ht')
  rintro _ ⟨_, ⟨d, hd, rfl⟩, rfl⟩
  exact ⟨d, hd, funext fun i ↦ (stageIncl_trunc (bound hd i)).symm⟩

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

end

end _Consolidated_001

-- Source: SelectionAdditivity/IncreasingUnion.lean
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TbeOp0263/Cut.lean
section _Consolidated_003

/-!
# Cutting a closure-preserving family by an open neighborhood

For a closed family with closed subunions, choose an open neighborhood of a given
closed set such that on each member of the family, taking the trace commutes with
taking the closure of the neighborhood. To do this, process one incidence level at
a time. Enlarge two disjoint open sides and ensure that every point of their common
boundary already has the required approximation from the first side.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

namespace Stratification

variable (S : Stratification X)

include S in
/-- Enlarge separated sets to disjoint open sets, allowing their closures to touch
only where the original closures do. -/
theorem separate {A B : Set X} (ha : A ⊆ (closure B)ᶜ) (hb : B ⊆ (closure A)ᶜ) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U ⊆ Vᶜ ∧ A ⊆ U ∧ B ⊆ V ∧
      closure U ∩ closure V ⊆ closure A ∩ closure B := by
  let U := S.expand A (closure B)ᶜ
  have hu : closure U ⊆ (closure B)ᶜ ∪ closure A := S.closure_expand_subset _ _
  have hbu : B ⊆ (closure U)ᶜ := by
    intro x hx hx'
    exact (hu hx').elim (fun h => h (subset_closure hx)) (fun h => hb hx h)
  let V := S.expand B (closure U)ᶜ
  refine ⟨U, V, S.isOpen_expand _ _, S.isOpen_expand _ _, subset_compl_comm.mpr ?_,
    S.subset_expand isClosed_closure.isOpen_compl ha,
    S.subset_expand isClosed_closure.isOpen_compl hbu, ?_⟩
  · exact (S.expand_subset _ _).trans (compl_subset_compl.mpr subset_closure)
  · rintro x ⟨hx, hy⟩
    have hxb : x ∈ closure B :=
      (S.closure_expand_subset B (closure U)ᶜ hy).resolve_left fun hn => hn hx
    exact ⟨(hu hx).resolve_left fun hn => hn hxb, hxb⟩

end Stratification

/-! ## Inductive choice of the two open sides -/

namespace Cut

variable {K : ι → Set X}

/-- The point is approximated from inside `U` within each incident member of `K`. -/
def Approached (K : ι → Set X) (U : Set X) (x : X) : Prop :=
  ∀ i, x ∈ K i → x ∈ closure (U ∩ K i)

/-- Previously established approximations persist on enlarging the open side. -/
theorem Approached.mono {U V : Set X} {x : X} (h : Approached K U x) (hu : U ⊆ V) :
    Approached K V x := fun i hi => closure_mono (inter_subset_inter_left _ hu) (h i hi)

/-- Disjoint open sides with control of their common boundary. -/
structure Sides (K : ι → Set X) where
  /-- The side from which to approximate. -/
  u : Set X
  /-- The side to be avoided. -/
  v : Set X
  /-- Openness on the first side. -/
  left : IsOpen u
  /-- Openness on the second side. -/
  right : IsOpen v
  /-- The sides are disjoint. -/
  disj : u ⊆ vᶜ
  /-- The common boundary is already approached on each incident member. -/
  good : ∀ ⦃x⦄, x ∈ closure u → x ∈ closure v → Approached K u x

/-- Both sides are enlarged and the next level is dealt with. -/
def Step (D : Strata K) (m : ℕ) (a b : Sides K) : Prop :=
  a.u ⊆ b.u ∧ a.v ⊆ b.v ∧
    ∀ ⦃x⦄, x ∈ ⋃ P, D.d m P → x ∉ b.v → Approached K b.u x

variable (S : Stratification X) (D : Strata K)

include S in
/-- Start with disjoint closures. -/
theorem start {F W : Set X} (hf : IsClosed F) (hw : IsOpen W) (h : F ⊆ W) :
    ∃ a : Sides K, F ⊆ a.u ∧ Wᶜ ⊆ a.v := by
  have ha : F ⊆ (closure Wᶜ)ᶜ := by rwa [hw.isClosed_compl.closure_eq, compl_compl]
  have hb : Wᶜ ⊆ (closure F)ᶜ := by rw [hf.closure_eq]; exact compl_subset_compl.mpr h
  obtain ⟨U, V, hu, hv, hd, hfu, hwv, hc⟩ := S.separate ha hb
  refine ⟨⟨U, V, hu, hv, hd, ?_⟩, hfu, hwv⟩
  intro x hx hy
  have hh := hc ⟨hx, hy⟩
  rw [hf.closure_eq, hw.isClosed_compl.closure_eq] at hh
  exact (hh.2 (h hh.1)).elim

include S in
/-- Decide the next level by a relatively open part on the first side, and the
complement of its relative closure on the second. The only new points of contact
lie in that closure. -/
theorem step (m : ℕ) (a : Sides K) : ∃ b : Sides K, Step D m a b := by
  let L := ⋃ P, D.d m P
  let C := closure a.u \ closure a.v
  let E := closure a.v \ closure a.u
  let W := S.expand C (closure a.v)ᶜ
  have hw : IsOpen W := S.isOpen_expand _ _
  have hcw : C ⊆ W := S.subset_expand isClosed_closure.isOpen_compl fun _ h => h.2
  have hwe : E ⊆ (closure W)ᶜ := by
    intro x hx hh
    rcases S.closure_expand_subset C (closure a.v)ᶜ hh with h | h
    · exact h hx.1
    · exact hx.2 (closure_minimal (show C ⊆ closure a.u from sdiff_subset) isClosed_closure h)
  let A := C ∪ (W ∩ L)
  let B := E ∪ (L \ closure A)
  have haw : A ⊆ W := union_subset hcw inter_subset_left
  have ha : A ⊆ (closure B)ᶜ := by
    refine haw.trans (avoids_closure hw ?_)
    intro x hx hh
    rcases hh with h | h
    · exact hwe h (subset_closure hx)
    · exact h.2 (subset_closure (.inr ⟨hx, h.1⟩))
  have hb : B ⊆ (closure A)ᶜ :=
    union_subset (hwe.trans (compl_subset_compl.mpr (closure_mono haw))) fun _ h => h.2
  obtain ⟨U, V, hu, hv, hd, hau, hbv, hc⟩ := S.separate ha hb
  have hleft : a.u ⊆ U := by
    intro x hx
    exact hau (.inl ⟨subset_closure hx, avoids_closure a.left a.disj hx⟩)
  have hright : a.v ⊆ V := by
    intro x hx
    exact hbv (.inl ⟨subset_closure hx, avoids_closure a.right (subset_compl_comm.mp a.disj) hx⟩)
  have hgood : ∀ ⦃x⦄, x ∈ closure A → Approached K U x := by
    intro x hx
    change x ∈ closure (C ∪ W ∩ L) at hx
    rw [closure_union] at hx
    rcases hx with hx | hx
    · have hxu := closure_minimal (show C ⊆ closure a.u from sdiff_subset) isClosed_closure hx
      by_cases hxv : x ∈ closure a.v
      · exact (a.good hxu hxv).mono hleft
      · exact fun i hi => subset_closure ⟨hau (.inl ⟨hxu, hxv⟩), hi⟩
    · have hxl : x ∈ L := closure_minimal inter_subset_right (D.closed_level m) hx
      intro i hi
      obtain ⟨N, hn, hxn, hnK⟩ := D.local_subset hxl hi
      refine closure_mono ?_ (hn.inter_closure ⟨hxn, hx⟩)
      exact fun y hy => ⟨hau (.inr hy.2), hnK ⟨hy.1, hy.2.2⟩⟩
  refine ⟨⟨U, V, hu, hv, hd, fun _ hx hy => hgood (hc ⟨hx, hy⟩).1⟩, hleft, hright, ?_⟩
  intro x hx hx'
  apply hgood
  by_contra hh
  exact hx' (hbv (.inr ⟨hx, hh⟩))

end Cut

/-- The union of the first sides is open, avoids every second side, and has the
specified approximation property everywhere on its closure. -/
theorem exists_cut (S : Stratification X) {K : ι → Set X} (D : Strata K)
    {F W : Set X} (hf : IsClosed F) (hw : IsOpen W) (h : F ⊆ W) :
    ∃ U, IsOpen U ∧ F ⊆ U ∧ U ⊆ W ∧ ∀ ⦃x⦄, x ∈ closure U → Cut.Approached K U x := by
  obtain ⟨a, hfa, hwa⟩ := Cut.start (K := K) S hf hw h
  choose next hnext using Cut.step S D
  let b : ℕ → Cut.Sides K := Nat.rec a next
  have hs (m : ℕ) : Cut.Step D m (b m) (b (m + 1)) := hnext m (b m)
  have hum : Monotone fun m => (b m).u := monotone_nat_of_le_succ fun m => (hs m).1
  have hvm : Monotone fun m => (b m).v := monotone_nat_of_le_succ fun m => (hs m).2.1
  let U := ⋃ m, (b m).u
  have hdis (n : ℕ) : (b n).v ⊆ (closure U)ᶜ := by
    refine avoids_closure (b n).right (subset_compl_comm.mpr (iUnion_subset ?_))
    intro m x hx hy
    exact (b (max m n)).disj (hum (le_max_left _ _) hx) (hvm (le_max_right _ _) hy)
  refine ⟨U, isOpen_iUnion fun m => (b m).left, hfa.trans (subset_iUnion (fun m => (b m).u) 0),
    ?_, ?_⟩
  · intro x hx
    by_contra hh
    exact hdis 0 (hwa hh) (subset_closure hx)
  · intro x hx
    obtain ⟨m, P, hp⟩ := D.cover x
    have hh := (hs m).2.2 (mem_iUnion.mpr ⟨P, hp⟩) (fun hv => hdis (m + 1) hv hx)
    exact hh.mono (subset_iUnion (fun m => (b m).u) (m + 1))

/-- At any one closure-preserving level, the neighborhood can be chosen so that
intersecting with it preserves closure preservation. -/
theorem exists_cp_cut (S : Stratification X) {B : ι → Set X} (hcp : IsClosurePreserving B)
    {F W : Set X} (hf : IsClosed F) (hw : IsOpen W) (h : F ⊆ W) :
    ∃ U, IsOpen U ∧ F ⊆ U ∧ U ⊆ W ∧ IsClosurePreserving (fun i => U ∩ B i) := by
  obtain ⟨D⟩ := exists_strata S.exhaustion (fun _ => isClosed_closure) (closed_subunion hcp)
  obtain ⟨U, hu, hfu, huw, happ⟩ := exists_cut S D hf hw h
  refine ⟨U, hu, hfu, huw, cp_of_subset ?_⟩
  intro J x hx
  have hxU : x ∈ closure U := closure_mono (iUnion₂_subset fun _ _ => inter_subset_left) hx
  have hxB : x ∈ closure (⋃ i ∈ J, B i) :=
    closure_mono (iUnion₂_mono fun _ _ => inter_subset_right) hx
  rw [hcp J] at hxB
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxB
  exact mem_iUnion₂.mpr ⟨i, hi, closure_minimal hu.inter_closure isClosed_closure
    (happ hxU i hxi)⟩

end TopologyByExample.OpenProblems.Op0263

end

end _Consolidated_003

-- Source: TbeOp0677/Matching.lean
section _Consolidated_004

/-!
# Matching the later point on countably many coordinates

Fix one additive functional and one column. We can replace the column by a
vector with the same value under the functional, agreeing on all root rows
and nonzero everywhere else. This uses three summands and only two possible
output values.

For a family of points and countable sets of tests, apply the pattern theorem
to the unions of the supports and the tests. Thin to make both the point values
and the replacement matrices constant in the common enumeration. The pattern
theorem now realizes the required nonzero entries between two different blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

private theorem replace_column (f : (Index → Pair) →+ ZMod 2) (R : Set Index)
    (x : Index → Pair) :
    ∃ y, EqOn y x R ∧ (∀ α ∉ R, y α ≠ 0) ∧ f y = f x := by
  let good (α : Index) (z : Pair) := (α ∈ R → z = x α) ∧ (α ∉ R → z ≠ 0)
  have h (α : Index) : ∃ a b d, good α a ∧ good α b ∧ good α d ∧ a + b + d = x α := by
    by_cases hg : good α (x α)
    · exact ⟨_, _, _, hg, hg, hg, (by decide : ∀ z : Pair, z + z + z = z) _⟩
    have hx : x α = 0 := by_contra fun hn ↦ hg ⟨fun _ ↦ rfl, fun _ ↦ hn⟩
    have hr : α ∉ R := fun hr ↦ hg ⟨fun _ ↦ rfl, fun hn ↦ (hn hr).elim⟩
    refine ⟨(0, 1), (1, 0), (1, 1), ?_, ?_, ?_, ?_⟩
    · exact ⟨fun h ↦ (hr h).elim, fun _ ↦ by decide⟩
    · exact ⟨fun h ↦ (hr h).elim, fun _ ↦ by decide⟩
    · exact ⟨fun h ↦ (hr h).elim, fun _ ↦ by decide⟩
    · rw [hx]
      decide
  choose a b d ha hb hd he using h
  have hv : f a + f b + f d = f x := by
    rw [← map_add, ← map_add, (show a + b + d = x from funext he)]
  have bit : ∀ s t u : ZMod 2, s = s + t + u ∨ t = s + t + u ∨ u = s + t + u := by decide
  rw [← hv]
  rcases bit (f a) (f b) (f d) with h | h | h
  · exact ⟨a, fun {i} ↦ (ha i).1, fun i ↦ (ha i).2, h⟩
  · exact ⟨b, fun {i} ↦ (hb i).1, fun i ↦ (hb i).2, h⟩
  · exact ⟨d, fun {i} ↦ (hd i).1, fun i ↦ (hd i).2, h⟩

private theorem encode_entries : ∃ e : Pair → unitInterval, ∀ z ≠ 0, (decode (e z)).val = z := by
  have h (z : Pair) : ∃ r : unitInterval, z ≠ 0 → (decode r).val = z := by
    by_cases hz : z = 0
    · exact ⟨0, fun h ↦ (h hz).elim⟩
    obtain ⟨r, hr⟩ := decode_surjective ⟨z, hz⟩
    exact ⟨r, fun _ ↦ congrArg Subtype.val hr⟩
  exact Classical.axiomOfChoice h

private theorem countable_table {A B : Type} [Countable A] [Countable B] :
    #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right (mk_le_aleph0.trans aleph0_lt_continuum.le)).trans
    ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans continuum_power_aleph0.le)

/-- An earlier point agrees with a later point on all the later point's tests. -/
public theorem match_points {c : Index → Index → unitInterval} (hc : Patterns c)
    (x : Index → G c) (F : Index → Set Index) (hF : ∀ i, (F i).Countable) :
    ∃ i j, i < j ∧ EqOn (x i).val (x j).val (F j) := by
  choose H hH hx using fun i ↦
    (show ∃ S : Set Index, S.Countable ∧ (x i).val ∈ piece c S from (x i).property)
  choose f hf hfx using hx
  let U (i : Index) := insert i (H i ∪ F i)
  obtain ⟨T, R, P, hp, a, ht, hr, hR, ha, hcross⟩ :=
    hc U (fun i ↦ ((hH i).union (hF i)).insert i) (fun _ ↦ mem_insert _ _)
  have := hr.to_subtype
  let J := ↥R ⊕ P
  let b (i : Index) : J → Index := Sum.elim Subtype.val (a i)
  choose y hy hn he using fun i β ↦ replace_column (f i) R (column c β)
  let values (i : Index) (s : J) := (x i).val (b i s)
  let matrix (i : Index) (p : J × J) := y i (b i p.1) (b i p.2)
  let test (i : Index) := (values i, matrix i)
  have hcard : #((J → ZMod 2) × (J × J → Pair)) < L := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_of_le aleph0_lt_continuum.le countable_table countable_table).trans_lt
      ((Order.lt_succ 𝔠).trans ((Order.lt_succ K).trans (Order.lt_succ M)))
  obtain ⟨⟨v, z⟩, hs⟩ := thin ht test hcard
  obtain ⟨e, henc⟩ := encode_entries
  let m (u p : P) := e (z (.inr p, .inr u))
  obtain ⟨i, hi, j, hj, hij, hm⟩ := hcross _ inter_subset_left hs m
  have hvi : values i = v := congrArg Prod.fst (show test i = (v, z) from hi.2)
  have hvj : values j = v := congrArg Prod.fst (show test j = (v, z) from hj.2)
  have hzi : matrix i = z := congrArg Prod.snd (show test i = (v, z) from hi.2)
  have hzj : matrix j = z := congrArg Prod.snd (show test j = (v, z) from hj.2)
  have hv := congrFun (hvi.trans hvj.symm)
  refine ⟨i, j, hij, ?_⟩
  intro β hβ
  have hb : β ∈ U j := mem_insert_of_mem _ (Or.inr hβ)
  rw [(ha j hj.1).1] at hb
  rcases hb with h | ⟨p, rfl⟩
  · exact hv (.inl ⟨β, h⟩)
  refine Eq.trans ?_ (hv (.inr p))
  change (x i).val (a j p) = (x i).val (a i p)
  rw [hfx, hfx, ← he i (a i p)]
  apply hf
  intro α hα
  have hu : α ∈ U i := mem_insert_of_mem _ (Or.inl hα)
  rw [(ha i hi.1).1] at hu
  rcases hu with hr' | ⟨u, rfl⟩
  · exact ((hy j (a j p) hr').symm).trans
      (congrFun (hzj.trans hzi.symm) (.inr p, .inl ⟨α, hr'⟩))
  have hne : a i u ∉ R := fun h ↦ ((ha i hi.1).2.2 u).not_gt (hR i hi.1 _ h)
  rw [column, ite_eq_left (hm u p).1, (hm u p).2]
  unfold m
  rw [← hzi]
  exact henc _ (hn i (a i p) (a i u) hne)

end TopologyByExample.OpenProblems.Solutions.TbeOp0677

end _Consolidated_004

-- Source: TbeOp0677/Square.lean
section _Consolidated_005

/-!
# Tightness in the square

The two bits of a row vanish together at every coordinate up to its index
and never vanish together afterwards. Thus the origin is in the closure of
all row pairs, while any bounded family of rows misses a neighbourhood of it.
Finite tests give the matching upper bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

variable (c : Index → Index → unitInterval)

/-- Applying a fixed additive projection to one row gives a group element. -/
private noncomputable def row (α : Index) (p : Pair →+ ZMod 2) : G c :=
  ⟨fun β ↦ p (column c β α), {α}, countable_singleton _,
    p.comp (Pi.evalAddMonoidHom (fun _ ↦ Pair) α),
    fun _ _ h ↦ congrArg p (h (mem_singleton α)), fun _ ↦ rfl⟩

private noncomputable def rows (α : Index) : G c × G c :=
  (row c α (AddMonoidHom.fst _ _), row c α (AddMonoidHom.snd _ _))

private def bits (x : G c × G c) (β : Index) : Pair := (x.1.val β, x.2.val β)

private theorem closure_iff {A : Set (G c × G c)} {x : G c × G c} :
    x ∈ closure A ↔ ∀ F : Finset Index, ∃ y ∈ A, EqOn (bits c y) (bits c x) F := by
  classical
  constructor
  · intro hx F
    let U (β : Index) := {y | bits c y β = bits c x β}
    have hu (β : Index) : IsOpen (U β) := by
      have he : Continuous fun x : G c ↦ x.val β :=
        (continuous_apply β).comp continuous_subtypeVal
      exact (isOpen_discrete ({bits c x β} : Set Pair)).preimage
        ((he.comp continuous_fst).prodMk (he.comp continuous_snd))
    obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx _ (isOpen_biInter_finset (s := F)
      fun β _ ↦ hu β) (mem_iInter₂.mpr fun _ _ ↦ rfl)
    exact ⟨y, ha, fun {_} hb ↦ mem_iInter₂.mp hy _ hb⟩
  intro h
  apply mem_closure_iff.mpr
  intro W hw hz
  obtain ⟨U, V, hu, hv, hU, hV, hs⟩ := isOpen_prod_iff.mp hw x.1 x.2 hz
  obtain ⟨F, hf⟩ := finite_test c hu hU
  obtain ⟨H, hh⟩ := finite_test c hv hV
  obtain ⟨y, hy, he⟩ := h (F ∪ H)
  refine ⟨y, hs ⟨hf _ ?_, hh _ ?_⟩, hy⟩
  · exact fun {_} hβ ↦ congrArg Prod.fst (he (Finset.mem_union_left _ hβ))
  · exact fun {_} hβ ↦ congrArg Prod.snd (he (Finset.mem_union_right _ hβ))

private theorem zero_mem : (0 : G c × G c) ∈ closure (range (rows c)) := by
  apply (closure_iff c).mpr
  intro F
  obtain ⟨α, ha⟩ := gt_countable F.countable_toSet
  refine ⟨rows c α, mem_range_self α, ?_⟩
  intro β hb
  change column c β α = 0
  rw [column, ite_eq_right (ha β hb).not_gt]

/-- At any coordinate strictly above all the chosen rows, a nonzero pair of bits
separates every chosen point from the origin. -/
public theorem square_large : M < topTightness (G c × G c) := by
  apply lt_of_not_ge
  intro h
  obtain ⟨B, hb, hB, hz⟩ := TbeOp0434.topTightness_le_iff.mp h _ _ (zero_mem c)
  choose r hr using fun x : B ↦ (show ∃ α, rows c α = x.val from hb x.property)
  obtain ⟨β, hβ⟩ := gt_small (κ := L) (S := range r)
    (mk_range_le.trans_lt (hB.trans_lt (Order.lt_succ M)))
  obtain ⟨x, hxb, hx⟩ := (closure_iff c).mp hz {β}
  let y : B := ⟨x, hxb⟩
  have he : bits c x β = 0 := hx (Finset.mem_singleton_self β)
  rw [← show rows c (r y) = x from hr y] at he
  change column c β (r y) = 0 at he
  rw [column, ite_eq_left (hβ _ (mem_range_self y))] at he
  exact (decode _).property he

/-- The number of finite tests bounds tightness from above, so the lower bound
for the square is sharp. -/
public theorem square_tightness : topTightness (G c × G c) = L := by
  refine le_antisymm ?_ (Order.succ_le_iff.mpr (square_large c))
  refine TbeOp0434.topTightness_le_iff.mpr fun A x hx ↦ ?_
  choose y hy he using (closure_iff c).mp hx
  refine ⟨range y, range_subset_iff.mpr hy, mk_range_le.trans ?_, (closure_iff c).mpr ?_⟩
  · rw [mk_finset_of_infinite, mk_ix]
  · exact fun F ↦ ⟨y F, mem_range_self F, he F⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0677

end _Consolidated_005

-- Source: TbeOp4200/KeyLemma.lean
section _Consolidated_006

/-!
# The key lemma of Brandenburg and Mysior

Let `Z` split the sequences `ℕ → α` into classes so that every set of the family `fam R` of full
cardinality `λ = #(ℕ → α)` meets every class in `λ` points, and suppose `#R` is below the
cofinality of `λ`. If `g` maps the neighbourhood data `nd Z` continuously into a Hausdorff space
`R`, with limit `ya` at the lower end and `yb` at the upper end, then `ya = yb` (`key`).

This is Lemma 2 of H. Brandenburg and A. Mysior, *For every Hausdorff space Y there exists a
non-trivial Moore space on which all continuous functions into Y are constant*, Pacific J. Math.
111 (1984) 1–8 (read in full), whose argument we follow: a pigeonhole step in a class near the
lower end gives a value `y0` taken on `λ` diagonal points of that class, and an induction carries
this to every later class, using the separation of `y0` from each other value by disjoint open
sets. The paper concludes through `f(+∞) ∈ V` for every neighbourhood `V` of `f(-∞)`; here the
same contradiction is reached from disjoint neighbourhoods of `ya` and `yb`. In place of the
paper's family of intersections of at most `κ` sets of type `F_σ`, the partition is taken for the
family `fam R` of intersections, indexed by `R`, of countable unions of closed sets described by
sets of finite prefixes, which is all the induction uses.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.BrandenburgMysior

section Prefix

variable {α : Type}

/-- The finite prefixes of the members of a set of sequences. -/
def prefixes (S : Set (ℕ → α)) : Set (List α) := {L | ∃ x ∈ S, L = prefixList L.length x}

/-- A set lies in the closed set described by its prefixes. -/
theorem subset_closedOf_prefixes (S : Set (ℕ → α)) : S ⊆ closedOf (prefixes S) :=
  fun x hx k => ⟨x, hx, by simp [prefixList]⟩

/-- A point of the closure of `S` agrees with some member of `S` on any initial segment. -/
theorem agree_of_mem_closedOf_prefixes {S : Set (ℕ → α)} {z : ℕ → α}
    (hz : z ∈ closedOf (prefixes S)) (k : ℕ) : ∃ x ∈ S, Agree k z x := by
  obtain ⟨x, hx, he⟩ := hz k
  refine ⟨x, hx, fun i hi => ?_⟩
  simp only [prefixList, List.length_ofFn] at he
  have := congrFun (List.ofFn_inj.1 he) ⟨i, hi⟩
  simpa using this

/-- A set of infinite cardinality is nonempty. -/
theorem nonempty_of_mk_eq {S : Set α} {c : Cardinal} (h : #S = c) (hc : ℵ₀ ≤ c) :
    S.Nonempty := by
  rw [← Set.nonempty_coe_sort, ← Cardinal.mk_ne_zero_iff, h]
  exact (aleph0_pos.trans_le hc).ne'

end Prefix

variable {α R : Type} [TopologicalSpace R] [T2Space R] {Z : (ℕ → α) → ℤ}

/-- The induction step of the key lemma. -/
theorem key_step
    (hZ : ∀ c : R → ℕ → Set (List α), #(fam R c) = #(ℕ → α) →
      ∀ l : ℤ, #(↥(fam R c ∩ Z ⁻¹' {l})) = #(ℕ → α))
    (g : (ℕ → α) × (ℕ → α) → R)
    (hii : ∀ s, ∀ V ∈ 𝓝 (g s), ∃ n, ∀ t ∈ (nd Z).B n s, g t ∈ V)
    (y0 : R) (l : ℤ) (h : #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {l})) = #(ℕ → α)) :
    #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {l + 1})) = #(ℕ → α) := by
  classical
  -- disjoint open sets separating `y0` from each other value
  have hsep : ∀ y, y ≠ y0 → ∃ W W' : Set R, IsOpen W ∧ IsOpen W' ∧ y0 ∈ W ∧ y ∈ W' ∧
      Disjoint W W' := fun y hy => by
    obtain ⟨W, W', hW, hW', h0, h1, hd⟩ := t2_separation (Ne.symm hy)
    exact ⟨W, W', hW, hW', h0, h1, hd⟩
  choose! W W' hW hW' hW0 hW'1 hWd using hsep
  let A0 : Set (ℕ → α) := {x | g (x, x) = y0} ∩ Z ⁻¹' {l}
  let An : R → ℕ → Set (ℕ → α) := fun y n => {x | x ∈ A0 ∧ ∀ t ∈ U Z n x, g t ∈ W y}
  let c : R → ℕ → Set (List α) := fun y n => if y = y0 then univ else prefixes (An y n)
  have hA0 : A0 ⊆ fam R c := by
    intro x hx
    refine mem_iInter.2 fun y => ?_
    by_cases hy : y = y0
    · exact mem_iUnion.2 ⟨0, fun k => by simp [c, hy]⟩
    · have hgx : g (x, x) = y0 := hx.1
      obtain ⟨n, hn⟩ := hii (x, x) (W y) ((hW y hy).mem_nhds (hgx ▸ hW0 y hy))
      refine mem_iUnion.2 ⟨n, ?_⟩
      simp only [c, hy, ↓reduceIte]
      refine subset_closedOf_prefixes _ ⟨hx, fun t ht => hn t ?_⟩
      rwa [nd_B_diag]
  have hG : #(fam R c) = #(ℕ → α) :=
    le_antisymm (mk_set_le _) (h ▸ mk_le_mk_of_subset hA0)
  have hsub : fam R c ∩ Z ⁻¹' {l + 1} ⊆ {x | g (x, x) = y0} ∩ Z ⁻¹' {l + 1} := by
    rintro z ⟨hzG, hzl⟩
    refine ⟨?_, hzl⟩
    by_contra hy
    set y := g (z, z) with hydef
    have hy' : y ≠ y0 := hy
    have hzc := mem_iInter.1 hzG y
    obtain ⟨n, hn⟩ := mem_iUnion.1 hzc
    simp only [c, hy', ↓reduceIte] at hn
    obtain ⟨m, hm⟩ := hii (z, z) (W' y) ((hW' y hy').mem_nhds (hW'1 y hy'))
    obtain ⟨x, ⟨⟨hx0, hxl⟩, hxW⟩, hxz⟩ :=
      agree_of_mem_closedOf_prefixes hn (max m n)
    have hZx : Z x = l := hxl
    have hZz : Z z = l + 1 := hzl
    have h1 : g (x, z) ∈ W y :=
      hxW _ (horiz_mem_U (by omega) (hxz.symm.mono (le_max_right _ _)))
    have h2 : g (x, z) ∈ W' y := hm _ (by
      rw [nd_B_diag]
      exact vert_mem_U (by omega) (hxz.mono (le_max_left _ _)))
    exact disjoint_left.1 (hWd y hy') h1 h2
  exact le_antisymm (mk_set_le _) ((hZ c hG (l + 1)).symm.le.trans (mk_le_mk_of_subset hsub))

/-- Lemma 2 of Brandenburg and Mysior, for the neighbourhood data `nd Z`. -/
theorem key (hlam : ℵ₀ ≤ #(ℕ → α)) (hcof : #R < (#(ℕ → α)).ord.cof)
    (hZ : ∀ c : R → ℕ → Set (List α), #(fam R c) = #(ℕ → α) →
      ∀ l : ℤ, #(↥(fam R c ∩ Z ⁻¹' {l})) = #(ℕ → α))
    (g : (ℕ → α) × (ℕ → α) → R) (ya yb : R)
    (hi : ∀ V ∈ 𝓝 ya, ∃ n, ∀ s ∈ (nd Z).Um n, g s ∈ V)
    (hii : ∀ s, ∀ V ∈ 𝓝 (g s), ∃ n, ∀ t ∈ (nd Z).B n s, g t ∈ V)
    (hiii : ∀ V ∈ 𝓝 yb, ∃ n, ∀ s ∈ (nd Z).Up n, g s ∈ V) : ya = yb := by
  by_contra hab
  obtain ⟨V, V', hV, hV', ha, hb, hd⟩ := t2_separation hab
  obtain ⟨n, hn⟩ := hi V (hV.mem_nhds ha)
  obtain ⟨n', hn'⟩ := hiii V' (hV'.mem_nhds hb)
  set i0 : ℤ := -(n : ℤ) - 1
  have hfam : fam R (fun _ _ => (Set.univ : Set (List α))) = Set.univ := by
    ext z
    simp [fam, closedOf]
  have hZi0 : #(↥(Z ⁻¹' {i0})) = #(ℕ → α) := by
    have := hZ (fun _ _ => Set.univ) (by rw [hfam, mk_univ]) i0
    rwa [hfam, univ_inter] at this
  obtain ⟨y0, hy0⟩ := infinite_pigeonhole_card (fun x : ↥(Z ⁻¹' {i0}) => g (x.val, x.val))
    (#(ℕ → α)) hZi0.ge hlam hcof
  have hA : #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {i0})) = #(ℕ → α) := by
    refine le_antisymm (mk_set_le _) (hy0.trans ?_)
    exact mk_le_of_injective (f := fun x => ⟨x.val.val, x.property, x.val.property⟩)
      fun x y he => Subtype.ext (Subtype.ext (by simpa using congrArg Subtype.val he))
  have hall : ∀ k : ℕ, #(↥({x | g (x, x) = y0} ∩ Z ⁻¹' {i0 + k})) = #(ℕ → α) := by
    intro k
    induction k with
    | zero => simpa using hA
    | succ k ih =>
      have := key_step hZ g hii y0 _ ih
      rwa [Nat.cast_succ, ← add_assoc]
  obtain ⟨x, hx1, hx2⟩ := nonempty_of_mk_eq hA hlam
  have hy0V : y0 ∈ V := by
    rw [← (hx1 : g (x, x) = y0)]
    exact hn _ (diag_mem_nd_Um (by rw [(hx2 : Z x = i0)]; omega))
  obtain ⟨x', hx1', hx2'⟩ := nonempty_of_mk_eq (hall (n' + n + 2)) hlam
  have hy0V' : y0 ∈ V' := by
    rw [← (hx1' : g (x', x') = y0)]
    refine hn' _ (diag_mem_nd_Up ?_)
    rw [(hx2' : Z x' = i0 + ((n' + n + 2 : ℕ) : ℤ))]
    push_cast
    omega
  exact disjoint_left.1 hd hy0V hy0V'

end TopologyByExample.BrandenburgMysior

end

end _Consolidated_006

-- Source: WeakSelections/Order.lean
section _Consolidated_007

/-!
# Weak orderability from ray-local uniformity

Let `R` be a tournament on `X` (`Basic.lean`) whose closed rays `{y | R y x}` and `{y | R x y}`
are closed, and which is ray-locally uniform in both directions (`RayLU R` and `RayLU (flip R)`,
`RayUniform.lean`). Then `X` is weakly orderable (`isWeaklyOrderable_of_rayLU`).

This is Steps 1 and 2 of the Motooka–Yamauchi proof of the van Mill–Wattel theorem
(K. Motooka and T. Yamauchi, *Another proof of a theorem of van Mill and Wattel on weak
selections*, Colloq. Math. 152 (2018), Thm 3.1, as cited by Motooka, *Weak selections and
countable compactness*, Topology Proc. 53 (2019), Thm 2.5). The Colloquium Mathematicum paper
was not read. We read only the authors' announcement (in Japanese) in RIMS Kôkyûroku 2064
(2018), which carries out Steps 1 and 2 for locally uniform weak selections, states in its
Thm 4.4 that the same argument applies to selection-local uniformity, states Facts 3.1–3.5,
proves Facts 3.2, 3.3 and 3.5, and gives only a proof sketch for Fact 3.4. The proofs of
Fact 3.4 below (`not_le_of_mem_PU`, `le_of_mem_closure`) are a reconstruction from that sketch,
made for this file. The hypothesis of the source is local uniformity with respect to the
selection topology; the argument uses it only at the open rays, which is what `RayLU` states.

Fix a well-order `r` of `X`. By recursion along `r` we define closed sets `L x` and `U x`
(formula (3.1) of the source): with `E x` the set of `y` before `x` with `x ∈ U y`, and `F x` the
set of `y` before `x` with `x ∈ L y`,

* `L x = ((⋃ y ∈ E x, L y) ∪ {z | R z x}) \ ⋃ y ∈ F x, U y`,
* `U x = ((⋃ y ∈ F x, U y) ∪ {z | R x z}) \ ⋃ y ∈ E x, L y`.

The formula for `U` is the formula for `L` for the reversed tournament `flip R` with the roles
of `L` and `U` exchanged; every statement about `U` is obtained from the one about `L` this way.
By induction along `r`, `L x ∪ U x = X`, `L x ∩ U x = {x}`, and both sets are closed. Then
`x ≤ y :↔ x ∈ L y` is a linear order whose closed rays `L x` and `U x` are closed.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

variable {X : Type*} [TopologicalSpace X]

section Formula

variable (R r : X → X → Prop)

/-- The union of the sets `L y` over the points `y` before `x` with `x ∈ U y`. -/
def PL (L U : X → Set X) (x : X) : Set X := ⋃ y ∈ {y | r y x ∧ x ∈ U y}, L y

/-- The recursion formula for `L x`; the formula for `U x` is `Lf (flip R) r U L x`. -/
def Lf (L U : X → Set X) (x : X) : Set X := (PL r L U x ∪ {z | R z x}) \ PL r U L x

variable {R r}

omit [TopologicalSpace X] in
/-- Membership in `PL`. -/
theorem mem_PL {L U : X → Set X} {x z : X} :
    z ∈ PL r L U x ↔ ∃ y, r y x ∧ x ∈ U y ∧ z ∈ L y := by
  simp [PL, and_assoc]

omit [TopologicalSpace X] in
/-- `PL` at `x` only depends on the values before `x`. -/
theorem PL_congr {L U L' U' : X → Set X} {x : X} (hL : ∀ y, r y x → L y = L' y)
    (hU : ∀ y, r y x → U y = U' y) : PL r L U x = PL r L' U' x := by
  ext z
  simp only [mem_PL]
  constructor
  · rintro ⟨y, hy, h1, h2⟩
    exact ⟨y, hy, hU y hy ▸ h1, hL y hy ▸ h2⟩
  · rintro ⟨y, hy, h1, h2⟩
    exact ⟨y, hy, (hU y hy).symm ▸ h1, (hL y hy).symm ▸ h2⟩

omit [TopologicalSpace X] in
/-- The recursion formula at `x` only depends on the values before `x`. -/
theorem Lf_congr {L U L' U' : X → Set X} {x : X} (hL : ∀ y, r y x → L y = L' y)
    (hU : ∀ y, r y x → U y = U' y) : Lf R r L U x = Lf R r L' U' x := by
  simp only [Lf, PL_congr hL hU, PL_congr hU hL]

end Formula

section Stage

variable {R r : X → X → Prop}

/-- The invariants of a single point `y`: condition (1) of the source, the recursion equations
for `L y` and `U y`, and closedness. -/
structure Ok (R r : X → X → Prop) (L U : X → Set X) (y : X) : Prop where
  /-- `L y ∪ U y` is everything. -/
  cover : ∀ z, z ∈ L y ∨ z ∈ U y
  /-- `L y ∩ U y ⊆ {y}`. -/
  inter : ∀ z, z ∈ L y → z ∈ U y → z = y
  /-- `y ∈ L y`. -/
  memL : y ∈ L y
  /-- `y ∈ U y`. -/
  memU : y ∈ U y
  /-- The recursion equation for `L y`. -/
  eqL : L y = Lf R r L U y
  /-- The recursion equation for `U y`. -/
  eqU : U y = Lf (flip R) r U L y
  /-- `L y` is closed. -/
  closedL : IsClosed (L y)
  /-- `U y` is closed. -/
  closedU : IsClosed (U y)

/-- The invariants are symmetric under reversing `R` and exchanging `L` and `U`. -/
theorem Ok.swap {L U : X → Set X} {y : X} (h : Ok R r L U y) : Ok (flip R) r U L y :=
  ⟨fun z => (h.cover z).symm, fun z h1 h2 => h.inter z h2 h1, h.memU, h.memL, h.eqU, h.eqL,
    h.closedU, h.closedL⟩

/-- Outside `U y` means inside `L y` and different from `y`. -/
theorem Ok.compl_U {L U : X → Set X} {y : X} (h : Ok R r L U y) (z : X) :
    z ∉ U y ↔ z ∈ L y ∧ z ≠ y := by
  constructor
  · intro hz
    exact ⟨(h.cover z).resolve_right hz, fun e => hz (e ▸ h.memU)⟩
  · rintro ⟨hz, hne⟩ hzU
    exact hne (h.inter z hz hzU)

variable [IsWellOrder X r] {L U : X → Set X}

omit [IsWellOrder X r] in
/-- Condition (2) of the source, for a point `z` after `y`. -/
theorem D2 {y z w : X} (hyz : r y z) (hy : Ok R r L U y) (hz : Ok R r L U z) (hzy : z ∈ L y)
    (hw : w ∈ L z) : w ∈ L y ∧ w ≠ y := by
  rw [hz.eqL] at hw
  refine (hy.compl_U w).1 fun hwU => hw.2 ?_
  exact mem_PL.2 ⟨y, hyz, hzy, hwU⟩

/-- Nesting of the sets `L`: if `y ∈ L z` and `y ≠ z`, then `L y ⊆ L z \ {z}`. -/
theorem N1 {y z w : X} (hy : Ok R r L U y) (hz : Ok R r L U z) (hyz : y ∈ L z) (hne : y ≠ z)
    (hw : w ∈ L y) : w ∈ L z ∧ w ≠ z := by
  rcases trichotomous_of r y z with h | h | h
  · have hzU : z ∈ U y := by
      by_contra hzU
      have := D2 h hy hz ((hy.cover z).resolve_right hzU) hyz
      exact this.2 rfl
    have hD3 := fun w' (hw' : w' ∈ U z) => D2 (R := flip R) h hy.swap hz.swap hzU hw'
    refine (hz.compl_U w).1 fun hwU => ?_
    have := hD3 w hwU
    exact this.2 (hy.inter w hw this.1)
  · exact absurd h hne
  · exact D2 h hz hy hyz hw

/-- The sets `L y` (for `y` with `x ∈ U y`) and `U z` (for `z` with `x ∈ L z`) are disjoint
(Fact 3.2 (ii) of the source). -/
theorem disjoint_LU {x y z w : X} (hy : Ok R r L U y) (hz : Ok R r L U z) (hryx : r y x)
    (hxU : x ∈ U y) (hxL : x ∈ L z) (hwL : w ∈ L y) (hwU : w ∈ U z) : False := by
  have hne : y ≠ z := by
    rintro rfl
    have := hy.inter x hxL hxU
    subst this
    exact irrefl _ hryx
  rcases hz.cover y with h | h
  · have := N1 hy hz h hne hwL
    exact this.2 (hz.inter w this.1 hwU)
  · have := N1 (R := flip R) hy.swap hz.swap h hne hxU
    exact this.2 (hz.inter x hxL this.1)

/-- `PL` and its dual `PU` are disjoint. -/
theorem disjoint_PL {x w : X} (hbelow : ∀ y, r y x → Ok R r L U y) (h1 : w ∈ PL r L U x)
    (h2 : w ∈ PL r U L x) : False := by
  obtain ⟨y, hyx, hxU, hwL⟩ := mem_PL.1 h1
  obtain ⟨z, hzx, hxL, hwU⟩ := mem_PL.1 h2
  exact disjoint_LU (hbelow y hyx) (hbelow z hzx) hyx hxU hxL hwL hwU

/-- `x` itself lies outside `PL` (Fact 3.2 (iii) of the source). -/
theorem not_mem_PL {x : X} (hbelow : ∀ y, r y x → Ok R r L U y) : x ∉ PL r L U x := by
  intro h
  obtain ⟨y, hyx, hxU, hxL⟩ := mem_PL.1 h
  have := (hbelow y hyx).inter x hxL hxU
  subst this
  exact irrefl _ hyx

/-- Condition (1) of the source at the new point `x`: covering. -/
theorem cover_step (hR : IsTourn R) {x : X} (hbelow : ∀ y, r y x → Ok R r L U y) (w : X) :
    w ∈ Lf R r L U x ∨ w ∈ Lf (flip R) r U L x := by
  by_cases h1 : w ∈ PL r L U x
  · exact Or.inl ⟨Or.inl h1, fun h2 => disjoint_PL hbelow h1 h2⟩
  by_cases h2 : w ∈ PL r U L x
  · exact Or.inr ⟨Or.inl h2, h1⟩
  rcases hR.total w x with h | h
  · exact Or.inl ⟨Or.inr h, h2⟩
  · exact Or.inr ⟨Or.inr h, h1⟩

omit [TopologicalSpace X] [IsWellOrder X r] in
/-- Condition (1) of the source at the new point `x`: intersection. -/
theorem inter_step (hR : IsTourn R) {x w : X} (h1 : w ∈ Lf R r L U x)
    (h2 : w ∈ Lf (flip R) r U L x) : w = x := by
  rcases h1 with ⟨h1 | h1, h1'⟩
  · exact absurd h1 h2.2
  rcases h2 with ⟨h2 | h2, -⟩
  · exact absurd h2 h1'
  exact hR.antisymm _ _ h1 h2

/-- The new point `x` lies in the new set `L x`. -/
theorem self_mem_step (hR : IsTourn R) {x : X} (hbelow : ∀ y, r y x → Ok R r L U y) :
    x ∈ Lf R r L U x :=
  ⟨Or.inr (hR.refl x), not_mem_PL (L := U) (U := L) fun y hy => (hbelow y hy).swap⟩

omit [IsWellOrder X r] in
/-- A point of `U z`, for `z` before `x` with `x ∈ L z`, other than `z` itself, lies in the
interior of `PU`. -/
theorem mem_interior_PU {x z a : X} (hz : Ok R r L U z) (hzx : r z x) (hxL : x ∈ L z)
    (haU : a ∈ U z) (hne : a ≠ z) : a ∈ interior (PL r U L x) := by
  refine mem_interior.2 ⟨(L z)ᶜ, fun w hw => ?_, hz.closedL.isOpen_compl, ?_⟩
  · exact mem_PL.2 ⟨z, hzx, hxL, (hz.cover w).resolve_left hw⟩
  · intro haL
    exact hne (hz.inter a haL haU)

/-- Fact 3.4 (i) of the source: a point of `PU` outside its interior is not below `x`. -/
theorem not_le_of_mem_PU (hR : IsTourn R) {x a : X} (hbelow : ∀ y, r y x → Ok R r L U y)
    (ha : a ∈ PL r U L x) (hint : a ∉ interior (PL r U L x)) : ¬ R a x := by
  obtain ⟨z, hzx, hxL, haU⟩ := mem_PL.1 ha
  have hz := hbelow z hzx
  have haz : a = z := by
    by_contra hne
    exact hint (mem_interior_PU hz hzx hxL haU hne)
  subst haz
  intro hax
  have hxa : R x a := by
    have hx := hxL
    rw [hz.eqL] at hx
    rcases hx with ⟨hx | hx, -⟩
    · exfalso
      obtain ⟨y, hya, haU', hxLy⟩ := mem_PL.1 hx
      have hyx : r y x := _root_.trans hya hzx
      have hne : a ≠ y := fun e => irrefl _ (e ▸ hya)
      exact hint (mem_interior_PU (hbelow y hyx) hyx hxLy haU' hne)
    · exact hx
  have := hR.antisymm _ _ hax hxa
  subst this
  exact irrefl _ hzx

/-- A point in the closure of `PL` which lies in some `U z` with `z` before `x` and `x ∈ L z`
equals `z`. -/
theorem eq_of_mem_closure {x z a : X} (hbelow : ∀ y, r y x → Ok R r L U y)
    (hcl : a ∈ closure (PL r L U x)) (hzx : r z x) (hxL : x ∈ L z) (haU : a ∈ U z) : a = z := by
  by_contra hne
  have hz := hbelow z hzx
  obtain ⟨w, hwU, hwP⟩ := mem_closure_iff.1 hcl (L z)ᶜ hz.closedL.isOpen_compl
    fun haL => hne (hz.inter a haL haU)
  exact disjoint_PL hbelow hwP (mem_PL.2 ⟨z, hzx, hxL, (hz.cover w).resolve_left hwU⟩)

/-- Fact 3.4 (ii) of the source: a point in the closure of `PL` but not in `PL` is below `x`. -/
theorem le_of_mem_closure (hR : IsTourn R) (hLU : RayLU R) {x a : X}
    (hbelow : ∀ y, r y x → Ok R r L U y) (hcl : a ∈ closure (PL r L U x))
    (ha : a ∉ PL r L U x) : R a x := by
  by_contra hax
  obtain ⟨hxa, hne⟩ := hR.not_iff.1 hax
  obtain ⟨V, hV, hVp⟩ := hLU x a hxa hne
  obtain ⟨z₀', hz₀'V, hz₀'P⟩ := mem_closure_iff_nhds.1 hcl V hV
  obtain ⟨y₁, hy₁x, hxU₁, hz₁⟩ := mem_PL.1 hz₀'P
  -- the `r`-least `y ∈ E x` with `V ∩ L y` nonempty
  set S : Set X := {y | (r y x ∧ x ∈ U y) ∧ (V ∩ L y).Nonempty}
  obtain ⟨y₀, ⟨⟨hy₀x, hxU₀⟩, z₀, hz₀V, hz₀L⟩, hmin⟩ :=
    (IsWellOrder.wf (r := r)).has_min S ⟨y₁, ⟨hy₁x, hxU₁⟩, z₀', hz₀'V, hz₁⟩
  have hy₀ := hbelow y₀ hy₀x
  -- `L y₀ ⊆ L y` whenever `y` is before `y₀` with `y₀ ∈ L y`
  have hsub : ∀ y, r y y₀ → y₀ ∈ L y → z₀ ∈ L y := fun y hy hy₀L =>
    (D2 hy (hbelow y (_root_.trans hy hy₀x)) hy₀ hy₀L hz₀L).1
  -- a `y` before `y₀` with `z₀ ∈ L y` cannot have `x ∈ U y`
  have hnotE : ∀ y, r y y₀ → z₀ ∈ L y → x ∈ U y → False := fun y hy hz hxU =>
    hmin y ⟨⟨_root_.trans hy hy₀x, hxU⟩, z₀, hz₀V, hz⟩ hy
  -- (α) `z₀` is below `y₀`
  have hα : R z₀ y₀ := by
    have h := hz₀L
    rw [hy₀.eqL] at h
    rcases h with ⟨h | h, -⟩
    · exfalso
      obtain ⟨y, hyy₀, hy₀U, hz₀Ly⟩ := mem_PL.1 h
      have hy := hbelow y (_root_.trans hyy₀ hy₀x)
      have := D2 (R := flip R) hyy₀ hy.swap hy₀.swap hy₀U hxU₀
      exact hnotE y hyy₀ hz₀Ly this.1
    · exact h
  -- (β) `y₀` is below `x`
  have hβ : R y₀ x := by
    have h := hxU₀
    rw [hy₀.eqU] at h
    rcases h with ⟨h | h, -⟩
    · exfalso
      obtain ⟨y, hyy₀, hy₀L, hxUy⟩ := mem_PL.1 h
      exact hnotE y hyy₀ (hsub y hyy₀ hy₀L) hxUy
    · exact h
  -- (γ) `a` is strictly below `y₀`
  have hγ : R a y₀ ∧ a ≠ y₀ := by
    rcases hVp y₀ hβ with h | h
    · exact absurd (hR.antisymm _ _ (h z₀ hz₀V).1 hα) (h z₀ hz₀V).2
    · exact h a (mem_of_mem_nhds hV)
  -- (δ) `a ∈ U y`, for some `y` before `y₀` with `y₀ ∈ L y`
  have haL₀ : a ∉ L y₀ := fun h => ha (mem_PL.2 ⟨y₀, hy₀x, hxU₀, h⟩)
  have haU₀ : a ∈ U y₀ := (hy₀.cover a).resolve_left haL₀
  have hδ : ∃ y, r y y₀ ∧ y₀ ∈ L y ∧ a ∈ U y := by
    have h := haU₀
    rw [hy₀.eqU] at h
    rcases h with ⟨h | h, -⟩
    · exact mem_PL.1 h
    · exact absurd (hR.antisymm _ _ hγ.1 h) hγ.2
  obtain ⟨y, hyy₀, hy₀L, haU⟩ := hδ
  have hyx : r y x := _root_.trans hyy₀ hy₀x
  -- (ε) `x ∈ L y`
  have hε : x ∈ L y := by
    rcases (hbelow y hyx).cover x with h | h
    · exact h
    · exact (hnotE y hyy₀ (hsub y hyy₀ hy₀L) h).elim
  -- (ζ) `a = y`
  have hζ := eq_of_mem_closure hbelow hcl hyx hε haU
  subst hζ
  -- (η) `y₀` is below `a`
  have hη : R y₀ a := by
    have h := hy₀L
    rw [(hbelow a hyx).eqL] at h
    rcases h with ⟨h | h, -⟩
    · exfalso
      obtain ⟨z, hza, haUz, hy₀Lz⟩ := mem_PL.1 h
      have hzy₀ : r z y₀ := _root_.trans hza hyy₀
      have hzx : r z x := _root_.trans hzy₀ hy₀x
      have hxLz : x ∈ L z := by
        rcases (hbelow z hzx).cover x with h' | h'
        · exact h'
        · exact (hnotE z hzy₀ (hsub z hzy₀ hy₀Lz) h').elim
      have := eq_of_mem_closure hbelow hcl hzx hxLz haUz
      subst this
      exact irrefl _ hza
    · exact h
  exact hγ.2 (hR.antisymm _ _ hγ.1 hη)

/-- Fact 3.5 of the source: the new set `L x` is closed. -/
theorem isClosed_step (hR : IsTourn R) (hS : ∀ x, IsClosed {z | R z x}) (hLU : RayLU R) {x : X}
    (hbelow : ∀ y, r y x → Ok R r L U y) : IsClosed (Lf R r L U x) := by
  have heq : Lf R r L U x =
      (closure (PL r L U x) ∪ {z | R z x}) \ interior (PL r U L x) := by
    ext w
    constructor
    · rintro ⟨h1, h2⟩
      exact ⟨h1.imp_left (fun h => subset_closure h), fun h => h2 (interior_subset h)⟩
    · rintro ⟨h1, h2⟩
      have hnPU : w ∉ PL r U L x := by
        intro hw
        have hn := not_le_of_mem_PU hR hbelow hw h2
        have hcl : w ∈ closure (PL r L U x) := h1.resolve_right hn
        exact hn (le_of_mem_closure hR hLU hbelow hcl fun h => disjoint_PL hbelow h hw)
      refine ⟨?_, hnPU⟩
      by_cases hw : w ∈ PL r L U x
      · exact Or.inl hw
      · rcases h1 with h1 | h1
        · exact Or.inr (le_of_mem_closure hR hLU hbelow h1 hw)
        · exact Or.inr h1
  rw [heq]
  exact (isClosed_closure.union (hS x)).sdiff isOpen_interior

end Stage

section Construction

/-- The pair `(L x, U x)`, defined by well-founded recursion along `r`. -/
noncomputable def LU (R r : X → X → Prop) [IsWellOrder X r] :
    X → Set X × Set X :=
  (IsWellOrder.wf (r := r)).fix fun x IH =>
    letI := Classical.propDecidable
    (Lf R r (fun y => if h : r y x then (IH y h).1 else ∅)
        (fun y => if h : r y x then (IH y h).2 else ∅) x,
      Lf (flip R) r (fun y => if h : r y x then (IH y h).2 else ∅)
        (fun y => if h : r y x then (IH y h).1 else ∅) x)

/-- The recursively defined set `L x`. -/
noncomputable def Lset (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Set X := (LU R r x).1

/-- The recursively defined set `U x`. -/
noncomputable def Uset (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Set X := (LU R r x).2

omit [TopologicalSpace X] in
/-- The unfolding equation of the recursion. -/
theorem LU_eq (R r : X → X → Prop) [IsWellOrder X r] (x : X) : LU R r x =
    (Lf R r (Lset R r) (Uset R r) x, Lf (flip R) r (Uset R r) (Lset R r) x) := by
  rw [LU, WellFounded.fix_eq]
  have h1 : ∀ y, r y x → (letI := Classical.propDecidable
      if h : r y x then (LU R r y).1 else ∅) = Lset R r y := fun y hy => by
    simp [hy, Lset]
  have h2 : ∀ y, r y x → (letI := Classical.propDecidable
      if h : r y x then (LU R r y).2 else ∅) = Uset R r y := fun y hy => by
    simp [hy, Uset]
  exact Prod.ext (Lf_congr h1 h2) (Lf_congr h2 h1)

omit [TopologicalSpace X] in
/-- The recursion equation for `L x`. -/
theorem Lset_eq (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Lset R r x = Lf R r (Lset R r) (Uset R r) x := by
  rw [Lset, LU_eq]

omit [TopologicalSpace X] in
/-- The recursion equation for `U x`. -/
theorem Uset_eq (R r : X → X → Prop) [IsWellOrder X r] (x : X) :
    Uset R r x = Lf (flip R) r (Uset R r) (Lset R r) x := by
  rw [Uset, LU_eq]

/-- Every point satisfies all the invariants. -/
theorem ok_all {R r : X → X → Prop} [IsWellOrder X r] (hR : IsTourn R)
    (hA : ∀ x, IsClosed {z | R x z}) (hB : ∀ x, IsClosed {z | R z x})
    (hLU : RayLU R) (hLU' : RayLU (flip R)) (x : X) : Ok R r (Lset R r) (Uset R r) x := by
  induction x using (IsWellOrder.wf (r := r)).induction with
  | _ x ih =>
    have hb' : ∀ y, r y x → Ok (flip R) r (Uset R r) (Lset R r) y := fun y hy => (ih y hy).swap
    refine ⟨fun w => ?_, fun w h1 h2 => ?_, ?_, ?_, Lset_eq R r x, Uset_eq R r x, ?_, ?_⟩
    · rw [Lset_eq, Uset_eq]; exact cover_step hR ih w
    · rw [Lset_eq] at h1; rw [Uset_eq] at h2; exact inter_step hR h1 h2
    · rw [Lset_eq]; exact self_mem_step hR ih
    · rw [Uset_eq]; exact self_mem_step hR.flip hb'
    · rw [Lset_eq]; exact isClosed_step hR hB hLU ih
    · rw [Uset_eq]; exact isClosed_step hR.flip hA hLU' hb'

end Construction

/-- **Motooka–Yamauchi.** A tournament with closed closed rays which is ray-locally uniform in
both directions makes the space weakly orderable. -/
theorem isWeaklyOrderable_of_rayLU {R : X → X → Prop} (hR : IsTourn R)
    (hA : ∀ x, IsClosed {z | R x z}) (hB : ∀ x, IsClosed {z | R z x}) (hLU : RayLU R)
    (hLU' : RayLU (flip R)) : TopologyByExample.OpenProblems.IsWeaklyOrderable X := by
  classical
  let r : X → X → Prop := WellOrderingRel
  have hok := ok_all (r := r) hR hA hB hLU hLU'
  set L := Lset R r
  set U := Uset R r
  have hnest : ∀ y z w, y ∈ L z → w ∈ L y → w ∈ L z := fun y z w hyz hw => by
    by_cases hne : y = z
    · exact hne ▸ hw
    · exact (N1 (hok y) (hok z) hyz hne hw).1
  have hanti : ∀ y z, y ∈ L z → z ∈ L y → y = z := fun y z h1 h2 => by
    by_contra hne
    exact (N1 (hok y) (hok z) h1 hne h2).2 rfl
  have htotal : ∀ y z, y ∈ L z ∨ z ∈ L y := fun y z => by
    by_cases h : y ∈ L z
    · exact Or.inl h
    · right
      have hyU : y ∈ U z := ((hok z).cover y).resolve_left h
      have hne : y ≠ z := fun e => h (e ▸ (hok z).memL)
      by_contra hz
      have := N1 (R := flip R) (hok y).swap (hok z).swap hyU hne
        (((hok y).cover z).resolve_left hz)
      exact this.2 rfl
  let o : LinearOrder X :=
    { le := fun y z => y ∈ L z
      le_refl := fun y => (hok y).memL
      le_trans := fun y z w h1 h2 => hnest z w y h2 h1
      le_antisymm := hanti
      le_total := htotal
      toDecidableLE := Classical.decRel _ }
  refine ⟨o, fun a => ⟨?_, ?_⟩⟩
  · have : {y | o.lt y a} = (U a)ᶜ := by
      ext y
      change (y ∈ L a ∧ a ∉ L y) ↔ y ∉ U a
      rw [(hok a).compl_U]
      constructor
      · rintro ⟨h1, h2⟩
        exact ⟨h1, fun e => h2 (e ▸ (hok y).memL)⟩
      · rintro ⟨h1, h2⟩
        exact ⟨h1, fun h => h2 (hanti y a h1 h)⟩
    rw [this]
    exact (hok a).closedU.isOpen_compl
  · have : {y | o.lt a y} = (L a)ᶜ := by
      ext y
      change (a ∈ L y ∧ y ∉ L a) ↔ y ∉ L a
      exact ⟨fun h => h.2, fun h => ⟨(htotal a y).resolve_right h, h⟩⟩
    rw [this]
    exact (hok a).closedL.isOpen_compl

end TopologyByExample.OpenProblems.Solutions.WeakSelections

end

end _Consolidated_007
