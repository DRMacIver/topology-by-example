/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import Mathlib.Tactic
import TopologyByExample.Cardinals.ForcingBaseTwin006
import TopologyByExample.OpenProblems.Resolved.UltrametricLength
import TopologyByExample.Theorems.NyikosExtensions.Basic
import TopologyByExample.Theorems.PseudocompactBaire
import TopologyByExample.OpenProblems.Resolved.DyadicBoxes

/-!
# The least size of a dense pseudocompact subgroup under GCH

Let `K` be an infinite compact Hausdorff group and let `δ` be the least cardinal such that the
weight of `K` is at most `2 ^ δ`. Under the generalized continuum hypothesis the least cardinality
of a dense pseudocompact subgroup of `K` is `δ ^ ℵ₀`. W. W. Comfort and L. C. Robertson asked
whether this formula is a theorem of ZFC.

One inequality holds in ZFC. For the other one let `G` be a dense pseudocompact subgroup with `κ`
elements. Then `δ ≤ κ`, since the weight of `K` is at most `2 ^ κ`. Under GCH we have `δ ^ ℵ₀ ≤ κ`
if `δ < κ` or if the cofinality of `κ` is uncountable. If `δ = κ` has countable cofinality, then `G`
is the union of countably many smaller sets. By the Baire category theorem one of them generates a
subgroup whose closure is open. This subgroup has finitely many cosets, so `K` has a dense set with
fewer than `δ` elements and the weight of `K` is too small.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PseudocompactDensity

