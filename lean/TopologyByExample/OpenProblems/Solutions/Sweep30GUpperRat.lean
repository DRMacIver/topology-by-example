/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.RightOrderTopologies

/-!
# Shared witness lemmas for `Topology.WithUpper ℚ` and `OnePoint ℕ`

This module establishes the domain-theoretic properties of the rationals with the upper topology
`UpperRat := Topology.WithUpper ℚ` (Scott topology, $C$-space, not $B$-space, not compact, not
prespectral, not Baire, countable, first countable, locally compact) together with two short
negative lemmas for `OnePoint ℕ` (neither a $C$-space nor a Scott topology). Combined with the
library's product and closed-extension transfers, these resolve eight non-Hausdorff frontier rows.
Short standard arguments; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat

open TopologyByExample

/-! ### `UpperRat := Topology.WithUpper ℚ` -/

/-- The rationals equipped with the upper topology. -/
abbrev UpperRat : Type := Topology.WithUpper ℚ

namespace UpperRat

/-- `UpperRat` is nonempty. -/
instance instNonempty : Nonempty UpperRat := ⟨WithUpper.toUpper (0 : ℚ)⟩

/-- `UpperRat` is countable. -/
instance instCountable : Countable UpperRat :=
  WithUpper.ofUpper.injective.countable

/-- `UpperRat` is densely ordered. -/
instance instDenselyOrdered : DenselyOrdered UpperRat where
  dense a b hab := by
    obtain ⟨c, hac, hcb⟩ := exists_between (show WithUpper.ofUpper a < WithUpper.ofUpper b from hab)
    exact ⟨WithUpper.toUpper c, hac, hcb⟩

/-- Specialisation in `UpperRat` coincides with the usual order on `ℚ`. -/
theorem specLE_iff {x y : UpperRat} : SpecLE x y ↔ x ≤ y := by
  rw [specLE_iff_specializes, Topology.IsUpper.specializes_iff]

/-- The saturation of a singleton in `UpperRat` is the closed upper ray `Ici x`. -/
theorem saturation_singleton (x : UpperRat) :
    saturation ({x} : Set UpperRat) = Ici x := by
  ext y
  simp [saturation_singleton_eq, specLE_iff]

/-- A set in `UpperRat` is open iff it is upward closed and has no least element. -/
theorem isOpen_iff {U : Set UpperRat} :
    IsOpen U ↔ IsUpperSet U ∧ ∀ x ∈ U, ∃ y ∈ U, y < x := by
  constructor
  · intro hU
    refine ⟨IsUpper.isUpperSet_of_isOpen hU, fun x hx ↦ ?_⟩
    rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds (hU.mem_nhds hx) with
      ⟨a, hax, haU⟩ | rfl
    · obtain ⟨y, hay, hyx⟩ := exists_between hax
      exact ⟨y, haU hay, hyx⟩
    · exact ⟨WithUpper.toUpper (WithUpper.ofUpper x - 1), mem_univ _,
        sub_lt_self (WithUpper.ofUpper x) zero_lt_one⟩
  · rintro ⟨hup, hno⟩
    have hEq : U = ⋃ y ∈ U, Ioi y := by
      refine subset_antisymm (fun x hx ↦ ?_) (iUnion₂_subset fun y hy z hz ↦ hup (le_of_lt hz) hy)
      obtain ⟨y, hy, hyx⟩ := hno x hx
      exact mem_biUnion hy hyx
    rw [hEq]
    exact isOpen_biUnion fun y _ ↦ isOpen_Ioi

