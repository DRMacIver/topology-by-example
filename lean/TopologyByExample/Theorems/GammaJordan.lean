/-
Copyright (c) 2026 Lucas Wiman and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaSelection

/-!
# Increasing unions and continuous images of γ-spaces

Jordan's theorem follows by thinning each row to an infinite subset at each stage,
then using the diagonal. We follow T. Orenshtein and B. Tsaban, *Linear σ-additivity
and some applications*, Theorem 2.8 and Lemmas 2.7 and 2.9. The indexed selection
theorem used here needs no separation axiom.

Adapted from the proofs of the open-problem library. The original proofs were written
by Claude (Anthropic's AI model) working under the direction of Lucas Wiman.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.SelectionPrinciples

variable {Z : Type*} [TopologicalSpace Z]

/-! ### Orenshtein–Tsaban, Lemmas 2.7 and 2.9 -/

/-- Orenshtein–Tsaban, Lemma 2.7, in indexed form: if each point of `A` lies in `U n m` for all
large `m`, then infinitely many indices `m` can be kept in each row `n` so that each point of `A`
lies in all the kept sets of all late enough rows. -/
theorem IsEventualSelectionSet.exists_infinite_thinning {A : Set Z}
    (hA : IsEventualSelectionSet A) (U : ℕ → ℕ → Set Z) (hU : ∀ n m, IsOpen (U n m))
    (hev : ∀ a ∈ A, ∀ n, ∀ᶠ m in atTop, a ∈ U n m) :
    ∃ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) ∧
      ∀ a ∈ A, ∀ᶠ n in atTop, ∀ m ∈ M n, a ∈ U n m := by
  obtain ⟨g, hg⟩ := hA (fun j m => U j.unpair.1 (m + j.unpair.2)) (fun _ _ => hU _ _)
    (fun a ha j => (tendsto_add_atTop_nat _).eventually (hev a ha _))
  refine ⟨fun n => range fun k => g (Nat.pair n k) + k, fun n => ?_, fun a ha => ?_⟩
  · refine infinite_of_not_bddAbove ?_
    rintro ⟨B, hB⟩
    have := hB (mem_range_self (B + 1))
    omega
  · obtain ⟨N, hN⟩ := eventually_atTop.1 (hg a ha)
    refine eventually_atTop.2 ⟨N, fun n hn m hm => ?_⟩
    obtain ⟨k, rfl⟩ := hm
    have := hN (Nat.pair n k) (hn.trans (Nat.left_le_pair n k))
    simpa only [Nat.unpair_pair] using this

