/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.Consolidated.GammaSets
public import TopologyByExample.Theorems.FinitePowerSelection
public import TopologyByExample.Theorems.GammaSelections
public import TopologyByExample.Theorems.SelectionSequences

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.GammaSets`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: GammaSets/Jordan.lean
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: GammaSets/CantorInterval.lean
section _Consolidated_002

/-!
# Auxiliary facts for `γ`-sets in the Cantor space

This file collects three tools for the construction of `γ`-sets of the form `T ∪ [ℕ]^{<ω}` in the
Cantor space `ℕ → Bool` (Orenshtein–Tsaban, Section 3).

* In a second countable space every open `ω`-cover has a countable subfamily that is still an
  open `ω`-cover (`exists_countable_subset_mem_omegaCovers`): apply the Lindelöf property to the
  open covers of the finite powers by the cubes `U^k`.
* Every countable set has the indexed form of `S₁(Γ, Γ)` (`isEventualSelectionSet_of_countable`).
* The interval lemma (`exists_interval_selection`), a form of Orenshtein–Tsaban's Lemma 3.7 (itself
  a modification of Lemma 1.2 of Galvin–Miller): for a countable set `Y` containing all finite
  sets and a sequence of open sets `V j` such that every finite subset of `Y` lies in some `V j`,
  there are `m 0 < m 1 < ⋯` and indices `j n` such that each point of `Y` lies in `V (j n)` for all
  large `n`, and every `z` vanishing on the open interval `(m n, m (n + 1))` lies in `V (j n)`.
  Since `Y` is countable we enumerate it and do not need the property `Ω_Γ` that Orenshtein and
  Tsaban use to thin the cover first; this is the case of their argument needed under CH.

Subsets of `ℕ` are identified with points of `ℕ → Bool` through `indicatorBool`.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Lemma 3.7.
* F. Galvin and A. W. Miller, *γ-sets and other singular sets of real numbers*, Topology Appl.
  17 (1984), 145–155, Lemma 1.2 (not consulted).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

/-! ### Countable `ω`-subcovers -/

/-- In a second countable space every open `ω`-cover has a countable subfamily which is again an
open `ω`-cover. -/
theorem exists_countable_subset_mem_omegaCovers {X : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] {𝒰 : Set (Set X)} (h𝒰 : 𝒰 ∈ omegaCovers X) :
    ∃ 𝒰' ⊆ 𝒰, 𝒰'.Countable ∧ 𝒰' ∈ omegaCovers X := by
  classical
  have hT : ∀ k : ℕ, ∃ T : Set 𝒰, T.Countable ∧
      ⋃ U ∈ T, (univ.pi fun _ : Fin k => (U : Set X)) =
        ⋃ U : 𝒰, (univ.pi fun _ : Fin k => (U : Set X)) := fun k =>
    isOpen_iUnion_countable _ fun U =>
      isOpen_set_pi finite_univ fun _ _ => h𝒰.1.isOpen _ U.property
  choose T hTc hTeq using hT
  refine ⟨⋃ k, Subtype.val '' T k, iUnion_subset fun k => ?_,
    countable_iUnion fun k => (hTc k).image _, ?_⟩
  · rintro _ ⟨U, -, rfl⟩
    exact U.property
  refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun F => ?_
  · intro U hU
    obtain ⟨k, U', -, rfl⟩ := mem_iUnion.1 hU
    exact h𝒰.1.isOpen _ U'.property
  · intro hU
    obtain ⟨k, U', -, hU'⟩ := mem_iUnion.1 hU
    exact h𝒰.1.not_univ (hU' ▸ U'.property)
  · obtain ⟨U₀, hU₀, hFU₀⟩ := h𝒰.2.finite_subset F
    let p : Fin F.card → X := fun i => (F.equivFin.symm i).val
    have hp : p ∈ ⋃ U : 𝒰, (univ.pi fun _ : Fin F.card => (U : Set X)) :=
      mem_iUnion.2 ⟨⟨U₀, hU₀⟩, fun i _ => hFU₀ (F.equivFin.symm i).property⟩
    rw [← hTeq] at hp
    obtain ⟨U, hUT, hpU⟩ := mem_iUnion₂.1 hp
    refine ⟨U, mem_iUnion.2 ⟨F.card, U, hUT, rfl⟩, fun x hx => ?_⟩
    have := hpU (F.equivFin ⟨x, hx⟩) (mem_univ _)
    simpa [p] using this

/-! ### Countable sets -/

/-- Every countable set has the indexed form of `S₁(Γ, Γ)`. -/
theorem isEventualSelectionSet_of_countable {Z : Type*} [TopologicalSpace Z] {A : Set Z}
    (hA : A.Countable) : IsEventualSelectionSet A := by
  intro G _ hev
  rcases A.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ => 0, fun a ha => absurd ha (notMem_empty a)⟩
  obtain ⟨e, rfl⟩ := hA.exists_eq_range hne
  choose t ht using fun i n => eventually_atTop.1 (hev (e i) (mem_range_self i) n)
  refine ⟨fun n => (Finset.range (n + 1)).sup fun i => t i n, ?_⟩
  rintro _ ⟨i, rfl⟩
  filter_upwards [eventually_ge_atTop i] with n hn
  exact ht i n _ (Finset.le_sup (f := fun i => t i n) (Finset.mem_range.2 (by omega)))

/-! ### The interval lemma -/

open scoped Classical in
/-- The indicator of a subset of `ℕ`, as a point of the Cantor space `ℕ → Bool`. -/
noncomputable def indicatorBool (s : Set ℕ) : ℕ → Bool := fun n => decide (n ∈ s)

/-- The indicator of `s` is `true` exactly on `s`. -/
theorem indicatorBool_apply (s : Set ℕ) (n : ℕ) : indicatorBool s n = true ↔ n ∈ s := by
  classical
  simp [indicatorBool]

/-- Distinct sets have distinct indicators. -/
theorem indicatorBool_injective : Injective indicatorBool := by
  intro s t h
  ext n
  rw [← indicatorBool_apply, ← indicatorBool_apply, h]

/-- Every point `z` of an open subset of the Cantor space lies in a cylinder around `z` inside
it. -/
theorem exists_cylinder_subset {V : Set (ℕ → Bool)} (hV : IsOpen V) {z : ℕ → Bool} (hz : z ∈ V) :
    ∃ c, PiNat.cylinder z c ⊆ V := by
  obtain ⟨_, ⟨w, c, rfl⟩, hzw, hwV⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ => Bool)).exists_subset_of_mem_open hz hV
  exact ⟨c, (PiNat.mem_cylinder_iff_eq.1 hzw).symm ▸ hwV⟩

open scoped Classical in
/-- The finite set of indicators of the subsets of `{0, …, b}`. -/
noncomputable def lowIndicators (b : ℕ) : Finset (ℕ → Bool) :=
  (Finset.range (b + 1)).powerset.image fun s : Finset ℕ => indicatorBool (↑s : Set ℕ)

/-- For finitely many points of an open set there is a common cylinder length. -/
theorem exists_common_cylinder (F : Finset (ℕ → Bool)) {V : Set (ℕ → Bool)} (hV : IsOpen V)
    (hF : ↑F ⊆ V) (b : ℕ) : ∃ c > b, ∀ z ∈ F, PiNat.cylinder z c ⊆ V := by
  classical
  choose! c hc using fun z (hz : z ∈ F) => exists_cylinder_subset hV (hF hz)
  refine ⟨b + 1 + F.sup c, by omega, fun z hz => ?_⟩
  exact (PiNat.cylinder_anti z ((Finset.le_sup hz).trans (by omega))).trans (hc z hz)

/-- **Interval lemma** (a form of Orenshtein–Tsaban, Lemma 3.7, for countable sets): if `Y` is
countable and contains the indicators of all finite sets, and every finite subset of `Y` lies in
one of the open sets `V j`, then there are `m 0 < m 1 < ⋯` and `j : ℕ → ℕ` such that each point of
`Y` lies in `V (j n)` for all large `n`, and every point vanishing on the open interval
`(m n, m (n + 1))` lies in `V (j n)`. -/
theorem exists_interval_selection {Y : Set (ℕ → Bool)} (hY : Y.Countable)
    (hfin : ∀ s : Set ℕ, s.Finite → indicatorBool s ∈ Y) (V : ℕ → Set (ℕ → Bool))
    (hV : ∀ j, IsOpen (V j)) (hω : ∀ F : Finset (ℕ → Bool), ↑F ⊆ Y → ∃ j, ↑F ⊆ V j) :
    ∃ m j : ℕ → ℕ, StrictMono m ∧ (∀ y ∈ Y, ∀ᶠ n in atTop, y ∈ V (j n)) ∧
      ∀ n (z : ℕ → Bool), (∀ t, m n < t → t < m (n + 1) → z t = false) → z ∈ V (j n) := by
  classical
  obtain ⟨e, rfl⟩ := hY.exists_eq_range ⟨_, hfin ∅ finite_empty⟩
  have hlow : ∀ b, ↑(lowIndicators b) ⊆ range e := by
    intro b z hz
    obtain ⟨s, -, rfl⟩ := Finset.mem_image.1 hz
    exact hfin _ s.finite_toSet
  choose J hJ using fun b n : ℕ =>
    hω (lowIndicators b ∪ (Finset.range (n + 1)).image e) (by
      rw [Finset.coe_union]
      refine union_subset (hlow b) ?_
      rintro _ hz
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hz
      exact mem_range_self i)
  choose c hcb hc using fun b n : ℕ =>
    exists_common_cylinder (lowIndicators b) (hV (J b n))
      (fun z hz => hJ b n (Finset.mem_union_left _ hz)) b
  let m : ℕ → ℕ := fun n => Nat.rec 0 (fun n b => c b n) n
  have hm : ∀ n, m (n + 1) = c (m n) n := fun _ => rfl
  refine ⟨m, fun n => J (m n) n, strictMono_nat_of_lt_succ fun n => hm n ▸ hcb _ _, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    filter_upwards [eventually_ge_atTop i] with n hn
    exact hJ _ n (Finset.mem_union_right _ (Finset.mem_image_of_mem e
      (Finset.mem_range.2 (by omega))))
  · intro n z hz
    let s : Finset ℕ := (Finset.range (m n + 1)).filter fun t => z t = true
    have hs : indicatorBool ↑s ∈ lowIndicators (m n) :=
      Finset.mem_image_of_mem _ (Finset.mem_powerset.2 (Finset.filter_subset _ _))
    refine hc (m n) n _ hs ?_
    rw [← hm, PiNat.mem_cylinder_iff]
    intro t ht
    rcases le_or_gt t (m n) with htn | htn
    · cases hzt : z t <;>
        simp [indicatorBool, s, hzt, htn]
    · rw [hz t (by omega) ht]
      cases hzt : indicatorBool (↑s : Set ℕ) t
      · rfl
      · rw [indicatorBool_apply] at hzt
        simp only [s, Finset.coe_filter, Finset.mem_range, mem_ofPred_eq] at hzt
        omega

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_002

-- Source: GammaSets/Groups.lean
section _Consolidated_003

/-!
# Finite powers of `Ω_Γ` spaces, and generated subgroups

* Finite powers of `Ω_Γ` spaces are `Ω_Γ` (`OmegaGamma.pi`, `OmegaGamma.pi_fin`). This is due to
  Gerlits and Nagy for `γ`-spaces; the proof here is our own. The finite-set form of the tube
  lemma (`exists_open_uniform_power`) shows that the open sets `V` whose cube `Vᵏ` lies in a
  member of an open `ω`-cover of `Xᵏ` form an open `ω`-cover of `X`; a `γ`-subcover of it gives a
  `γ`-cover of `Xᵏ` inside the original cover.
* In a `T₁` abelian topological group, if `X` is `Ω_Γ` and contains `0`, then so is the subgroup
  generated by `X` (`omegaGamma_addSubgroupClosure`). This is Theorem 5.2 of Orenshtein–Tsaban in
  additive form, with the extra hypothesis `0 ∈ X`. As in their proof, the subgroup is an
  increasing union of continuous images of finite powers of `X` and Jordan's theorem applies; we
  use the sets `Z n` of sums of `n` differences of points of `X` in place of their reduction to a
  symmetric set containing the identity.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136).
* J. Gerlits and Zs. Nagy, *Some properties of C(X), I*, Topology Appl. 14 (1982), 151–161:
  not consulted.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.SelectionPrinciples

/-! ### Finite powers -/

section Powers

variable {X : Type*} [TopologicalSpace X]

/-- Finite powers of `Ω_Γ` spaces are `Ω_Γ` (Gerlits–Nagy; the proof is ours). -/
theorem OmegaGamma.pi {ι : Type*} [Finite ι] (h : OmegaGamma X) : OmegaGamma (ι → X) := by
  intro 𝒰 h𝒰
  let 𝒲 : Set (Set X) := {V | IsOpen V ∧ ∃ U ∈ 𝒰, univ.pi (fun _ : ι => V) ⊆ U}
  have h𝒲 : 𝒲 ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset (fun V hV => hV.1) ?_ fun F => ?_
    · rintro ⟨-, U, hU, hsub⟩
      rw [pi_univ] at hsub
      exact h𝒰.1.not_univ (univ_subset_iff.1 hsub ▸ hU)
    · have hfin : (univ.pi fun _ : ι => (F : Set X)).Finite :=
        Set.Finite.pi fun _ => F.finite_toSet
      obtain ⟨U, hU, hFU⟩ := h𝒰.2.finite_subset hfin.toFinset
      rw [Finite.coe_toFinset] at hFU
      obtain ⟨V, hVo, hFV, hVU⟩ := exists_open_uniform_power F (h𝒰.1.isOpen U hU) hFU
      exact ⟨V, ⟨hVo, U, hU, hVU⟩, hFV⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱⟩ := h 𝒲 h𝒲
  obtain ⟨V, hV, hVinj⟩ := h𝒱.2.exists_injective_seq
  choose U hU hVU using fun n => (h𝒱sub (hV n)).2
  refine ⟨range U, range_subset_iff.2 hU, range_mem_gammaCovers_of_eventually U
    (fun n => h𝒰.1.isOpen _ (hU n)) (fun n hn => h𝒰.1.not_univ (hn ▸ hU n)) fun q => ?_⟩
  have hev : ∀ᶠ n in atTop, ∀ i, q i ∈ V n :=
    eventually_all.2 fun i => h𝒱.2.eventually_mem_of_injective hV hVinj (q i)
  filter_upwards [hev] with n hn using hVU n fun i _ => hn i

/-- Finite powers `Xᵏ` of `Ω_Γ` spaces are `Ω_Γ` (Gerlits–Nagy; the proof is ours). -/
theorem OmegaGamma.pi_fin (h : OmegaGamma X) (k : ℕ) : OmegaGamma (Fin k → X) :=
  h.pi

end Powers

/-! ### Subgroups generated by `Ω_Γ` sets -/

section Groups

variable {G : Type*} [AddCommGroup G]

/-- The sum of the differences `p i 0 - p i 1` of `n` pairs of points of `X`. -/
def sumDiff (X : Set G) (n : ℕ) (p : Fin n → Fin 2 → X) : G :=
  ∑ i, ((p i 0).val - (p i 1).val)

/-- The sum of differences is continuous in a topological group. -/
theorem continuous_sumDiff [TopologicalSpace G] [IsTopologicalAddGroup G] (X : Set G) (n : ℕ) :
    Continuous (sumDiff X n) := by
  unfold sumDiff
  fun_prop

/-- Since `0 ∈ X`, a sum of `n` differences is also a sum of `n + 1` differences. -/
theorem range_sumDiff_subset_succ {X : Set G} (h0 : (0 : G) ∈ X) (n : ℕ) :
    range (sumDiff X n) ⊆ range (sumDiff X (n + 1)) := by
  rintro _ ⟨p, rfl⟩
  refine ⟨Fin.cons (fun _ => ⟨0, h0⟩) p, ?_⟩
  simp [sumDiff, Fin.sum_univ_succ]

/-- A sum of `m` differences plus a sum of `n` differences is a sum of `m + n` differences. -/
theorem range_sumDiff_add {X : Set G} {m n : ℕ} {a b : G} (ha : a ∈ range (sumDiff X m))
    (hb : b ∈ range (sumDiff X n)) : a + b ∈ range (sumDiff X (m + n)) := by
  obtain ⟨p, rfl⟩ := ha
  obtain ⟨q, rfl⟩ := hb
  refine ⟨Fin.append p q, ?_⟩
  simp only [sumDiff, Fin.sum_univ_add, Fin.append_left, Fin.append_right]

/-- The negative of a sum of `n` differences is a sum of `n` differences. -/
theorem range_sumDiff_neg {X : Set G} {n : ℕ} {a : G} (ha : a ∈ range (sumDiff X n)) :
    -a ∈ range (sumDiff X n) := by
  obtain ⟨p, rfl⟩ := ha
  refine ⟨fun i => ![p i 1, p i 0], ?_⟩
  simp [sumDiff]

/-- When `0 ∈ X`, the sums of finitely many differences of points of `X` form the subgroup
generated by `X`. -/
theorem iUnion_range_sumDiff {X : Set G} (h0 : (0 : G) ∈ X) :
    ⋃ n, range (sumDiff X n) = (AddSubgroup.closure X : Set G) := by
  apply Subset.antisymm
  · refine iUnion_subset fun n => ?_
    rintro _ ⟨p, rfl⟩
    exact AddSubgroup.sum_mem _ fun i _ =>
      AddSubgroup.sub_mem _ (AddSubgroup.subset_closure (p i 0).property)
        (AddSubgroup.subset_closure (p i 1).property)
  · intro x hx
    induction hx using AddSubgroup.closure_induction with
    | mem x hx =>
      refine mem_iUnion.2 ⟨1, fun _ => ![⟨x, hx⟩, ⟨0, h0⟩], ?_⟩
      simp [sumDiff]
    | zero => exact mem_iUnion.2 ⟨0, ⟨isEmptyElim, by simp [sumDiff]⟩⟩
    | add x y _ _ hx hy =>
      obtain ⟨m, hm⟩ := mem_iUnion.1 hx
      obtain ⟨n, hn⟩ := mem_iUnion.1 hy
      exact mem_iUnion.2 ⟨m + n, range_sumDiff_add hm hn⟩
    | neg x _ hx =>
      obtain ⟨n, hn⟩ := mem_iUnion.1 hx
      exact mem_iUnion.2 ⟨n, range_sumDiff_neg hn⟩

/-- In a `T₁` abelian topological group, the subgroup generated by an `Ω_Γ` set containing `0` is
`Ω_Γ` (Orenshtein–Tsaban, Theorem 5.2, in additive form and with the extra hypothesis `0 ∈ X`;
as in their proof, through Jordan's theorem on increasing unions). -/
theorem omegaGamma_addSubgroupClosure [TopologicalSpace G] [IsTopologicalAddGroup G]
    [T1Space G] {X : Set G} (hX : OmegaGamma X) (h0 : (0 : G) ∈ X) :
    OmegaGamma (AddSubgroup.closure X : Set G) := by
  set S : Set G := (AddSubgroup.closure X : Set G)
  have hZ : ∀ n, OmegaGamma (range (sumDiff X n)) := fun n =>
    ((hX.pi (ι := Fin 2)).pi (ι := Fin n)).of_surjective
      ((continuous_sumDiff X n).subtype_mk fun p => mem_range_self p)
      fun z => by
        obtain ⟨p, hp⟩ := z.property
        exact ⟨p, Subtype.ext hp⟩
  have hsub : ∀ n, range (sumDiff X n) ⊆ S := fun n =>
    (subset_iUnion (fun n => range (sumDiff X n)) n).trans (iUnion_range_sumDiff h0).subset
  have hmono : Monotone fun n => (Subtype.val : S → G) ⁻¹' range (sumDiff X n) :=
    monotone_nat_of_le_succ fun n => preimage_mono (range_sumDiff_subset_succ h0 n)
  have hunion : ⋃ n, (Subtype.val : S → G) ⁻¹' range (sumDiff X n) = univ := by
    rw [← preimage_iUnion, iUnion_range_sumDiff h0, Subtype.coe_preimage_self]
  refine omegaGamma_of_monotone_of_t1 hmono hunion fun n => ?_
  exact (hZ n).of_surjective
    (f := fun z => ⟨⟨z.val, hsub n z.property⟩, z.property⟩) (by fun_prop)
    fun y => ⟨⟨y.val.val, y.property⟩, rfl⟩

end Groups

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_003

-- Source: GammaSets/TowerGammaSet.lean
section _Consolidated_004

/-!
# `T ∪ [ℕ]^{<ω}` is a `γ`-set for a sparse tower `T` of length `ω₁`

Orenshtein and Tsaban (Theorem 3.6) prove that for an unbounded tower `T` of cardinality `𝔭`,
the set `T ∪ [ℕ]^{<ω}` of the Cantor space is a `γ`-set. We formalize their proof in the case
where the tower is indexed by an `ω₁`-like well order (`IsOmegaOneLike`), as happens under CH; the
tower is a sparse tower in the sense of `TopologyByExample.SparseTower.IsSparseTower`, which is the
consequence of unboundedness that the proof uses (their Lemma 3.1).

The argument: given an open `ω`-cover, pass to a countable one and extend its members to open
sets `V j` of the Cantor space. Build recursively indices `α 0 < α 1 < ⋯`, interval partitions
`m k` and selections `j k` from the interval lemma applied to the countable initial pieces
`X_{α k}`, choosing `α (k + 1)` so that `x (α (k + 1))` misses the intervals `(m k n, m k (n + 1))`
for `n` in an infinite set `D k`. Let `α` be the least strict upper bound of the `α k`. Jordan's
thinning lemma (Orenshtein–Tsaban, Lemma 2.9) applied to the rows `n ∈ D k` gives infinite sets
of good indices; choosing in row `k` an index `n k` whose interval starts beyond the finitely many
points of `x α ∖ x (α (k + 1))`, the sets `V (j k (n k))` form a `γ`-cover: points of the pieces
`X_{α k}` are handled by the thinning, and the remaining points `x β` (`β ≥ α`) vanish on the
chosen intervals for all large `k`.

Departures from the published proof. The tower is a sparse tower indexed by an `ω₁`-like order
rather than an unbounded tower of length `𝔟 = 𝔭`, so the initial pieces are countable and the
interval lemma is used in its countable form (`exists_interval_selection`). The bookkeeping of
the rows also differs slightly: row `k` of the thinning consists of the sets chosen at stage `k`
with indices in `D k` (the intervals of stage `k` that `x (α (k + 1))` misses), and the index
`n k` is chosen in the thinned part of that same row.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Theorem 3.6 and Lemmas 2.9, 3.1, 3.7.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Function Topology TopologyByExample.SparseTower

namespace TopologyByExample.SelectionPrinciples

variable {ι : Type} [LinearOrder ι]

/-- The set `T ∪ [ℕ]^{<ω}` of the Cantor space, for the tower `T = range x`. -/
noncomputable def towerSet (x : ι → Set ℕ) : Set (ℕ → Bool) :=
  indicatorBool '' ({s | s.Finite} ∪ range x)

/-- The initial piece `{x β | β < i} ∪ [ℕ]^{<ω}`. -/
noncomputable def towerSeg (x : ι → Set ℕ) (i : ι) : Set (ℕ → Bool) :=
  indicatorBool '' ({s | s.Finite} ∪ x '' Iio i)

/-- The finite subsets of `ℕ` form a countable family. -/
theorem countable_setOf_finite_nat : {s : Set ℕ | s.Finite}.Countable :=
  (countable_ofPred_finite_subset countable_univ).mono fun s (hs : s.Finite) =>
    show s.Finite ∧ s ⊆ univ from ⟨hs, subset_univ s⟩

/-- Initial pieces are countable in an `ω₁`-like order. -/
theorem towerSeg_countable (hι : IsOmegaOneLike ι) (x : ι → Set ℕ) (i : ι) :
    (towerSeg x i).Countable :=
  (countable_setOf_finite_nat.union ((hι.countable_Iio i).image x)).image _

/-- Initial pieces increase. -/
theorem towerSeg_mono (x : ι → Set ℕ) {i j : ι} (hij : i ≤ j) : towerSeg x i ⊆ towerSeg x j :=
  image_mono (union_subset_union_right _ (image_mono (Iio_subset_Iio hij)))

/-- Initial pieces are contained in the whole set. -/
theorem towerSeg_subset (x : ι → Set ℕ) (i : ι) : towerSeg x i ⊆ towerSet x :=
  image_mono (union_subset_union_right _ (image_subset_range _ _))

/-- Initial pieces contain the indicators of the finite sets. -/
theorem indicatorBool_mem_towerSeg (x : ι → Set ℕ) (i : ι) {s : Set ℕ} (hs : s.Finite) :
    indicatorBool s ∈ towerSeg x i :=
  mem_image_of_mem _ (Or.inl hs)

/-- **Orenshtein–Tsaban, Theorem 3.6** (case of an `ω₁`-like index): for a sparse tower `x`, the
set `T ∪ [ℕ]^{<ω}` of the Cantor space has the property `Ω_Γ`. -/
theorem omegaGamma_towerSet [WellFoundedLT ι] [Nonempty ι] (hι : IsOmegaOneLike ι) {x : ι → Set ℕ}
    (hx : IsSparseTower x) : OmegaGamma (towerSet x) := by
  classical
  intro 𝒰 h𝒰
  obtain ⟨𝒰', h𝒰'sub, h𝒰'c, h𝒰'⟩ := exists_countable_subset_mem_omegaCovers h𝒰
  obtain ⟨V', hV'⟩ := h𝒰'c.exists_eq_range h𝒰'.1.nonempty
  have hV'mem : ∀ j, V' j ∈ 𝒰' := fun j => hV' ▸ mem_range_self j
  choose V hVopen hVeq using fun j => isOpen_induced_iff.1 (h𝒰'.1.isOpen _ (hV'mem j))
  have hω : ∀ F : Finset (ℕ → Bool), ↑F ⊆ towerSet x → ∃ j, ↑F ⊆ V j := by
    intro F hF
    obtain ⟨U, hU, hFU⟩ := h𝒰'.2.finite_subset (F.subtype (· ∈ towerSet x))
    rw [hV'] at hU
    obtain ⟨j, rfl⟩ := hU
    refine ⟨j, fun z hz => ?_⟩
    have : (⟨z, hF hz⟩ : towerSet x) ∈ V' j := hFU (by simpa using hz)
    rw [← hVeq j] at this
    exact this
  -- the interval lemma on each initial piece
  let Good : ι → (ℕ → ℕ) → (ℕ → ℕ) → Prop := fun α m j =>
    StrictMono m ∧ (∀ y ∈ towerSeg x α, ∀ᶠ n in atTop, y ∈ V (j n)) ∧
      ∀ n (z : ℕ → Bool), (∀ t, m n < t → t < m (n + 1) → z t = false) → z ∈ V (j n)
  have hgood : ∀ α, ∃ m j, Good α m j := fun α =>
    exists_interval_selection (towerSeg_countable hι x α)
      (fun _ hs => indicatorBool_mem_towerSeg x α hs) V hVopen
      fun F hF => hω F (hF.trans (towerSeg_subset x α))
  let St := {s : ι × (ℕ → ℕ) × (ℕ → ℕ) // Good s.1 s.2.1 s.2.2}
  have hnext : ∀ s : St, ∃ s' : St, s.val.1 < s'.val.1 ∧
      {n | MissesInterval (x s'.val.1) (s.val.2.1 n) (s.val.2.1 (n + 1))}.Infinite := by
    intro s
    obtain ⟨α', hlt, hD⟩ := hx.exists_sparse s.val.1 s.val.2.1 s.property.1
    obtain ⟨m', j', hg⟩ := hgood α'
    exact ⟨⟨(α', m', j'), hg⟩, hlt, hD⟩
  choose nxt hnxt_lt hnxt_D using hnext
  obtain ⟨m₀, j₀, hg₀⟩ := hgood (Classical.arbitrary ι)
  let stage : ℕ → St := fun k => Nat.rec ⟨(Classical.arbitrary ι, m₀, j₀), hg₀⟩
    (fun _ s => nxt s) k
  have hstage : ∀ k, stage (k + 1) = nxt (stage k) := fun _ => rfl
  let α : ℕ → ι := fun k => (stage k).val.1
  let m : ℕ → ℕ → ℕ := fun k => (stage k).val.2.1
  let j : ℕ → ℕ → ℕ := fun k => (stage k).val.2.2
  have hG : ∀ k, Good (α k) (m k) (j k) := fun k => (stage k).property
  have hαlt : ∀ k, α k < α (k + 1) := fun k => by
    simp only [α, hstage]
    exact hnxt_lt _
  have hαmono : StrictMono α := strictMono_nat_of_lt_succ hαlt
  have hD : ∀ k, {n | MissesInterval (x (α (k + 1))) (m k n) (m k (n + 1))}.Infinite :=
    fun k => by
      simp only [α, hstage]
      exact hnxt_D _
  -- the least strict upper bound of the `α k`
  have hSne : {γ | ∀ k, α k < γ}.Nonempty := by
    obtain ⟨γ, hγ⟩ := hι.exists_gt (range α) (countable_range α)
    exact ⟨γ, fun k => hγ _ (mem_range_self k)⟩
  let αω := wellFounded_lt.min _ hSne
  have hαω : ∀ k, α k < αω := wellFounded_lt.min_mem _ hSne
  -- rows indexed by `D k`
  let d : ∀ k, ℕ ↪ {n | MissesInterval (x (α (k + 1))) (m k n) (m k (n + 1))} := fun k =>
    (hD k).natEmbedding _
  have hdinj : ∀ k, Injective fun i => (d k i : ℕ) := fun k =>
    Subtype.val_injective.comp (d k).injective
  obtain ⟨M, hMinf, hM⟩ := exists_infinite_thinning_of_forall
    (A := fun k => towerSeg x (α k))
    (fun k => isEventualSelectionSet_of_countable (towerSeg_countable hι x (α k)))
    (fun k i => V (j k (d k i))) (fun _ _ => hVopen _) (by
      intro k' a ha k hk
      have ha' : a ∈ towerSeg x (α k) := towerSeg_mono x (hαmono.monotone hk) ha
      have ht : Tendsto (fun i => (d k i : ℕ)) atTop atTop := by
        rw [← Nat.cofinite_eq_atTop]
        exact (hdinj k).tendsto_cofinite
      exact ht.eventually ((hG k).2.1 a ha'))
  -- bounds for the finitely many points of `x αω \ x (α (k + 1))`
  have hfinb : ∀ k, ∃ b, ∀ t ∈ x αω \ x (α (k + 1)), t < b := fun k => by
    obtain ⟨b, hb⟩ := (hx.almostSubset_of_le (hαω (k + 1)).le).bddAbove
    exact ⟨b + 1, fun t ht => Nat.lt_succ_of_le (hb ht)⟩
  choose b hb using hfinb
  have hchoice : ∀ k, ∃ i ∈ M k, k + b k ≤ m k (d k i) := by
    intro k
    have hfin : {i | m k (d k i) < k + b k}.Finite :=
      (finite_Iio (k + b k)).preimage
        (((hG k).1.injective.comp (hdinj k)).injOn)
    obtain ⟨i, hiM, hi⟩ := ((hMinf k).sdiff hfin).nonempty
    exact ⟨i, hiM, not_lt.1 hi⟩
  choose i hiM hib using hchoice
  let W : ℕ → Set (towerSet x) := fun k => V' (j k (d k (i k)))
  have hW : ∀ k, W k ∈ 𝒰' := fun k => hV'mem _
  refine ⟨range W, (range_subset_iff.2 hW).trans h𝒰'sub,
    range_mem_gammaCovers_of_eventually W (fun k => h𝒰'.1.isOpen _ (hW k))
      (fun k h => h𝒰'.1.not_univ (h ▸ hW k)) fun p => ?_⟩
  have hWmem : ∀ k, p.val ∈ V (j k (d k (i k))) → p ∈ W k := fun k h => by
    simp only [W, ← hVeq]
    exact h
  by_cases hseg : ∃ k', p.val ∈ towerSeg x (α k')
  · obtain ⟨k', hk'⟩ := hseg
    filter_upwards [hM k' p.val hk'] with k hk using hWmem k (hk _ (hiM k))
  · push Not at hseg
    obtain ⟨s, hs, hps⟩ := p.property
    rcases hs with hs | ⟨β, rfl⟩
    · exact absurd (hps ▸ indicatorBool_mem_towerSeg x (α 0) hs) (hseg 0)
    have hβ : ∀ k, α k < β := fun k => by
      refine (hαlt k).trans_le (not_lt.1 fun h => hseg (k + 1) ?_)
      rw [← hps]
      exact mem_image_of_mem _ (Or.inr (mem_image_of_mem _ h))
    have hαωβ : αω ≤ β := not_lt.1 (wellFounded_lt.not_lt_min _ hβ)
    obtain ⟨c, hc⟩ := (hx.almostSubset_of_le hαωβ).bddAbove
    filter_upwards [eventually_gt_atTop c] with k hk
    refine hWmem k ((hG k).2.2 _ _ fun t ht1 ht2 => ?_)
    rw [← hps]
    cases hxt : indicatorBool (x β) t
    · rfl
    · exfalso
      rw [indicatorBool_apply] at hxt
      have htb := hib k
      have htω : t ∈ x αω := by
        by_contra h
        have := hc ⟨hxt, h⟩
        omega
      have htk : t ∈ x (α (k + 1)) := by
        by_contra h
        have := hb k t ⟨htω, h⟩
        omega
      exact (d k (i k)).property t htk ⟨ht1, ht2⟩

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_004

-- Source: GammaSets/IntegerSubgroup.lean
section _Consolidated_005

/-!
# Under CH, an `Ω_Γ` subgroup of `ℤ^ℕ` of cardinality `𝔠`

Under CH an `ω₁`-like well order of cardinality `𝔠` indexes a sparse tower `x`
(`TopologyByExample.SparseTower.exists_isSparseTower`), and `T ∪ [ℕ]^{<ω}` is then an `Ω_Γ` subset
of the Cantor space (`TopologyByExample.SelectionPrinciples.omegaGamma_towerSet`, the case of
Orenshtein–Tsaban's Theorem 3.6 needed here). Its image `Y` in `ℤ^ℕ` under the coordinatewise
embedding `Bool → ℤ` is `Ω_Γ`, has cardinality `𝔠` and contains `0`, so the subgroup it generates
is `Ω_Γ` (`TopologyByExample.SelectionPrinciples.omegaGamma_addSubgroupClosure`, after
Orenshtein–Tsaban's Theorem 5.2) and has cardinality `𝔠`
(`TopologyByExample.SelectionPrinciples.exists_omegaGamma_addSubgroup_of_ch`). This is the
argument of Section 5 of Orenshtein–Tsaban, where the weaker hypothesis `𝔭 = 𝔟` is used.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*, Trans. Amer. Math.
  Soc. 363 (2011), 3621–3637 (arXiv:0906.5136), Sections 3 and 5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Cardinal TopologyByExample.SparseTower

namespace TopologyByExample.SelectionPrinciples

/-- The coordinatewise embedding of the Cantor space in `ℤ^ℕ`. -/
def boolToInt (b : ℕ → Bool) : ℕ → ℤ := fun n => if b n then 1 else 0

/-- The embedding `boolToInt` is continuous. -/
theorem continuous_boolToInt : Continuous boolToInt :=
  continuous_pi fun n =>
    (continuous_of_discreteTopology (f := fun b : Bool => if b then (1 : ℤ) else 0)).comp
      (continuous_apply n)

/-- The embedding `boolToInt` is injective. -/
theorem boolToInt_injective : Injective boolToInt := by
  intro a b h
  funext n
  have := congrFun h n
  simp only [boolToInt] at this
  cases ha : a n <;> cases hb : b n <;> simp_all

/-- `#(ℕ → ℤ) = 𝔠`. -/
theorem mk_nat_int : #(ℕ → ℤ) = 𝔠 := by
  rw [← power_def, mk_int, mk_nat, aleph0_power_aleph0]