/-- `UpperRat` carries the Scott topology of its specialisation order. -/
theorem scottTopologySpace : ScottTopologySpace UpperRat where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hU
      refine ⟨IsOpen.isSaturated hU, fun D _ _ s hs hsU ↦ ?_⟩
      obtain ⟨y, hyU, hys⟩ := (isOpen_iff.1 hU).2 s hsU
      by_contra hdisj
      have hle : ∀ d ∈ D, SpecLE d y := fun d hd ↦ specLE_iff.2 (le_of_not_gt fun hyd ↦
        hdisj ⟨d, hd, (isOpen_iff.1 hU).1 (le_of_lt hyd) hyU⟩)
      exact not_le_of_gt hys (specLE_iff.1 (hs.2 y hle))
    · rintro ⟨hsat, hdir⟩
      have hup : IsUpperSet U := fun a b hab ha ↦
        isSaturated_iff_forall_specLE.1 hsat a ha b (specLE_iff.2 hab)
      refine isOpen_iff.2 ⟨hup, fun x hx ↦ ?_⟩
      let D : Set UpperRat := Iio x
      have hDne : D.Nonempty := ⟨WithUpper.toUpper (WithUpper.ofUpper x - 1),
        sub_lt_self (WithUpper.ofUpper x) zero_lt_one⟩
      have hDdir : DirectedOn SpecLE D := fun a ha b hb ↦ by
        rcases le_total a b with hab | hba
        · exact ⟨b, hb, specLE_iff.2 hab, specLE_refl b⟩
        · exact ⟨a, ha, specLE_refl a, specLE_iff.2 hba⟩
      have hDlub : IsSpecLUB D x := by
        refine ⟨fun d hd ↦ specLE_iff.2 (le_of_lt hd), fun u hu ↦ specLE_iff.2 ?_⟩
        by_contra hlt
        obtain ⟨d, hud, hdx⟩ := exists_between (lt_of_not_ge hlt)
        exact not_le_of_gt hud (specLE_iff.1 (hu d hdx))
      obtain ⟨y, hyD, hyU⟩ := hdir D hDne hDdir x hDlub hx
      exact ⟨y, hyU, hyD⟩

/-- `UpperRat` is a $C$-space (locally supercompact). -/
theorem cSpace : CSpace UpperRat where
  exists_mem_interior_saturation U hU x hx := by
    obtain ⟨y, hyU, hyx⟩ := (isOpen_iff.1 hU).2 x hx
    refine ⟨y, hyU, ?_⟩
    rw [saturation_singleton]
    exact mem_interior.2 ⟨Ioi y, Ioi_subset_Ici_self, isOpen_Ioi, hyx⟩

/-- `UpperRat` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace UpperRat :=
  haveI : CSpace UpperRat := cSpace
  locallyCompactSpace_of_cSpace

/-- `UpperRat` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology UpperRat :=
  haveI : CSpace UpperRat := cSpace
  haveI : SecondCountableTopology UpperRat := secondCountableTopology_of_countable_of_cSpace
  inferInstance

/-- `UpperRat` is not a $B$-space: no principal upper set `Ici y` is open. -/
theorem not_bSpace : ¬BSpace UpperRat := by
  intro hB
  obtain ⟨y, -, hopen, -⟩ :=
    hB.exists_open_saturation univ isOpen_univ (WithUpper.toUpper (0 : ℚ)) (mem_univ _)
  rw [saturation_singleton] at hopen
  obtain ⟨z, hzy, hlt⟩ := (isOpen_iff.1 hopen).2 y (mem_Ici.2 le_rfl)
  exact not_le_of_gt hlt hzy

/-- No nonempty open subset of `UpperRat` is compact. -/
theorem not_isCompact_of_isOpen_of_nonempty {U : Set UpperRat} (hU : IsOpen U) (hne : U.Nonempty) :
    ¬IsCompact U := by
  intro hK
  have hcov : U ⊆ ⋃ y : U, Ioi y.val := fun x hx ↦ by
    obtain ⟨y, hyU, hyx⟩ := (isOpen_iff.1 hU).2 x hx
    exact mem_iUnion.2 ⟨⟨y, hyU⟩, hyx⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun y : U ↦ Ioi y.val) (fun _ ↦ isOpen_Ioi) hcov
  by_cases hte : t.Nonempty
  · let m : UpperRat := (t.image Subtype.val).min' (hte.image _)
    have hm_mem : m ∈ t.image Subtype.val := Finset.min'_mem _ _
    obtain ⟨u, -, huEq⟩ := Finset.mem_image.1 hm_mem
    have hmU : m ∈ U := huEq ▸ u.property
    obtain ⟨y, hy, hmy⟩ := mem_iUnion₂.1 (ht hmU)
    have hle : m ≤ y.val := Finset.min'_le _ _ (Finset.mem_image_of_mem _ hy)
    exact not_le_of_gt hmy hle
  · rw [Finset.not_nonempty_iff_eq_empty] at hte
    obtain ⟨x, hx⟩ := hne
    have := ht hx
    simp [hte] at this

/-- `UpperRat` is not compact. -/
theorem not_compactSpace : ¬CompactSpace UpperRat := fun h ↦
  not_isCompact_of_isOpen_of_nonempty isOpen_univ univ_nonempty h.isCompact_univ

/-- `UpperRat` does not have a basis of compact open sets (`¬PrespectralSpace`). -/
theorem not_prespectralSpace : ¬PrespectralSpace UpperRat := by
  intro hP
  obtain ⟨U, ⟨hUo, hUc⟩, h0U, -⟩ :=
    hP.isTopologicalBasis.exists_subset_of_mem_open (mem_univ (WithUpper.toUpper (0 : ℚ)))
      isOpen_univ
  exact not_isCompact_of_isOpen_of_nonempty hUo ⟨_, h0U⟩ hUc

