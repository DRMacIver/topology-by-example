/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Limits
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# The space of a splitting system is hereditarily separable

Otherwise there is a sequence of `ω₁` points none of which belongs to the closure of the earlier
ones. There are three cases. If for some countable ordinal `g` the sequence has uncountably many
restrictions to `g`, then a countable set dense at `g` has the later points in its closure. If the
sequence has members arbitrarily close to a branch, the clause of the splitting principle on
sequences applies to a point which stays close to this branch up to `δ`. If neither is the case,
it applies to the point with index `δ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SplittingCompacta.System

open OrdinalCombinatorics

variable {S : System}

private theorem exists_ge {A : Set OmegaOne} (hA : A.Countable) (c : OmegaOne) :
    ∃ b, c < b ∧ ∀ a ∈ A, a < b := by
  obtain ⟨b, hb⟩ := exists_forall_lt (hA.insert c)
  exact ⟨b, hb c (mem_insert _ _), fun a ha ↦ hb a (mem_insert_of_mem _ ha)⟩

private theorem exists_max {ξ δ : OmegaOne} (hξ : ξ < δ) {t : Finset OmegaOne}
    (ht : ∀ b ∈ t, b < δ) : ∃ m < δ, ∀ b ∈ t, b ≤ m := by
  classical
  refine ⟨(insert ξ t).max' (Finset.insert_nonempty _ _), ?_, fun b hb ↦
    Finset.le_max' _ _ (Finset.mem_insert_of_mem hb)⟩
  exact (Finset.max'_lt_iff _ _).mpr fun b hb ↦ (Finset.mem_insert.mp hb).elim (· ▸ hξ) (ht b)

/-- A set without a countable dense subset contains a sequence of length `ω₁` whose members are
not in the closure of the earlier members. -/
private theorem exists_sequence {Y : Set S.Space}
    (hY : ∀ D ⊆ Y, D.Countable → ∃ y ∈ Y, y ∉ closure D) :
    ∃ y : OmegaOne → S.Space, ∀ ξ, y ξ ∉ closure (y '' Iio ξ) := by
  classical
  obtain ⟨y₀, hy₀, -⟩ := hY ∅ (empty_subset _) countable_empty
  have : Nonempty S.Space := ⟨y₀⟩
  choose! G hGY hG using hY
  let step (ξ : OmegaOne) (r : ∀ η, η < ξ → S.Space) : S.Space :=
    if {z | ∃ η, ∃ h : η < ξ, r η h = z} ⊆ Y then G {z | ∃ η, ∃ h : η < ξ, r η h = z} else y₀
  let y : OmegaOne → S.Space := wellFounded_lt.fix step
  have hc (ξ : OmegaOne) : (y '' Iio ξ).Countable := (countable_Iio ξ).image _
  have hy (ξ : OmegaOne) : y ξ = if y '' Iio ξ ⊆ Y then G (y '' Iio ξ) else y₀ := by
    have he : {z | ∃ η, ∃ _ : η < ξ, y η = z} = y '' Iio ξ := by
      ext z
      simp only [mem_ofPred_eq, exists_prop, mem_image, mem_Iio]
    rw [← he]
    exact wellFounded_lt.fix_eq step ξ
  have hYy (ξ : OmegaOne) : y ξ ∈ Y := by
    rw [hy]
    split
    · exact hGY _ ‹_› (hc ξ)
    · exact hy₀
  refine ⟨y, fun ξ ↦ ?_⟩
  have hs : y '' Iio ξ ⊆ Y := image_subset_iff.mpr fun η _ ↦ hYy η
  rw [hy, ite_eq_left hs]
  exact hG _ hs (hc ξ)

variable {y : OmegaOne → S.Space}

private theorem not_mem_image (hy : ∀ ξ, y ξ ∉ closure (y '' Iio ξ)) {ξ η : OmegaOne}
    (h : η < ξ) : y η ≠ y ξ := fun he ↦ hy ξ (subset_closure ⟨η, h, he⟩)

/-- There are only countably many restrictions to a countable ordinal. -/
private theorem few_restrictions (hS : S.IsSplitting) (hy : ∀ ξ, y ξ ∉ closure (y '' Iio ξ))
    (g : OmegaOne) : ∃ β, ∀ ξ, ∃ η < β, AgreeBelow (y η) (y ξ) g := by
  classical
  by_contra! h
  obtain ⟨D, hDy, hDc, hD⟩ := hS.exists_countable_adherent (range y) g
  choose! i hi using fun z (hz : z ∈ D) ↦ hDy hz
  obtain ⟨E, hEc, hE⟩ := hS.countable D hDc g
  let j (p : Branch) : OmegaOne :=
    if h : ∃ η, AgreeBelow p (y η) g then h.choose else g
  obtain ⟨β, -, hβ⟩ := exists_ge ((hDc.image i).union ((hEc.image Prod.snd).image j)) g
  obtain ⟨ξ, hξ⟩ := h β
  have hβξ : β ≤ ξ := not_lt.mp fun hlt ↦ hξ ξ hlt (.refl _ _)
  have hDξ (z) (hz : z ∈ D) : i z < β := hβ _ (.inl ⟨z, hz, rfl⟩)
  have hnot (z) (hz : z ∈ D) : ¬ AgreeBelow (y ξ) z g := fun h ↦
    hξ (i z) (hDξ z hz) (by rw [hi z hz]; exact h.symm)
  have hl : S.IsLimitAt D (y ξ) g := by
    rcases hD _ (mem_range_self ξ) with h | ⟨z, hz, h⟩
    · exact h
    · exact (hnot z hz h).elim
  have hcl : y ξ ∈ closure (X := S.Space) D := by
    refine mem_closure_of_isLimitAt (a := g) (hl.of_good hnot le_rfl fun b hb ↦
      hE b hb _ fun p hp _ hpy ↦ ?_)
    have hex : ∃ η, AgreeBelow p.2 (y η) g := ⟨ξ, hpy.mono hb⟩
    have hj : j p.2 = hex.choose := dite_eq_left hex
    have hjy : AgreeBelow p.2 (y (j p.2)) g := hj ▸ hex.choose_spec
    exact hξ _ (hβ _ (.inr ⟨p.2, ⟨p, hp, rfl⟩, rfl⟩)) (hjy.symm.trans (hpy.mono hb))
  refine hy ξ (closure_mono (fun z hz ↦ ?_) hcl)
  exact ⟨i z, (hDξ z hz).trans_le hβξ, hi z hz⟩

/-- Some countable restriction of a branch isolates it from the sequence. -/
private theorem isolated (hS : S.IsSplitting) (hy : ∀ ξ, y ξ ∉ closure (y '' Iio ξ))
    (r : Branch) : ∃ g, ∀ ξ, AgreeBelow r (y ξ) g → y ξ = r := by
  classical
  by_contra! h
  choose k hk hkr using h
  choose e he using fun ξ ↦ exists_forall_not_agreeBelow r (y ξ)
  choose s hs using exists_gt'
  obtain ⟨δ, ⟨ξ₀, hξ₀⟩, hδ, hg⟩ := hS.stationary y fun ξ ↦ max (k ξ) (max (e ξ) (s ξ))
  have hkδ (ξ) (h : ξ < δ) : k ξ < δ := (le_max_left _ _).trans_lt (hδ ξ h)
  have heδ (ξ) (h : ξ < δ) : e ξ < δ :=
    ((le_max_left _ _).trans (le_max_right _ _)).trans_lt (hδ ξ h)
  have hsδ (ξ) (h : ξ < δ) : s ξ < δ :=
    ((le_max_right _ _).trans (le_max_right _ _)).trans_lt (hδ ξ h)
  obtain ⟨a, haδ, ha⟩ := exists_ge ((countable_Iio δ).image e) δ
  have hr {η} (hη : η < δ) (h : AgreeBelow (y (k a)) (y η) δ) : y η = r := by
    by_contra hne
    exact he η (Ne.symm hne) (((hk a).mono haδ.le).trans h |>.mono (heδ η hη).le)
  have hka : δ ≤ k a := not_lt.mp fun hlt ↦ hkr a (hr hlt (.refl _ _))
  have hl : S.IsLimitAt (y '' Iio δ) (y (k a)) δ := by
    intro t ht
    obtain ⟨m, hm, hmt⟩ := exists_max hξ₀ ht
    refine ⟨y (k (s m)), ⟨_, hkδ _ (hsδ m hm), rfl⟩, fun h ↦ hkr _ (hr (hkδ _ (hsδ m hm)) h),
      fun b hb ↦ mem_nb_of_agree (a := s m) ?_ ((hmt b hb).trans_lt (hs m))⟩
    exact ((hk a).mono ((hsδ m hm).le.trans haδ.le)).symm.trans (hk (s m))
  refine hy (k a) (closure_mono (image_mono (Iio_subset_Iio hka)) ?_)
  refine hl.mem_closure ?_ le_rfl fun b hb ↦ hg b hb _
  rintro _ ⟨η, hη, rfl⟩ _ ⟨η', hη', rfl⟩ h h'
  exact (hr hη h).trans (hr hη' h').symm

/-- **Hereditary separability.** -/
theorem IsSplitting.exists_countable_dense (hS : S.IsSplitting) (Y : Set S.Space) :
    ∃ D ⊆ Y, D.Countable ∧ Y ⊆ closure D := by
  by_contra! h
  obtain ⟨y, hy⟩ := exists_sequence fun D hD hc ↦ not_subset.mp (h D hD hc)
  choose β hβ using few_restrictions hS hy
  choose g hg using isolated hS hy
  choose s hs using exists_gt'
  obtain ⟨δ, ⟨ξ₀, hξ₀⟩, hδ, hgood⟩ :=
    hS.stationary y fun ξ ↦ max (β ξ) (max (g (y ξ)) (s ξ))
  have hβδ (ξ) (h : ξ < δ) : β ξ < δ := (le_max_left _ _).trans_lt (hδ ξ h)
  have hgδ (ξ) (h : ξ < δ) : g (y ξ) < δ :=
    ((le_max_left _ _).trans (le_max_right _ _)).trans_lt (hδ ξ h)
  have hsδ (ξ) (h : ξ < δ) : s ξ < δ :=
    ((le_max_right _ _).trans (le_max_right _ _)).trans_lt (hδ ξ h)
  have hnot (z) (hz : z ∈ y '' Iio δ) : ¬ AgreeBelow (y δ) z δ := by
    obtain ⟨η, hη, rfl⟩ := hz
    exact fun h ↦ not_mem_image hy hη (hg (y η) δ (h.symm.mono (hgδ η hη).le)).symm
  have hl : S.IsLimitAt (y '' Iio δ) (y δ) δ := by
    intro t ht
    obtain ⟨m, hm, hmt⟩ := exists_max hξ₀ ht
    obtain ⟨η, hη, h⟩ := hβ (s m) δ
    have hz : y η ∈ y '' Iio δ := ⟨η, hη.trans (hβδ _ (hsδ m hm)), rfl⟩
    exact ⟨_, hz, hnot _ hz, fun b hb ↦
      mem_nb_of_agree h.symm ((hmt b hb).trans_lt (hs m))⟩
  exact hy δ (mem_closure_of_isLimitAt (hl.of_good hnot le_rfl fun b hb ↦ hgood b hb _))

theorem IsSplitting.hereditarilySeparableSpace (hS : S.IsSplitting) :
    HereditarilySeparableSpace S.Space := by
  refine ⟨fun Y ↦ ?_⟩
  obtain ⟨D, hDY, hDc, hD⟩ := hS.exists_countable_dense Y
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, fun y ↦ ?_⟩⟩
  rw [closure_subtype, Subtype.image_preimage_coe, inter_eq_right.mpr hDY]
  exact hD y.property

end TopologyByExample.SplittingCompacta.System
