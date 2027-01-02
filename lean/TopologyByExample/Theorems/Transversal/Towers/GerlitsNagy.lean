/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Towers.Selection

/-!
# The Gerlits–Nagy property of generalized towers with finite supports

In each open ω-cover choose a sequence eventually covering the finite
supports, all earlier exceptions and all but countably many tower labels.
The diagonal theorem then supplies one choice in each cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.Alpha.GeneralizedTower

open ScaleSets SelectionPrinciples

variable {X : Set (ℕ → ℕ)}

/-- The subspace of Cantor space covered at every stage. -/
private noncomputable abbrev labels (X : Set (ℕ → ℕ)) := ScaleSets.finiteSupport ∪ rangeCode '' X

/-- The countable families of tower labels to cover explicitly at later stages. -/
private abbrev Exceptions (X : Set (ℕ → ℕ)) :=
  {A : Set (ℕ → Bool) // A.Countable ∧ A ⊆ rangeCode '' X}

/-- Choose a sequence from the cover eventually containing each finite support
and each label in the current countable family. -/
private theorem cover_sequence {𝒰 : Set (Set (labels X))}
    (hu : 𝒰 ∈ omegaCovers (labels X)) (A : Exceptions X) :
    ∃ U : ℕ → Set (ℕ → Bool), (∀ i, IsOpen (U i)) ∧
      (∀ i, (Subtype.val : labels X → ℕ → Bool) ⁻¹' U i ∈ 𝒰) ∧
      ∀ x ∈ ScaleSets.finiteSupport ∪ A.val, ∀ᶠ i in atTop, x ∈ U i := by
  classical
  have hz : (fun _ : ℕ ↦ false) ∈ ScaleSets.finiteSupport :=
    finite_empty.subset fun _ h ↦ (Bool.false_ne_true h).elim
  obtain ⟨z, he⟩ := (countable_finiteSupport.union A.property.1).exists_eq_range
    ⟨_, .inl hz⟩
  have hs : range z ⊆ labels X :=
    he.symm.subset.trans (union_subset_union Subset.rfl A.property.2)
  let u (i : ℕ) : labels X := ⟨z i, hs (mem_range_self i)⟩
  choose V hv hc using fun i ↦ hu.2.finite_subset ((Finset.range i).image u)
  choose U ho hU using fun i ↦ isOpen_induced_iff.mp (hu.1.isOpen _ (hv i))
  refine ⟨U, ho, fun i ↦ (hU i).symm ▸ hv i, ?_⟩
  rw [he]
  rintro _ ⟨j, rfl⟩
  filter_upwards [eventually_gt_atTop j] with i hi
  exact (hU i).symm.subset (hc i (Finset.mem_image_of_mem u (Finset.mem_range.mpr hi)))

/-- Thin the sequence to obtain eventual membership also for all labels
outside an enlarged countable family. -/
private theorem cover_row (h : GeneralizedTower X) {𝒰 : Set (Set (labels X))}
    (hu : 𝒰 ∈ omegaCovers (labels X)) (A : Exceptions X) :
    ∃ (V : ℕ → Set (ℕ → Bool)) (B : Exceptions X), A.val ⊆ B.val ∧
      (∀ i, IsOpen (V i)) ∧ (∀ i, (Subtype.val : labels X → ℕ → Bool) ⁻¹' V i ∈ 𝒰) ∧
      (∀ x ∈ ScaleSets.finiteSupport, ∀ᶠ i in atTop, x ∈ V i) ∧
      ∀ x ∈ rangeCode '' X, x ∈ A.val ∨ x ∉ B.val → ∀ᶠ i in atTop, x ∈ V i := by
  obtain ⟨U, ho, hm, he⟩ := cover_sequence hu A
  choose P hp g _ hg using fun k ↦ exists_capture ho (fun x hx ↦ he x (.inl hx)) k k
  obtain ⟨K, hk, E, hc, hs, hgap⟩ := h.common_gaps g
  choose k hK hkn using hk.exists_gt
  have ht : Tendsto k atTop atTop := tendsto_atTop_mono (fun n ↦ (hkn n).le) tendsto_id
  have ht' : Tendsto (fun n ↦ P (k n)) atTop atTop :=
    tendsto_atTop_mono (fun n ↦ hp (k n)) ht
  refine ⟨fun n ↦ U (P (k n)), ⟨A.val ∪ E, A.property.1.union hc,
    union_subset A.property.2 hs⟩, subset_union_left, fun _ ↦ ho _, fun _ ↦ hm _,
    fun x hx ↦ ht'.eventually (he x (.inl hx)), ?_⟩
  rintro x hx (ha | hn)
  · exact ht'.eventually (he x (.inr ha))
  filter_upwards [ht.eventually (hgap x (.inr hx) (fun h' ↦ hn (.inr h')))] with n hg'
  exact hg _ _ (hg' (hK n))

/-- The codes of an ℵ₁-generalized tower together with the finite supports
satisfy single selection from open ω-covers to open γ-covers. -/
theorem gerlitsNagy (h : GeneralizedTower X) :
    GerlitsNagy (ScaleSets.finiteSupport ∪ rangeCode '' X : Set (ℕ → Bool)) := by
  intro 𝒰 hu
  choose V B hs ho hm hf hg using fun n ↦ cover_row h (hu n)
  let A : ℕ → Exceptions X := Nat.rec ⟨∅, countable_empty, empty_subset _⟩ B
  have hA : Monotone (fun n ↦ (A n).val) := monotone_nat_of_le_succ fun n ↦ hs n (A n)
  let U (n : ℕ) := V n (A n)
  have he (x) (hx : x ∈ rangeCode '' X) :
      ∀ᶠ n in atTop, ∀ᶠ i in atTop, x ∈ U n i := by
    by_cases ha : ∃ j, x ∈ (A j).val
    · obtain ⟨j, hj⟩ := ha
      filter_upwards [eventually_ge_atTop j] with n hn
      exact hg n (A n) x hx (.inl (hA hn hj))
    exact Eventually.of_forall fun n ↦ hg n (A n) x hx (.inr fun hn ↦ ha ⟨n + 1, hn⟩)
  obtain ⟨p, hp⟩ := h.diagonal (U := U) (fun n ↦ ho n (A n))
    (fun x hx n ↦ hf n (A n) x hx) he
  let W (n : ℕ) := (Subtype.val : labels X → ℕ → Bool) ⁻¹' U n (p n)
  have hw (n) : W n ∈ 𝒰 n := hm n (A n) (p n)
  exact ⟨W, hw, range_mem_gammaCovers_of_eventually W (fun n ↦ (hu n).1.isOpen _ (hw n))
    (fun n hn ↦ (hu n).1.not_univ (hn ▸ hw n)) fun x ↦ hp x.val x.property⟩

end TopologyByExample.Alpha.GeneralizedTower