/-- `UpperRat` is not a Baire space: the dense open rays `Ioi n` have empty intersection. -/
theorem not_baireSpace : ¬BaireSpace UpperRat := by
  intro hB
  let f : ℕ → Set UpperRat := fun n ↦ Ioi (WithUpper.toUpper (n : ℚ))
  have hfopen : ∀ n, IsOpen (f n) := fun _ ↦ isOpen_Ioi
  have hfdense : ∀ n, Dense (f n) := fun n ↦ dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ by
    let z : UpperRat := max x (WithUpper.toUpper ((n + 1 : ℕ) : ℚ))
    refine ⟨z, (isOpen_iff.1 hU).1 (le_max_left _ _) hx, ?_⟩
    have hlt : WithUpper.toUpper (n : ℚ) < WithUpper.toUpper ((n + 1 : ℕ) : ℚ) :=
      Nat.cast_lt (α := ℚ) |>.2 (Nat.lt_succ_self n)
    exact lt_of_lt_of_le hlt (le_max_right _ _)
  have hempty : (⋂ n : ℕ, f n) = ∅ := eq_empty_of_forall_notMem fun x hx ↦ by
    obtain ⟨n, hn⟩ := exists_nat_ge (WithUpper.ofUpper x)
    exact not_le_of_gt (mem_iInter.1 hx n) hn
  have hdense := hB.baire_property f hfopen hfdense
  rw [hempty] at hdense
  obtain ⟨x, -, hx⟩ := hdense.inter_open_nonempty univ isOpen_univ univ_nonempty
  exact hx

end UpperRat

/-! ### `OnePoint ℕ` negative lemmas -/

/-- The point at infinity in `OnePoint ℕ` is not isolated. -/
theorem onePointNat_not_isOpen_singleton_infty :
    ¬IsOpen ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  intro hopen
  have h1 := (OnePoint.isOpen_iff_of_mem (s := ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)))
    rfl).1 hopen
  have h2 : (OnePoint.some ⁻¹' ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)))ᶜ =
      (univ : Set ℕ) := by
    ext n
    exact ⟨fun _ ↦ trivial, fun _ ↦ Option.some_ne_none n⟩
  have hcmp : IsCompact (univ : Set ℕ) := h2 ▸ h1.2
  exact Set.infinite_univ (isCompact_iff_finite.1 hcmp)

/-- `OnePoint ℕ` is not a $C$-space: as a $T_1$ space its principal upper sets are singletons,
yet `{∞}` is not open. -/
theorem onePointNat_not_cSpace : ¬CSpace (OnePoint ℕ) := by
  intro hC
  obtain ⟨y, -, hy⟩ :=
    hC.exists_mem_interior_saturation univ isOpen_univ (OnePoint.infty : OnePoint ℕ) trivial
  have hsat : saturation ({y} : Set (OnePoint ℕ)) = {y} := by
    ext z
    simp only [saturation_singleton_eq, mem_ofPred_eq, mem_singleton_iff, SpecLE,
      closure_singleton]
    exact eq_comm
  rw [hsat] at hy
  have hy_eq : (OnePoint.infty : OnePoint ℕ) = y := mem_singleton_iff.1 (interior_subset hy)
  subst hy_eq
  have hopen : IsOpen ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    rw [← interior_eq_iff_isOpen]
    exact subset_antisymm interior_subset (singleton_subset_iff.2 hy)
  exact onePointNat_not_isOpen_singleton_infty hopen

/-- `OnePoint ℕ` does not carry the Scott topology: as a $T_1$ space every subset is Scott-open,
yet `{∞}` is not open. -/
theorem onePointNat_not_scottTopologySpace : ¬ScottTopologySpace (OnePoint ℕ) := by
  intro hS
  have hscott : IsScottOpenSpec ({(OnePoint.infty : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    refine ⟨isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_,
      fun D ⟨d, hd⟩ _ s hs hsU ↦ ?_⟩
    · have hEq : a = b := by simpa [SpecLE] using hab
      exact hEq ▸ ha
    · have hds : d = s := by simpa [SpecLE] using hs.1 d hd
      exact ⟨d, hd, hds ▸ hsU⟩
  exact onePointNat_not_isOpen_singleton_infty ((hS.isOpen_iff_isScottOpenSpec _).2 hscott)

end TopologyByExample.OpenProblems.Solutions.Sweep30GUpperRat