/-- The weight of a regular space is bounded by the size of a dense set. -/
theorem topWeight_le_two_pow {X : Type} [TopologicalSpace X] [RegularSpace X] {D : Set X}
    (hD : Dense D) {μ : Cardinal.{0}} (hμ : ℵ₀ ≤ μ) (h : #D ≤ μ) : topWeight X ≤ 2 ^ μ := by
  have h1 : Cardinals.weight X ≤ 2 ^ μ := (Cardinals.weight_le_two_pow_density X).trans
    (power_le_power_left two_ne_zero ((Cardinals.density_le_iff hμ).2 ⟨D, hD, h⟩))
  obtain ⟨B, hB, hB'⟩ := (Cardinals.weight_le_iff (hμ.trans (cantor μ).le)).1 h1
  exact (Nyikos.topWeight_le hB).trans hB'

theorem aleph0_le_topWeight (X : Type) [TopologicalSpace X] [T0Space X] [Infinite X] :
    ℵ₀ ≤ topWeight X := by
  obtain ⟨B, hB, hB'⟩ := Nyikos.exists_basis X
  rw [← hB', ← infinite_iff]
  by_contra h
  have : Finite B := not_infinite_iff_finite.1 h
  refine not_finite_iff_infinite.2 ‹Infinite X›
    (Finite.of_injective (fun x : X ↦ {U : B | x ∈ U.val}) fun x y hxy ↦ ?_)
  refine (hB.inseparable_iff.2 fun U hU ↦ ?_).eq
  exact Set.ext_iff.1 hxy ⟨U, hU⟩

variable {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
  [Infinite K]

/-- An infinite compact group has no isolated points. -/
theorem not_isOpen_singleton (x : K) : ¬IsOpen {x} := by
  intro h
  have h1 : IsOpen ({1} : Set K) := by
    have h2 := h.preimage (continuous_const_mul x)
    have h3 : (fun y ↦ x * y) ⁻¹' {x} = {1} := by
      ext y
      exact mul_eq_left
    rwa [h3] at h2
  have := discreteTopology_of_isOpen_singleton_one h1
  exact not_finite_iff_infinite.2 ‹Infinite K› finite_of_compact_of_discrete

/-- If countably many closed sets cover a dense pseudocompact subset, then one of them contains a
nonempty open set. -/
theorem exists_open_subset {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    {G : Set X} (hd : Dense G) [PseudocompactSpace G] {ι : Type} [Countable ι] {F : ι → Set X}
    (hF : ∀ i, IsClosed (F i)) (h : G ⊆ ⋃ i, F i) :
    ∃ i, ∃ O : Set X, IsOpen O ∧ O.Nonempty ∧ O ⊆ F i := by
  have : Nonempty G := hd.nonempty.to_subtype
  have : BaireSpace G := PseudocompactSpace.baireSpace_of_completelyRegularSpace
  obtain ⟨i, x, hx⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (hF i).preimage continuous_subtypeVal : ∀ i, IsClosed ((↑) ⁻¹' F i : Set G))
    (by rw [← preimage_iUnion]; exact eq_univ_of_forall fun x ↦ h x.property)
  obtain ⟨V, hV, hVo, hxV⟩ := mem_interior.1 hx
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hVo
  refine ⟨i, O, hO, ⟨x, hxV⟩, (hd.open_subset_closure_inter hO).trans ?_⟩
  exact closure_minimal (fun y hy ↦ hV (show (⟨y, hy.2⟩ : G) ∈ (↑) ⁻¹' O from hy.1)) (hF i)

variable [T2Space K] {G : Set K} (hd : Dense G) [PseudocompactSpace G]

include hd

theorem not_countable : ¬G.Countable := by
  intro h
  have : Countable G := h.to_subtype
  obtain ⟨x, O, hO, ⟨y, hy⟩, hOx⟩ := exists_open_subset hd (ι := G) (F := fun x ↦ {x.val})
    (fun _ ↦ isClosed_singleton) fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, rfl⟩
  have h1 : O = {y} := subset_antisymm
    (fun z hz ↦ (hOx hz : z = x.val).trans (hOx hy : y = x.val).symm) (singleton_subset_iff.2 hy)
  exact not_isOpen_singleton y (h1 ▸ hO)

omit [Infinite K] in
/-- If countably many sets cover a dense pseudocompact subset, then the size of one of them bounds
the weight of the compact group. -/
theorem exists_topWeight_le {ι : Type} [Countable ι] {A : ι → Set K} (h : G ⊆ ⋃ i, A i) :
    ∃ i, topWeight K ≤ 2 ^ max #(A i) ℵ₀ := by
  obtain ⟨i, O, hO, ⟨x, hx⟩, hOi⟩ := exists_open_subset hd
    (F := fun i ↦ closure (Subgroup.closure (A i) : Set K)) (fun _ ↦ isClosed_closure)
    (h.trans (iUnion_mono fun i ↦ Subgroup.subset_closure.trans subset_closure))
  let H := (Subgroup.closure (A i)).topologicalClosure
  have h1 : IsOpen (H : Set K) := H.isOpen_of_mem_nhds (mem_of_superset (hO.mem_nhds hx) hOi)
  have : Finite (K ⧸ H) := H.quotient_finite_of_isOpen h1
  let φ (p : (K ⧸ H) × Subgroup.closure (A i)) : K := p.1.out * p.2.val
  refine ⟨i, topWeight_le_two_pow (D := range φ) (fun k ↦ ?_) (le_max_right _ _) ?_⟩
  · have h2 : (QuotientGroup.mk k : K ⧸ H).out⁻¹ * k ∈ H :=
      QuotientGroup.eq.1 (QuotientGroup.out_eq' (QuotientGroup.mk k : K ⧸ H))
    have h3 := map_mem_closure (continuous_const_mul (QuotientGroup.mk k : K ⧸ H).out) h2
      (t := range φ) fun y hy ↦ ⟨(QuotientGroup.mk k, ⟨y, hy⟩), rfl⟩
    rwa [mul_inv_cancel_left] at h3
  · refine mk_range_le.trans ?_
    rw [mk_prod, lift_id, lift_id]
    refine (mul_le_mul' (lt_aleph0_of_finite (K ⧸ H)).le
      (UltrametricLength.mk_closure_le _)).trans ?_
    exact (mul_le_mul' (le_max_right _ _) le_rfl).trans (mul_eq_self (le_max_right _ _)).le

/-- The lower bound under GCH. -/
theorem power_le (h : Cardinals.GCH.{0}) {δ : Cardinal.{0}} (h1 : topWeight K ≤ 2 ^ δ)
    (h2 : ∀ μ : Cardinal.{0}, topWeight K ≤ 2 ^ μ → δ ≤ μ) : δ ^ (ℵ₀ : Cardinal.{0}) ≤ #G := by
  have h3 : ℵ₀ < #G := not_le.1 fun h4 ↦ not_countable hd (le_aleph0_iff_set_countable.1 h4)
  have hδ : ℵ₀ ≤ δ := by
    by_contra! h4
    exact ((aleph0_le_topWeight K).trans h1).not_gt (power_lt_aleph0 (ofNat_lt_aleph0 (n := 2)) h4)
  have key (μ : Cardinal.{0}) (hμ : ℵ₀ ≤ μ) (hμG : μ < #G) : μ ^ (ℵ₀ : Cardinal.{0}) ≤ #G := by
    calc
      μ ^ (ℵ₀ : Cardinal.{0}) ≤ (2 ^ μ) ^ (ℵ₀ : Cardinal.{0}) := power_le_power_right (cantor μ).le
      _ = Order.succ μ := by rw [← power_mul, mul_aleph0_eq hμ, h μ hμ]
      _ ≤ #G := Order.succ_le_of_lt hμG
  rcases (h2 _ (topWeight_le_two_pow hd h3.le le_rfl)).lt_or_eq with h4 | rfl
  · exact key δ hδ h4
  have h4 : ℵ₀ ≤ (#G).ord.cof := Ordinal.aleph0_le_cof_iff.2
    (Ordinal.one_lt_cof_iff.2 (isSuccLimit_ord hδ))
  rcases h4.eq_or_lt with h5 | h5
  · exfalso
    obtain ⟨S, hS, hS'⟩ := Order.exists_cof_eq (#G).ord.ToType
    rw [Ordinal.cof_toType, ← h5] at hS'
    have : Countable S := (le_aleph0_iff_set_countable.1 hS'.le).to_subtype
    obtain ⟨e⟩ := Cardinal.eq.1 (mk_ord_toType #G).symm
    obtain ⟨s, h6⟩ := exists_topWeight_le hd (A := fun s : S ↦ (↑) '' (e ⁻¹' Iic s.val))
      fun x hx ↦ by
      obtain ⟨s, hs, hxs⟩ := hS (e ⟨x, hx⟩)
      exact mem_iUnion.2 ⟨⟨s, hs⟩, ⟨x, hx⟩, hxs, rfl⟩
    refine (h2 _ h6).not_gt (max_lt (mk_image_le.trans_lt ?_) h3)
    rw [mk_preimage_equiv]
    have h7 : #(Iic s.val) < #(#G).ord.ToType := mk_Iic_lt s.val
      (by rw [mk_ord_toType]; exact (Ordinal.type_toType _).symm) (by rw [mk_ord_toType]; exact hδ)
    rwa [mk_ord_toType] at h7
  · refine Cardinals.countable_power_le_of_bounded hδ h5 fun μ hμ ↦ ?_
    exact (power_le_power_right (le_max_left μ ℵ₀)).trans
      (key _ (le_max_right _ _) (max_lt hμ h3))

omit hd [Infinite K] in
/-- Under GCH the least size of a dense pseudocompact subgroup of an infinite compact group is given
by the formula of Comfort and Robertson. -/
public theorem op1532_of_gch (h : Cardinals.GCH.{0}) :
    Opit1GeneralContinuaAlgCp.ComfortRobertsonPseudocompactDensityFormulaZfc := by
  intro K _ _ _ _ _ _ dP logW
  have h1 : topWeight K ≤ 2 ^ logW :=
    csInf_mem (s := {κ : Cardinal.{0} | topWeight K ≤ 2 ^ κ}) ⟨topWeight K, (cantor _).le⟩
  have h2 (μ : Cardinal.{0}) (hμ : topWeight K ≤ 2 ^ μ) : logW ≤ μ := csInf_le' hμ
  have hδ : ℵ₀ ≤ logW := by
    by_contra! h4
    exact ((aleph0_le_topWeight K).trans h1).not_gt (power_lt_aleph0 (ofNat_lt_aleph0 (n := 2)) h4)
  obtain ⟨G, hG, hG', hG''⟩ := exists_subgroup K hδ h1
  let D := {κ : Cardinal.{0} | ∃ G : Subgroup K,
    Dense (G : Set K) ∧ PseudocompactSpace (G : Set K) ∧ #(G : Set K) = κ}
  have hD : #(G : Set K) ∈ D := ⟨G, hG, hG', rfl⟩
  refine le_antisymm ((csInf_le' hD).trans hG'') (le_csInf ⟨_, hD⟩ ?_)
  rintro _ ⟨G, hG, hG', rfl⟩
  exact power_le hG h h1 h2

end TopologyByExample.OpenProblems.Resolved.PseudocompactDensity
