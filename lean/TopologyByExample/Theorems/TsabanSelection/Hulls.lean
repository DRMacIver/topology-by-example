/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczGroupable
public import TopologyByExample.Theorems.TinyBundle005
public import TopologyByExample.Theorems.TinyBundle007
public import Mathlib.Topology.GDelta.Basic

/-!
# Hurewicz subspaces and σ-compact sets inside Gδ supersets

In a locally compact Hausdorff space a subspace is Hurewicz exactly when every Gδ set
containing it also contains a σ-compact set containing the subspace. Only the forward
implication uses local compactness and separation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter TopologicalSpace

namespace TopologyByExample.SelectionPrinciples

variable {X : Type*} [TopologicalSpace X] {S G : Set X}

/-- Applying Menger selection to a constant sequence gives the Lindelöf property. -/
theorem Menger.lindelofSpace (h : Menger X) : LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover ?_⟩
  intro ι U ho hc
  rcases isEmpty_or_nonempty ι with hempty | hne
  · exact ⟨univ, to_countable _, by simpa only [iUnion_of_empty] using hc⟩
  by_cases hu : univ ∈ range U
  · obtain ⟨i, hi⟩ := hu
    exact ⟨{i}, countable_singleton _, fun x _ ↦
      mem_iUnion₂.mpr ⟨i, mem_singleton i, hi ▸ mem_univ x⟩⟩
  have hU : IsOpenCover (range U) := by
    refine ⟨⟨range_nonempty _, ?_, hu⟩, ?_⟩
    · intro x
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ x))
      exact ⟨_, mem_range_self i, hi⟩
    · rintro _ ⟨i, rfl⟩
      exact ho i
  obtain ⟨F, hf, hout⟩ := h (fun _ ↦ range U) (fun _ ↦ hU)
  let A := ⋃ n, (F n : Set (Set X))
  have he (V : A) : ∃ i, U i = V.val := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp V.property
    exact hf n hn
  choose f hmem using he
  have : Countable A := (countable_iUnion fun n ↦ (F n).countable_toSet).to_subtype
  refine ⟨range f, countable_range _, fun x _ ↦ ?_⟩
  obtain ⟨V, hv, hx⟩ := hout.covers x
  exact mem_iUnion₂.mpr ⟨_, mem_range_self (⟨V, hv⟩ : A), by rw [hmem]; exact hx⟩

private theorem compact_neighborhoods [LocallyCompactSpace X] (hs : IsLindelof S)
    (ho : IsOpen G) (hSG : S ⊆ G) :
    ∃ K : ℕ → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, K i ⊆ G) ∧ S ⊆ ⋃ i, interior (K i) := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ ∅, fun _ ↦ isCompact_empty, fun _ ↦ empty_subset _, empty_subset _⟩
  have : Nonempty S := hne.to_subtype
  choose K hk hc hsub using fun x : S ↦ exists_compact_subset ho (hSG x.property)
  obtain ⟨f, hf⟩ := hs.indexed_countable_subcover (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior) (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hc _⟩)
  exact ⟨K ∘ f, fun i ↦ hk (f i), fun i ↦ hsub (f i), hf⟩

/-- A Hurewicz subspace of a locally compact Hausdorff space admits σ-compact
intermediate sets inside each containing Gδ set. -/
theorem Hurewicz.exists_sigmaCompact_between [LocallyCompactSpace X] [T2Space X]
    (h : Hurewicz S) (hg : IsGδ G) (hsub : S ⊆ G) :
    ∃ F : Set X, IsSigmaCompact F ∧ S ⊆ F ∧ F ⊆ G := by
  obtain ⟨A, ha, rfl⟩ := hg.eq_iInter_nat
  let V (n : ℕ) := ⋂ j ∈ Finset.range (n + 1), A j
  have ho (n) : IsOpen (V n) := isOpen_biInter_finset fun j _ ↦ ha j
  have hsv (n) : S ⊆ V n := fun _ hx ↦ mem_iInter₂.mpr fun i _ ↦ mem_iInter.mp (hsub hx) i
  have hs := isLindelof_iff_lindelofSpace.mpr h.menger.lindelofSpace
  choose K hk hkv hc using fun n ↦ compact_neighborhoods hs (ho n) (hsv n)
  let U (n i : ℕ) := (Subtype.val : S → X) ⁻¹' interior (K n i)
  obtain ⟨b, hb⟩ := h.exists_bound U
    (fun _ _ ↦ isOpen_interior.preimage continuous_subtypeVal)
    (fun n x ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hc n x.property)
      exact ⟨i, hi⟩)
  let L (n : ℕ) := ⋃ i ∈ Finset.range (b n + 1), K n i
  have hl (n) : IsCompact (L n) :=
    (Finset.range _).finite_toSet.isCompact_biUnion fun i _ ↦ hk n i
  let T (m : ℕ) := ⋂ n ≥ m, L n
  have ht (m) : IsCompact (T m) :=
    (hl m).of_isClosed_subset (isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ (hl n).isClosed)
      (iInter₂_subset m le_rfl)
  refine ⟨⋃ m, T m, isSigmaCompact_iUnion_of_isCompact _ ht, ?_, ?_⟩
  · intro x hx
    obtain ⟨m, hm⟩ := eventually_atTop.mp (hb ⟨x, hx⟩)
    refine mem_iUnion.mpr ⟨m, mem_iInter₂.mpr fun n hn ↦ ?_⟩
    obtain ⟨i, hi, hx'⟩ := hm n hn
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hi), interior_subset hx'⟩
  · intro x hx
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    apply mem_iInter.mpr
    intro i
    obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp (mem_iInter₂.mp hm (max m i) (le_max_left _ _))
    exact mem_iInter₂.mp (hkv _ j hj) i
      (Finset.mem_range.mpr (Nat.lt_succ_of_le (le_max_right _ _)))

