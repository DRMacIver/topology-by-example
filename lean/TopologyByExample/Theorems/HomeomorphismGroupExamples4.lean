/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Theorems.ClopenComposition

/-!
# Discontinuity of inversion in the homeomorphism group of `InfiniteBroom`

This module proves `TopologyByExample.infiniteBroom_not_compactOpenHomeoGroup`: inversion on
`Homeo(InfiniteBroom)` is discontinuous at the identity in the compact-open topology, because a
piecewise-linear homeomorphism supported on `[0, 1 / 2]` along a single low-slope bristle stays
arbitrarily close to the identity on any compact control set while pulling a sequence converging
to the origin out to abscissa `1 / 3`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.HomeoGroups

namespace TopologyByExample

namespace InfiniteBroomHomeo

open Broom

private theorem exists_compactOpenControl_symm {X : Type*} [TopologicalSpace X]
    [T2Space X] [hco : CompactOpenHomeoGroup X] (x : X) {K₀ U₀ : Set X}
    (hK₀ : IsCompact K₀) (hU₀ : IsOpen U₀) (hsub : K₀ ⊆ U₀) :
    ∃ K V : Set X, IsCompact K ∧ IsOpen V ∧ x ∈ V ∧
      ∀ h : X ≃ₜ X, (∀ y ∈ K, h y = y ∨ y ∈ V ∧ h y ∈ V) → MapsTo h.symm K₀ U₀ := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let W : Set (X ≃ₜ X) :=
    (fun h : X ≃ₜ X ↦ h.symm) ⁻¹'
      (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K₀ U₀})
  have hWo : IsOpen W :=
    ((ContinuousMap.isOpen_setOfPred_mapsTo hK₀ hU₀).preimage
      continuous_induced_dom).preimage hco.continuous_symm
  have hreflW : Homeomorph.refl X ∈ W := fun _ hy ↦ hsub hy
  rw [isOpen_induced_iff] at hWo
  obtain ⟨S, hSo, hSW⟩ := hWo
  have hreflS : (Homeomorph.refl X).toContinuousMap ∈ S := by rw [← hSW] at hreflW; exact hreflW
  obtain ⟨K, V, hK, hV, hxV, hctrl⟩ := compactOpenControl x hSo hreflS
  refine ⟨K, V, hK, hV, hxV, fun h hh ↦ ?_⟩
  have hmem : h ∈ W := by rw [← hSW]; exact hctrl h hh
  exact hmem

