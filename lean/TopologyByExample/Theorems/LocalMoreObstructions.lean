/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Spaces.StrongParallelLine
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.GolombSpace
public import TopologyByExample.Spaces.DeletedDiameter
public import TopologyByExample.Spaces.DeletedRadius
public import TopologyByExample.Spaces.SorgenfreyPlane
public import Mathlib.Data.Nat.Factorization.Basic
import all TopologyByExample.Theorems.OrderExtra
import all TopologyByExample.Theorems.LocalOrder

/-!
# Obstructions to metrizable and orderable neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


variable {X : Type*} [TopologicalSpace X]

private theorem refine_local {s : Set X} [RegularSpace s] {x : X} (hs : s ∈ 𝓝 x)
    {U : Set X} (hu : U ∈ 𝓝 x) : ∃ V ∈ 𝓝 x, ∀ y ∈ s, y ∈ closure V → y ∈ U := by
  let p : s := ⟨x, mem_of_mem_nhds hs⟩
  obtain ⟨K, hk, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
    ((continuous_subtypeVal.tendsto p) hu)
  rw [nhds_subtype_eq_comap] at hk
  obtain ⟨V, hv, hV⟩ := mem_comap.mp hk
  refine ⟨V ∩ s, inter_mem hv hs, fun y hy h ↦ hsub (show (⟨y, hy⟩ : s) ∈ K from ?_)⟩
  rw [← hc.closure_eq, closure_subtype]
  apply closure_mono (s := V ∩ s) _ h
  exact fun z hz ↦ ⟨⟨z, hz.2⟩, hV hz.1, rfl⟩


open DeletedDiscPlane in
private theorem deleted {S : Set ℝ} (h₀ : 0 ∉ S)
    (hS : ∀ a b, a ∉ S → b ∉ S → a + b ∉ S) (hp : ∀ t > 0, t ∈ S) :
    ¬ LocallyMetrizableSpace (DeletedDiscPlane S) := by
  intro h
  let o : DeletedDiscPlane S := ofPlane (0, 0)
  obtain ⟨s, hs, hm⟩ := h.out o
  obtain ⟨r, hr, hsub⟩ := (hasBasis_nhds h₀ hS o).mem_iff.mp hs
  let q : DeletedDiscPlane S := ofPlane (0, r / 2)
  have hs' : s ∈ 𝓝 q := by
    have he : IsOpen (disc (0, 0) r ∩ {z : ℝ × ℝ | 0 < z.2}) :=
      (isOpen_disc _ _).inter (isOpen_lt continuous_const continuous_snd)
    have hq : q.toPlane ∈ disc (0, 0) r ∩ {z : ℝ × ℝ | 0 < z.2} := by
      simp only [disc, q, toPlane_ofPlane, mem_inter_iff, mem_ofPred_eq]
      constructor <;> nlinarith
    refine mem_of_superset ((isOpen_preimage_toPlane he).mem_nhds hq) ?_
    intro x hx
    exact hsub ⟨x.toPlane, ⟨hx.1, notMem_deleted_of_ne (ne_of_gt hx.2)⟩, rfl⟩
  obtain ⟨V, hv, hh⟩ := refine_local hs'
    ((hasBasis_nhds h₀ hS q).mem_of_mem (i := 1) zero_lt_one)
  obtain ⟨t, ht, hV⟩ := (hasBasis_nhds h₀ hS q).mem_iff.mp hv
  let a := min (r / 2) (t / 2)
  have ha : 0 < a := lt_min (half_pos hr) (half_pos ht)
  let z : ℝ × ℝ := (a, r / 2)
  have hz : (ofPlane z : DeletedDiscPlane S) ∈ s := by
    refine hsub ⟨z, ⟨?_, notMem_deleted_of_ne (half_pos hr).ne'⟩, rfl⟩
    change (a - 0)^2 + (r / 2 - 0)^2 < r^2
    have h' : a ≤ r / 2 := min_le_left _ _
    nlinarith
  have hd : z ∈ disc q.toPlane t := by
    change (a - 0)^2 + (r / 2 - r / 2)^2 < t^2
    have h' : a ≤ t / 2 := min_le_right _ _
    nlinarith
  obtain ⟨w, hw, he⟩ := hh _ hz (closure_mono hV
    (subset_closure_nbhd h₀ hS _ _ ⟨z, hd, rfl⟩))
  have he' : w = z := congrArg toPlane he
  subst w
  exact hw.2 ⟨rfl, by simpa [z, q] using hp a ha⟩