/-- Intermediate σ-compact sets inside Gδ supersets imply the Hurewicz property. -/
theorem hurewicz_of_sigmaCompact_between
    (h : ∀ G : Set X, IsGδ G → S ⊆ G → ∃ F : Set X, IsSigmaCompact F ∧ S ⊆ F ∧ F ⊆ G) :
    Hurewicz S := by
  classical
  intro U hu hn
  choose V ho hv using fun n (u : U n) ↦
    isOpen_induced_iff.mp ((hu n).isOpen _ u.property)
  let G := ⋂ n, ⋃ u, V n u
  have hg : IsGδ G := .iInter_of_isOpen fun n ↦ isOpen_iUnion (ho n)
  have hsg : S ⊆ G := by
    intro x hx
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨u, hu', hx'⟩ := (hu n).covers ⟨x, hx⟩
    refine mem_iUnion.mpr ⟨⟨u, hu'⟩, ?_⟩
    exact show (⟨x, hx⟩ : S) ∈ Subtype.val ⁻¹' V n ⟨u, hu'⟩ from by rw [hv]; exact hx'
  obtain ⟨F, ⟨K, hk, hF⟩, hsf, hfg⟩ := h G hg hsg
  let L (n : ℕ) := ⋃ i ∈ Finset.range (n + 1), K i
  have hl (n) : IsCompact (L n) := (Finset.range _).finite_toSet.isCompact_biUnion fun i _ ↦ hk i
  have hlg (n) : L n ⊆ ⋃ u, V n u := by
    intro x hx
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hx
    exact mem_iInter.mp (hfg (hF ▸ mem_iUnion.mpr ⟨i, hi⟩)) n
  choose W hw using fun n ↦ (hl n).elim_finite_subcover (V n) (ho n) (hlg n)
  let D (n) := (W n).image Subtype.val
  have hd (n) : (D n : Set (Set S)) ⊆ U n := by
    intro u hu'
    obtain ⟨v, _, rfl⟩ := Finset.mem_image.mp hu'
    exact v.property
  refine ⟨D, hd, gammaCovers_of_eventual_finite_selections hu hn D hd ?_⟩
  intro x
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hF.symm ▸ hsf x.property)
  filter_upwards [eventually_ge_atTop i] with n hn'
  have hx : x.val ∈ L n := mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hn'), hi⟩
  obtain ⟨u, hu', hx'⟩ := mem_iUnion₂.mp (hw n hx)
  exact ⟨u.val, Finset.mem_image_of_mem _ hu', (hv n u) ▸
    (show x ∈ Subtype.val ⁻¹' V n u from hx')⟩

/-- The Gδ hull characterization of Hurewicz subspaces. -/
theorem hurewicz_iff_sigmaCompact_between [LocallyCompactSpace X] [T2Space X] :
    Hurewicz S ↔
      ∀ G : Set X, IsGδ G → S ⊆ G → ∃ F : Set X, IsSigmaCompact F ∧ S ⊆ F ∧ F ⊆ G :=
  ⟨fun h _ ↦ h.exists_sigmaCompact_between, hurewicz_of_sigmaCompact_between⟩

end TopologyByExample.SelectionPrinciples