/-- Piecewise-linear autohomeomorphism of `ℝ` supported on `[0, 1 / 2]` mapping `v ↦ v'`. -/
private noncomputable def bumpFun (v v' : ℝ) (x : ℝ) : ℝ :=
  if x ≤ 0 then x
  else if x ≤ v then (v' / v) * x
  else if x ≤ 1 / 2 then v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v)
  else x

private lemma bumpFun_of_le {v v' x : ℝ} (hx : x ≤ 0) : bumpFun v v' x = x := by
  simp [bumpFun, hx]

private lemma bumpFun_of_ge {v v' x : ℝ} (hv0 : 0 < v) (hv2 : v < 1 / 2) (hx : 1 / 2 ≤ x) :
    bumpFun v v' x = x := by
  rcases eq_or_lt_of_le hx with rfl | hlt
  · have h1 : ¬ (1 / 2 : ℝ) ≤ 0 := by norm_num
    have h2 : ¬ (1 / 2 : ℝ) ≤ v := not_le.mpr hv2
    simp only [bumpFun, h1, h2, le_rfl, ↓reduceIte]
    have hne : (1 / 2 : ℝ) - v ≠ 0 := sub_ne_zero.mpr hv2.ne'
    rw [div_mul_cancel₀ _ hne]; ring
  · have h1 : ¬ x ≤ 0 := not_le.mpr ((hv0.trans hv2).trans hlt)
    have h2 : ¬ x ≤ v := not_le.mpr (hv2.trans hlt)
    have h3 : ¬ x ≤ 1 / 2 := not_le.mpr hlt
    simp only [bumpFun, h1, h2, h3, ↓reduceIte]

private lemma bumpFun_at_mid {v v' : ℝ} (hv0 : 0 < v) : bumpFun v v' v = v' := by
  simp only [bumpFun, not_le.mpr hv0, le_rfl, ↓reduceIte]
  field_simp [hv0.ne']

private lemma continuous_bumpFun {v v' : ℝ} (hv0 : 0 < v) (hv2 : v < 1 / 2) :
    Continuous (bumpFun v v') := by
  unfold bumpFun
  have hne1 : v ≠ 0 := hv0.ne'
  have hne2 : (1 / 2 : ℝ) - v ≠ 0 := sub_ne_zero.mpr hv2.ne'
  have hc3 : Continuous (fun x : ℝ ↦
      if x ≤ 1 / 2 then v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v) else x) := by
    refine Continuous.if_le
      (continuous_const.add (continuous_const.mul (continuous_id.sub continuous_const)))
      continuous_id continuous_id continuous_const fun x hx ↦ ?_
    subst hx; rw [div_mul_cancel₀ _ hne2]; ring
  have hc2 : Continuous (fun x : ℝ ↦
      if x ≤ v then (v' / v) * x
      else if x ≤ 1 / 2 then v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v) else x) := by
    refine Continuous.if_le (continuous_const.mul continuous_id) hc3
      continuous_id continuous_const fun x hx ↦ ?_
    subst hx; simp only [hv2.le, ↓reduceIte]; field_simp [hne1]; ring
  refine Continuous.if_le continuous_id hc2 continuous_id continuous_const fun x hx ↦ ?_
  subst hx; simp only [hv0.le, ↓reduceIte]; ring

private lemma bumpFun_comp {v v' : ℝ} (hv0 : 0 < v) (hv2 : v < 1 / 2)
    (hv'0 : 0 < v') (hv'2 : v' < 1 / 2) (x : ℝ) :
    bumpFun v' v (bumpFun v v' x) = x := by
  have h2pos : 0 < 1 / 2 - v := sub_pos.mpr hv2
  have h2'pos : 0 < 1 / 2 - v' := sub_pos.mpr hv'2
  by_cases hx0 : x ≤ 0
  · rw [bumpFun_of_le hx0, bumpFun_of_le hx0]
  · push Not at hx0
    by_cases hxv : x ≤ v
    · have hfx : bumpFun v v' x = (v' / v) * x := by simp [bumpFun, not_le.mpr hx0, hxv]
      rw [hfx]
      have hgt : 0 < (v' / v) * x := mul_pos (div_pos hv'0 hv0) hx0
      have hle : (v' / v) * x ≤ v' := by
        have hratio : x / v ≤ 1 := (div_le_one hv0).mpr hxv
        have : (v' / v) * x = v' * (x / v) := by ring
        nlinarith
      simp only [bumpFun, not_le.mpr hgt, hle, ↓reduceIte]
      field_simp [hv0.ne', hv'0.ne']
    · push Not at hxv
      by_cases hx2 : x ≤ 1 / 2
      · have hfx : bumpFun v v' x = v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v) := by
          simp only [bumpFun, not_le.mpr hx0, not_le.mpr hxv, hx2, ↓reduceIte]
        rw [hfx]
        have hgt1 : v' < v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v) := by
          have : 0 < ((1 / 2 - v') / (1 / 2 - v)) * (x - v) :=
            mul_pos (div_pos h2'pos h2pos) (sub_pos.mpr hxv)
          linarith
        have hgt0 : 0 < v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v) := hv'0.trans hgt1
        have hle : v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v) ≤ 1 / 2 := by
          have hratio : (x - v) / (1 / 2 - v) ≤ 1 := (div_le_one h2pos).mpr (by linarith)
          have : ((1 / 2 - v') / (1 / 2 - v)) * (x - v) =
              (1 / 2 - v') * ((x - v) / (1 / 2 - v)) := by ring
          nlinarith
        simp only [bumpFun, not_le.mpr hgt0, not_le.mpr hgt1, hle, ↓reduceIte]
        rw [add_sub_cancel_left, ← mul_assoc, div_mul_div_comm, mul_comm (1 / 2 - v),
          div_self (mul_ne_zero h2'pos.ne' h2pos.ne'), one_mul, add_sub_cancel]
      · push Not at hx2
        rw [bumpFun_of_ge hv0 hv2 hx2.le, bumpFun_of_ge hv'0 hv'2 hx2.le]

private lemma bumpFun_maps_Icc {v v' : ℝ} (hv0 : 0 < v) (hv2 : v < 1 / 2)
    (hv'0 : 0 < v') (hv'2 : v' < 1 / 2) {x : ℝ} (hx : x ∈ Icc (0 : ℝ) (1 / 2)) :
    bumpFun v v' x ∈ Icc (0 : ℝ) (1 / 2) := by
  have h2pos : 0 < 1 / 2 - v := sub_pos.mpr hv2
  have h2'pos : 0 < 1 / 2 - v' := sub_pos.mpr hv'2
  by_cases hx0 : x ≤ 0
  · rw [bumpFun_of_le hx0]; exact hx
  · push Not at hx0
    by_cases hxv : x ≤ v
    · have hfx : bumpFun v v' x = (v' / v) * x := by simp [bumpFun, not_le.mpr hx0, hxv]
      rw [hfx]
      have hgt : 0 ≤ (v' / v) * x := (mul_pos (div_pos hv'0 hv0) hx0).le
      have hle : (v' / v) * x ≤ v' := by
        have hratio : x / v ≤ 1 := (div_le_one hv0).mpr hxv
        have : (v' / v) * x = v' * (x / v) := by ring
        nlinarith
      exact ⟨hgt, hle.trans hv'2.le⟩
    · push Not at hxv
      have hfx : bumpFun v v' x = v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v) := by
        simp only [bumpFun, not_le.mpr hx0, not_le.mpr hxv, hx.2, ↓reduceIte]
      rw [hfx]
      have hgt : 0 ≤ v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v) := by
        have : 0 < ((1 / 2 - v') / (1 / 2 - v)) * (x - v) :=
          mul_pos (div_pos h2'pos h2pos) (sub_pos.mpr hxv)
        linarith
      have hle : v' + ((1 / 2 - v') / (1 / 2 - v)) * (x - v) ≤ 1 / 2 := by
        have hratio : (x - v) / (1 / 2 - v) ≤ 1 := (div_le_one h2pos).mpr (by linarith [hx.2])
        have : ((1 / 2 - v') / (1 / 2 - v)) * (x - v) =
            (1 / 2 - v') * ((x - v) / (1 / 2 - v)) := by ring
        nlinarith
      exact ⟨hgt, hle⟩

private noncomputable def bumpHomeo {v v' : ℝ} (hv0 : 0 < v) (hv2 : v < 1 / 2)
    (hv'0 : 0 < v') (hv'2 : v' < 1 / 2) : ℝ ≃ₜ ℝ where
  toFun := bumpFun v v'
  invFun := bumpFun v' v
  left_inv := bumpFun_comp hv0 hv2 hv'0 hv'2
  right_inv := bumpFun_comp hv'0 hv'2 hv0 hv2
  continuous_toFun := continuous_bumpFun hv0 hv2
  continuous_invFun := continuous_bumpFun hv'0 hv'2

private def bristle (n : ℕ) : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Icc (0 : ℝ) 1 ∧ p.2 = p.1 * (1 / ((n : ℝ) + 1))}

private noncomputable def bristlePt (n : ℕ) (x : ℝ) (hx : x ∈ Icc (0 : ℝ) 1) : InfiniteBroom :=
  ⟨(x, x * (1 / ((n : ℝ) + 1))), Or.inl (mem_bristles.mpr ⟨n, hx, rfl⟩)⟩

private lemma isOpen_bristle_Ioo (n : ℕ) :
    IsOpen {q : InfiniteBroom | q.val ∈ bristle n ∧ 0 < q.val.1 ∧ q.val.1 < 1 / 2} := by
  let W : Set (ℝ × ℝ) :=
    {p | 0 < p.1 ∧ p.1 < 1 / 2 ∧
      p.1 < p.2 * ((n : ℝ) + 2) ∧ (n = 0 ∨ p.2 * (n : ℝ) < p.1)}
  have hWo : IsOpen W := by
    have h4 : IsOpen {p : ℝ × ℝ | n = 0 ∨ p.2 * (n : ℝ) < p.1} := by
      by_cases hn : n = 0
      · have : {p : ℝ × ℝ | n = 0 ∨ p.2 * (n : ℝ) < p.1} = univ := by ext; simp [hn]
        rw [this]; exact isOpen_univ
      · have : {p : ℝ × ℝ | n = 0 ∨ p.2 * (n : ℝ) < p.1} = {p : ℝ × ℝ | p.2 * (n : ℝ) < p.1} := by
          ext; simp [hn]
        rw [this]
        exact isOpen_lt (continuous_snd.mul continuous_const) continuous_fst
    exact (isOpen_lt continuous_const continuous_fst).inter <|
      (isOpen_lt continuous_fst continuous_const).inter <|
      (isOpen_lt continuous_fst (continuous_snd.mul continuous_const)).inter h4
  have heq : {q : InfiniteBroom | q.val ∈ bristle n ∧ 0 < q.val.1 ∧ q.val.1 < 1 / 2} =
      Subtype.val ⁻¹' W := by
    ext q
    simp only [mem_ofPred_eq, mem_preimage, W]
    constructor
    · rintro ⟨⟨_, hq2⟩, hpos, hlt⟩
      refine ⟨hpos, hlt, ?_, ?_⟩
      · rw [hq2, mul_assoc, one_div_mul_eq_div]
        have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        have hgt : (1 : ℝ) < ((n : ℝ) + 2) / ((n : ℝ) + 1) :=
          (one_lt_div hn1).mpr (by linarith)
        nlinarith
      · by_cases hn : n = 0
        · exact Or.inl hn
        · right
          rw [hq2, mul_assoc, one_div_mul_eq_div]
          have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
          have hlt' : (n : ℝ) / ((n : ℝ) + 1) < 1 := (div_lt_one hn1).mpr (by linarith)
          nlinarith
    · rintro ⟨hpos, hlt, hlow, hhigh⟩
      refine ⟨?_, hpos, hlt⟩
      rcases q.property with hb | hax
      · obtain ⟨j, hj1, hj2⟩ := mem_bristles.mp hb
        have hjeq : j = n := by
          have hjpos : (0 : ℝ) < (j : ℝ) + 1 := by positivity
          rw [hj2, mul_assoc, one_div_mul_eq_div] at hlow
          have h1 : (1 : ℝ) < ((n : ℝ) + 2) / ((j : ℝ) + 1) := by nlinarith
          have h1' : (j : ℝ) + 1 < (n : ℝ) + 2 := (one_lt_div hjpos).mp h1
          have hjn : j < n + 1 := by exact_mod_cast (show (j : ℝ) < (n : ℝ) + 1 by linarith)
          rcases hhigh with rfl | hhigh
          · omega
          · rw [hj2, mul_assoc, one_div_mul_eq_div] at hhigh
            have h2 : (n : ℝ) / ((j : ℝ) + 1) < 1 := by nlinarith
            have h2' : (n : ℝ) < (j : ℝ) + 1 := (div_lt_one hjpos).mp h2
            have hnj : n < j + 1 := by exact_mod_cast h2'
            omega
        subst hjeq
        exact ⟨hj1, hj2⟩
      · exfalso
        have : (1 / 2 : ℝ) < q.val.1 := hax.1.1
        linarith
  rw [heq]
  exact hWo.preimage continuous_subtypeVal

private noncomputable def bristleHomeoFun (n : ℕ) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) (1 / 2), φ x ∈ Icc (0 : ℝ) (1 / 2))
    (q : InfiniteBroom) : InfiniteBroom := by
  classical
  exact if hq : q.val ∈ bristle n ∧ q.val.1 ≤ 1 / 2 then
    bristlePt n (φ q.val.1)
      ⟨(hmaps q.val.1 ⟨hq.1.1.1, hq.2⟩).1,
       (hmaps q.val.1 ⟨hq.1.1.1, hq.2⟩).2.trans (by norm_num)⟩
  else q

private lemma bristleHomeoFun_of_mem {n : ℕ} (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) (1 / 2), φ x ∈ Icc (0 : ℝ) (1 / 2)) {q : InfiniteBroom}
    (hq : q.val ∈ bristle n ∧ q.val.1 ≤ 1 / 2) :
    (bristleHomeoFun n φ hmaps q).val = (φ q.val.1, φ q.val.1 * (1 / ((n : ℝ) + 1))) := by
  classical
  unfold bristleHomeoFun
  split_ifs with h
  · rfl
  · exact (h hq).elim

private lemma bristleHomeoFun_of_notMem {n : ℕ} (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) (1 / 2), φ x ∈ Icc (0 : ℝ) (1 / 2)) {q : InfiniteBroom}
    (hq : ¬ (q.val ∈ bristle n ∧ q.val.1 ≤ 1 / 2)) :
    bristleHomeoFun n φ hmaps q = q := by
  classical
  unfold bristleHomeoFun
  split_ifs with h
  · exact (hq h).elim
  · rfl

private lemma continuous_bristleHomeoFun (n : ℕ) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) (1 / 2), φ x ∈ Icc (0 : ℝ) (1 / 2))
    (h0 : φ 0 = 0) (h2 : φ (1 / 2) = 1 / 2) :
    Continuous (bristleHomeoFun n φ hmaps) := by
  let S : Set InfiniteBroom := {q | q.val ∈ bristle n ∧ q.val.1 ≤ 1 / 2}
  let B : Set InfiniteBroom := {q | q.val ∈ bristle n ∧ 0 < q.val.1 ∧ q.val.1 < 1 / 2}ᶜ
  have hS_closed : IsClosed S := by
    have hb_closed : IsClosed (bristle n) :=
      (isClosed_Icc.preimage continuous_fst).inter
        (isClosed_eq continuous_snd (continuous_fst.mul continuous_const))
    exact (hb_closed.preimage continuous_subtypeVal).inter
      (isClosed_le (continuous_fst.comp continuous_subtypeVal) continuous_const)
  have hB_closed : IsClosed B := (isOpen_bristle_Ioo n).isClosed_compl
  have hcov : S ∪ B = univ := by
    ext q
    simp only [mem_union, mem_univ, iff_true, S, B, mem_compl_iff, mem_ofPred_eq]
    by_cases h : q.val ∈ bristle n ∧ q.val.1 ≤ 1 / 2
    · exact Or.inl h
    · exact Or.inr fun h' ↦ h ⟨h'.1, h'.2.2.le⟩
  rw [← continuousOn_univ, ← hcov]
  refine ContinuousOn.union_of_isClosed ?_ ?_ hS_closed hB_closed
  · rw [IsInducing.subtypeVal.continuousOn_iff]
    have hφx : Continuous (fun q : InfiniteBroom ↦ φ q.val.1) :=
      φ.continuous.comp (continuous_fst.comp continuous_subtypeVal)
    have hcontS : ContinuousOn (fun q : InfiniteBroom ↦
        (φ q.val.1, φ q.val.1 * (1 / ((n : ℝ) + 1)))) S :=
      (hφx.prodMk (hφx.mul continuous_const)).continuousOn
    exact hcontS.congr fun q hq ↦ bristleHomeoFun_of_mem φ hmaps hq
  · refine continuousOn_id.congr fun q hq ↦ ?_
    by_cases hS : q.val ∈ bristle n ∧ q.val.1 ≤ 1 / 2
    · have hnot : ¬ (0 < q.val.1 ∧ q.val.1 < 1 / 2) := fun h' ↦ hq ⟨hS.1, h'⟩
      have heq02 : q.val.1 = 0 ∨ q.val.1 = 1 / 2 := by
        rcases eq_or_lt_of_le hS.1.1.1 with h' | h'
        · exact Or.inl h'.symm
        · rcases eq_or_lt_of_le hS.2 with h'' | h''
          · exact Or.inr h''
          · exact (hnot ⟨h', h''⟩).elim
      apply Subtype.ext
      rw [bristleHomeoFun_of_mem φ hmaps hS, id_eq]
      apply Prod.ext
      · rcases heq02 with h' | h'
        · dsimp only; rw [h', h0]
        · dsimp only; rw [h', h2]
      · rcases heq02 with h' | h'
        · dsimp only; rw [h', h0, hS.1.2, h']
        · dsimp only; rw [h', h2, hS.1.2, h']
    · exact bristleHomeoFun_of_notMem φ hmaps hS

private noncomputable def bristleHomeo (n : ℕ) (φ : ℝ ≃ₜ ℝ)
    (hmaps : ∀ x ∈ Icc (0 : ℝ) (1 / 2), φ x ∈ Icc (0 : ℝ) (1 / 2))
    (hsymm_maps : ∀ x ∈ Icc (0 : ℝ) (1 / 2), φ.symm x ∈ Icc (0 : ℝ) (1 / 2))
    (h0 : φ 0 = 0) (h2 : φ (1 / 2) = 1 / 2) : InfiniteBroom ≃ₜ InfiniteBroom where
  toFun := bristleHomeoFun n φ hmaps
  invFun := bristleHomeoFun n φ.symm hsymm_maps
  left_inv q := by
    by_cases hq : q.val ∈ bristle n ∧ q.val.1 ≤ 1 / 2
    · have hval := bristleHomeoFun_of_mem φ hmaps hq
      have hmem : (bristleHomeoFun n φ hmaps q).val ∈ bristle n ∧
          (bristleHomeoFun n φ hmaps q).val.1 ≤ 1 / 2 := by
        rw [hval]
        exact ⟨⟨⟨(hmaps q.val.1 ⟨hq.1.1.1, hq.2⟩).1,
          (hmaps q.val.1 ⟨hq.1.1.1, hq.2⟩).2.trans (by norm_num)⟩, rfl⟩,
          (hmaps q.val.1 ⟨hq.1.1.1, hq.2⟩).2⟩
      apply Subtype.ext
      rw [bristleHomeoFun_of_mem φ.symm hsymm_maps hmem, hval]
      apply Prod.ext
      · exact φ.symm_apply_apply q.val.1
      · dsimp only; rw [φ.symm_apply_apply q.val.1, hq.1.2]
    · rw [bristleHomeoFun_of_notMem φ hmaps hq, bristleHomeoFun_of_notMem φ.symm hsymm_maps hq]
  right_inv q := by
    by_cases hq : q.val ∈ bristle n ∧ q.val.1 ≤ 1 / 2
    · have hval := bristleHomeoFun_of_mem φ.symm hsymm_maps hq
      have hmem : (bristleHomeoFun n φ.symm hsymm_maps q).val ∈ bristle n ∧
          (bristleHomeoFun n φ.symm hsymm_maps q).val.1 ≤ 1 / 2 := by
        rw [hval]
        exact ⟨⟨⟨(hsymm_maps q.val.1 ⟨hq.1.1.1, hq.2⟩).1,
          (hsymm_maps q.val.1 ⟨hq.1.1.1, hq.2⟩).2.trans (by norm_num)⟩, rfl⟩,
          (hsymm_maps q.val.1 ⟨hq.1.1.1, hq.2⟩).2⟩
      apply Subtype.ext
      rw [bristleHomeoFun_of_mem φ hmaps hmem, hval]
      apply Prod.ext
      · exact φ.apply_symm_apply q.val.1
      · dsimp only; rw [φ.apply_symm_apply q.val.1, hq.1.2]
    · rw [bristleHomeoFun_of_notMem φ.symm hsymm_maps hq, bristleHomeoFun_of_notMem φ hmaps hq]
  continuous_toFun := continuous_bristleHomeoFun n φ hmaps h0 h2
  continuous_invFun := continuous_bristleHomeoFun n φ.symm hsymm_maps
    (φ.injective (by rw [Homeomorph.apply_symm_apply, h0]))
    (φ.injective (by rw [Homeomorph.apply_symm_apply, h2]))

private lemma exists_pos_snd_lb_of_compact {K : Set InfiniteBroom} (hK : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ q ∈ K, ε / 2 ≤ q.val.1 → q.val.1 ≤ 1 / 2 → δ ≤ q.val.2 := by
  let K' : Set InfiniteBroom := K ∩ {q | ε / 2 ≤ q.val.1 ∧ q.val.1 ≤ 1 / 2}
  have hK' : IsCompact K' :=
    hK.inter_right ((isClosed_le continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isClosed_le (continuous_fst.comp continuous_subtypeVal) continuous_const))
  by_cases hne : K'.Nonempty
  · obtain ⟨q₀, hq₀, hmin⟩ := hK'.exists_isMinOn hne
      (continuous_snd.comp continuous_subtypeVal).continuousOn
    have hpos : 0 < q₀.val.2 := by
      rcases q₀.property with hb | hax
      · obtain ⟨j, _, hj2⟩ := mem_bristles.mp hb
        rw [hj2]
        exact mul_pos (lt_of_lt_of_le (by positivity) hq₀.2.1) (by positivity)
      · exfalso; linarith [hax.1.1, hq₀.2.2]
    exact ⟨q₀.val.2, hpos, fun q hqK h1 h2 ↦ hmin ⟨hqK, h1, h2⟩⟩
  · exact ⟨1, zero_lt_one, fun q hqK h1 h2 ↦ (hne ⟨q, hqK, h1, h2⟩).elim⟩

end InfiniteBroomHomeo

open Broom InfiniteBroomHomeo in
/-- `InfiniteBroom` does not have a compact-open topological homeomorphism group: inversion is
discontinuous at the identity because a piecewise-linear homeomorphism supported on `[0, 1 / 2]`
along a single low-slope bristle stays arbitrarily close to the identity on any compact control set
while pulling a sequence converging to the origin out to abscissa `1 / 3`. -/
theorem infiniteBroom_not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup InfiniteBroom := by
  intro hco
  let pSeq : ℕ → InfiniteBroom := fun n ↦
    bristlePt n (1 / ((n : ℝ) + 5)) ⟨by positivity,
      (div_le_one (by positivity)).mpr (by linarith [Nat.cast_nonneg (α := ℝ) n])⟩
  have hp_tendsto : Tendsto pSeq atTop (𝓝 InfiniteBroom.origin) := by
    rw [tendsto_subtype_rng]
    have hx_t : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 5)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    have hs_t : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
    have hy_t : Tendsto (fun n : ℕ ↦ (1 / ((n : ℝ) + 5)) * (1 / ((n : ℝ) + 1))) atTop (𝓝 0) := by
      simpa using hx_t.mul hs_t
    exact hx_t.prodMk_nhds hy_t
  let K₀ : Set InfiniteBroom := insert InfiniteBroom.origin (range pSeq)
  have hK₀ : IsCompact K₀ := hp_tendsto.isCompact_insert_range
  let U₀ : Set InfiniteBroom := {q : InfiniteBroom | q.val.1 < 1 / 4}
  have hU₀ : IsOpen U₀ := isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const
  have hK₀U₀ : K₀ ⊆ U₀ := by
    rintro q (rfl | ⟨n, rfl⟩)
    · change (0 : ℝ) < 1 / 4; norm_num
    · change (1 : ℝ) / ((n : ℝ) + 5) < 1 / 4
      exact one_div_lt_one_div_of_lt (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
  obtain ⟨K, V, hK, hV, horigV, hctrl⟩ :=
    exists_compactOpenControl_symm InfiniteBroom.origin hK₀ hU₀ hK₀U₀
  obtain ⟨ε₀, hε₀, hball⟩ := Metric.isOpen_iff.mp hV InfiniteBroom.origin horigV
  let ε : ℝ := min ε₀ (1 / 4)
  have hε : 0 < ε := lt_min hε₀ (by norm_num)
  obtain ⟨δ, hδ, hKlb⟩ := exists_pos_snd_lb_of_compact hK hε
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / δ)
  let v' : ℝ := 1 / ((n : ℝ) + 5)
  have hv'_pos : 0 < v' := by dsimp [v']; positivity
  have hv'_lt_third : v' < 1 / 3 := by
    dsimp [v']
    exact one_div_lt_one_div_of_lt (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
  have hv'_lt_half : v' < 1 / 2 := by linarith
  have hhalf_div_lt_δ : (1 / 2 : ℝ) * (1 / ((n : ℝ) + 1)) < δ := by
    have h1 := mul_lt_mul_of_pos_right hn hδ
    rw [one_div_mul_cancel hδ.ne'] at h1
    have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    rw [mul_one_div, div_lt_iff₀ hn1]
    nlinarith
  let φ : ℝ ≃ₜ ℝ := bumpHomeo (v := 1 / 3) (v' := v') (by norm_num) (by norm_num)
    hv'_pos hv'_lt_half
  have hφ_0 : φ 0 = 0 := bumpFun_of_le le_rfl
  have hφ_half : φ (1 / 2) = 1 / 2 := bumpFun_of_ge (by norm_num) (by norm_num) le_rfl
  have hφ_maps : ∀ x ∈ Icc (0 : ℝ) (1 / 2), φ x ∈ Icc (0 : ℝ) (1 / 2) := fun x hx ↦
    bumpFun_maps_Icc (by norm_num) (by norm_num) hv'_pos hv'_lt_half hx
  have hφ_symm_maps : ∀ x ∈ Icc (0 : ℝ) (1 / 2), φ.symm x ∈ Icc (0 : ℝ) (1 / 2) := fun x hx ↦
    bumpFun_maps_Icc hv'_pos hv'_lt_half (by norm_num) (by norm_num) hx
  let h : InfiniteBroom ≃ₜ InfiniteBroom :=
    bristleHomeo n φ hφ_maps hφ_symm_maps hφ_0 hφ_half
  have hmaps : MapsTo h.symm K₀ U₀ := by
    refine hctrl h fun q hqK ↦ ?_
    by_cases hq : q.val ∈ bristle n ∧ q.val.1 ≤ 1 / 2
    · right
      have hq_lt_half : q.val.1 < ε / 2 := by
        by_contra hge; push Not at hge
        have hlb := hKlb q hqK hge hq.2
        have hq2_le : q.val.2 ≤ (1 / 2 : ℝ) * (1 / ((n : ℝ) + 1)) := by
          rw [hq.1.2]
          exact mul_le_mul_of_nonneg_right hq.2 (by positivity)
        linarith
      have hφ_le_self : φ q.val.1 ≤ q.val.1 := by
        by_cases h0 : q.val.1 ≤ 0
        · rw [le_antisymm h0 hq.1.1.1, hφ_0]
        · push Not at h0
          have hle_third : q.val.1 ≤ 1 / 3 := by linarith [min_le_right ε₀ (1 / 4 : ℝ)]
          change bumpFun (1 / 3) v' q.val.1 ≤ q.val.1
          simp only [bumpFun, not_le.mpr h0, hle_third, ↓reduceIte]
          have hslope : v' / (1 / 3 : ℝ) < 1 := (div_lt_one (by norm_num)).mpr hv'_lt_third
          nlinarith
      have hqV : q ∈ V := by
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
        have h1 : dist q.val.1 (0 : ℝ) < ε₀ := by
          rw [Real.dist_eq, sub_zero, abs_of_nonneg hq.1.1.1]
          linarith [min_le_left ε₀ (1 / 4 : ℝ)]
        have h2 : dist q.val.2 (0 : ℝ) < ε₀ := by
          rw [Real.dist_eq, sub_zero, hq.1.2,
            abs_of_nonneg (mul_nonneg hq.1.1.1 (by positivity))]
          have hs : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 :=
            (div_le_one (by positivity)).mpr (by linarith [Nat.cast_nonneg (α := ℝ) n])
          have hmul : q.val.1 * (1 / ((n : ℝ) + 1)) ≤ q.val.1 := mul_le_of_le_one_right hq.1.1.1 hs
          linarith [min_le_left ε₀ (1 / 4 : ℝ)]
        exact max_lt h1 h2
      have hhqV : h q ∈ V := by
        apply hball
        rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq]
        rw [show (h q).val = (bristleHomeoFun n φ hφ_maps q).val from rfl,
          bristleHomeoFun_of_mem φ hφ_maps hq]
        have hφ_nonneg : 0 ≤ φ q.val.1 := (hφ_maps q.val.1 ⟨hq.1.1.1, hq.2⟩).1
        have h1 : dist (φ q.val.1) (0 : ℝ) < ε₀ := by
          rw [Real.dist_eq, sub_zero, abs_of_nonneg hφ_nonneg]
          linarith [min_le_left ε₀ (1 / 4 : ℝ)]
        have h2 : dist (φ q.val.1 * (1 / ((n : ℝ) + 1))) (0 : ℝ) < ε₀ := by
          rw [Real.dist_eq, sub_zero, abs_of_nonneg (mul_nonneg hφ_nonneg (by positivity))]
          have hs : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 :=
            (div_le_one (by positivity)).mpr (by linarith [Nat.cast_nonneg (α := ℝ) n])
          have hmul : φ q.val.1 * (1 / ((n : ℝ) + 1)) ≤ φ q.val.1 :=
            mul_le_of_le_one_right hφ_nonneg hs
          linarith [min_le_left ε₀ (1 / 4 : ℝ)]
        exact max_lt h1 h2
      exact ⟨hqV, hhqV⟩
    · exact Or.inl (bristleHomeoFun_of_notMem φ hφ_maps hq)
  -- Yet `h.symm (pSeq n) = bristlePt n (1 / 3)`, which has first coordinate `1 / 3 ≥ 1 / 4`.
  have hpn_K₀ : pSeq n ∈ K₀ := Or.inr ⟨n, rfl⟩
  have hsymm_mem : h.symm (pSeq n) ∈ U₀ := hmaps hpn_K₀
  let q₁ : InfiniteBroom := bristlePt n (1 / 3) (by norm_num)
  have hhq₁ : h q₁ = pSeq n := by
    have hq₁_mem : q₁.val ∈ bristle n ∧ q₁.val.1 ≤ 1 / 2 := by
      dsimp [q₁, bristlePt]
      exact ⟨⟨by norm_num, rfl⟩, by norm_num⟩
    have hφ1 : φ (1 / 3) = v' := bumpFun_at_mid (by norm_num)
    apply Subtype.ext
    rw [show (h q₁).val = (bristleHomeoFun n φ hφ_maps q₁).val from rfl,
      bristleHomeoFun_of_mem φ hφ_maps hq₁_mem]
    dsimp [q₁, bristlePt, pSeq]
    rw [hφ1]
  have hsymm_eq : h.symm (pSeq n) = q₁ := by
    rw [← hhq₁, Homeomorph.symm_apply_apply]
  rw [hsymm_eq] at hsymm_mem
  have hlt_q : (1 / 3 : ℝ) < 1 / 4 := hsymm_mem
  linarith

end TopologyByExample
