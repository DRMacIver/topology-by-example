/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionCosetsSection
public import TopologyByExample.Theorems.DispersionGroups
public import TopologyByExample.Theorems.SierpinskiRationals
public import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Products with countable coset spaces

A compact first countable subgroup of countable index in a Hausdorff group is
a topological factor. When the group is first countable and the subgroup is
closed and normal, the complementary factor is either finite discrete,
discrete countably infinite, or homeomorphic to the rationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace Topology

namespace TopologyByExample.DispersionCosets

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The quotient by a nontrivial identity path component is countable whenever
a countable set disperses the group. -/
theorem countable_cosets [h : HasCountableDispersionSet G]
    (hn : ¬ (pathComponent (1 : G)).Subsingleton) :
    Countable (G ⧸ Subgroup.pathComponentOne G) := by
  obtain ⟨D, hc, hd⟩ := h.exists_set
  have : Countable D := hc
  let H := Subgroup.pathComponentOne G
  have hcov := DispersionGroups.cover hd isPathConnected_pathComponent.isConnected.isPreconnected hn
  refine countable_univ_iff.mp ((countable_range
    (fun d : D ↦ (d.val : G ⧸ H))).mono fun q _ ↦ ?_)
  obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective q
  obtain ⟨d, z, hz, he⟩ := mem_iUnion.mp (hcov.ge (mem_univ x))
  refine ⟨d, ?_⟩
  change d.val / z = x at he
  change (d.val : G ⧸ H) = (x : G ⧸ H)
  rw [← he, QuotientGroup.mk_div, (QuotientGroup.eq_one_iff z).mpr (show z ∈ H from hz), div_one]

/-- A continuous section of the projection recovers the group as a product of spaces. -/
theorem product_of_section (H : Subgroup G) (s : C(G ⧸ H, G))
    (hs : ∀ q, (s q : G ⧸ H) = q) : Nonempty (G ≃ₜ H × (G ⧸ H)) := by
  let q : G → G ⧸ H := QuotientGroup.mk
  have hq : Continuous q := QuotientGroup.continuous_mk
  have ha (x : G) : (s (q x))⁻¹ * x ∈ H := QuotientGroup.eq.mp (hs (q x))
  have hb (a : H × (G ⧸ H)) : q (s a.2 * a.1.val) = a.2 := by
    refine Eq.trans ?_ (hs a.2)
    symm
    apply QuotientGroup.eq.mpr
    rw [inv_mul_cancel_left]
    exact a.1.property
  exact ⟨{
    toFun := fun x ↦ (⟨(s (q x))⁻¹ * x, ha x⟩, q x)
    invFun := fun a ↦ s a.2 * a.1.val
    left_inv := fun x ↦ mul_inv_cancel_left _ _
    right_inv := fun a ↦ Prod.ext (Subtype.ext (show
      (s (q (s a.2 * a.1.val)))⁻¹ * (s a.2 * a.1.val) = a.1.val by
        rw [hb, inv_mul_cancel_left])) (hb a)
    continuous_toFun := (((s.continuous.comp hq).inv.mul continuous_id).subtype_mk ha).prodMk hq
    continuous_invFun := (s.continuous.comp continuous_snd).mul
      (continuous_subtypeVal.comp continuous_fst)
  }⟩