/-- Under CH there is an additive subgroup of `ℤ^ℕ` of cardinality `𝔠` with `Ω_Γ`. -/
theorem exists_omegaGamma_addSubgroup_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ G : AddSubgroup (ℕ → ℤ), #(G : Set (ℕ → ℤ)) = 𝔠 ∧ OmegaGamma (G : Set (ℕ → ℤ)) := by
  obtain ⟨ι, _, _, hι, hcard⟩ := exists_omegaOneLike
  have : Nonempty ι := by
    by_contra h
    rw [not_nonempty_iff] at h
    rw [mk_eq_zero] at hcard
    exact aleph_pos 1 |>.ne' hcard.symm |>.elim
  obtain ⟨x, hx⟩ := exists_isSparseTower hι (hCH.trans hcard.symm).le
  have hX := omegaGamma_towerSet hι hx
  let Y : Set (ℕ → ℤ) := boolToInt '' towerSet x
  have hY : OmegaGamma Y :=
    hX.of_surjective (f := fun p : towerSet x => (⟨boolToInt p.val, mem_image_of_mem _ p.property⟩ :
      Y)) ((continuous_boolToInt.comp continuous_subtypeVal).subtype_mk _)
      fun y => by
        obtain ⟨z, hz, hzy⟩ := y.property
        exact ⟨⟨z, hz⟩, Subtype.ext hzy⟩
  have h0 : (0 : ℕ → ℤ) ∈ Y := by
    refine ⟨indicatorBool ∅, mem_image_of_mem _ (Or.inl finite_empty), ?_⟩
    funext n
    simp [boolToInt, indicatorBool]
  refine ⟨AddSubgroup.closure Y, le_antisymm ?_ ?_, omegaGamma_addSubgroupClosure hY h0⟩
  · exact (mk_subtype_le _).trans mk_nat_int.le
  · calc 𝔠 = #ι := hCH.trans hcard.symm
      _ = #(range (boolToInt ∘ indicatorBool ∘ x)) :=
        (mk_range_eq _ (boolToInt_injective.comp (indicatorBool_injective.comp hx.injective))).symm
      _ ≤ #Y := mk_le_mk_of_subset (by
          rintro _ ⟨i, rfl⟩
          exact mem_image_of_mem _ (mem_image_of_mem _ (Or.inr (mem_range_self i))))
      _ ≤ _ := mk_le_mk_of_subset AddSubgroup.subset_closure

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_005
