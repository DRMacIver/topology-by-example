/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Exclusion.SmallOrbits
public import TopologyByExample.Theorems.Sapirovskii.Mapping
public import TopologyByExample.Theorems.DeLaVega.GdeltaDensity

/-!
# Countable π-character in a closed Gδ subspace

In a compact Hausdorff space a countable local π-base relative to a
closed Gδ can be lifted to the ambient space. Under CH, Šapirovskiĭ's
dichotomy thus gives a Gδ-dense set of points of countable π-character
in a compact Hausdorff space without a copy of βℕ.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function Cardinal

namespace TopologyByExample.CubeBeta

open Sapirovskii

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  {F : Set X}

/-- Finite intersections of shrinkings of a Gδ representation are cofinal
among the open neighbourhoods of the closed set. -/
theorem countable_tubes (hc : IsClosed F) (hg : IsGδ F) :
    ∃ U : Finset ℕ → Set X, (∀ s, IsOpen (U s) ∧ F ⊆ U s) ∧
      ∀ V, IsOpen V → F ⊆ V → ∃ s, U s ⊆ V := by
  obtain ⟨A, ha, he⟩ := hg.eq_iInter_nat
  choose B hb hm hs using fun n ↦ normal_exists_closure_subset hc (ha n)
    (he.subset.trans (iInter_subset A n))
  let U (s : Finset ℕ) := ⋂ n ∈ s, B n
  refine ⟨U, fun s ↦ ⟨isOpen_biInter_finset (fun n _ ↦ hb n),
    subset_iInter₂ fun n _ ↦ hm n⟩, ?_⟩
  intro V hv hf
  have hcov : Vᶜ ⊆ ⋃ n, (closure (B n))ᶜ := by
    intro x hx
    by_contra hn
    apply hx
    apply hf
    rw [he]
    exact mem_iInter.mpr fun n ↦ hs n <| not_not.mp fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩)
  obtain ⟨s, h⟩ := hv.isClosed_compl.isCompact.elim_finite_subcover _
    (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  refine ⟨s, fun x hx ↦ ?_⟩
  by_contra hn
  obtain ⟨n, hn, he⟩ := mem_iUnion₂.mp (h hn)
  exact he (subset_closure (mem_iInter₂.mp hx n hn))

private theorem expand {B : Set F} (ho : IsOpen B) (hn : B.Nonempty) :
    ∃ W : Set X, IsOpen W ∧ (F ∩ W).Nonempty ∧
      (Subtype.val : F → X) ⁻¹' closure W ⊆ B := by
  obtain ⟨O, ho, he⟩ := IsEmbedding.subtypeVal.isInducing.isOpen_iff.mp ho
  obtain ⟨x, hx⟩ := hn
  rw [← he] at hx ⊢
  obtain ⟨W, hw, hm, hs⟩ := normal_exists_closure_subset isClosed_singleton ho
    (singleton_subset_iff.mpr (show x.val ∈ O from hx))
  exact ⟨W, hw, ⟨x.val, x.property, hm rfl⟩, preimage_mono hs⟩

theorem lift_pi_bound (hc : IsClosed F) (hg : IsGδ F) {κ : Cardinal}
    (hk : ℵ₀ ≤ κ) {x : F} (hx : OpenProblems.topPiCharacterAt F x ≤ κ) :
    OpenProblems.topPiCharacterAt X x.val ≤ κ := by
  obtain ⟨B, ⟨ho, hp⟩, hb⟩ := topPiCharacterAt_le_iff.mp hx
  choose W hw hn hs using fun b : B ↦ expand (ho _ b.property).1 (ho _ b.property).2
  obtain ⟨U, hu, h⟩ := countable_tubes hc hg
  let V (p : B × Finset ℕ) := W p.1 ∩ U p.2
  have hv : #(B × Finset ℕ) ≤ κ := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hb (mk_le_aleph0.trans hk)).trans_eq (mul_eq_self hk)
  refine topPiCharacterAt_le_iff.mpr ⟨range V, ⟨?_, ?_⟩, mk_range_le.trans hv⟩
  · rintro _ ⟨⟨b, s⟩, rfl⟩
    obtain ⟨y, hy, hy'⟩ := hn b
    exact ⟨(hw b).inter (hu s).1, y, hy', (hu s).2 hy⟩
  intro O hv hx
  obtain ⟨b, hb, hbo⟩ := hp _ (hv.preimage continuous_subtypeVal) hx
  let i : B := ⟨b, hb⟩
  have he : F ⊆ O ∪ (closure (W i))ᶜ := by
    intro y hy
    refine or_iff_not_imp_right.mpr fun hn ↦ ?_
    exact hbo (hs i (show (⟨y, hy⟩ : F) ∈ _ from not_not.mp hn))
  obtain ⟨s, hs⟩ := h _ (hv.union isClosed_closure.isOpen_compl) he
  exact ⟨V (i, s), mem_range_self _, fun _ hz ↦
    (hs hz.2).resolve_right (not_not.mpr (subset_closure hz.1))⟩

theorem small_pi_of_relative (hc : IsClosed F) (hg : IsGδ F)
    {x : F} (hx : x ∈ smallPi F) : x.val ∈ smallPi X :=
  lift_pi_bound hc hg le_rfl hx

theorem small_pi_closed_ch (hch : Cardinal.continuum.{0} = aleph 1)
    (hb : ¬ContainsBetaNat X) (hc : IsClosed F) (hn : F.Nonempty) :
    ∃ x : F, x ∈ smallPi F := by
  have : CompactSpace F := isCompact_iff_compactSpace.mp hc.isCompact
  have : Nonempty F := hn.to_subtype
  refine (exists_isClosedEmbedding_ultrafilter_or_topPiCharacterAt_le_aleph0 hch
    (X := F)).resolve_left ?_
  rintro ⟨e, he⟩
  exact hb ⟨_, IsEmbedding.subtypeVal.comp he.isEmbedding⟩

theorem refine_gdelta (hg : IsGδ F) (hn : F.Nonempty) :
    ∃ H ⊆ F, IsClosed H ∧ IsGδ H ∧ H.Nonempty := by
  obtain ⟨U, hu, he⟩ := hg.eq_iInter_nat
  obtain ⟨x, hx⟩ := hn
  rw [he, mem_iInter] at hx
  choose Z hc hG hz hd using fun n ↦
    OpenProblems.Solutions.TbeOp0080.exists_isClosed_isGδ_mem_disjoint
      (hu n).isClosed_compl (not_not.mpr (hx n))
  refine ⟨_, ?_, isClosed_iInter hc, .iInter hG, x, mem_iInter.mpr hz⟩
  rw [he]
  exact fun _ hy ↦ mem_iInter.mpr fun n ↦ not_not.mp (disjoint_left.mp (hd n)
    (mem_iInter.mp hy n))

theorem small_pi_gdelta_dense (hch : Cardinal.continuum.{0} = aleph 1)
    (hb : ¬ContainsBetaNat X) (hg : IsGδ F) (hn : F.Nonempty) :
    (F ∩ smallPi X).Nonempty := by
  obtain ⟨H, hs, hc, he, hx⟩ := refine_gdelta hg hn
  obtain ⟨y, hy⟩ := small_pi_closed_ch hch hb hc hx
  exact ⟨y.val, hs y.property, small_pi_of_relative hc he hy⟩

theorem small_pi_dense (hch : Cardinal.continuum.{0} = aleph 1)
    (hb : ¬ContainsBetaNat X) : Dense (smallPi X) :=
  dense_iff_inter_open.mpr fun _ ho hn ↦ small_pi_gdelta_dense hch hb ho.isGδ hn

end TopologyByExample.CubeBeta
