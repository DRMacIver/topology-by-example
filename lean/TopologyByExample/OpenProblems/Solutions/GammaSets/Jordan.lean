/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.GammaSelections
public import TopologyByExample.Theorems.SelectionSequences
public import TopologyByExample.OpenProblems.Definitions

/-!
# Jordan's theorem: `Ω_Γ` is preserved by increasing countable unions

A space `X` has the property `Ω_Γ` if every open `ω`-cover of `X` contains an open `γ`-cover.
F. Jordan proved that this property (equivalently, the Gerlits–Nagy `γ`-property `S₁(Ω, Γ)`) is
preserved by countable increasing unions. We follow the direct version of Jordan's argument given
by Orenshtein and Tsaban (Theorem 2.8 with Lemmas 2.7 and 2.9).

The argument goes through an indexed form of `S₁(Γ, Γ)`, `IsEventualSelectionSet A`: for every
double sequence `G n m` of open sets such that each point of `A` lies in `G n m` for all large `m`,
there is `g` with each point of `A` in `G n (g n)` for all large `n`. Working with indexed sequences
instead of families of sets avoids any question of whether the traces of distinct sets on a
subspace are distinct.

* In a `T₁` space, `Ω_Γ` implies the indexed `S₁(Γ, Γ)`
  (`isEventualSelectionSet_univ_of_omegaGamma`). The proof is ours, a standard kind of
  diagonalisation: points `x k` are removed from the members of an auxiliary `ω`-cover, which
  forces a `γ`-subcover to use members of unboundedly high level. Consequently `Ω_Γ` and
  `S₁(Ω, Γ)` agree in `T₁` spaces (`omegaGamma_iff_selectionS1`); this equivalence is due to
  Gerlits and Nagy, whose proof we did not consult.
* Lemma 2.7 of Orenshtein–Tsaban, in indexed form
  (`IsEventualSelectionSet.exists_infinite_thinning`): infinitely many indices can be kept in
  every row. In the indexed form no case distinction is needed.
* Lemma 2.9 (`exists_infinite_thinning_of_forall`): the iterated thinning over an increasing
  sequence of subspaces.
* Jordan's theorem (`omegaGamma_of_monotone`, and `omegaGamma_of_monotone_of_t1`). The trivial
  case of Orenshtein–Tsaban takes a simple form here: since no member of an `ω`-cover is the whole
  space, the set of `n` such that some member contains `A n` is an initial segment of `ℕ`.
* Continuous surjective images of `Ω_Γ` spaces are `Ω_Γ` (`OmegaGamma.of_surjective`).
* Two elementary facts about open `ω`-covers used throughout: a criterion for being an open
  `ω`-cover (`mem_omegaCovers_of_forall_finset_subset`) and continuous preimages of open
  `ω`-covers (`image_preimage_mem_omegaCovers_of_ne_univ`).

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136): Section 2 read in full.
* F. Jordan, *There are no hereditary productive γ-spaces*, Topology Appl. 155 (2008),
  1786–1791: not consulted; the argument follows Orenshtein–Tsaban.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.SelectionPrinciples

