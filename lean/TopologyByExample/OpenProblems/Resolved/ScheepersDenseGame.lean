/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Resolved.TauDiagonalBounds

/-!
# Scheepers's cardinal `𝔧` under CH

In the game `G₁(𝒦, 𝒟)` the first player plays families of nonempty non-dense open sets whose
closures cover the space, the second player chooses one member of each, and tries to obtain a
family with dense union. The first player has a winning strategy on every space with a disjoint
family of `𝔠` nonempty open sets: label the members of a maximal such family by all sequences of
zeros and ones, and play the partition of the union according to the `n`-th digit. She has no
winning strategy on the discrete space of the natural numbers. So under CH the least cellularity
which guarantees a winning strategy is `ℵ₁ = cov(ℳ)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ScheepersDenseGame

open Opit2Ch01To17

variable {X : Type} [TopologicalSpace X]

/-- Every disjoint family of nonempty open sets extends to one with dense union. -/
theorem exists_dense_family {𝒰 : Set (Set X)} (h1 : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty)
    (h2 : 𝒰.PairwiseDisjoint id) : ∃ 𝒱, 𝒰 ⊆ 𝒱 ∧ (∀ U ∈ 𝒱, IsOpen U ∧ U.Nonempty) ∧
      𝒱.PairwiseDisjoint id ∧ Dense (⋃₀ 𝒱) := by
  obtain ⟨𝒱, h𝒰, hmax⟩ := zorn_subset_nonempty
    {𝒱 : Set (Set X) | (∀ U ∈ 𝒱, IsOpen U ∧ U.Nonempty) ∧ 𝒱.PairwiseDisjoint id}
    (fun c hc hch _ ↦ ⟨⋃₀ c, ⟨fun U ⟨𝒱, h𝒱, hU⟩ ↦ (hc h𝒱).1 U hU,
      (pairwiseDisjoint_sUnion hch.directedOn).mpr fun 𝒱 h𝒱 ↦ (hc h𝒱).2⟩,
      fun _ ↦ subset_sUnion_of_mem⟩) 𝒰 ⟨h1, h2⟩
  refine ⟨𝒱, h𝒰, hmax.prop.1, hmax.prop.2, dense_iff_inter_open.mpr fun W hW hne ↦ ?_⟩
  by_contra hemp
  have hd : ∀ U ∈ 𝒱, Disjoint W U := fun U hU ↦ disjoint_left.mpr fun x hx hxU ↦
    hemp ⟨x, hx, U, hU, hxU⟩
  have hins : insert W 𝒱 ⊆ 𝒱 := hmax.le_of_ge ⟨by
      rintro U (rfl | hU)
      · exact ⟨hW, hne⟩
      · exact hmax.prop.1 U hU,
    hmax.prop.2.insert fun U hU _ ↦ hd U hU⟩ (subset_insert _ _)
  obtain ⟨x, hx⟩ := hne
  exact hemp ⟨x, hx, W, hins (mem_insert _ _), hx⟩

/-- The first player wins on a space with a disjoint family of `𝔠` nonempty open sets. -/
theorem oneWins_of_continuum_le {𝒰 : Set (Set X)} (h1 : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty)
    (h2 : 𝒰.PairwiseDisjoint id) (hc : 𝔠 ≤ #𝒰) :
    OneWinsG1 (kOpenFamilies X) (openDenseFamilies X) := by
  obtain ⟨𝒱, h𝒰, h3, h4, h5⟩ := exists_dense_family h1 h2
  obtain ⟨ℓ, hℓ⟩ : ∃ ℓ : 𝒱 → ℕ → Bool, Function.Surjective ℓ := by
    obtain ⟨f⟩ := (Cardinal.le_def (ℕ → Bool) 𝒱).mp (by
      rw [← Cardinal.power_def, mk_bool, mk_nat, two_power_aleph0]
      exact hc.trans (mk_le_mk_of_subset h𝒰))
    exact ⟨Function.invFun f, Function.invFun_surjective f.injective⟩
  let W (n : ℕ) (b : Bool) : Set X := ⋃ V : {V : 𝒱 // ℓ V n = b}, V.val.val
  have hsub (n b) (V : 𝒱) (h : ℓ V n = b) : V.val ⊆ W n b :=
    subset_iUnion (fun V : {V : 𝒱 // ℓ V n = b} ↦ V.val.val) ⟨V, h⟩
  have hdisj (n b) (V : 𝒱) (h : ℓ V n ≠ b) : Disjoint V.val (W n b) :=
    disjoint_iUnion_right.mpr fun V' ↦ h4 V.property V'.val.property fun he ↦
      h ((congrArg (ℓ · n) (Subtype.ext he)).trans V'.property)
  have hopen (n b) : IsOpen (W n b) := isOpen_iUnion fun V ↦ (h3 _ V.val.property).1
  have hne (n b) : (W n b).Nonempty := by
    obtain ⟨V, hV⟩ := hℓ fun _ ↦ b
    exact (h3 _ V.property).2.mono (hsub n b V (congrFun hV n))
  have hnd (n b) : ¬ Dense (W n b) := by
    intro hd
    obtain ⟨V, hV⟩ := hℓ fun _ ↦ !b
    obtain ⟨x, hx, hx'⟩ := hd.inter_open_nonempty _ (h3 _ V.property).1 (h3 _ V.property).2
    refine disjoint_left.mp (hdisj n b V ?_) hx hx'
    rw [hV]
    exact Bool.not_ne_self b
  have hcov (n) : W n false ∪ W n true = ⋃₀ 𝒱 := by
    refine subset_antisymm (union_subset ?_ ?_) (sUnion_subset fun V hV ↦ ?_)
    · exact iUnion_subset fun V ↦ subset_sUnion_of_mem V.val.property
    · exact iUnion_subset fun V ↦ subset_sUnion_of_mem V.val.property
    · rcases hb : ℓ ⟨V, hV⟩ n
      · exact (hsub n false ⟨V, hV⟩ hb).trans subset_union_left
      · exact (hsub n true ⟨V, hV⟩ hb).trans subset_union_right
  refine ⟨fun n _ ↦ range (W n), fun n _ ↦ ⟨⟨?_, ?_⟩, ?_⟩, fun t ht hd ↦ ?_⟩
  · rintro _ ⟨b, rfl⟩
    exact ⟨hopen n b, hne n b, hnd n b⟩
  · have : ⋃₀ range (W n) = ⋃₀ 𝒱 := by
      rw [← hcov n]
      ext x
      simp only [sUnion_range, mem_iUnion, Bool.exists_bool, mem_union]
    rw [this]
    exact h5
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ closure (W n false ∪ W n true) := by
      rw [hcov]
      exact h5 x
    rw [closure_union] at hx
    simp only [biUnion_range, mem_iUnion, Bool.exists_bool]
    exact hx
  · choose g hg using ht
    obtain ⟨V, hV⟩ := hℓ fun n ↦ !g n
    obtain ⟨x, hx, _, ⟨n, rfl⟩, hxn⟩ :=
      hd.2.inter_open_nonempty _ (h3 _ V.property).1 (h3 _ V.property).2
    rw [← hg n] at hxn
    refine disjoint_left.mp (hdisj n (g n) V ?_) hx hxn
    rw [hV]
    exact Bool.not_ne_self _

/-- The first player wins on every space of cellularity above `𝔠`. -/
theorem oneWins_of_continuum_lt (h : 𝔠 < topCellularity X) :
    OneWinsG1 (kOpenFamilies X) (openDenseFamilies X) := by
  obtain ⟨_, ⟨𝒰, h1, h2, rfl⟩, hc⟩ := exists_lt_of_lt_csSup' h
  exact oneWins_of_continuum_le h1 h2 hc.le

/-- The first player has no winning strategy on the discrete space of natural numbers. -/
theorem not_oneWins_nat : ¬ OneWinsG1 (kOpenFamilies ℕ) (openDenseFamilies ℕ) := by
  rintro ⟨σ, hσ, hwin⟩
  have hpick (n : ℕ) (h : Fin n → Set ℕ) : ∃ U ∈ σ n h, n ∈ U := by
    have := (hσ n h).2.ge (mem_univ n)
    obtain ⟨U, hU, hn⟩ := mem_iUnion₂.mp this
    exact ⟨U, hU, by rwa [closure_discrete] at hn⟩
  choose p hp hpn using hpick
  obtain ⟨t, ht⟩ : ∃ t : ℕ → Set ℕ, ∀ n, t n = p n fun i ↦ t i.val := by
    let F (n : ℕ) (ih : ∀ m, m < n → Set ℕ) : Set ℕ := p n fun i ↦ ih i.val i.isLt
    exact ⟨WellFounded.fix Nat.lt_wfRel.wf F, fun n ↦ WellFounded.fix_eq _ F n⟩
  refine hwin t (fun n ↦ by rw [ht n]; exact hp _ _) ⟨?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    rw [ht n]
    exact (hσ _ _).1.1 _ (hp _ _)
  · have : ⋃₀ range t = Set.univ := eq_univ_of_forall fun n ↦
      ⟨t n, mem_range_self n, by rw [ht n]; exact hpn _ _⟩
    rw [this]
    exact dense_univ

private theorem aleph0_le_cellularity_nat : ℵ₀ ≤ topCellularity ℕ := by
  refine le_csSup ⟨#(Set ℕ), ?_⟩
    ⟨range fun n : ℕ ↦ ({n} : Set ℕ), ?_, ?_, ?_⟩
  · rintro _ ⟨𝒰, _, _, rfl⟩
    exact mk_set_le 𝒰
  · rintro _ ⟨n, rfl⟩
    exact ⟨isOpen_discrete _, singleton_nonempty n⟩
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ h
    exact disjoint_singleton.mpr fun he ↦ h (by rw [he])
  · rw [mk_range_eq _ singleton_injective, mk_nat]

/-- Under CH Scheepers's cardinal `𝔧` is `cov(ℳ)`. -/
theorem op1752_of_ch (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ScheepersCardinalJEqualsCovMeagreOrUnifSmz := by
  have hcov : covMeagre = ℵ₁ := by
    refine le_antisymm ?_ TauDiagonalBounds.alephOne_le_covMeagre
    rw [← hch, ← mk_real]
    refine csInf_le' ⟨range fun x : ℝ ↦ ({x} : Set ℝ), ?_, ?_, ?_⟩
    · rintro _ ⟨x, rfl⟩
      apply IsNowhereDense.isMeagre
      rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_singleton]
    · exact eq_univ_of_forall fun x ↦ ⟨{x}, mem_range_self x, rfl⟩
    · exact mk_range_eq _ singleton_injective
  refine .inl (hcov ▸ le_antisymm (csInf_le' fun X _ _ hc ↦ ?_) (le_csInf ?_ ?_))
  · obtain ⟨_, ⟨𝒰, h1, h2, rfl⟩, hlt⟩ :=
      exists_lt_of_lt_csSup' (aleph0_lt_aleph_one.trans_le hc)
    refine oneWins_of_continuum_le h1 h2 ?_
    rw [hch, ← succ_aleph0]
    exact Order.succ_le_of_lt hlt
  · exact ⟨Order.succ 𝔠, fun X _ _ hc ↦ oneWins_of_continuum_lt (Order.succ_le_iff.mp hc)⟩
  · intro κ hκ
    by_contra! hlt
    have hle : κ ≤ ℵ₀ := Order.lt_succ_iff.mp (by rwa [succ_aleph0])
    exact not_oneWins_nat (hκ ℕ inferInstance (hle.trans aleph0_le_cellularity_nat))

end TopologyByExample.OpenProblems.Resolved.ScheepersDenseGame
