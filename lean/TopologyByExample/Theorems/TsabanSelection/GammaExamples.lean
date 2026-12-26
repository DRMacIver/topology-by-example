/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.TowerScale
public import TopologyByExample.Theorems.TsabanSelection.SlalomScale

/-!
# Single and double γ-cover selections at 𝔱 and 𝔟

A tower yields a real γ-to-γ selection set of size 𝔱 in the case 𝔱 = 𝔟. The other
case follows from the critical cardinal. A slalom scale gives the two-choice variant
at size 𝔟 without a case distinction and has Hurewicz finite powers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.SelectionPrinciples

/-- The finite-union selection principle with a prescribed upper bound on the
number of sets selected in each round. Only covers without finite subcovers are tested. -/
@[expose] def UBounded {X : Type*} (k : ℕ → ℕ) (A B : Set (Set (Set X))) : Prop :=
  ∀ U : ℕ → Set (Set X), (∀ n, U n ∈ A) → (∀ n, NoFiniteSubcover (U n)) →
    ∃ F : ℕ → Finset (Set X), (∀ n, (F n : Set (Set X)) ⊆ U n) ∧
      (∀ n, (F n).card ≤ k n) ∧ range (fun n ↦ ⋃₀ (F n : Set (Set X))) ∈ B

/-- Forgetting the cardinal bounds leaves finite-union selection. -/
theorem UBounded.uFinite {X : Type*} {k : ℕ → ℕ} {A B : Set (Set (Set X))}
    (h : UBounded k A B) : UFinite A B := by
  intro U hu hn
  obtain ⟨F, hf, _, hc⟩ := h U hu hn
  exact ⟨F, hf, hc⟩

end TopologyByExample.SelectionPrinciples

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

private theorem gamma_array {A : Set (ℕ → Bool)}
    {U : ℕ → Set (Set (cantorReal '' A))} (hu : ∀ n, U n ∈ gammaCovers (cantorReal '' A)) :
    ∃ (V : ℕ → ℕ → Set (cantorReal '' A)) (G : ℕ → ℕ → Set (ℕ → Bool)),
      (∀ n i, V n i ∈ U n) ∧ (∀ n i, IsOpen (G n i)) ∧
      (∀ x ∈ A, ∀ n, ∀ᶠ i in atTop, x ∈ G n i) ∧
      ∀ x (hx : x ∈ A) n i,
        x ∈ G n i ↔ (⟨cantorReal x, mem_image_of_mem cantorReal hx⟩ : cantorReal '' A) ∈ V n i := by
  choose V hv hi using fun n ↦ (hu n).2.exists_injective_sequence
  choose W hw he using fun n i ↦ isOpen_induced_iff.mp ((hu n).1.isOpen _ (hv n i))
  let G (n i) := cantorReal ⁻¹' W n i
  have hG (x) (hx : x ∈ A) (n i : ℕ) :
      x ∈ G n i ↔ (⟨cantorReal x, mem_image_of_mem cantorReal hx⟩ : cantorReal '' A) ∈ V n i := by
    rw [← he]
    rfl
  refine ⟨V, G, hv, fun n i ↦ (hw n i).preimage isEmbedding_cantorReal.continuous,
    fun x hx n ↦ ?_, hG⟩
  exact ((hu n).2.eventually_mem_of_injective (hv n) (hi n) _).mono fun i ↦
    (hG x hx n i).mpr

/-- Indexed γ selections pass to ordinary γ selections on the real copy. -/
theorem sOne_gamma_gamma_real {A : Set (ℕ → Bool)} (h : IsEventualSelectionSet A) :
    SOne (gammaCovers (cantorReal '' A)) (gammaCovers (cantorReal '' A)) := by
  intro U hu
  obtain ⟨V, G, hv, ho, he, hg⟩ := gamma_array hu
  obtain ⟨p, hp⟩ := h G ho he
  refine ⟨fun n ↦ V n (p n), fun n ↦ hv n _, range_mem_gammaCovers_of_eventually _
    (fun n ↦ (hu n).1.isOpen _ (hv n _)) (fun n hn ↦ (hu n).1.not_univ (hn ▸ hv n _)) ?_⟩
  rintro ⟨_, x, hx, rfl⟩
  exact (hp x hx).mono fun n ↦ (hg x hx n (p n)).mp

