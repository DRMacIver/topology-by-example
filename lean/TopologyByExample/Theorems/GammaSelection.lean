/-
Copyright (c) 2026 Lucas Wiman and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle007

/-!
# The Gerlits–Nagy property and indexed selections

A single-cover criterion implies an indexed diagonal selection theorem on T₁ spaces.
Deleting one marked point at each level forces the levels in a γ-subcover to be
unbounded. The indexed version allows repetitions in each row of the input.

Extracted from the proof of Jordan's theorem in the open-problem library. The original
proof was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman. This file was adapted by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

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
    GerlitsNagy Z := by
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
theorem omegaGamma_of_selectionS1 (hZ : GerlitsNagy Z) :
    OmegaGamma Z := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hγ⟩ := hZ (fun _ => 𝒰) fun _ => h𝒰
  exact ⟨range U, range_subset_iff.2 hU, hγ⟩

/-- In a `T₁` space, `Ω_Γ` is equivalent to the Gerlits–Nagy property `S₁(Ω, Γ)`. -/
theorem omegaGamma_iff_selectionS1 [T1Space Z] :
    OmegaGamma Z ↔ GerlitsNagy Z :=
  ⟨selectionS1_of_omegaGamma, omegaGamma_of_selectionS1⟩
end TopologyByExample.SelectionPrinciples
