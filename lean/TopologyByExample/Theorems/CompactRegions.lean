/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic.TypeStar

/-!
# Compact neighbourhoods, outer character and category

By shrinking inside a compact set we can meet a sequence of dense open sets with
a compact set of countable outer character. Taking closures relative to the compact
set makes the argument work even when it is not closed in the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private def ShrinksWithin (K : Set X) : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty → U ⊆ K →
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ K ∧ K ∩ closure V ⊆ U

private theorem shrinksWithin_of_quasiRegular (h : QuasiRegularSpace X) (K : Set X) :
    ShrinksWithin K := by
  intro U hu hn hus
  obtain ⟨V, hv, hvn, hvu⟩ := h U hu hn
  exact ⟨V, hv, hvn, subset_closure.trans (hvu.trans hus), inter_subset_right.trans hvu⟩

private theorem shrinksWithin_of_r1 {K : Set X} (hk : IsCompact K) [R1Space K] :
    ShrinksWithin K := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  rintro U hu ⟨x, hx⟩ hus
  let p : K := ⟨x, hus hx⟩
  have hm : (Subtype.val : K → X) ⁻¹' U ∈ 𝓝 p :=
    (hu.preimage continuous_subtypeVal).mem_nhds hx
  obtain ⟨C, hp, hc, hcu⟩ := exists_mem_nhds_isClosed_subset hm
  obtain ⟨G, hg, he⟩ := isOpen_induced_iff.mp (show IsOpen (interior C) from isOpen_interior)
  have hpg : p ∈ Subtype.val ⁻¹' G := he.symm ▸ mem_interior_iff_mem_nhds.mpr hp
  refine ⟨U ∩ G, hu.inter hg, ⟨x, hx, hpg⟩, inter_subset_left.trans hus, ?_⟩
  have hsub : U ∩ G ⊆ (Subtype.val : K → X) '' C := by
    rintro y ⟨hy, hyg⟩
    refine ⟨⟨y, hus hy⟩, interior_subset ?_, rfl⟩
    rw [← he]
    exact hyg
  rintro y ⟨hy, hyc⟩
  have hcy : (⟨y, hy⟩ : K) ∈ closure C := closure_subtype.mpr (closure_mono hsub hyc)
  rw [hc.closure_eq] at hcy
  exact hcu hcy

private theorem shrinksWithin_of_k1 [CompactTests.KOneHausdorff X] (K : Set X)
    (hk : IsCompact K) : ShrinksWithin K := by
  have : T2Space K := CompactTests.KOneHausdorff.out K hk
  exact shrinksWithin_of_r1 hk