/-- There is a real set of size 𝔱 satisfying single γ-to-γ selection. -/
theorem exists_real_sOne_gamma_gamma_cardinal_tower :
    ∃ A : Set ℝ, #A = towerNumber ∧ SOne (gammaCovers A) (gammaCovers A) := by
  rcases towerNumber_le_boundingNumber.eq_or_lt with ht | ht
  · obtain ⟨f, hf, hu, hd⟩ := exists_unbounded_tower ht
    exact ⟨cantorReal '' withFiniteSupport f, (mk_image_eq isEmbedding_cantorReal.injective).trans
      ((cardinal_withFiniteSupport_of_unbounded hf hu).trans ht.symm),
      sOne_gamma_gamma_real (eventual_selection_of_tower hf hu fun a b h ↦ (hd a b h).1)⟩
  · have hle : #towerLength.ToType ≤ #ℝ := by
      rw [mk_toType_towerLength, mk_real]
      exact TopologyByExample.towerNumber_le_continuum
    obtain ⟨e⟩ := hle
    have hc := (mk_range_eq e e.injective).trans mk_toType_towerLength
    exact ⟨range e, hc, sOne_gamma_gamma_of_cardinal_lt_boundingNumber (hc.trans_lt ht)⟩

/-- Two choices from each open γ-cover without a finite subcover give a γ-cover
of unions on the real copy of a slalom scale with finite supports. -/
theorem uTwo_real_of_slaloms {f : BoundingIndex → ℕ → ℕ} (hf : ∀ a, StrictMono (f a))
    (hu : IsUnbounded (range f)) (hs : ∀ a b, a < b → Slaloms (f b) (f a)) :
    UBounded (fun _ ↦ 2) (gammaCovers (realScaleSet f)) (gammaCovers (realScaleSet f)) := by
  classical
  intro U hU hn
  obtain ⟨V, G, hv, ho, he, hg⟩ := gamma_array hU
  obtain ⟨p, q, _, h⟩ := pair_selection_of_slaloms hf hu hs ho he
  let F (n) : Finset (Set (realScaleSet f)) := {V n (p n), V n (q n)}
  have hF (n) : (F n : Set (Set (realScaleSet f))) ⊆ U n := by
    intro W hw
    rcases Finset.mem_insert.mp hw with rfl | hW
    · exact hv _ _
    · exact (Finset.mem_singleton.mp hW).symm ▸ hv _ _
  refine ⟨F, hF, fun n ↦ Finset.card_le_two,
    gammaCovers_of_eventual_finite_selections (fun n ↦ (hU n).1) hn F hF ?_⟩
  rintro ⟨_, x, hx, rfl⟩
  filter_upwards [h x hx] with n hn'
  rcases hn' with hl | hr
  · exact ⟨_, Finset.mem_insert_self _ _, (hg x hx n _).mp hl⟩
  · exact ⟨_, Finset.mem_insert_of_mem (Finset.mem_singleton_self _), (hg x hx n _).mp hr⟩

/-- There is a real set of size 𝔟 with two-choice γ selections, all finite powers
Hurewicz and no nonempty perfect subset. -/
theorem exists_real_uTwo_gamma_gamma_cardinal_bounding :
    ∃ A : Set ℝ, #A = boundingNumber ∧
      UBounded (fun _ ↦ 2) (gammaCovers A) (gammaCovers A) ∧
      (∀ n : ℕ, Hurewicz (Fin n → A)) ∧ ¬SigmaCompactSpace A ∧
      ∀ P : Set ℝ, Perfect P → P ⊆ A → P = ∅ := by
  obtain ⟨f, hf, hi, hu, hs⟩ := exists_slalom_scale
  exact ⟨realScaleSet f, cardinal_realScaleSet f hf hi, uTwo_real_of_slaloms hf hu hs,
    hurewicz_realScaleSet_finite_power f hf hi hu,
    not_sigmaCompactSpace_realScaleSet f hf hi hu,
    fun _ hP hPA ↦ no_perfect_subset_realScaleSet f hf hi hu hP hPA⟩

end TopologyByExample.ScaleSets
