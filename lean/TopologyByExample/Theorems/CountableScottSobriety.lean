/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Sobriety of countable core-compact Scott spaces with directed suprema

The finite approximation argument of He, Dong and Wang (arXiv:2609.24001v2,
Theorem 3.3) gives a countable base and compact neighbourhoods even without
directed completeness. Following He (arXiv:2612.04077, Theorem 5.2), we use
finite approximations to find a dense directed subset in an irreducible closed
set, here by maximising a saturated set with relatively empty interior.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CountableScott

variable {X : Type*} [TopologicalSpace X] [ScottTopologySpace X]

private def avoid (U : Set X) (a : ℕ → X) (k : ℕ) : Set X :=
  {x ∈ U | ∀ n ≥ k, ¬SpecLE x (a n)}

private theorem isOpen_avoid {U : Set X} (ho : IsOpen U) (a : ℕ → X)
    (h : ∀ d ∈ U, ∃ j : ℕ, ∀ n ≥ j, ¬SpecLE d (a n)) (k : ℕ) :
    IsOpen (avoid U a k) := by
  apply (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
  constructor
  · exact isSaturated_iff_forall_specLE.mpr fun _ hx _ hxy ↦
      ⟨specLE_iff_forall_isOpen.mp hxy U ho hx.1, fun n hn hy ↦ hx.2 n hn (hxy.trans hy)⟩
  intro D hD hd s hs hsk
  obtain ⟨d, hdD, hdU⟩ :=
    ((ScottTopologySpace.isOpen_iff_isScottOpenSpec U).mp ho).2 D hD hd s hs hsk.1
  obtain ⟨j, hj⟩ := h d hdU
  let W := ⋂ n ∈ Finset.Ico k j, (closure ({a n} : Set X))ᶜ
  have hop : IsOpen W := isOpen_biInter_finset fun _ _ ↦ isClosed_closure.isOpen_compl
  have hsw : s ∈ W := mem_iInter₂.mpr fun n hn ↦ hsk.2 n (Finset.mem_Ico.mp hn).1
  obtain ⟨e, heD, heW⟩ :=
    ((ScottTopologySpace.isOpen_iff_isScottOpenSpec W).mp hop).2 D hD hd s hs hsw
  obtain ⟨p, hpD, hdp, hep⟩ := hd d hdD e heD
  refine ⟨p, hpD, specLE_iff_forall_isOpen.mp hdp U ho hdU, fun n hn hpn ↦ ?_⟩
  rcases le_or_gt j n with hnj | hnj
  · exact hj n hnj (hdp.trans hpn)
  · exact (mem_iInter₂.mp heW n (Finset.mem_Ico.mpr ⟨hn, hnj⟩)) (hep.trans hpn)

/-- For a countable Scott-open set, every set way below it is covered by finitely
many principal upper sets generated inside it. -/
theorem finite_approximation {V U : Set X} (ho : IsOpen U) (hc : U.Countable)
    (hw : WayBelowOpen V U) : ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ V ⊆ saturation F := by
  classical
  rcases U.eq_empty_or_nonempty with rfl | hU
  · exact ⟨∅, finite_empty, subset_rfl, hw.1.trans (subset_saturation _)⟩
  obtain ⟨u, he⟩ := hc.exists_eq_range hU
  by_contra! h
  have fail (n : ℕ) : ∃ a ∈ V, a ∉ saturation (u '' Iic n) := by
    apply Set.not_subset.mp
    exact h _ ((finite_Iic n).image u) (by rw [he]; exact image_subset_range _ _)
  choose a ha hbad using fail
  have ht (d : X) (hd : d ∈ U) : ∃ j : ℕ, ∀ n ≥ j, ¬SpecLE d (a n) := by
    rw [he] at hd
    obtain ⟨j, rfl⟩ := hd
    exact ⟨j, fun n hn hle ↦ hbad n (mem_saturation_iff.mpr ⟨_, ⟨j, hn, rfl⟩, hle⟩)⟩
  have hcover : U ⊆ ⋃₀ (avoid U a '' univ) := by
    intro d hd
    obtain ⟨k, hk⟩ := ht d hd
    exact mem_sUnion.mpr ⟨_, ⟨k, trivial, rfl⟩, hd, hk⟩
  obtain ⟨T, hT, hf, hV⟩ := hw.2 _ (by
    rintro _ ⟨k, _, rfl⟩
    exact isOpen_avoid ho a ht k) hcover
  obtain ⟨I, _, hI, rfl⟩ := hf.exists_subset_finite_image_eq hT
  obtain ⟨n, hn⟩ := hI.bddAbove
  obtain ⟨_, ⟨k, hk, rfl⟩, hm⟩ := mem_sUnion.mp (hV (ha n))
  exact hm.2 n (hn hk) (specLE_refl _)

variable [Countable X] [CoreCompactSpace X]

private theorem approx {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ F : Set X, F.Finite ∧ F ⊆ U ∧ x ∈ interior (saturation F) := by
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen U ho x hx
  obtain ⟨F, hf, hs, h⟩ := finite_approximation ho (Set.to_countable _) hw
  exact ⟨F, hf, hs, interior_maximal h hv hxv⟩

/-- A countable core-compact Scott space is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨F, hf, hs, h⟩ := approx ho hx
    exact ⟨saturation F, mem_interior_iff_mem_nhds.mp h,
      fun _ hy ↦ hu (hy U ⟨ho, hs⟩), IsCompact.saturation hf.isCompact⟩

/-- A countable core-compact Scott space has a countable base. -/
theorem secondCountableTopology : SecondCountableTopology X := by
  let B := range fun F : Finset X ↦ interior (saturation (F : Set X))
  have hb : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦ ?_
    · rintro _ ⟨_, rfl⟩
      exact isOpen_interior
    obtain ⟨F, hf, hs, h⟩ := approx ho hx
    exact ⟨_, ⟨hf.toFinset, by simp only [hf.coe_toFinset]⟩, h,
      fun _ hy ↦ (interior_subset hy : _ ∈ saturation F) U ⟨ho, hs⟩⟩
  exact ⟨⟨B, countable_range _, hb.eq_generateFrom⟩⟩

/-- Every irreducible closed set in a countable core-compact Scott space contains
a directed set dense in it. -/
theorem dense_directed {A : Set X} (hi : IsIrreducible A) (hc : IsClosed A) :
    ∃ D ⊆ A, D.Nonempty ∧ DirectedOn SpecLE D ∧ A ⊆ closure D := by
  let P : Set (Set X) := {B | IsSaturated B ∧
    ∀ U : Set X, IsOpen U → (A ∩ U).Nonempty → ¬ A ∩ U ⊆ B}
  have chain (c : Set (Set X)) (hs : c ⊆ P) (hd : IsChain (· ⊆ ·) c)
      (hne : c.Nonempty) : ∃ B ∈ P, ∀ C ∈ c, C ⊆ B := by
    refine ⟨⋃₀ c, ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    · intro x hx y hxy
      obtain ⟨C, hC, hxc⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨C, hC, isSaturated_iff_forall_specLE.mp (hs hC).1 _ hxc _ hxy⟩
    · rintro U ho ⟨x, hxa, hxu⟩ hsub
      obtain ⟨F, hf, hfu, hx⟩ := approx ho hxu
      have hfa : F ∩ A ⊆ ⋃₀ c := fun _ hy ↦ hsub ⟨hy.2, hfu hy.1⟩
      obtain ⟨C, hC, hfac⟩ := hd.directedOn.exists_mem_subset_of_finite_of_subset_sUnion
        hne (hf.inter_of_left A) hfa
      apply (hs hC).2 (interior (saturation F)) isOpen_interior ⟨x, hxa, hx⟩
      intro y hy
      obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp (interior_subset hy.2)
      have hza : z ∈ A := closure_minimal (singleton_subset_iff.mpr hy.1) hc hzy
      exact isSaturated_iff_forall_specLE.mp (hs hC).1 z (hfac ⟨hz, hza⟩) y hzy
  have he : ∅ ∈ P := by
    refine ⟨isSaturated_iff_forall_specLE.mpr (by simp), ?_⟩
    rintro U _ ⟨x, hx⟩ h
    exact h hx
  obtain ⟨B, _, hm⟩ := zorn_subset_nonempty P chain ∅ he
  have hb : B ∈ P := hm.prop
  let D := A \ B
  have meet (U : Set X) (ho : IsOpen U) (hne : (A ∩ U).Nonempty) : (U ∩ D).Nonempty := by
    obtain ⟨x, ⟨hxa, hxu⟩, hx⟩ := Set.not_subset.mp (hb.2 U ho hne)
    exact ⟨x, hxu, hxa, hx⟩
  have above (x : X) (hx : x ∈ D) :
      ∃ U : Set X, IsOpen U ∧ (A ∩ U).Nonempty ∧ ∀ y ∈ U ∩ D, SpecLE x y := by
    let C := B ∪ saturation {x}
    have hnot : C ∉ P := by
      intro hC
      have eq : B = C := hm.eq_of_le hC subset_union_left
      exact hx.2 (eq.symm ▸ (show x ∈ C from Or.inr (mem_saturation_singleton x)))
    have hsat : IsSaturated C := by
      apply isSaturated_iff_forall_specLE.mpr
      rintro z (hz | hz) y hzy
      · exact Or.inl (isSaturated_iff_forall_specLE.mp hb.1 z hz y hzy)
      · exact Or.inr (isSaturated_iff_forall_specLE.mp (isSaturated_saturation _) z hz y hzy)
    have hw : ¬ ∀ U : Set X, IsOpen U → (A ∩ U).Nonempty → ¬ A ∩ U ⊆ C :=
      fun h ↦ hnot ⟨hsat, h⟩
    push Not at hw
    obtain ⟨U, ho, hne, hsub⟩ := hw
    refine ⟨U, ho, hne, fun y hy ↦ ?_⟩
    have hym : y ∈ saturation {x} := (hsub ⟨hy.2.1, hy.1⟩).resolve_left hy.2.2
    simpa only [saturation_singleton_eq, Set.mem_ofPred_eq] using hym
  obtain ⟨z, hz⟩ := hi.nonempty
  obtain ⟨a, _, ha⟩ := meet univ isOpen_univ ⟨z, hz, trivial⟩
  refine ⟨D, sdiff_subset, ⟨a, ha⟩, ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨U, hu, hU, hxu⟩ := above x hx
    obtain ⟨V, hv, hV, hyv⟩ := above y hy
    obtain ⟨p, ⟨hpu, hpv⟩, hp⟩ := meet _ (hu.inter hv)
      (hi.isPreirreducible U V hu hv hU hV)
    exact ⟨p, hp, hxu p ⟨hpu, hp⟩, hyv p ⟨hpv, hp⟩⟩
  · exact fun y hy ↦ mem_closure_iff.mpr fun U ho hu ↦ meet U ho ⟨y, hy, hu⟩

/-- Countable core-compact dcpos in their Scott topology are sober. -/
theorem soberSpace [DSpace X] : SoberSpace X where
  toT0Space := DSpace.t0
  sober {A} hi hc := by
    obtain ⟨D, hda, hn, hd, had⟩ := dense_directed hi hc
    obtain ⟨x, hl, hx⟩ := DSpace.exists_lub_and_mem_closure D hn hd
    have hxa := closure_minimal hda hc hx
    exact ⟨x, subset_antisymm (closure_minimal (singleton_subset_iff.mpr hxa) hc)
      (had.trans (closure_minimal (fun d h ↦ hl.1 d h) isClosed_closure))⟩

end TopologyByExample.CountableScott