/-- The property `Ω_Γ`: every open `ω`-cover contains an open `γ`-cover. -/
def OmegaGamma (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 ∈ omegaCovers X, ∃ 𝒱 ⊆ 𝒰, 𝒱 ∈ gammaCovers X

variable {Z : Type*} [TopologicalSpace Z]

/-- An indexed form of `S₁(Γ, Γ)` for a subset `A`: whenever each point of `A` lies in the open set
`G n m` for all large `m`, one can choose `g n` so that each point of `A` lies in `G n (g n)` for
all large `n`. -/
def IsEventualSelectionSet (A : Set Z) : Prop :=
  ∀ G : ℕ → ℕ → Set Z, (∀ n m, IsOpen (G n m)) →
    (∀ a ∈ A, ∀ n, ∀ᶠ m in atTop, a ∈ G n m) →
    ∃ g : ℕ → ℕ, ∀ a ∈ A, ∀ᶠ n in atTop, a ∈ G n (g n)

/-- An open sequence of proper sets eventually containing every point has a `γ`-cover as range. -/
theorem range_mem_gammaCovers_of_eventually (U : ℕ → Set Z) (hopen : ∀ n, IsOpen (U n))
    (hne : ∀ n, U n ≠ univ) (hc : ∀ x, ∀ᶠ n in atTop, x ∈ U n) : range U ∈ gammaCovers Z := by
  have hγ := isGammaCover_range_of_eventually U hne hc
  refine ⟨⟨hγ.toIsCover, ?_⟩, hγ⟩
  rintro _ ⟨n, rfl⟩
  exact hopen n

/-- An open family that omits the whole space and contains a superset of every finite set is an
open `ω`-cover. -/
theorem mem_omegaCovers_of_forall_finset_subset {𝒰 : Set (Set Z)} (hopen : ∀ U ∈ 𝒰, IsOpen U)
    (huniv : univ ∉ 𝒰) (hfin : ∀ F : Finset Z, ∃ U ∈ 𝒰, (↑F : Set Z) ⊆ U) :
    𝒰 ∈ omegaCovers Z := by
  classical
  have hcov : IsCover 𝒰 :=
    { nonempty := by
        obtain ⟨U, hU, -⟩ := hfin ∅
        exact ⟨U, hU⟩
      covers := fun z => by
        obtain ⟨U, hU, hzU⟩ := hfin {z}
        exact ⟨U, hU, hzU (by simp)⟩
      not_univ := huniv }
  exact ⟨⟨hcov, hopen⟩, ⟨hcov, hfin⟩⟩

/-- The preimages, under a continuous map, of the members of an open `ω`-cover form an open
`ω`-cover, provided that no member contains the whole range of the map. -/
theorem image_preimage_mem_omegaCovers_of_ne_univ {C : Type*} [TopologicalSpace C] {f : C → Z}
    (hf : Continuous f) {𝒲 : Set (Set Z)} (h𝒲 : 𝒲 ∈ omegaCovers Z)
    (hne : ∀ W ∈ 𝒲, f ⁻¹' W ≠ univ) : (f ⁻¹' ·) '' 𝒲 ∈ omegaCovers C := by
  classical
  refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun F => ?_
  · rintro _ ⟨W, hW, rfl⟩
    exact (h𝒲.1.isOpen W hW).preimage hf
  · rintro ⟨W, hW, hWu⟩
    exact hne W hW hWu
  · obtain ⟨W, hW, hFW⟩ := h𝒲.2.finite_subset (F.image f)
    exact ⟨_, mem_image_of_mem _ hW, fun c hc => hFW (by simpa using Finset.mem_image_of_mem f hc)⟩

omit [TopologicalSpace Z] in
/-- A `γ`-cover admits a sequence of distinct members. -/
theorem IsGammaCover.exists_injective_seq {𝒰 : Set (Set Z)} (h𝒰 : IsGammaCover 𝒰) :
    ∃ U : ℕ → Set Z, (∀ n, U n ∈ 𝒰) ∧ Injective U := by
  let e := h𝒰.infinite.natEmbedding 𝒰
  exact ⟨fun n ↦ (e n).val, fun n ↦ (e n).property, Subtype.val_injective.comp e.injective⟩

/-! ### `Ω_Γ` gives the indexed form of `S₁(Γ, Γ)` -/

/-- In a `T₁` space with `Ω_Γ`, the whole space has the indexed form of `S₁(Γ, Γ)`. -/
theorem isEventualSelectionSet_univ_of_omegaGamma [T1Space Z] (hZ : OmegaGamma Z) :
    IsEventualSelectionSet (univ : Set Z) := by
  classical
  intro G hG hev
  have hev' : ∀ a n, ∀ᶠ m in atTop, a ∈ G n m := fun a n => hev a (mem_univ a) n
  rcases finite_or_infinite Z with hfin | hinf
  · have : Fintype Z := Fintype.ofFinite Z
    choose t ht using fun a n => eventually_atTop.1 (hev' a n)
    exact ⟨fun n => Finset.univ.sup fun a => t a n, fun a _ => Eventually.of_forall fun n =>
      ht a n _ (Finset.le_sup (f := fun a => t a n) (Finset.mem_univ a))⟩
  · let x : ℕ → Z := fun k => Infinite.natEmbedding Z k
    have hx : Injective x := (Infinite.natEmbedding Z).injective
    let W : ℕ → Set Z := fun j => (⋂ n ∈ Iic j.unpair.1, G n j.unpair.2) \ {x j.unpair.1}
    have hWopen : ∀ j, IsOpen (W j) := fun j =>
      ((finite_Iic _).isOpen_biInter fun n _ => hG _ _).sdiff isClosed_singleton
    have hxW : ∀ j, x j.unpair.1 ∉ W j := fun j h => h.2 rfl
    have hω : range W ∈ omegaCovers Z := by
      refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun F => ?_
      · rintro _ ⟨j, rfl⟩
        exact hWopen j
      · rintro ⟨j, hj⟩
        exact hxW j (hj ▸ mem_univ _)
      · obtain ⟨k, hk⟩ : ∃ k, x k ∉ (F : Set Z) := by
          by_contra! h
          exact infinite_range_of_injective hx (F.finite_toSet.subset (range_subset_iff.2 h))
        have hall : ∀ᶠ h in atTop, ∀ n ∈ Iic k, ∀ a ∈ F, a ∈ G n h :=
          (eventually_all_finite (finite_Iic k)).2 fun n _ =>
            F.eventually_all.2 fun a _ => hev' a n
        obtain ⟨h, hh⟩ := hall.exists
        refine ⟨W (Nat.pair k h), mem_range_self _, fun a ha => ⟨?_, ?_⟩⟩
        · simp only [Nat.unpair_pair]
          exact mem_iInter₂.2 fun n hn => hh n hn a ha
        · simp only [Nat.unpair_pair, mem_singleton_iff]
          rintro rfl
          exact hk ha
    obtain ⟨𝒱, h𝒱sub, h𝒱⟩ := hZ _ hω
    choose j hj using fun V : 𝒱 => h𝒱sub V.property
    have hbig : ∀ i, ∃ V : 𝒱, i ≤ (j V).unpair.1 := by
      intro i
      by_contra! hlt
      apply h𝒱.2.infinite
      refine ((finite_lt_nat i).biUnion fun k _ => h𝒱.2.finite_missing (x k)).subset ?_
      intro V hV
      refine mem_biUnion (hlt ⟨V, hV⟩) ⟨hV, ?_⟩
      have := hxW (j ⟨V, hV⟩)
      rwa [hj] at this
    choose V hV using hbig
    refine ⟨fun n => (j (V n)).unpair.2, fun a _ => ?_⟩
    let φ : Set Z → ℕ := fun U => if h : U ∈ 𝒱 then (j ⟨U, h⟩).unpair.1 else 0
    obtain ⟨N, hN⟩ := ((h𝒱.2.finite_missing a).image φ).bddAbove
    have hφ : ∀ n, φ (V n : Set Z) = (j (V n)).unpair.1 := fun n => by
      simp only [φ, (V n).property, dite_true, Subtype.coe_eta]
    have hin : ∀ᶠ n in atTop, a ∈ (V n : Set Z) := by
      filter_upwards [eventually_gt_atTop N] with n hn
      by_contra ha
      have := hN ⟨_, ⟨(V n).property, ha⟩, rfl⟩
      rw [hφ] at this
      exact absurd (hV n) (by omega)
    filter_upwards [hin] with n hn
    rw [← hj (V n)] at hn
    exact mem_iInter₂.1 hn.1 n (hV n)

/-- The indexed `S₁(Γ, Γ)` of a subspace, as a subset of the ambient space. -/
theorem IsEventualSelectionSet.of_subtype {A : Set Z}
    (h : IsEventualSelectionSet (univ : Set A)) : IsEventualSelectionSet A := by
  intro G hG hev
  obtain ⟨g, hg⟩ := h (fun n m => (Subtype.val : A → Z) ⁻¹' G n m)
    (fun n m => (hG n m).preimage continuous_subtypeVal) (fun a _ n => hev a a.property n)
  exact ⟨g, fun a ha => hg ⟨a, ha⟩ (mem_univ _)⟩

/-- A subset of a `T₁` space that is `Ω_Γ` as a subspace has the indexed `S₁(Γ, Γ)`. -/
theorem isEventualSelectionSet_of_omegaGamma [T1Space Z] {A : Set Z} (hA : OmegaGamma A) :
    IsEventualSelectionSet A :=
  (isEventualSelectionSet_univ_of_omegaGamma hA).of_subtype

/-- In a `T₁` space, `Ω_Γ` implies the Gerlits–Nagy property `S₁(Ω, Γ)`. -/
theorem selectionS1_of_omegaGamma [T1Space Z] (hZ : OmegaGamma Z) :
    SelectionS1 (omegaCovers Z) (gammaCovers Z) := by
  intro 𝒰 h𝒰
  choose 𝒱 h𝒱sub h𝒱 using fun n => hZ _ (h𝒰 n)
  choose U hU hinj using fun n => (h𝒱 n).2.exists_injective_seq
  obtain ⟨g, hg⟩ := isEventualSelectionSet_univ_of_omegaGamma hZ U
    (fun n m => (h𝒱 n).1.isOpen _ (hU n m))
    (fun a _ n => (h𝒱 n).2.eventually_mem_of_injective (hU n) (hinj n) a)
  refine ⟨fun n => U n (g n), fun n => h𝒱sub n (hU n (g n)), ?_⟩
  exact range_mem_gammaCovers_of_eventually _ (fun n => (h𝒱 n).1.isOpen _ (hU n _))
    (fun n h => (h𝒱 n).1.not_univ (h ▸ hU n (g n))) fun a => hg a (mem_univ a)

/-- `S₁(Ω, Γ)` implies `Ω_Γ`. -/
theorem omegaGamma_of_selectionS1 (hZ : SelectionS1 (omegaCovers Z) (gammaCovers Z)) :
    OmegaGamma Z := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hγ⟩ := hZ (fun _ => 𝒰) fun _ => h𝒰
  exact ⟨range U, range_subset_iff.2 hU, hγ⟩

/-- In a `T₁` space, `Ω_Γ` is equivalent to the Gerlits–Nagy property `S₁(Ω, Γ)`. -/
theorem omegaGamma_iff_selectionS1 [T1Space Z] :
    OmegaGamma Z ↔ SelectionS1 (omegaCovers Z) (gammaCovers Z) :=
  ⟨selectionS1_of_omegaGamma, omegaGamma_of_selectionS1⟩

/-- In a `T₁` space, `Ω_Γ` is equivalent to being a `γ`-space. -/
theorem omegaGamma_iff_isGammaSpace [T1Space Z] : OmegaGamma Z ↔ IsGammaSpace Z :=
  omegaGamma_iff_selectionS1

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

/-- Jordan's theorem in a `T₁` space: the union of an increasing sequence of `Ω_Γ` subspaces
is `Ω_Γ`. -/
theorem omegaGamma_of_monotone_of_t1 [T1Space Z] {A : ℕ → Set Z} (hmono : Monotone A)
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

end TopologyByExample.SelectionPrinciples
