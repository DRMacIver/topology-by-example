/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularCells
public import TopologyByExample.Cardinals.LargePowerSingularProduct
public import TopologyByExample.Cardinals.LargePowerSingularVec
public import TopologyByExample.Cardinals.LargePowerSingularLarger
public import TopologyByExample.Cardinals.LargePowerSingularWeight

/-!
# Combining first-countable constructions

Partial punctures adjust the weight. An isolated layer raises cellularity
and a dense refinement raises the Lindelöf degree. A finite disjoint sum
takes the coordinatewise maximum of the six values.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal

namespace TopologyByExample.Cardinals.SingularTests

private theorem exists_sum_of (f : Family (aleph Ordinal.omega0))
    {c μ w L θ : Cardinal.{0}} (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0)
    (hc₁ : aleph 1 ≤ c) (hc₂ : c ≤ μ) (hw : μ ≤ w) (hws : w ≤ θ)
    (hl : aleph 1 ≤ L) (hlw : L ≤ w) (hl' : L ≤ μ ∨ L = θ)
    (ht : θ = μ ∨ θ = μ ^ ℵ₀)
    (hb : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, μ, aleph 1, ℵ₀, θ]) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![c, μ, w, L, ℵ₀, θ] := by
  have ha : ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![aleph 1, μ, w, aleph 1, ℵ₀, θ] := by
    rcases hw.eq_or_lt with rfl | h
    · exact hb
    obtain ⟨X, t, hi, ht₂, hv⟩ := hb
    exact exists_weight hv h hws
  obtain ⟨X, tx, hix, htx, hx⟩ := ha
  obtain ⟨g⟩ := f.restrict (hc₂.trans hm)
  obtain ⟨Y, ty, hiy, hty, hy⟩ := exists_cells g hc₁
  have hv : ∃ (Z : Type) (_ : TopologicalSpace Z) (d v : Cardinal.{0}), Infinite Z ∧ T2Space Z ∧
      d ≤ μ ∧ v ≤ w ∧ classicSixVec Z = ![aleph 1, d, v, L, ℵ₀, L] := by
    rcases hl' with h | rfl
    · obtain ⟨g⟩ := f.restrict (h.trans hm)
      obtain ⟨Z, tz, d, v, hi, htz, hd, hv, he⟩ := Layers.exists_L_le (scheme hl g)
      exact ⟨Z, tz, d, v, hi, htz, hd.trans h, hv.trans hlw, he⟩
    · obtain ⟨g⟩ := f.restrict hm
      have h := hc₁.trans hc₂
      obtain ⟨Z, tz, hi, htz, he⟩ := Layers.exists_largerL (scheme h g)
        (density_eq g h hc hm) ht
      exact ⟨Z, tz, μ, L, hi, htz, le_rfl, hlw, he⟩
  obtain ⟨Z, tz, d, v, hiz, htz, hd, hv, hz⟩ := hv
  refine ⟨(X ⊕ Y) ⊕ Z, inferInstance, inferInstance, inferInstance, ?_⟩
  funext i
  rw [classicSixVec_sum, classicSixVec_sum, hx, hy, hz]
  fin_cases i <;> simp [hc₁, hc₂, hc₂.trans hw, hc₂.trans (hw.trans hws), hl, hd, hv,
    hlw.trans hws]