private theorem compact_of_shrinking {K U : Set X} (hk : IsCompact K) (hs : ShrinksWithin K)
    (hu : IsOpen U) (hn : U.Nonempty) (hus : U ⊆ K)
    (D : ℕ → Set X) (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) :
    ∃ F : Set X, F.Nonempty ∧ IsCompact F ∧ (𝓝ˢ F).IsCountablyGenerated ∧ F ⊆ U ∩ ⋂ n, D n := by
  let P := {V : Set X // IsOpen V ∧ V.Nonempty ∧ V ⊆ K}
  have step (n : ℕ) (A : P) : ∃ B : P, K ∩ closure B.val ⊆ A.val ∩ D n := by
    obtain ⟨B, hb, hbn, hbk, hba⟩ := hs _ (A.property.1.inter (ho n))
      ((hd n).inter_open_nonempty _ A.property.1 A.property.2.1)
      (inter_subset_left.trans A.property.2.2)
    exact ⟨⟨B, hb, hbn, hbk⟩, hba⟩
  choose g hg using step
  let A (n : ℕ) : P := Nat.rec ⟨U, hu, hn, hus⟩ g n
  let V (n : ℕ) := (A n).val
  have hstep (n : ℕ) : K ∩ closure (V (n + 1)) ⊆ V n ∩ D n := hg n (A n)
  have hanti : Antitone V := antitone_nat_of_succ_le fun n _ hx ↦
    (hstep n ⟨(A (n + 1)).property.2.2 hx, subset_closure hx⟩).1
  let F := K ∩ ⋂ n, closure (V n)
  have hsub (n : ℕ) : F ⊆ V n ∩ D n :=
    fun _ hx ↦ hstep n ⟨hx.1, mem_iInter.mp hx.2 (n + 1)⟩
  have hsmall (W : Set X) (hw : IsOpen W) (hfw : F ⊆ W) : ∃ n, V n ⊆ W := by
    let R (n : ℕ) := closure (V n) ∩ Wᶜ
    have hr : Antitone R := fun _ _ hij ↦ inter_subset_inter_left _ (closure_mono (hanti hij))
    have hdis : Disjoint K (⋂ n, R n) := by
      refine disjoint_left.mpr fun x hx hrx ↦ ?_
      exact (mem_iInter.mp hrx 0).2 (hfw ⟨hx, mem_iInter.mpr fun n ↦ (mem_iInter.mp hrx n).1⟩)
    obtain ⟨n, hn⟩ := hk.elim_directed_family_closed R
      (fun _ ↦ isClosed_closure.inter hw.isClosed_compl) hdis hr.directed_ge
    refine ⟨n, fun x hx ↦ ?_⟩
    by_contra hxw
    exact disjoint_left.mp hn ((A n).property.2.2 hx) ⟨subset_closure hx, hxw⟩
  have hne : F.Nonempty := by
    refine ne_empty_iff_nonempty.mp fun he ↦ ?_
    obtain ⟨n, h⟩ := hsmall ∅ isOpen_empty he.subset
    exact (A n).property.2.1.ne_empty (subset_empty_iff.mp h)
  have hb : (𝓝ˢ F).HasBasis (fun _ : ℕ ↦ True) V := by
    refine hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩
    · obtain ⟨O, ho, hfo, how⟩ := mem_nhdsSet_iff_exists.mp hw
      obtain ⟨n, hn⟩ := hsmall O ho hfo
      exact ⟨n, trivial, hn.trans how⟩
    · rintro ⟨n, -, hn⟩
      exact mem_of_superset ((A n).property.1.mem_nhdsSet.mpr
        ((hsub n).trans inter_subset_left)) hn
  exact ⟨F, hne, hk.inter_right (isClosed_iInter fun _ ↦ isClosed_closure),
    hb.isCountablyGenerated, fun _ hx ↦ ⟨(hsub 0 hx).1, mem_iInter.mpr fun n ↦ (hsub n hx).2⟩⟩

private theorem compact_region (h : ¬ NowhereLocallyCompactSpace X) :
    ∃ K : Set X, IsCompact K ∧ (interior K).Nonempty := by
  by_contra hn
  exact h ⟨fun K hk ↦ by
    by_contra he
    exact hn ⟨K, hk, ne_empty_iff_nonempty.mp he⟩⟩

private theorem countableCharacter_of_shrinking (h : ¬ NowhereLocallyCompactSpace X)
    (hs : ∀ K : Set X, IsCompact K → ShrinksWithin K) : HasCompactSetOfCountableCharacter X := by
  obtain ⟨K, hk, hn⟩ := compact_region h
  obtain ⟨F, hf, hfc, hfb, -⟩ := compact_of_shrinking hk (hs K hk) isOpen_interior hn
    interior_subset (fun _ ↦ univ) (fun _ ↦ isOpen_univ) (fun _ ↦ dense_univ)
  exact ⟨F, hf, hfc, hfb⟩

private theorem second_of_shrinking (h : ¬ NowhereLocallyCompactSpace X)
    (hs : ∀ K : Set X, IsCompact K → ShrinksWithin K) : ¬ IsMeagre (univ : Set X) := by
  obtain ⟨K, hk, hn⟩ := compact_region h
  intro hm
  obtain ⟨S, ho, hd, hc, he⟩ := mem_residual_iff.mp hm
  have hne : S.Nonempty := by
    apply ne_empty_iff_nonempty.mp
    rintro rfl
    rw [sInter_empty] at he
    obtain ⟨x, -⟩ := hn
    exact he (mem_univ x) (mem_univ x)
  obtain ⟨D, rfl⟩ := hc.exists_eq_range hne
  rw [sInter_range] at he
  obtain ⟨F, ⟨x, hx⟩, -, -, hf⟩ := compact_of_shrinking hk (hs K hk) isOpen_interior hn
    interior_subset D (fun n ↦ ho _ (mem_range_self n)) (fun n ↦ hd _ (mem_range_self n))
  exact he (hf hx).2 (mem_univ x)

private theorem baire_of_shrinking [WeaklyLocallyCompactSpace X]
    (hs : ∀ K : Set X, IsCompact K → ShrinksWithin K) : BaireSpace X := by
  refine ⟨fun D ho hd ↦ dense_iff_inter_open.mpr ?_⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨K, hk, hxk⟩ := exists_compact_mem_nhds x
  obtain ⟨F, ⟨y, hy⟩, -, -, hf⟩ := compact_of_shrinking hk (hs K hk)
    (hu.inter isOpen_interior) ⟨x, hx, mem_interior_iff_mem_nhds.mpr hxk⟩
    (inter_subset_right.trans interior_subset) D ho hd
  exact ⟨y, (hf hy).1.1, (hf hy).2⟩

/-- A compact neighbourhood in a quasi-regular space yields a nonempty compact
set of countable character. -/
theorem QuasiRegularSpace.compactCountableCharacter (hq : QuasiRegularSpace X)
    (h : ¬ NowhereLocallyCompactSpace X) : HasCompactSetOfCountableCharacter X :=
  countableCharacter_of_shrinking h fun K _ ↦ shrinksWithin_of_quasiRegular hq K

/-- A compact neighbourhood in an R₁ space yields a nonempty compact
set of countable character. -/
theorem compactCountableCharacter_of_r1_compactNeighbourhood [R1Space X]
    (h : ¬ NowhereLocallyCompactSpace X) : HasCompactSetOfCountableCharacter X :=
  countableCharacter_of_shrinking h fun _ hk ↦ shrinksWithin_of_r1 hk

/-- A compact neighbourhood in a k₁-Hausdorff space yields a nonempty compact
set of countable character. -/
theorem CompactTests.KOneHausdorff.compactCountableCharacter [CompactTests.KOneHausdorff X]
    (h : ¬ NowhereLocallyCompactSpace X) : HasCompactSetOfCountableCharacter X :=
  countableCharacter_of_shrinking h shrinksWithin_of_k1

/-- A quasi-regular space with a compact neighbourhood at some point is of second category. -/
theorem QuasiRegularSpace.secondCategory (hq : QuasiRegularSpace X)
    (h : ¬ NowhereLocallyCompactSpace X) : ¬ IsMeagre (univ : Set X) :=
  second_of_shrinking h fun K _ ↦ shrinksWithin_of_quasiRegular hq K

/-- An R₁ space with a compact neighbourhood at some point is of second category. -/
theorem secondCategory_of_r1_compactNeighbourhood [R1Space X]
    (h : ¬ NowhereLocallyCompactSpace X) : ¬ IsMeagre (univ : Set X) :=
  second_of_shrinking h fun _ hk ↦ shrinksWithin_of_r1 hk

/-- A k₁-Hausdorff space with a compact neighbourhood at some point is of second category. -/
theorem CompactTests.KOneHausdorff.secondCategory [CompactTests.KOneHausdorff X]
    (h : ¬ NowhereLocallyCompactSpace X) : ¬ IsMeagre (univ : Set X) :=
  second_of_shrinking h shrinksWithin_of_k1

/-- Each nonempty open set in a weakly locally compact quasi-regular space
meets every countable intersection of dense open sets. -/
theorem QuasiRegularSpace.baire_of_weaklyLocallyCompact [WeaklyLocallyCompactSpace X]
    (hq : QuasiRegularSpace X) : BaireSpace X :=
  baire_of_shrinking fun K _ ↦ shrinksWithin_of_quasiRegular hq K

end TopologyByExample