/-- One stage of the iterated thinning of Lemma 2.9: the rows of infinite index sets `M` can be
thinned to infinite subsets so that each point of `A` lies in all kept sets of late rows. -/
theorem IsEventualSelectionSet.exists_thinning_step {A : Set Z} (hA : IsEventualSelectionSet A)
    (U : ℕ → ℕ → Set Z) (hU : ∀ n m, IsOpen (U n m)) (k : ℕ)
    (hev : ∀ a ∈ A, ∀ n ≥ k, ∀ᶠ m in atTop, a ∈ U n m) (M : ℕ → Set ℕ)
    (hM : ∀ n, (M n).Infinite) :
    ∃ M' : ℕ → Set ℕ, (∀ n, (M' n).Infinite) ∧ (∀ n, M' n ⊆ M n) ∧
      ∀ a ∈ A, ∀ᶠ n in atTop, ∀ m ∈ M' n, a ∈ U n m := by
  classical
  let e : ∀ n, ℕ ↪ M n := fun n => (hM n).natEmbedding _
  have hinj : ∀ n, Injective (fun i => (e n i : ℕ)) := fun n =>
    Subtype.val_injective.comp (e n).injective
  obtain ⟨N, hN, hgood⟩ := hA.exists_infinite_thinning
    (fun n i => if k ≤ n then U n (e n i) else univ)
    (fun n i => by
      split_ifs
      exacts [hU _ _, isOpen_univ])
    (fun a ha n => by
      split_ifs with hkn
      · have ht : Tendsto (fun i => (e n i : ℕ)) atTop atTop := by
          rw [← Nat.cofinite_eq_atTop]
          exact (hinj n).tendsto_cofinite
        exact ht.eventually (hev a ha n hkn)
      · exact Eventually.of_forall fun _ => mem_univ _)
  refine ⟨fun n => (fun i => (e n i : ℕ)) '' N n, fun n => (hN n).image (hinj n).injOn,
    fun n => ?_, fun a ha => ?_⟩
  · rintro _ ⟨i, -, rfl⟩
    exact (e n i).property
  · filter_upwards [hgood a ha, eventually_ge_atTop k] with n hn hkn
    rintro _ ⟨i, hi, rfl⟩
    simpa only [hkn, ite_true] using hn i hi

/-- Orenshtein–Tsaban, Lemma 2.9 (after Jordan), in indexed form: if every `A k` has the indexed
`S₁(Γ, Γ)` and each point of `A k` lies in `U n m` for all `n ≥ k` and all large `m`, then
infinitely many indices can be kept in every row so that each point of each `A k` lies in all
kept sets of all late enough rows. -/
theorem exists_infinite_thinning_of_forall {A : ℕ → Set Z}
    (hA : ∀ k, IsEventualSelectionSet (A k)) (U : ℕ → ℕ → Set Z) (hU : ∀ n m, IsOpen (U n m))
    (hev : ∀ k, ∀ a ∈ A k, ∀ n ≥ k, ∀ᶠ m in atTop, a ∈ U n m) :
    ∃ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) ∧
      ∀ k, ∀ a ∈ A k, ∀ᶠ n in atTop, ∀ m ∈ M n, a ∈ U n m := by
  choose S hSinf hSsub hSgood using fun k => (hA k).exists_thinning_step U hU k (hev k)
  let stage : ℕ → {M : ℕ → Set ℕ // ∀ n, (M n).Infinite} := fun k =>
    Nat.rec ⟨fun _ => univ, fun _ => infinite_univ⟩
      (fun k s => ⟨S k s.val s.property, hSinf k s.val s.property⟩) k
  have hstep : ∀ k, (stage (k + 1)).val = S k (stage k).val (stage k).property :=
    fun _ => rfl
  have hanti : ∀ n, Antitone fun k => (stage k).val n := fun n =>
    antitone_nat_of_succ_le fun k => by
      rw [hstep]
      exact hSsub k _ _ n
  refine ⟨fun n => (stage (n + 1)).val n, fun n => (stage (n + 1)).property n,
    fun k a ha => ?_⟩
  have h := hSgood k (stage k).val (stage k).property a ha
  rw [← hstep] at h
  filter_upwards [h, eventually_ge_atTop k] with n hn hkn m hm
  exact hn m (hanti n (by omega : k + 1 ≤ n + 1) hm)

/-! ### Jordan's theorem -/

/-- Jordan's theorem (Orenshtein–Tsaban, Theorem 2.8), for `Ω_Γ`: if `Z` is the union of an
increasing sequence of subspaces `A n`, each `Ω_Γ` and with the indexed `S₁(Γ, Γ)`, then `Z` is
`Ω_Γ`. -/
theorem omegaGamma_of_monotone {A : ℕ → Set Z} (hmono : Monotone A) (hunion : ⋃ n, A n = univ)
    (hsel : ∀ n, IsEventualSelectionSet (A n)) (hA : ∀ n, OmegaGamma (A n)) : OmegaGamma Z := by
  intro 𝒰 h𝒰
  have hne : ∀ U ∈ 𝒰, U ≠ univ := fun U hU h => h𝒰.1.not_univ (h ▸ hU)
  have hmem : ∀ z, ∃ n, z ∈ A n := fun z => mem_iUnion.1 (hunion ▸ mem_univ z)
  by_cases htriv : ∀ n, ∃ U ∈ 𝒰, A n ⊆ U
  · choose V hV hAV using htriv
    refine ⟨range V, range_subset_iff.2 hV, range_mem_gammaCovers_of_eventually V
      (fun n => h𝒰.1.isOpen _ (hV n)) (fun n => hne _ (hV n)) fun z => ?_⟩
    obtain ⟨n₀, hn₀⟩ := hmem z
    filter_upwards [eventually_ge_atTop n₀] with n hn using hAV n (hmono hn hn₀)
  · push Not at htriv
    obtain ⟨N, hN⟩ := htriv
    have hB : ∀ n, ∀ U ∈ 𝒰, ¬ A (n + N) ⊆ U := fun n U hU h =>
      hN U hU ((hmono (by omega)).trans h)
    have htr : ∀ n, ((Subtype.val : A (n + N) → Z) ⁻¹' ·) '' 𝒰 ∈ omegaCovers (A (n + N)) :=
      fun n => image_preimage_mem_omegaCovers_of_ne_univ continuous_subtypeVal h𝒰 fun U hU h =>
        hB n U hU (by simpa [preimage_eq_univ_iff] using h)
    choose 𝒢 h𝒢sub h𝒢 using fun n => hA (n + N) _ (htr n)
    choose T hT hTinj using fun n => (h𝒢 n).2.exists_injective_seq
    choose U hU hUT using fun n m => h𝒢sub n (hT n m)
    obtain ⟨M, hMinf, hM⟩ := exists_infinite_thinning_of_forall (A := fun n => A (n + N))
      (fun n => hsel _) U (fun n m => h𝒰.1.isOpen _ (hU n m)) (by
        intro k a ha n hkn
        have ha' : a ∈ A (n + N) := hmono (by omega) ha
        filter_upwards [(h𝒢 n).2.eventually_mem_of_injective (hT n) (hTinj n) ⟨a, ha'⟩]
          with m hm
        rw [← hUT n m] at hm
        exact hm)
    choose g hg using fun n => (hMinf n).nonempty
    refine ⟨range fun n => U n (g n), range_subset_iff.2 fun n => hU n _,
      range_mem_gammaCovers_of_eventually _ (fun n => h𝒰.1.isOpen _ (hU n _))
        (fun n => hne _ (hU n _)) fun z => ?_⟩
    obtain ⟨n₀, hn₀⟩ := hmem z
    filter_upwards [hM n₀ z (hmono (by omega) hn₀)] with n hn using hn _ (hg n)

/-- Jordan's theorem: the union of an increasing sequence of `Ω_Γ` subspaces
is `Ω_Γ`. -/
theorem OmegaGamma.of_monotone {A : ℕ → Set Z} (hmono : Monotone A)
    (hunion : ⋃ n, A n = univ) (hA : ∀ n, OmegaGamma (A n)) : OmegaGamma Z :=
  omegaGamma_of_monotone hmono hunion (fun n => isEventualSelectionSet_of_omegaGamma (hA n)) hA

/-! ### Continuous images -/

/-- A continuous surjective image of an `Ω_Γ` space is `Ω_Γ`. -/
theorem OmegaGamma.of_surjective {P : Type*} [TopologicalSpace P] (hP : OmegaGamma P)
    {f : P → Z} (hf : Continuous f) (hsurj : Surjective f) : OmegaGamma Z := by
  intro 𝒰 h𝒰
  have hpre : ∀ U ∈ 𝒰, f ⁻¹' U ≠ univ := fun U hU h =>
    h𝒰.1.not_univ (hsurj.preimage_injective (h.trans preimage_univ.symm) ▸ hU)
  obtain ⟨𝒱', h𝒱'sub, h𝒱'⟩ := hP _ (image_preimage_mem_omegaCovers_of_ne_univ hf h𝒰 hpre)
  let 𝒱 : Set (Set Z) := {U ∈ 𝒰 | f ⁻¹' U ∈ 𝒱'}
  have himage : (f ⁻¹' ·) '' 𝒱 = 𝒱' := by
    ext V
    refine ⟨fun ⟨U, hU, h⟩ => h ▸ hU.2, fun hV => ?_⟩
    obtain ⟨U, hU, rfl⟩ := h𝒱'sub hV
    exact ⟨U, ⟨hU, hV⟩, rfl⟩
  have hinjOn : InjOn (f ⁻¹' ·) 𝒱 := hsurj.preimage_injective.injOn
  have hcov : IsCover 𝒱 :=
    { nonempty := by
        obtain ⟨V, hV⟩ := h𝒱'.1.nonempty
        rw [← himage] at hV
        obtain ⟨U, hU, -⟩ := hV
        exact ⟨U, hU⟩
      covers := fun z => by
        obtain ⟨p, rfl⟩ := hsurj z
        obtain ⟨V, hV, hpV⟩ := h𝒱'.1.covers p
        rw [← himage] at hV
        obtain ⟨U, hU, rfl⟩ := hV
        exact ⟨U, hU, hpV⟩
      not_univ := fun h => h𝒰.1.not_univ h.1 }
  refine ⟨𝒱, fun U hU => hU.1, ⟨hcov, fun U hU => h𝒰.1.isOpen U hU.1⟩, ⟨hcov, ?_, fun z => ?_⟩⟩
  · intro hfin
    apply h𝒱'.2.infinite
    rw [← himage]
    exact hfin.image _
  · obtain ⟨p, rfl⟩ := hsurj z
    refine Finite.of_finite_image ((h𝒱'.2.finite_missing p).subset ?_) (hinjOn.mono fun _ h => h.1)
    rintro _ ⟨U, ⟨hU, hzU⟩, rfl⟩
    exact ⟨hU.2, hzU⟩

/-- `Ω_Γ` is invariant under homeomorphisms. -/
theorem OmegaGamma.of_homeomorph {P : Type*} [TopologicalSpace P] (hP : OmegaGamma P)
    (e : P ≃ₜ Z) : OmegaGamma Z :=
  hP.of_surjective e.continuous e.surjective

/-- The Gerlits–Nagy property passes to every continuous image. -/
theorem GerlitsNagy.of_continuous_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (hx : GerlitsNagy X)
    (f : X → Y) (hf : Continuous f) (hs : Surjective f) : GerlitsNagy Y :=
  selectionS1_of_omegaGamma ((omegaGamma_of_selectionS1 hx).of_surjective hf hs)

end TopologyByExample.SelectionPrinciples