/-- Simultaneous adjustment of cellularity, weight and Lindelöf degree. -/
theorem exists_sum (f : Family (aleph Ordinal.omega0))
    {c μ w L θ : Cardinal.{0}} (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0)
    (hc₁ : aleph 1 ≤ c) (hc₂ : c ≤ μ) (hw : μ ≤ w) (hws : w ≤ θ)
    (hl : aleph 1 ≤ L) (hlw : L ≤ w) (hl' : L ≤ μ ∨ L = θ)
    (ht : θ = μ ∨ θ = μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![c, μ, w, L, ℵ₀, θ] := by
  refine exists_sum_of f hc hm hc₁ hc₂ hw hws hl hlw hl' ht ?_
  obtain ⟨g⟩ := f.restrict hm
  rcases ht with rfl | rfl
  · exact exists_base g hc hm
  · exact exists_product g hc hm

open Set

/-- Refine a dense subspace of any size strictly above the density, to raise
the Lindelöf degree without changing any other coordinate of the sum. -/
theorem raise_degree {X : Type} [TopologicalSpace X] [Infinite X] [T2Space X]
    {c μ w L θ : Cardinal.{0}} (hv : classicSixVec X = ![c, μ, w, aleph 1, ℵ₀, θ])
    (hl : μ < L) (hlw : L ≤ w) (hls : L ≤ θ) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Infinite Z ∧ T2Space Z ∧
      classicSixVec Z = ![c, μ, w, L, ℵ₀, θ] := by
  have hc : cellularity X = c := congrFun hv 0
  have hd : density X = μ := congrFun hv 1
  have hχ : character X = ℵ₀ := congrFun hv 4
  have hs : card X = θ := congrFun hv 5
  have hω := (aleph0_le_cellularity X).trans_eq hc
  have hcm := hc.ge.trans ((cellularity_le_density X).trans_eq hd)
  have hl₀ := hω.trans (hcm.trans hl.le)
  obtain ⟨D, hD, hm⟩ := exists_dense_mk_le_density X
  obtain ⟨U, hu⟩ := le_mk_iff_exists_set.mp (hls.trans_eq (hs.symm.trans (card_eq_mk X)))
  let E := D ∪ U
  have he : #E = L := by
    refine le_antisymm ((mk_union_le _ _).trans ?_) 
      (hu.ge.trans (mk_le_mk_of_subset subset_union_right))
    exact (add_le_add ((hm.trans_eq hd).trans hl.le) hu.le).trans_eq (Cardinal.add_eq_self hl₀)
  have : Infinite E := aleph0_le_mk_iff.mp (hl₀.trans_eq he.symm)
  have hde : Dense E := hD.mono subset_union_left
  let B := (Subtype.val : E → X) ⁻¹' D
  have hb : Dense B := by
    rw [dense_iff_inter_open]
    rintro V hv' ⟨x, hx⟩
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv'
    obtain ⟨y, hy, hyd⟩ := dense_iff_inter_open.mp hD W hw ⟨x.val, hx⟩
    exact ⟨⟨y, Or.inl hyd⟩, hy, hyd⟩
  have hbμ : #B ≤ μ := by
    let f (x : B) : D := ⟨x.val.val, x.property⟩
    have hi : Function.Injective f :=
      fun _ _ h ↦ Subtype.ext (Subtype.ext (congrArg (fun x : D ↦ x.val) h))
    exact (mk_le_of_injective hi).trans (hm.trans_eq hd)
  have hu' : #(univ : Set E) = L := mk_univ.trans he
  have hbc : #(Bᶜ : Set E) = L := by
    rw [Set.compl_eq_univ_sdiff, mk_sdiff_eq_left infinite_univ
      (hbμ.trans_lt (hl.trans_eq hu'.symm)), hu']
  have hce : cellularity E ≤ c := (cellularity_dense_subtype hde).le.trans_eq hc
  have hχe := le_antisymm ((character_subtype_le E).trans_eq hχ) (aleph0_le_character E)
  obtain ⟨Y, t, d, hi, ht, _, hd', hy⟩ := PlateauDense.exists_vec hω hcm hl.le
    hce hχe ((card_eq_mk E).trans he) B hb hbμ hbc.ge
  refine ⟨X ⊕ Y, inferInstance, inferInstance, inferInstance, ?_⟩
  have hl₁ := (aleph_one_le_iff.mpr ((hω.trans hcm).trans_lt hl))
  funext i
  rw [classicSixVec_sum, hv, hy]
  fin_cases i <;> simp [hd', hlw, hl₁, hls]

/-- All degrees between ℵ₁ and the prescribed weight are possible. -/
theorem exists_sum_general (f : Family (aleph Ordinal.omega0))
    {c μ w L θ : Cardinal.{0}} (hc : 𝔠 < μ) (hm : μ ≤ aleph Ordinal.omega0)
    (hc₁ : aleph 1 ≤ c) (hc₂ : c ≤ μ) (hw : μ ≤ w) (hws : w ≤ θ)
    (hl : aleph 1 ≤ L) (hlw : L ≤ w) (ht : θ = μ ∨ θ = μ ^ ℵ₀) :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ T2Space X ∧
      classicSixVec X = ![c, μ, w, L, ℵ₀, θ] := by
  rcases le_or_gt L μ with h | h
  · exact exists_sum f hc hm hc₁ hc₂ hw hws hl hlw (Or.inl h) ht
  obtain ⟨X, t, hi, ht₂, hv⟩ := exists_sum f hc hm hc₁ hc₂ hw hws le_rfl (hl.trans hlw)
    (Or.inl (hc₁.trans hc₂)) ht
  exact raise_degree hv h hlw (hlw.trans hws)

assert_standard_axioms exists_sum_general

end TopologyByExample.Cardinals.SingularTests
