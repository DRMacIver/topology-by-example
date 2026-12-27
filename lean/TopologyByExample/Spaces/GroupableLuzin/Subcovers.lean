/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GroupableLuzin.Extension
public import TopologyByExample.Theorems.OmegaGroupableImages
public import TopologyByExample.Theorems.PairAlphaGroupable
public import TopologyByExample.Theorems.OmegaLindelofPowers
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import all TopologyByExample.Theorems.CoverGames

/-!
# Groupability from extensions of countable covers

A countable ω-cover can be grouped by extending it to an analytic superset and
restricting a grouping there. Choosing just one lift for each original cover
member ensures that the restrictions of distinct lifted members remain distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.GroupableLuzin

open Cardinal TopologicalSpace LuzinGeneric

open SelectionPrinciples CoverGames MeasureTheory

variable {X : Type} [TopologicalSpace X]

/-- Every analytic subspace admits groupable ω-subcovers. -/
theorem groupable_of_analytic {T : Set X} (h : AnalyticSet T) : OmegaChooseGroupable T := by
  obtain ⟨Z, t, p, f, hf, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp h
  exact OmegaChooseGroupable.image hf.rangeFactorization rangeFactorization_surjective
    (OmegaChooseGroupable.of_polish ⟨inferInstance, inferInstance⟩)

/-- It suffices to extend each countable open family covering the finite subsets to
some larger subspace with groupable ω-subcovers. -/
theorem groupable_of_extension [SecondCountableTopology X] {Y : Set X}
    (h : ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → OmegaCovers U Y →
      ∃ T : Set X, Y ⊆ T ∧ OmegaChooseGroupable T ∧ OmegaCovers U T) :
    OmegaChooseGroupable Y := by
  classical
  intro A hA
  have hl : CountableSubcover .omega Y :=
    countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance
  have hw : Legal .omega A := by
    refine ⟨hA.1.nonempty, hA.1.isOpen, fun _ ↦ hA.1.not_univ, fun s hs ↦ ?_⟩
    change s.Finite at hs
    simpa only [hs.coe_toFinset] using hA.2.finite_subset hs.toFinset
  obtain ⟨V, hv, hc, hcov⟩ := hl.out A hw
  obtain ⟨v, hvm, _⟩ := hcov ∅ finite_empty
  obtain ⟨e, he⟩ := hc.exists_eq_range ⟨v, hvm⟩
  have hmem (i) : e i ∈ A := hv (he.symm ▸ mem_range_self i)
  choose! W ho hW using fun u (hu : u ∈ A) ↦ isOpen_induced_iff.mp (hA.1.isOpen _ hu)
  let U (i : ℕ) : Set X := W (e i)
  have hu : OmegaCovers U Y := by
    intro s hs
    let t := s.preimage (Subtype.val : Y → X) Subtype.val_injective.injOn
    obtain ⟨u, hu, ht⟩ := hcov t t.finite_toSet
    obtain ⟨i, rfl⟩ := he.subset hu
    refine ⟨i, fun x hx ↦ ?_⟩
    have him : (⟨x, hs hx⟩ : Y) ∈ e i := ht (Finset.mem_preimage.mpr hx)
    rw [← hW _ (hmem i)] at him
    exact him
  obtain ⟨T, hsub, hg, ht⟩ := h U (fun i ↦ ho _ (hmem i)) hu
  let D (i : ℕ) : Set T := Subtype.val ⁻¹' U i
  let p : Y → T := inclusion hsub
  have heq (i) : p ⁻¹' D i = e i := hW _ (hmem i)
  have hd : range D ∈ omegaCovers T := by
    refine mem_omegaCovers_of_forall_finset_subset (forall_mem_range.mpr fun i ↦
      (ho _ (hmem i)).preimage continuous_subtypeVal) ?_ fun s ↦ ?_
    · rintro ⟨i, hi⟩
      have hu := hmem i
      rw [← heq, hi, preimage_univ] at hu
      exact hA.1.not_univ hu
    · obtain ⟨i, hi⟩ := ht (s.image Subtype.val) fun x hx ↦ by
        obtain ⟨u, _, rfl⟩ := Finset.mem_image.mp hx
        exact u.property
      exact ⟨_, mem_range_self i, fun y hy ↦ hi (Finset.mem_image_of_mem _ hy)⟩
  obtain ⟨B, hB, hb⟩ := hg _ hd
  have hA' : (Set.preimage p) '' B ⊆ A := by
    rintro _ ⟨u, hu, rfl⟩
    obtain ⟨i, rfl⟩ := hB hu
    rw [heq]
    exact hmem i
  refine ⟨_, hA', hb.image (Set.preimage p) ?_ ?_ p (fun _ _ ↦ Subset.rfl)⟩
  · intro u hu v hv huv
    obtain ⟨i, rfl⟩ := hB hu
    obtain ⟨j, rfl⟩ := hB hv
    rw [heq, heq] at huv
    simp only [D, U, huv]
  · intro u hu
    have h' := hA' (mem_image_of_mem _ hu)
    exact ⟨hA.1.isOpen _ h', fun he ↦ hA.1.not_univ (he ▸ h')⟩

variable [MeasurableSpace X] [BorelSpace X] [PolishSpace X] {Y : Set X}

/-- Each Borel trace of the enlargement has groupable ω-subcovers. -/
theorem ExtendsCovers.groupable_inter (h : ExtendsCovers Y) {D : Set X}
    (hD : MeasurableSet D) : OmegaChooseGroupable (Y ∩ D : Set X) := by
  apply groupable_of_extension
  intro U ho hc
  let W (i : ℕ) := U i ∪ Dᶜ
  have hw : OmegaCovers W Y := by
    classical
    intro s hs
    obtain ⟨i, hi⟩ := hc (s.filter (· ∈ D)) fun x hx ↦ by
      obtain ⟨hx, hxD⟩ := Finset.mem_filter.mp hx
      exact ⟨hs hx, hxD⟩
    exact ⟨i, fun x hx ↦ or_iff_not_imp_right.mpr fun hxD ↦
      hi (Finset.mem_filter.mpr ⟨hx, not_not.mp hxD⟩)⟩
  obtain ⟨T, hyt, ht, _, hw⟩ := h W (fun i ↦ (ho i).measurableSet.union hD.compl) hw
  refine ⟨T ∩ D, inter_subset_inter_left _ hyt, groupable_of_analytic
    (ht.inter hD).analyticSet, ?_⟩
  intro s hs
  obtain ⟨i, hi⟩ := hw s (hs.trans inter_subset_left)
  exact ⟨i, fun x hx ↦ (hi hx).resolve_right (not_not.mpr (hs hx).2)⟩

/-- The whole enlargement has groupable ω-subcovers. -/
theorem ExtendsCovers.groupable (h : ExtendsCovers Y) : OmegaChooseGroupable Y := by
  have hg := h.groupable_inter MeasurableSet.univ
  rw [Set.inter_univ] at hg
  exact hg

end TopologyByExample.GroupableLuzin
