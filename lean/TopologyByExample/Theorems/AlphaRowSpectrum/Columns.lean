/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Basic
public import TopologyByExample.Theorems.AlphaTriple.Diagonal

/-!
# Countable products of systems of five ideals

Localize the first ideal to an arbitrary successful half-level
support before applying the countable diagonal argument. In the
last two coordinates an orthogonal witness from one column suffices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open Triple

variable {B : Set (Set ℕ)} {L : Set ℕ} {I : ℕ → Set (Set ℕ)}

private theorem cut (h : WeakLaw B) (L : Set ℕ) : WeakLaw {M | M ∩ L ∈ B} := by
  refine ⟨fun hs h' ↦ h.lower (inter_subset_inter hs Subset.rfl) h', ?_,
    fun hf ↦ h.finite (hf.inter_of_left _)⟩
  intro A C ha hc
  change (A ∪ C) ∩ L ∈ B
  rw [union_inter_distrib_right]
  exact h.union ha hc

theorem SubunionsOn.cut (h : SubunionsOn B L) :
    Subunions {M | M ∩ L ∈ B} Set.Infinite := by
  intro a ha hd
  obtain ⟨S, hs, hw⟩ := h (fun n ↦ a n ∩ L) (fun _ ↦ inter_subset_right) ha
    (fun _ _ he ↦ (hd he).mono inter_subset_left inter_subset_left)
  refine ⟨S, hs, ?_⟩
  change (⋃ n ∈ S, a n) ∩ L ∈ B
  simpa only [iUnion_inter] using hw

/-- A failed column contains a witness against all the other
columns at once. -/
theorem Frechet.columns (h : ∀ i, Frechet (I i)) : Frechet (Triple.columns I) := by
  intro M hm
  obtain ⟨i, hi⟩ := not_forall.mp hm
  obtain ⟨S, hs, he, ho⟩ := h i _ hi
  refine ⟨Nat.pair i '' S, image_subset_iff.mpr hs, he.image ?_, fun A ha ↦ ?_⟩
  · exact fun _ _ _ _ h ↦ (Nat.pair_eq_pair.mp h).2
  apply ((ho _ (ha i)).image (Nat.pair i)).subset
  rintro _ ⟨ha, b, hb, rfl⟩
  exact ⟨b, ⟨ha, hb⟩, rfl⟩

/-- Use one system of ideals in each column. -/
def product (W : ℕ → Kind → Set (Set ℕ)) (k : Kind) := columns fun i ↦ W i k

theorem Laws.product {W : ℕ → Kind → Set (Set ℕ)} (h : ∀ i, Laws (W i)) :
    Laws (RowSpectrum.product W) := by
  refine ⟨fun k ↦ weak_columns fun i ↦ (h i).ideal k,
    fun k l he _ hm i ↦ (h i).nested k l he (hm i), ?_,
    Frechet.columns fun i ↦ (h i).third, Frechet.columns fun i ↦ (h i).fourth⟩
  intro L hl a ha hm hd
  let K i := Nat.pair i ⁻¹' L
  let J i := {M | M ∩ K i ∈ W i .one}
  have hj (i) := cut ((h i).ideal .one) (K i)
  have hu (i) : Subunions (J i) Set.Infinite := ((h i).subunions _ (hl i)).cut
  have hw (n) : a n ∈ columns J := fun i ↦
    (h i).ideal .one |>.lower inter_subset_left (hm n i)
  obtain ⟨S, hs, he⟩ := subunions_columns hj hu a hw hd
  refine ⟨S, hs, fun i ↦ ?_⟩
  have hb : (Nat.pair i ⁻¹' ⋃ n ∈ S, a n) ⊆ K i :=
    preimage_mono (iUnion₂_subset fun n _ ↦ ha n)
  exact ((h i).ideal .one).lower (subset_inter Subset.rfl hb) (he i)

end TopologyByExample.Alpha.RowSpectrum