/-- Each fibre of the coset projection inherits first countability from the subgroup. -/
theorem firstCountable_fibre (H : Subgroup G) [FirstCountableTopology H] (y : G ⧸ H) :
    FirstCountableTopology ((QuotientGroup.mk : G → G ⧸ H) ⁻¹' {y}) := by
  obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective y
  let D := (QuotientGroup.mk : G → G ⧸ H) ⁻¹' {(x : G ⧸ H)}
  have he : IsEmbedding (fun z : D ↦ x⁻¹ * z.val) :=
    (Homeomorph.mulLeft x⁻¹).isEmbedding.comp IsEmbedding.subtypeVal
  have hm (z : D) : x⁻¹ * z.val ∈ H :=
    QuotientGroup.eq.mp (show (x : G ⧸ H) = (z.val : G ⧸ H) from Eq.symm z.property)
  exact (he.codRestrict (H : Set G) hm).firstCountableTopology

/-- A Hausdorff group is homeomorphic to the product of a compact first countable
subgroup of countable index with its coset space. Normality is unnecessary. -/
theorem product_of_compact [T2Space G] (H : Subgroup G) [FirstCountableTopology H]
    [Countable (G ⧸ H)] (hc : IsCompact (H : Set G)) :
    Nonempty (G ≃ₜ H × (G ⧸ H)) := by
  have hs : Surjective (QuotientGroup.mk : G → G ⧸ H) := QuotientGroup.mk_surjective
  obtain ⟨s, h, -⟩ := extend_section_of_closed (p := surjInv hs) QuotientGroup.continuous_mk
    QuotientGroup.isOpenMap_coe (QuotientGroup.isClosedMap_coe hc) hs (firstCountable_fibre H)
    isClosed_empty (continuousOn_empty _) (fun y _ ↦ rightInverse_surjInv hs y)
  exact product_of_section H s h

/-- For a closed normal subgroup of countable index, a first countable group
is homeomorphic to the product of the subgroup and the quotient. -/
theorem product [FirstCountableTopology G] (H : Subgroup G) [H.Normal]
    [Countable (G ⧸ H)] (hc : IsClosed (H : Set G)) :
    Nonempty (G ≃ₜ H × (G ⧸ H)) := by
  let := hc
  obtain ⟨s, hs⟩ := exists_section (QuotientGroup.isOpenMap_coe (N := H))
    QuotientGroup.mk_surjective
  exact product_of_section H s hs

/-- Connected groups admit no proper closed normal subgroup of countable index. -/
theorem eq_univ [PreconnectedSpace G] (H : Subgroup G) [H.Normal] [Countable (G ⧸ H)]
    (hc : IsClosed (H : Set G)) : (H : Set G) = univ := by
  let := hc
  have h : IsPreconnected (range (QuotientGroup.mk : G → G ⧸ H)) :=
    isPreconnected_range QuotientGroup.continuous_mk
  refine eq_univ_of_forall fun x ↦ (QuotientGroup.eq_one_iff _).mp ?_
  exact h.subsingleton (mem_range_self x) ⟨1, QuotientGroup.mk_one H⟩

/-- A first countable Hausdorff countable group is finite discrete, countably
infinite discrete or homeomorphic to the rationals. -/
theorem countable_group [T2Space G] [FirstCountableTopology G] [Countable G] :
    (∃ n : ℕ, Nonempty (G ≃ₜ Fin (n + 1))) ∨ Nonempty (G ≃ₜ ℕ) ∨ Nonempty (G ≃ₜ ℚ) := by
  by_cases h : DiscreteTopology G
  · rcases finite_or_infinite G with hfin | hinf
    · let := Fintype.ofFinite G
      obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Fintype.card_pos (α := G)).ne'
      exact Or.inl ⟨n, ⟨(Fintype.equivFinOfCardEq hn).toHomeomorphOfDiscrete⟩⟩
    · obtain ⟨e⟩ : Nonempty (G ≃ ℕ) := nonempty_equiv_of_countable
      exact Or.inr (Or.inl ⟨e.toHomeomorphOfDiscrete⟩)
  refine Or.inr (Or.inr (SierpinskiRationals.nonempty_homeomorph_rat fun x hx ↦ h ?_))
  exact (MulAction.IsPretransitive.discreteTopology_iff G x).mpr hx

/-- The three product types for a first countable group with a closed normal
subgroup of countable index. -/
theorem classify [FirstCountableTopology G] (H : Subgroup G) [H.Normal] [Countable (G ⧸ H)]
    (hc : IsClosed (H : Set G)) {Y : Type*} [TopologicalSpace Y] (e : H ≃ₜ Y) :
    (∃ n : ℕ, Nonempty (G ≃ₜ Y × Fin (n + 1))) ∨
      Nonempty (G ≃ₜ Y × ℕ) ∨ Nonempty (G ≃ₜ Y × ℚ) := by
  let := hc
  obtain ⟨f⟩ := product H hc
  rcases countable_group (G := G ⧸ H) with ⟨n, ⟨g⟩⟩ | g | g
  · exact Or.inl ⟨n, ⟨f.trans (e.prodCongr g)⟩⟩
  · exact Or.inr (Or.inl (g.map fun e' ↦ f.trans (e.prodCongr e')))
  · exact Or.inr (Or.inr (g.map fun e' ↦ f.trans (e.prodCongr e')))

end TopologyByExample.DispersionCosets
