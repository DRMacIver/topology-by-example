/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Image
public import Mathlib.Data.Nat.Find

/-!
# Selections on an `(n + 1)`-element set: the combinatorial core

Let `S` be a finite set with `n + 1` elements and let `sel` choose a point of every nonempty
subset of `S` with at most `n` elements. A *contraction* of `S` is a map `ρ` which sends `S` onto
at most `n` points and is compatible with `sel`: if two such subsets `A` and `B` have the same
image under `ρ`, then so do `sel A` and `sel B`. A contraction induces a selection on the
subsets of `ρ '' S`, and its *targets* are the points `z ∈ S` with `ρ z` equal to the value of
this induced selection at the whole of `ρ '' S`.

The main result, `exists_adm`, says that some point of `S` is a target of every contraction.
The proof shows that the target sets of two contractions are nested (`target_nested`), first
showing that they meet (`exists_common`). Then the smallest target set lies inside all of them.

The topological application (in `TbeOp2893.lean`) uses `pick`: the chosen point is a common
target, and the choice is transported along bijections compatible with `sel` (`pick_map`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2893

variable {α : Type*} [DecidableEq α]

/-- `ρ` is a *contraction* of `S` for `sel`: it sends `S` onto at most `n` points and the images
under `ρ` of the selected points depend only on the images of the subsets. -/
def IsContraction (sel : Finset α → α) (n : ℕ) (S : Finset α) (ρ : α → α) : Prop :=
  (S.image ρ).card ≤ n ∧ ∀ A ⊆ S, ∀ B ⊆ S, A.Nonempty → B.Nonempty → A.card ≤ n → B.card ≤ n →
    A.image ρ = B.image ρ → ρ (sel A) = ρ (sel B)

/-- `z` is a *target* of `ρ`: a point of `S` whose image is the image of `sel A` for every
`A ⊆ S` with at most `n` points and with the same image as `S`. -/
def IsTarget (sel : Finset α → α) (n : ℕ) (S : Finset α) (ρ : α → α) (z : α) : Prop :=
  z ∈ S ∧ ∀ A ⊆ S, A.card ≤ n → A.image ρ = S.image ρ → ρ z = ρ (sel A)

open scoped Classical in
/-- The points of `S` that are targets of every contraction. -/
def adm (sel : Finset α → α) (n : ℕ) (S : Finset α) : Finset α :=
  S.filter fun z => ∀ ρ, IsContraction sel n S ρ → IsTarget sel n S ρ z

theorem mem_adm {sel : Finset α → α} {n : ℕ} {S : Finset α} {z : α} :
    z ∈ adm sel n S ↔ z ∈ S ∧ ∀ ρ, IsContraction sel n S ρ → IsTarget sel n S ρ z := by
  classical
  unfold adm; exact mem_filter

theorem adm_subset (sel : Finset α → α) (n : ℕ) (S : Finset α) : adm sel n S ⊆ S :=
  fun _ hz => (mem_adm.1 hz).1

/-- Removing a point that shares its image with another point does not change the image. -/
theorem image_erase_eq {S : Finset α} {ρ : α → α} {g g' : α} (hg' : g' ∈ S) (hne : g' ≠ g)
    (hρ : ρ g' = ρ g) : (S.erase g).image ρ = S.image ρ := by
  apply Subset.antisymm (image_subset_image (erase_subset _ _))
  intro v hv
  obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
  by_cases hwg : w = g
  · subst hwg
    exact mem_image.2 ⟨g', mem_erase.2 ⟨hne, hg'⟩, hρ⟩
  · exact mem_image.2 ⟨w, mem_erase.2 ⟨hwg, hw⟩, rfl⟩

/-- A subset with the same nonempty image as `S` is nonempty. -/
theorem nonempty_of_image_eq {S A : Finset α} {ρ : α → α} (hS : S.Nonempty)
    (h : A.image ρ = S.image ρ) : A.Nonempty := by
  rw [← image_nonempty (f := ρ), h]
  exact hS.image ρ

variable {sel : Finset α → α} {n : ℕ} {S : Finset α}

/-- A target stays a target when replaced by a point of `S` with the same image. -/
theorem IsTarget.of_eq {ρ : α → α} {y z : α} (hy : IsTarget sel n S ρ y) (hz : z ∈ S)
    (h : ρ z = ρ y) : IsTarget sel n S ρ z :=
  ⟨hz, fun A hA hc hi => h.trans (hy.2 A hA hc hi)⟩

/-- A map that is not injective on `S` has two points of `S` with the same image. -/
theorem exists_pair (hS : S.card = n + 1) {ρ : α → α} (h : (S.image ρ).card ≤ n) :
    ∃ s₁ ∈ S, ∃ s₂ ∈ S, s₁ ≠ s₂ ∧ ρ s₁ = ρ s₂ :=
  exists_ne_map_eq_of_card_lt_of_maps_to (t := S.image ρ) (by omega)
    fun a ha => mem_image_of_mem ρ ha

/-- The target sets of two contractions meet. -/
theorem exists_common (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {ρ₁ ρ₂ : α → α}
    (h₁ : IsContraction sel n S ρ₁) (h₂ : IsContraction sel n S ρ₂) {x y : α}
    (hx : IsTarget sel n S ρ₁ x) (hy : IsTarget sel n S ρ₂ y) :
    ∃ z ∈ S, ρ₁ z = ρ₁ x ∧ ρ₂ z = ρ₂ y := by
  by_contra hne
  push Not at hne
  have hSne : S.Nonempty := card_pos.1 (by omega)
  -- no subset of size at most `n` covers both images
  have key : ∀ A ⊆ S, A.card ≤ n → A.image ρ₁ = S.image ρ₁ → A.image ρ₂ = S.image ρ₂ →
      False := by
    intro A hA hc h1 h2
    have hAne := nonempty_of_image_eq hSne h1
    have hm := hsel A hA hAne hc
    exact hne _ (hA hm) (hx.2 A hA hc h1).symm (hy.2 A hA hc h2).symm
  -- no point has both a `ρ₁`-partner and a `ρ₂`-partner
  have lonely : ∀ c ∈ S, ∀ b ∈ S, b ≠ c → ρ₁ b = ρ₁ c → ∀ a ∈ S, a ≠ c → ρ₂ a = ρ₂ c →
      False := by
    intro c hc b hb hbc hb1 a ha hac ha2
    refine key (S.erase c) (erase_subset _ _) ?_ (image_erase_eq hb hbc hb1)
      (image_erase_eq ha hac ha2)
    rw [card_erase_of_mem hc]; omega
  obtain ⟨s₁, hs₁, s₂, hs₂, hs, hs12⟩ := exists_pair hS h₁.1
  obtain ⟨r₁, hr₁, r₂, hr₂, hr, hr12⟩ := exists_pair hS h₂.1
  have hsr : s₁ ≠ r₁ := by
    rintro rfl
    exact lonely s₁ hs₁ s₂ hs₂ (Ne.symm hs) hs12.symm r₂ hr₂ (Ne.symm hr) hr12.symm
  have hs2r : s₂ ≠ r₁ := by
    rintro rfl
    exact lonely s₂ hs₂ s₁ hs₁ hs hs12 r₂ hr₂ (Ne.symm hr) hr12.symm
  have hr2s : r₂ ≠ s₁ := by
    rintro rfl
    exact lonely r₂ hr₂ s₂ hs₂ (Ne.symm hs) hs12.symm r₁ hr₁ hr hr12
  -- the three selected points
  have hA₁ : (S.erase s₁).image ρ₁ = S.image ρ₁ := image_erase_eq hs₂ (Ne.symm hs) hs12.symm
  have hB₂ : (S.erase r₁).image ρ₂ = S.image ρ₂ := image_erase_eq hr₂ (Ne.symm hr) hr12.symm
  have hcA : (S.erase s₁).card ≤ n := by rw [card_erase_of_mem hs₁]; omega
  have hcB : (S.erase r₁).card ≤ n := by rw [card_erase_of_mem hr₁]; omega
  set a := sel (S.erase s₁) with ha_def
  set b := sel (S.erase r₁) with hb_def
  have ha1 : ρ₁ a = ρ₁ x := (hx.2 _ (erase_subset _ _) hcA hA₁).symm
  have hb2 : ρ₂ b = ρ₂ y := (hy.2 _ (erase_subset _ _) hcB hB₂).symm
  have haS : a ∈ S := erase_subset _ _
    (hsel _ (erase_subset _ _) (nonempty_of_image_eq hSne hA₁) hcA)
  have hbS : b ∈ S := erase_subset _ _
    (hsel _ (erase_subset _ _) (nonempty_of_image_eq hSne hB₂) hcB)
  set C := (S.erase s₁).erase r₁ with hC_def
  have hCS : C ⊆ S := (erase_subset _ _).trans (erase_subset _ _)
  have hs₂C : s₂ ∈ C := mem_erase.2 ⟨hs2r, mem_erase.2 ⟨Ne.symm hs, hs₂⟩⟩
  have hCne : C.Nonempty := ⟨s₂, hs₂C⟩
  have hcC : C.card ≤ n := (card_le_card (erase_subset _ _)).trans hcA
  have hC1 : C.image ρ₁ = (S.erase r₁).image ρ₁ := by
    rw [hC_def, erase_right_comm]
    exact image_erase_eq (mem_erase.2 ⟨hs2r, hs₂⟩) (Ne.symm hs) hs12.symm
  have hC2 : C.image ρ₂ = (S.erase s₁).image ρ₂ :=
    image_erase_eq (mem_erase.2 ⟨hr2s, hr₂⟩) (Ne.symm hr) hr12.symm
  have hc1 : ρ₁ (sel C) = ρ₁ b :=
    h₁.2 C hCS _ (erase_subset _ _) hCne (nonempty_of_image_eq hSne hB₂) hcC hcB hC1
  have hc2 : ρ₂ (sel C) = ρ₂ a :=
    h₂.2 C hCS _ (erase_subset _ _) hCne (nonempty_of_image_eq hSne hA₁) hcC hcA hC2
  have hcS : sel C ∈ S := hCS (hsel C hCS hCne hcC)
  have hac : a ≠ sel C := by
    intro h
    exact hne b hbS (by rw [← hc1, ← h, ha1]) hb2
  have hbc : b ≠ sel C := by
    intro h
    exact hne a haS ha1 (by rw [← hc2, ← h, hb2])
  exact lonely _ hcS b hbS hbc hc1.symm a haS hac hc2.symm

/-- The target sets of two contractions are nested. -/
theorem target_nested (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {ρ₁ ρ₂ : α → α}
    (h₁ : IsContraction sel n S ρ₁) (h₂ : IsContraction sel n S ρ₂) :
    (∀ z, IsTarget sel n S ρ₁ z → IsTarget sel n S ρ₂ z) ∨
      (∀ z, IsTarget sel n S ρ₂ z → IsTarget sel n S ρ₁ z) := by
  by_contra hne
  push Not at hne
  obtain ⟨⟨x, hx1, hx2⟩, ⟨y, hy2, hy1⟩⟩ := hne
  have hxy2 : ρ₂ x ≠ ρ₂ y := fun h => hx2 (hy2.of_eq hx1.1 h)
  have hyx1 : ρ₁ y ≠ ρ₁ x := fun h => hy1 (hx1.of_eq hy2.1 h)
  obtain ⟨z₀, hz₀, hz₁, hz₂⟩ := exists_common hS hsel h₁ h₂ hx1 hy2
  classical
  set A := S.filter fun z => ¬(ρ₁ z = ρ₁ x ∧ ρ₂ z = ρ₂ y) with hA_def
  have hAS : A ⊆ S := filter_subset _ _
  have hxA : x ∈ A := mem_filter.2 ⟨hx1.1, fun h => hxy2 h.2⟩
  have hyA : y ∈ A := mem_filter.2 ⟨hy2.1, fun h => hyx1 h.1⟩
  have hcA : A.card ≤ n := by
    have : A.card < S.card :=
      card_lt_card (filter_ssubset.2 ⟨z₀, hz₀, fun h => h ⟨hz₁, hz₂⟩⟩)
    omega
  have hA1 : A.image ρ₁ = S.image ρ₁ := by
    apply Subset.antisymm (image_subset_image hAS)
    intro v hv
    obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
    by_cases hp : ρ₁ w = ρ₁ x ∧ ρ₂ w = ρ₂ y
    · exact mem_image.2 ⟨x, hxA, hp.1.symm⟩
    · exact mem_image.2 ⟨w, mem_filter.2 ⟨hw, hp⟩, rfl⟩
  have hA2 : A.image ρ₂ = S.image ρ₂ := by
    apply Subset.antisymm (image_subset_image hAS)
    intro v hv
    obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
    by_cases hp : ρ₁ w = ρ₁ x ∧ ρ₂ w = ρ₂ y
    · exact mem_image.2 ⟨y, hyA, hp.2.symm⟩
    · exact mem_image.2 ⟨w, mem_filter.2 ⟨hw, hp⟩, rfl⟩
  have hm := hsel A hAS ⟨x, hxA⟩ hcA
  exact (mem_filter.1 hm).2 ⟨(hx1.2 A hAS hcA hA1).symm, (hy2.2 A hAS hcA hA2).symm⟩

/-- A subset of `S` with the same image as `S` and with at most as many points as the image. -/
theorem exists_transversal (S : Finset α) (ρ : α → α) :
    ∃ A ⊆ S, A.image ρ = S.image ρ ∧ A.card ≤ (S.image ρ).card := by
  classical
  have hch : ∀ v ∈ S.image ρ, ∃ w ∈ S, ρ w = v := fun v hv => mem_image.1 hv
  choose! c hcS hcρ using hch
  refine ⟨(S.image ρ).image c, ?_, ?_, card_image_le⟩
  · intro w hw
    obtain ⟨v, hv, rfl⟩ := mem_image.1 hw
    exact hcS v hv
  · rw [image_image]
    apply Subset.antisymm
    · intro v hv
      obtain ⟨u, hu, rfl⟩ := mem_image.1 hv
      simpa [Function.comp, hcρ u hu] using hu
    · intro v hv
      exact mem_image.2 ⟨v, hv, hcρ v hv⟩

/-- Every contraction has a target. -/
theorem exists_target (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {ρ : α → α}
    (h : IsContraction sel n S ρ) : ∃ z, IsTarget sel n S ρ z := by
  have hSne : S.Nonempty := card_pos.1 (by omega)
  obtain ⟨A, hAS, hAi, hAc⟩ := exists_transversal S ρ
  have hAne := nonempty_of_image_eq hSne hAi
  have hAc' : A.card ≤ n := hAc.trans h.1
  refine ⟨sel A, hAS (hsel A hAS hAne hAc'), fun B hBS hBc hBi => ?_⟩
  exact h.2 A hAS B hBS hAne (nonempty_of_image_eq hSne hBi) hAc' hBc (hAi.trans hBi.symm)

/-- Some point of `S` is a target of every contraction. -/
theorem exists_adm (hn : 1 ≤ n) (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) : (adm sel n S).Nonempty := by
  classical
  have hSne : S.Nonempty := card_pos.1 (by omega)
  obtain ⟨x₀, hx₀⟩ := hSne
  let tgt : (α → α) → Finset α := fun ρ => S.filter (IsTarget sel n S ρ)
  have hP : ∃ k, ∃ ρ, IsContraction sel n S ρ ∧ (tgt ρ).card = k := by
    refine ⟨_, fun _ => x₀, ⟨?_, fun A _ B _ hA hB _ _ _ => rfl⟩, rfl⟩
    calc (S.image fun _ => x₀).card ≤ ({x₀} : Finset α).card :=
          card_le_card fun v hv => by
            obtain ⟨w, -, rfl⟩ := mem_image.1 hv; exact mem_singleton_self _
      _ ≤ n := by simpa using hn
  obtain ⟨ρ₀, hρ₀, hk⟩ := Nat.find_spec hP
  obtain ⟨z, hz⟩ := exists_target hS hsel hρ₀
  refine ⟨z, mem_adm.2 ⟨hz.1, fun ρ hρ => ?_⟩⟩
  rcases target_nested hS hsel hρ₀ hρ with h | h
  · exact h z hz
  · have hsub : tgt ρ ⊆ tgt ρ₀ := fun w hw =>
      mem_filter.2 ⟨(mem_filter.1 hw).1, h w (mem_filter.1 hw).2⟩
    have hle : (tgt ρ₀).card ≤ (tgt ρ).card := hk ▸ Nat.find_min' hP ⟨ρ, hρ, rfl⟩
    have heq := eq_of_subset_of_card_le hsub hle
    have hz' : z ∈ tgt ρ₀ := mem_filter.2 ⟨hz.1, hz⟩
    rw [← heq] at hz'
    exact (mem_filter.1 hz').2

/-- Transport of common targets along a bijection `S' → S` compatible with `sel`. -/
theorem map_mem_adm {S' : Finset α} {ρ : α → α} (hinj : Set.InjOn ρ S')
    (himg : S'.image ρ = S)
    (hhom : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → ρ (sel A) = sel (A.image ρ)) {z : α}
    (hz : z ∈ adm sel n S') : ρ z ∈ adm sel n S := by
  classical
  obtain ⟨hzS', hz⟩ := mem_adm.1 hz
  have hzS : ρ z ∈ S := himg ▸ mem_image_of_mem ρ hzS'
  refine mem_adm.2 ⟨hzS, fun κ hκ => ⟨hzS, ?_⟩⟩
  have himg' : ∀ A' ⊆ S', A'.image ρ ⊆ S := fun A' hA' => himg ▸ image_subset_image hA'
  have hcomp : IsContraction sel n S' (κ ∘ ρ) := by
    refine ⟨by rw [← image_image, himg]; exact hκ.1, ?_⟩
    intro A' hA' B' hB' hA'ne hB'ne hA'c hB'c hi
    rw [← image_image, ← image_image (s := B')] at hi
    have := hκ.2 _ (himg' A' hA') _ (himg' B' hB') (hA'ne.image ρ) (hB'ne.image ρ)
      (card_image_le.trans hA'c) (card_image_le.trans hB'c) hi
    simp only [Function.comp, hhom A' hA' hA'ne hA'c, hhom B' hB' hB'ne hB'c]
    exact this
  intro A hAS hAc hAi
  set A' := S'.filter fun w => ρ w ∈ A with hA'_def
  have hA'S : A' ⊆ S' := filter_subset _ _
  have hA'i : A'.image ρ = A := by
    apply Subset.antisymm
    · intro v hv
      obtain ⟨w, hw, rfl⟩ := mem_image.1 hv
      exact (mem_filter.1 hw).2
    · intro v hv
      have : v ∈ S'.image ρ := himg ▸ hAS hv
      obtain ⟨w, hw, rfl⟩ := mem_image.1 this
      exact mem_image.2 ⟨w, mem_filter.2 ⟨hw, hv⟩, rfl⟩
  have hA'c : A'.card ≤ n := by
    rw [← card_image_of_injOn (hinj.mono (coe_subset.2 hA'S)), hA'i]; exact hAc
  have hSne : S.Nonempty := ⟨_, hzS⟩
  have hAne : A.Nonempty := nonempty_of_image_eq hSne hAi
  have hA'ne : A'.Nonempty := by
    rw [← image_nonempty (f := ρ), hA'i]; exact hAne
  have hA'i' : A'.image (κ ∘ ρ) = S'.image (κ ∘ ρ) := by
    rw [← image_image, ← image_image, hA'i, himg, hAi]
  have := (hz _ hcomp).2 A' hA'S hA'c hA'i'
  simp only [Function.comp] at this
  rw [this, hhom A' hA'S hA'ne hA'c, hA'i]

/-- The common targets correspond under a bijection `S' → S` compatible with `sel`. -/
theorem image_adm {S' : Finset α} {ρ : α → α} (hinj : Set.InjOn ρ S')
    (himg : S'.image ρ = S)
    (hhom : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → ρ (sel A) = sel (A.image ρ))
    (hsel : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → sel A ∈ A) :
    (adm sel n S').image ρ = adm sel n S := by
  classical
  apply Subset.antisymm
  · intro v hv
    obtain ⟨z, hz, rfl⟩ := mem_image.1 hv
    exact map_mem_adm hinj himg hhom hz
  · -- the inverse bijection
    intro v₀ hv₀
    have : Nonempty α := ⟨v₀⟩
    set σ := Function.invFunOn ρ (S' : Set α) with hσ
    have hmapsS : ∀ v ∈ S, σ v ∈ S' ∧ ρ (σ v) = v := by
      intro v hv
      have : v ∈ ρ '' (S' : Set α) := by
        rw [← coe_image, himg]; exact hv
      exact ⟨Function.invFunOn_mem this, Function.invFunOn_eq this⟩
    have hσρ : ∀ w ∈ S', σ (ρ w) = w := fun w hw => hinj.leftInvOn_invFunOn hw
    have hinjσ : Set.InjOn σ S := fun v hv w hw h => by
      rw [← (hmapsS v hv).2, ← (hmapsS w hw).2, h]
    have himgσ : S.image σ = S' := by
      apply Subset.antisymm
      · intro w hw
        obtain ⟨v, hv, rfl⟩ := mem_image.1 hw
        exact (hmapsS v hv).1
      · intro w hw
        exact mem_image.2 ⟨ρ w, himg ▸ mem_image_of_mem ρ hw, hσρ w hw⟩
    have hσS' : ∀ A ⊆ S, A.image σ ⊆ S' := fun A hA => himgσ ▸ image_subset_image hA
    have hρσ : ∀ A ⊆ S, (A.image σ).image ρ = A := by
      intro A hA
      rw [image_image]
      conv_rhs => rw [← image_id (s := A)]
      exact image_congr fun v hv => (hmapsS v (hA hv)).2
    have hhomσ : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → σ (sel A) = sel (A.image σ) := by
      intro A hA hAne hAc
      have h1 := hhom (A.image σ) (hσS' A hA) (hAne.image σ) (card_image_le.trans hAc)
      rw [hρσ A hA] at h1
      rw [← h1, hσρ _ (hσS' A hA (hsel _ (hσS' A hA) (hAne.image σ)
        (card_image_le.trans hAc)))]
    have hvS := adm_subset sel n S hv₀
    exact mem_image.2 ⟨σ v₀, map_mem_adm hinjσ himgσ hhomσ hv₀, (hmapsS v₀ hvS).2⟩

/-- The point chosen in `S`: the default `d` when every point of `S` is a common target,
and otherwise `sel` of the common targets. -/
def pick (sel : Finset α → α) (n : ℕ) (S : Finset α) (d : α) : α :=
  if adm sel n S = S then d else sel (adm sel n S)

/-- The chosen point is a common target. -/
theorem pick_mem_adm (hn : 1 ≤ n) (hS : S.card = n + 1)
    (hsel : ∀ A ⊆ S, A.Nonempty → A.card ≤ n → sel A ∈ A) {d : α} (hd : d ∈ S) :
    pick sel n S d ∈ adm sel n S := by
  unfold pick
  split_ifs with h
  · rw [h]; exact hd
  · have hsub : adm sel n S ⊂ S := ssubset_of_subset_of_ne (adm_subset _ _ _) h
    have hc := card_lt_card hsub
    exact hsel _ (adm_subset _ _ _) (exists_adm hn hS hsel) (by omega)

/-- The choice is transported along a bijection `S' → S` compatible with `sel`. -/
theorem pick_map (hn : 1 ≤ n) {S' : Finset α} {ρ : α → α} (hS' : S'.card = n + 1)
    (hinj : Set.InjOn ρ S') (himg : S'.image ρ = S)
    (hhom : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → ρ (sel A) = sel (A.image ρ))
    (hsel : ∀ A ⊆ S', A.Nonempty → A.card ≤ n → sel A ∈ A) (d : α) :
    ρ (pick sel n S' d) = pick sel n S (ρ d) := by
  have hadm := image_adm hinj himg hhom hsel
  have hiff : adm sel n S' = S' ↔ adm sel n S = S := by
    constructor
    · intro h; rw [← hadm, h, himg]
    · intro h
      apply eq_of_subset_of_card_le (adm_subset _ _ _)
      rw [← card_image_of_injOn (hinj.mono (coe_subset.2 (adm_subset _ _ _))), hadm, h,
        ← himg]
      exact (card_image_of_injOn hinj).ge
  unfold pick
  split_ifs with h h'
  · rfl
  · exact absurd (hiff.1 h) h'
  · exact absurd (hiff.2 ‹adm sel n S = S›) h
  · have hsub : adm sel n S' ⊂ S' := ssubset_of_subset_of_ne (adm_subset _ _ _) h
    have hc := card_lt_card hsub
    have hne : (adm sel n S').Nonempty := exists_adm hn hS' hsel
    rw [hhom _ (adm_subset _ _ _) hne (by omega), hadm]

end TopologyByExample.OpenProblems.Solutions.TbeOp2893
