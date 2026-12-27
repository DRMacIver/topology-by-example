/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopiesPowers
public import TopologyByExample.Theorems.PolishSpacesOrderDim
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.ProjectiveProperties
import Mathlib.Topology.Separation.GDelta

/-!
# Bernstein sets and images onto Baire space

A codense subset of the line meeting every uncountable closed
subset maps continuously onto Baire space. Every fibre of a suitable
map on a Polish superspace contains a Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RealBernstein

/-- A set hitting every uncountable closed set of reals. -/
abbrev Hits (S : Set ℝ) : Prop :=
  ∀ C : Set ℝ, IsClosed C → ¬ C.Countable → (C ∩ S).Nonempty

variable {S : Set ℝ}

/-- Such a set is dense in the line. -/
theorem Hits.dense (h : Hits S) : Dense S := by
  refine dense_iff_inter_open.mpr ?_
  rintro U ho ⟨x, hx⟩
  obtain ⟨r, hr, hv⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (ho.mem_nhds hx)
  rw [Real.closedBall_eq_Icc] at hv
  have hu : ¬ (Icc (x - r) (x + r)).Countable := by
    intro hc
    have he := hc.le_aleph0
    rw [mk_Icc_real (by linarith)] at he
    exact aleph0_lt_continuum.not_ge he
  obtain ⟨y, hy, hys⟩ := h _ isClosed_Icc hu
  exact ⟨y, hv hy, hys⟩

/-- Every compact subset is countable if the complement hits. -/
theorem Hits.compactSetsCountable (h : Hits Sᶜ) : CompactSetsCountable S := by
  intro K hk
  apply countable_of_injective_of_countable_image Subtype.val_injective.injOn
  by_contra hu
  obtain ⟨x, ⟨y, _, rfl⟩, hx⟩ := h _ (hk.image continuous_subtypeVal).isClosed hu
  exact hx y.property

/-- A subspace dense and codense in the line is nowhere locally compact. -/
theorem nowhere_of_dense (hs : Dense S) (hc : Dense Sᶜ) : NowhereLocallyCompactSpace S where
  out K hk := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
    have hxU : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U by rw [he]; exact hx
    obtain ⟨y, hy, hn⟩ := hc.inter_open_nonempty U hu ⟨_, hxU⟩
    have hm : U ∩ S ⊆ (Subtype.val '' K : Set ℝ) := by
      rintro z ⟨hz, hzs⟩
      refine ⟨⟨z, hzs⟩, interior_subset ?_, rfl⟩
      rw [← he]
      exact hz
    obtain ⟨z, _, rfl⟩ := closure_minimal hm (hk.image continuous_subtypeVal).isClosed
      (hs.open_subset_closure_inter hu hy)
    exact hn z.property

/-- A dense codense subset of the line is contained in a copy of
Baire space squared. -/
theorem exists_square (hs : Dense S) (hc : Dense Sᶜ) :
    ∃ Y : Set ℝ, S ⊆ Y ∧ Nonempty (Y ≃ₜ ((ℕ → ℕ) × (ℕ → ℕ))) := by
  obtain ⟨D, hd, hd', hdc⟩ := hc.exists_countable_dense_subset
  have he : S ⊆ Dᶜ := subset_compl_comm.mp hd
  have hg := hs.mono he
  have : Nonempty (Dᶜ : Set ℝ) := hg.nonempty.to_subtype
  have : PolishSpace (Dᶜ : Set ℝ) := hd'.isGδ_compl.polishSpace
  have : NowhereLocallyCompactSpace (Dᶜ : Set ℝ) :=
    nowhere_of_dense hg (by simpa using hdc)
  have : EmbeddableInRealLine (Dᶜ : Set ℝ) := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : ZeroDimensionalSpace (Dᶜ : Set ℝ) :=
    PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
  obtain ⟨e⟩ :=
    PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish
      (X := (Dᶜ : Set ℝ))
  let g := Homeomorph.piCongrLeft (Y := fun _ ↦ ℕ) Equiv.natSumNatEquivNat.symm
  exact ⟨_, he, ⟨(e.trans g).trans Homeomorph.sumArrowHomeomorphProdArrow⟩⟩

/-- Every codense hitting set maps continuously onto Baire space. -/
theorem Hits.surjection (h : Hits S) (hc : Dense Sᶜ) :
    ∃ f : S → (ℕ → ℕ), Continuous f ∧ Surjective f := by
  obtain ⟨Y, hs, ⟨e⟩⟩ := exists_square h.dense hc
  let f := Prod.fst ∘ e ∘ Set.inclusion hs
  refine ⟨f, continuous_fst.comp (e.continuous.comp (continuous_inclusion hs)), fun x ↦ ?_⟩
  let g := fun y : ℕ → ℕ ↦ (e.symm (x, y)).val
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.comp
    (e.symm.isEmbedding.comp (isEmbedding_prodMkRight x))
  have hu : ¬ CompactSetsCountable (ℕ → ℕ) := fun h ↦
    (not_subsingleton_iff_nontrivial.mpr inferInstance) (CompactSetsCountable.power_iff.mp h)
  unfold CompactSetsCountable at hu
  push Not at hu
  obtain ⟨K, hk, hn⟩ := hu
  have hnc : ¬ (g '' K).Countable :=
    fun ha ↦ hn (countable_of_injective_of_countable_image hg.injective.injOn ha)
  obtain ⟨_, ⟨y, _, rfl⟩, ha⟩ := h _ (hk.image hg.continuous).isClosed hnc
  refine ⟨⟨g y, ha⟩, ?_⟩
  change (e (e.symm (x, y))).1 = x
  rw [e.apply_symm_apply]

/-- Bernstein sets fail projective Menger selection. -/
theorem Hits.not_projectivelyMenger (h : Hits S) (hc : Dense Sᶜ) :
    ¬ ProjectivelyMenger S := by
  obtain ⟨f, hf, hs⟩ := h.surjection hc
  exact fun hm ↦ (not_compactSpace_iff.mpr inferInstance)
    (CoverGames.compact_of_power (hm _ f hf hs))

end TopologyByExample.RealBernstein