/-- Every neighbourhood contains points with locally unavoidable deleted diameters. -/
theorem diameter : ¬LocallyMetrizableSpace DeletedDiameter :=
  deleted DeletedDiameter.zero_notMem DeletedDiameter.add_notMem fun _ h ↦ h.ne'

/-- The same obstruction already occurs for the deleted positive radius. -/
theorem radius : ¬LocallyMetrizableSpace DeletedRadius :=
  deleted DeletedRadius.zero_notMem DeletedRadius.add_notMem fun _ h ↦ h

open ArithProgSpace GolombSpace in
/-- At one, a new prime modulus prevents regularity inside any fixed neighbourhood. -/
theorem golomb : ¬LocallyMetrizableSpace GolombSpace := by
  intro h
  obtain ⟨s, hs, hm⟩ := h.out one
  obtain ⟨a, ⟨ha, -⟩, hsub⟩ := (hasBasis_nhds one).mem_iff.mp hs
  change 0 < a at ha
  obtain ⟨p, hpa, hp⟩ := Nat.exists_infinite_primes (a + 1)
  have hpa' := hp.coprime_iff_not_dvd.mpr (Nat.not_dvd_of_pos_of_lt ha hpa)
  obtain ⟨V, hv, hh⟩ := refine_local hs ((hasBasis_nhds one).mem_of_mem
    (i := p) ⟨hp.pos, Nat.coprime_one_right _⟩)
  obtain ⟨b, ⟨hb, -⟩, hV⟩ := (hasBasis_nhds one).mem_iff.mp hv
  change 0 < b at hb
  obtain ⟨k, d, hd, he⟩ := Nat.exists_eq_pow_mul_and_not_dvd hb.ne' p hp.ne_one
  have hc := hpa'.mul_right (hp.coprime_iff_not_dvd.mpr hd)
  have hd' : 0 < d := Nat.pos_of_ne_zero (fun h ↦ hd (h ▸ dvd_zero _))
  obtain ⟨y, hy, hyp, hya⟩ := exists_pos_modEq_modEq (u := 0) (v := 1)
    hp.pos (Nat.mul_pos ha hd') (by rw [hc.gcd_eq_one]; exact Nat.modEq_one)
  have hys : mk (M := golombModuli) y hy ∈ s :=
    hsub (hya.of_dvd (dvd_mul_right _ _))
  have hyc : mk (M := golombModuli) y hy ∈ closure (prog b one) := by
    refine (mem_closure_iff_nhds_basis' (hasBasis_nhds _)).mpr fun c ⟨hc, hcy⟩ ↦ ?_
    have hcp : Nat.Coprime c p :=
      Nat.Coprime.coprime_dvd_right (Nat.modEq_zero_iff_dvd.mp hyp) hcy
    have hgd : Nat.gcd c b ∣ d :=
      ((Nat.Coprime.coprime_dvd_left (Nat.gcd_dvd_left c b) hcp).pow_right k).dvd_of_dvd_mul_left
        (he ▸ Nat.gcd_dvd_right c b)
    obtain ⟨z, hz, hzc, hzb⟩ := exists_pos_modEq_modEq (u := y) (v := 1) hc hb
      (hya.of_dvd (hgd.trans (dvd_mul_left _ _)))
    exact ⟨mk z hz, hzc, hzb⟩
  have hn : y ≡ 1 [MOD p] := hh _ hys (closure_mono hV hyc)
  exact hp.not_dvd_one (Nat.modEq_zero_iff_dvd.mp (hn.symm.trans hyp))

/-- Separable metrizable open sets have countable bases, and countably many suffice. -/
theorem second_of_local [LindelofSpace X] [SeparableSpace X] [h : LocallyMetrizableSpace X] :
    SecondCountableTopology X := by
  have ex (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ SecondCountableTopology U := by
    obtain ⟨s, hs, hm⟩ := h.out x
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
    have : MetrizableSpace U := (IsEmbedding.inclusion hu).metrizableSpace
    have := ho.isOpenEmbedding_subtypeVal.separableSpace
    let := pseudoMetrizableSpaceUniformity U
    have := pseudoMetrizableSpaceUniformity_countably_generated U
    exact ⟨U, ho, hx, UniformSpace.secondCountable_of_separable U⟩
  choose U ho hm hc using ex
  obtain ⟨J, hJ, hcov⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm _⟩)
  have := hJ.to_subtype
  have (i : J) : SecondCountableTopology (U i.val) := hc _
  refine secondCountableTopology_of_countable_cover (U := fun i : J ↦ U i)
    (fun i ↦ ho _) (univ_subset_iff.mp ?_)
  intro x hx
  obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hcov hx)
  exact mem_iUnion.mpr ⟨⟨j, hj⟩, hxj⟩

/-- The line factor is separable and Lindelöf but has no countable base. -/
theorem sorgenfrey : ¬LocallyMetrizableSpace (SorgenfreyLine × SorgenfreyLine) := by
  intro h
  have := (LocallyMetrizableSpace.prod_iff.mp h).1
  exact SorgenfreyLine.not_secondCountableTopology second_of_local

/-- The first row embeds an uncountable Fort space. -/
theorem thomas : ¬LocallyOrderableSpace ThomasPlank :=
  LocalOrder.not_of_fort (ThomasPlank.isOpenEmbedding_mkNat 0).continuous
    (ThomasPlank.isOpenEmbedding_mkNat 0).injective


open StrongParallelLine in
/-- Arbitrarily near a lower point, the upper line cannot be shrunk regularly. -/
theorem strong_parallel : ¬LocallyOrderableSpace StrongParallelLine := by
  intro h
  obtain ⟨s, hs, o, ho⟩ := h.out (lower 1 zero_lt_one)
  obtain ⟨l, hl, hsub⟩ := exists_Ioc_of_mem_nhds hs
  obtain ⟨x, hx, hlx, hx', -⟩ := exists_upper_mem_Ioc hl
  have hxs : s ∈ 𝓝 (upper x hx) := by
    refine mem_of_superset ((isOpen_preimage (isOpen_Ioo (a := l)
      (b := DoubleArrow.lower 1 zero_lt_one))).mem_nhds ?_) (preimage_mono Ioo_subset_Ioc_self
        |>.trans hsub)
    exact ⟨DoubleArrow.lt_of_proj_lt (by simpa using hlx),
      DoubleArrow.lt_of_proj_lt (by simpa using hx')⟩
  obtain ⟨V, hv, hh⟩ := refine_local hxs (isOpen_upperLine.mem_nhds upper_mem_upperLine)
  obtain ⟨u, hu, hV⟩ := exists_Ico_of_mem_nhds hv
  obtain ⟨z, hxz, hzu⟩ := exists_between (DoubleArrow.lt_proj_of_upper_lt hu)
  have hz : 0 < z := (unitInterval.nonneg _).trans_lt hxz
  have hz' : lower z hz ∈ s := hsub ⟨DoubleArrow.lt_of_proj_lt (by
    simpa using hlx.trans hxz), (DoubleArrow.lt_of_proj_lt (by
      simpa using hzu.trans_le unitInterval.le_one')).le⟩
  apply lower_notMem_upperLine (hh _ hz' ?_)
  rw [mem_closure_iff_nhds]
  intro T hT
  obtain ⟨b, hb, ht⟩ := exists_Ioc_of_mem_nhds hT
  have h₁ : DoubleArrow.upper x hx < DoubleArrow.lower z hz :=
    DoubleArrow.lt_of_proj_lt (by simpa using hxz)
  obtain ⟨w, hw, -, -, hw'⟩ := exists_upper_mem_Ioc (max_lt hb h₁)
  refine ⟨upper w hw, ht ⟨(le_max_left _ _).trans_lt hw'.1, hw'.2⟩,
    hV ⟨⟨(le_max_right _ _).trans hw'.1.le, hw'.2.trans_lt ?_⟩, upper_mem_upperLine⟩⟩
  exact DoubleArrow.lt_of_proj_lt (by simpa using hzu)

open FortissimoCardinalities Cardinal in
/-- A neighbourhood would still have cardinality aleph two, too large for
both proper sides at the exceptional point to have countable initial segments. -/
theorem fortissimo : ¬LocallyOrderableSpace (Fortissimo AlephTwo) := by
  intro h
  let q : Fortissimo AlephTwo := Fortissimo.point
  obtain ⟨s, hs, o, ho⟩ := h.out q
  let p : s := ⟨q, mem_of_mem_nhds hs⟩
  have small (U : Set (Fortissimo AlephTwo)) (hu : U ∈ 𝓝 q) : Uᶜ.Countable := by
    rw [← Fortissimo.image_some_preimage_some (s := Uᶜ) (by simpa using mem_of_mem_nhds hu),
      preimage_compl]
    exact ((Fortissimo.mem_nhds_point_iff.mp hu).2).image _
  have comp (U : Set s) (hu : U ∈ 𝓝 p) : Uᶜ.Countable := by
    rw [nhds_subtype_eq_comap] at hu
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp hu
    exact ((small V hv).preimage Subtype.val_injective).mono (compl_subset_compl.mpr hsub)
  have hl : #(Iio p) ≤ ℵ₁ := by
    apply small_initial
    intro a ha
    simpa using comp _ (Ioi_mem_nhds ha)
  have hr : #(Ioi p) ≤ ℵ₁ := by
    apply small_initial (p := OrderDual.toDual p)
    intro a ha
    have hv := comp _ (Iio_mem_nhds (show p < OrderDual.ofDual a from ha))
    rw [compl_Iio] at hv
    exact hv
  have hcard : #s ≤ ℵ₁ := by
    have he : insert p (Iio p ∪ Ioi p) = Set.univ := by
      ext x
      simpa only [mem_insert_iff, mem_union, mem_Iio, mem_Ioi, mem_univ, iff_true,
        or_iff_not_imp_left] using (show x ≠ p → ¬x < p → p < x from
          fun he hn ↦ lt_of_le_of_ne (le_of_not_gt hn) he.symm)
    have h' := mk_insert_le (a := p) (s := Iio p ∪ Ioi p)
    rw [he, mk_univ] at h'
    exact h'.trans ((add_le_add_left ((mk_union_le _ _).trans
      ((add_le_add hl hr).trans (add_eq_self aleph0_lt_aleph_one.le).le)) _).trans
        (add_one_eq aleph0_lt_aleph_one.le).le)
  have hh := (mk_union_le s sᶜ).trans ((add_le_add hcard
    ((le_aleph0_iff_set_countable.mpr (small _ hs)).trans aleph0_lt_aleph_one.le)).trans
    (add_eq_self aleph0_lt_aleph_one.le).le)
  rw [union_compl_self, mk_univ, alephTwo_cardinal] at hh
  exact (aleph_lt_aleph.mpr (by norm_num : (1 : Ordinal) < 2)).not_ge hh

end TopologyByExample.LocalMore
