/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWedgeBase
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Theorems.CWComplexExclusions
import TopologyByExample.Theorems.SparseTwin031
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# 1-dimensional CW-complex wedge landmarks: bouquets of circles and the tadpole

This file constructs four connected 1-dimensional non-simply-connected CW-complex landmarks and
establishes their complete profiles across the connected CW-complexes study:

1. **`FigureEight` (`Bouquet Bool`, $S^1 \vee S^1$)**: compact, separable, 1-dimensional,
   aspherical CW-complex with non-abelian finitely generated torsion-free fundamental group $F_2$,
   not an H-space, finitely generated torsion-free homology with $\chi = 1 - 2 = -1 \ne 0$, no
   fixed-point property, homeomorphism fixed-point property (every autohomeomorphism fixes the
   wedge point), finitely many orbits, not homogeneous, not rigid, compact-open homeomorphism
   group.
2. **`CountableBouquet` (`CountableBouquet ≃ₜ Bouquet ℤ`)**: separable, non-locally-compact,
   1-dimensional, aspherical CW-complex with infinitely generated non-abelian torsion-free
   fundamental group $F_{\mathbb{Z}}$, non-finitely-generated torsion-free homology, no fixed-point
   property, homeomorphism fixed-point property, finitely many orbits, compact-open homeomorphism
   group.
3. **`UncountableBouquet` (`Bouquet OmegaOne`)**: the non-separable counterpart of
   `CountableBouquet`.
4. **`Tadpole` ($S^1 \vee [0, 1]$)**: compact, separable, 1-dimensional, aspherical CW-complex
   homotopy equivalent to $S^1$ (hence admitting an H-space structure, abelian finitely generated
   torsion-free fundamental group $\mathbb{Z}$, and $\chi = 0$), yet not homogeneous, not admitting
   a topological group structure, having the homeomorphism fixed-point property (every
   autohomeomorphism fixes the branch point), finitely many orbits, and no fixed-point property.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric CategoryTheory
open scoped unitInterval

universe u

namespace TopologyByExample

/-! ### Part 5: Fixed-point and homeomorphism-group properties of `Bouquet ι` -/

namespace Bouquet

variable {ι : Type*}

/-- When `ι` is nonempty, `Bouquet ι` does not have the fixed-point property (retract onto one
petal and shift by `1/2`). -/
theorem not_fixedPointProperty [Nonempty ι] : ¬FixedPointProperty (Bouquet ι) := by
  classical
  intro hfpp
  obtain ⟨i₀⟩ := ‹Nonempty ι›
  let f : Bouquet ι → Bouquet ι
    | center => midpoint i₀
    | pt i r =>
      if i = i₀ then
        if hlt : r.val < 1 / 2 then pt i₀ ⟨r.val + 1 / 2, by linarith [r.property.1], by linarith⟩
        else if hgt : 1 / 2 < r.val then
          pt i₀ ⟨r.val - 1 / 2, by linarith, by linarith [r.property.2]⟩
        else center
      else midpoint i₀
  have hf : Continuous f := by
    rw [continuous_iff]
    intro i
    by_cases hi : i = i₀
    · subst hi
      have hfun : f ∘ petal i = fun t : I ↦
          if t.val ≤ 1 / 2 then
            petal i (Set.projIcc 0 1 zero_le_one (t.val + 1 / 2))
          else
            petal i (Set.projIcc 0 1 zero_le_one (t.val - 1 / 2)) := by
        funext t
        dsimp only [Function.comp_apply]
        by_cases ht : 0 < t.val ∧ t.val < 1
        · rw [petal_of_mem_Ioo i ht.1 ht.2]
          dsimp only [f]
          rw [ite_eq_left rfl]
          rcases lt_trichotomy t.val (1 / 2) with hlt | heq | hgt
          · have hle : t.val ≤ 1 / 2 := hlt.le
            rw [dite_eq_left hlt, ite_eq_left hle]
            have hmem : t.val + 1 / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.1], by linarith⟩
            rw [Set.projIcc_of_mem zero_le_one hmem]
            exact (petal_of_mem_Ioo i (t := ⟨t.val + 1 / 2, hmem.1, hmem.2⟩)
              (by linarith [ht.1]) (by linarith)).symm
          · have hnot : ¬(t.val < 1 / 2) := by linarith
            have hnot2 : ¬(1 / 2 < t.val) := by linarith
            have hle : t.val ≤ 1 / 2 := heq.le
            rw [dite_eq_right hnot, dite_eq_right hnot2, ite_eq_left hle]
            have h1 : t.val + 1 / 2 = 1 := by linarith
            rw [h1, Set.projIcc_right zero_le_one]
            exact (petal_one i).symm
          · have hnot : ¬(t.val < 1 / 2) := by linarith
            have hnotle : ¬(t.val ≤ 1 / 2) := not_le.mpr hgt
            rw [dite_eq_right hnot, dite_eq_left hgt, ite_eq_right hnotle]
            have hmem : t.val - 1 / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [ht.2]⟩
            rw [Set.projIcc_of_mem zero_le_one hmem]
            exact (petal_of_mem_Ioo i (t := ⟨t.val - 1 / 2, hmem.1, hmem.2⟩)
              (by linarith) (by linarith [ht.2])).symm
        · rw [petal_of_not_mem_Ioo i ht]
          dsimp only [f]
          rcases eq_or_lt_of_le t.property.1 with h0 | h0
          · have hle : t.val ≤ 1 / 2 := by linarith
            rw [ite_eq_left hle, ← h0, zero_add]
            have hmem : (1 / 2 : ℝ) ∈ Icc (0 : ℝ) 1 := by constructor <;> norm_num
            rw [Set.projIcc_of_mem zero_le_one hmem]
            exact (petal_half i).symm
          · have h1 : t.val = 1 := le_antisymm t.property.2 (not_lt.mp fun hlt ↦ ht ⟨h0, hlt⟩)
            have hnotle : ¬(t.val ≤ 1 / 2) := by linarith
            rw [ite_eq_right hnotle, h1]
            have hhalf : (1 : ℝ) - 1 / 2 = 1 / 2 := by norm_num
            have hmem : (1 / 2 : ℝ) ∈ Icc (0 : ℝ) 1 := by constructor <;> norm_num
            rw [hhalf, Set.projIcc_of_mem zero_le_one hmem]
            exact (petal_half i).symm
      rw [hfun]
      refine Continuous.if_le
        ((continuous_petal i).comp
          (continuous_projIcc.comp (continuous_subtypeVal.add continuous_const)))
        ((continuous_petal i).comp
          (continuous_projIcc.comp (continuous_subtypeVal.sub continuous_const)))
        continuous_subtypeVal continuous_const fun t ht ↦ ?_
      have h1 : t.val + 1 / 2 = 1 := by linarith
      have h0 : t.val - 1 / 2 = 0 := by linarith
      rw [h1, h0, Set.projIcc_right zero_le_one, Set.projIcc_left zero_le_one]
      exact (petal_one i).trans (petal_zero i).symm
    · have hfun : f ∘ petal i = fun _ ↦ midpoint i₀ := by
        funext t
        dsimp only [Function.comp_apply]
        by_cases ht : 0 < t.val ∧ t.val < 1
        · rw [petal_of_mem_Ioo i ht.1 ht.2]; simp only [one_div, hi, ↓reduceIte, f]
        · rw [petal_of_not_mem_Ioo i ht]
      rw [hfun]
      exact continuous_const
  obtain ⟨x, hx⟩ := hfpp.out f hf
  cases x with
  | center => exact nomatch hx
  | pt i r =>
    dsimp only [f] at hx
    by_cases hi : i = i₀
    · subst hi
      rw [ite_eq_left rfl] at hx
      by_cases hlt : r.val < 1 / 2
      · rw [dite_eq_left hlt] at hx
        simp only [pt.injEq] at hx
        linarith [congrArg Subtype.val hx.2]
      · rw [dite_eq_right hlt] at hx
        by_cases hgt : 1 / 2 < r.val
        · rw [dite_eq_left hgt] at hx
          simp only [pt.injEq] at hx
          linarith [congrArg Subtype.val hx.2]
        · rw [dite_eq_right hgt] at hx
          exact nomatch hx
    · rw [ite_eq_right hi] at hx
      simp only [midpoint, pt.injEq] at hx
      exact hi hx.1.symm

/-- For `[Nontrivial ι]`, removing `center` disconnects `Bouquet ι`. -/
private lemma not_isPreconnected_compl_center [Nontrivial ι] :
    ¬IsPreconnected ({center}ᶜ : Set (Bouquet ι)) := by
  intro hconn
  obtain ⟨i₁, i₂, hne⟩ := exists_pair_ne ι
  let U : Set (Bouquet ι) := openPetal i₁
  let V : Set (Bouquet ι) := ⋃ j ≠ i₁, openPetal j
  have hUo : IsOpen U := isOpen_openPetal i₁
  have hVo : IsOpen V := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ isOpen_openPetal j
  have hcov : ({center}ᶜ : Set (Bouquet ι)) ⊆ U ∪ V := fun x hx ↦ by
    cases x with
    | center => exact (hx rfl).elim
    | pt j r =>
      by_cases hj : j = i₁
      · subst hj; exact Or.inl ⟨r, rfl⟩
      · exact Or.inr (mem_iUnion₂.mpr ⟨j, hj, ⟨r, rfl⟩⟩)
  have hU_ne : (({center}ᶜ : Set (Bouquet ι)) ∩ U).Nonempty :=
    ⟨midpoint i₁, ⟨by simp [midpoint], ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩⟩⟩
  have hV_ne : (({center}ᶜ : Set (Bouquet ι)) ∩ V).Nonempty :=
    ⟨midpoint i₂, ⟨by simp [midpoint],
      mem_iUnion₂.mpr ⟨i₂, hne.symm, ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩⟩⟩⟩
  obtain ⟨z, _, ⟨r₁, hz1⟩, hzV⟩ := hconn U V hUo hVo hcov hU_ne hV_ne
  obtain ⟨j, hji, r₂, hz2⟩ := mem_iUnion₂.mp hzV
  exact hji (pt.injEq .. |>.mp (hz2.symm.trans hz1)).1

/-- Removing any non-center point `pt i₀ r₀` leaves a connected subspace of `Bouquet ι`. -/
private lemma isPreconnected_compl_pt (i₀ : ι) (r₀ : Ioo (0 : ℝ) 1) :
    IsPreconnected ({pt i₀ r₀}ᶜ : Set (Bouquet ι)) := by
  have hjoin : ∀ x ∈ ({pt i₀ r₀}ᶜ : Set (Bouquet ι)),
      JoinedIn ({pt i₀ r₀}ᶜ : Set (Bouquet ι)) center x := by
    intro x hx
    cases x with
    | center => exact JoinedIn.refl (fun h ↦ nomatch h)
    | pt j s =>
      by_cases hj : j = i₀
      · subst hj
        have hsne : s.val ≠ r₀.val := fun h ↦ hx (congrArg (pt j) (Subtype.ext h))
        rcases lt_or_gt_of_ne hsne with hlt | hgt
        · refine ⟨{
            toFun := fun t ↦ petal j ⟨t.val * s.val,
              mul_nonneg t.property.1 s.property.1.le,
              (mul_le_of_le_one_left s.property.1.le t.property.2).trans s.property.2.le⟩
            continuous_toFun := (continuous_petal j).comp
              ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
            source' := by
              have h0 : (⟨((0 : I) : ℝ) * s.val,
                  mul_nonneg (0 : I).property.1 s.property.1.le,
                  (mul_le_of_le_one_left s.property.1.le (0 : I).property.2).trans
                    s.property.2.le⟩ : I) = 0 := Subtype.ext (zero_mul _)
              change petal j _ = center; rw [h0, petal_zero]
            target' := by
              have h1 : (⟨((1 : I) : ℝ) * s.val,
                  mul_nonneg (1 : I).property.1 s.property.1.le,
                  (mul_le_of_le_one_left s.property.1.le (1 : I).property.2).trans
                    s.property.2.le⟩ : I) = ⟨s.val, s.property.1.le, s.property.2.le⟩ :=
                Subtype.ext (one_mul _)
              change petal j _ = pt j s; rw [h1, petal_of_mem_Ioo j s.property.1 s.property.2]
          }, fun t heq ↦ ?_⟩
          dsimp only [Path.coe_mk_mk, mem_singleton_iff] at heq
          by_cases hI : 0 < t.val * s.val ∧ t.val * s.val < 1
          · rw [petal_of_mem_Ioo j hI.1 hI.2] at heq
            have hval : t.val * s.val = r₀.val := congrArg Subtype.val (pt.injEq .. |>.mp heq).2
            have hle : t.val * s.val ≤ s.val := mul_le_of_le_one_left s.property.1.le t.property.2
            linarith
          · rw [petal_of_not_mem_Ioo j hI] at heq; exact nomatch heq
        · refine ⟨{
            toFun := fun t ↦ petal j ⟨1 - t.val * (1 - s.val),
              by nlinarith [t.property.1, t.property.2, s.property.1, s.property.2],
              by nlinarith [t.property.1, s.property.2]⟩
            continuous_toFun := (continuous_petal j).comp
              ((continuous_const.sub (continuous_subtypeVal.mul continuous_const)).subtype_mk _)
            source' := by
              have h1 : (⟨1 - ((0 : I) : ℝ) * (1 - s.val),
                  by nlinarith [(0 : I).property.1, (0 : I).property.2, s.property.1, s.property.2],
                  by nlinarith [(0 : I).property.1, s.property.2]⟩ : I) = 1 :=
                Subtype.ext (by simp only [Icc.coe_zero, zero_mul, sub_zero, Icc.coe_one])
              change petal j _ = center; rw [h1, petal_one]
            target' := by
              have h1 : (⟨1 - ((1 : I) : ℝ) * (1 - s.val),
                  by nlinarith [(1 : I).property.1, (1 : I).property.2, s.property.1, s.property.2],
                  by nlinarith [(1 : I).property.1, s.property.2]⟩ : I) =
                  ⟨s.val, s.property.1.le, s.property.2.le⟩ := Subtype.ext (by simp)
              change petal j _ = pt j s; rw [h1, petal_of_mem_Ioo j s.property.1 s.property.2]
          }, fun t heq ↦ ?_⟩
          dsimp only [Path.coe_mk_mk, mem_singleton_iff] at heq
          by_cases hI : 0 < 1 - t.val * (1 - s.val) ∧ 1 - t.val * (1 - s.val) < 1
          · rw [petal_of_mem_Ioo j hI.1 hI.2] at heq
            have hval : 1 - t.val * (1 - s.val) = r₀.val :=
              congrArg Subtype.val (pt.injEq .. |>.mp heq).2
            have hle : t.val * (1 - s.val) ≤ 1 - s.val :=
              mul_le_of_le_one_left (by linarith [s.property.2]) t.property.2
            linarith
          · rw [petal_of_not_mem_Ioo j hI] at heq; exact nomatch heq
      · refine ⟨{
          toFun := fun t ↦ petal j ⟨t.val * s.val,
            mul_nonneg t.property.1 s.property.1.le,
            (mul_le_of_le_one_left s.property.1.le t.property.2).trans s.property.2.le⟩
          continuous_toFun := (continuous_petal j).comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
          source' := by
            have h0 : (⟨((0 : I) : ℝ) * s.val,
                mul_nonneg (0 : I).property.1 s.property.1.le,
                (mul_le_of_le_one_left s.property.1.le (0 : I).property.2).trans
                  s.property.2.le⟩ : I) = 0 := Subtype.ext (zero_mul _)
            change petal j _ = center; rw [h0, petal_zero]
          target' := by
            have h1 : (⟨((1 : I) : ℝ) * s.val,
                mul_nonneg (1 : I).property.1 s.property.1.le,
                (mul_le_of_le_one_left s.property.1.le (1 : I).property.2).trans
                  s.property.2.le⟩ : I) = ⟨s.val, s.property.1.le, s.property.2.le⟩ :=
              Subtype.ext (one_mul _)
            change petal j _ = pt j s; rw [h1, petal_of_mem_Ioo j s.property.1 s.property.2]
        }, fun t heq ↦ ?_⟩
        dsimp only [Path.coe_mk_mk, mem_singleton_iff] at heq
        by_cases hI : 0 < t.val * s.val ∧ t.val * s.val < 1
        · rw [petal_of_mem_Ioo j hI.1 hI.2] at heq
          exact hj (pt.injEq .. |>.mp heq).1
        · rw [petal_of_not_mem_Ioo j hI] at heq; exact nomatch heq
  have hpc : IsPathConnected ({pt i₀ r₀}ᶜ : Set (Bouquet ι)) :=
    ⟨center, ⟨by simp, hjoin⟩⟩
  exact hpc.isConnected.isPreconnected

/-- Every autohomeomorphism of `Bouquet ι` (`[Nontrivial ι]`) fixes `center` (the unique cut point).
-/
theorem homeo_fixes_center [Nontrivial ι] (h : Bouquet ι ≃ₜ Bouquet ι) :
    h center = center := by
  cases hx : h center with
  | center => rfl
  | pt i₀ r₀ =>
    exfalso
    have himg : h '' ({center}ᶜ : Set (Bouquet ι)) = ({pt i₀ r₀}ᶜ : Set (Bouquet ι)) := by
      ext y
      simp only [mem_image, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro ⟨x, hxne, rfl⟩ heq
        exact hxne (h.injective (heq.trans hx.symm))
      · intro hy
        refine ⟨h.symm y, fun hEq ↦ hy ?_, h.apply_symm_apply y⟩
        rw [← h.apply_symm_apply y, hEq, hx]
    have hconn : IsPreconnected ({center}ᶜ : Set (Bouquet ι)) := by
      have h1 : h.symm '' ({pt i₀ r₀}ᶜ : Set (Bouquet ι)) = ({center}ᶜ : Set (Bouquet ι)) := by
        rw [← himg, Set.image_image]
        simp only [Homeomorph.symm_apply_apply, image_id']
      rw [← h1]
      exact (isPreconnected_compl_pt i₀ r₀).image h.symm h.symm.continuous.continuousOn
    exact not_isPreconnected_compl_center hconn

/-- When `ι` has at least two elements, `Bouquet ι` has the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPointProperty [Nontrivial ι] :
    HomeomorphismFixedPointProperty (Bouquet ι) :=
  ⟨fun h ↦ ⟨center, homeo_fixes_center h⟩⟩

/-- When `ι` has at least two elements, `Bouquet ι` is not homogeneous. -/
theorem not_homogeneousSpace [Nontrivial ι] : ¬HomogeneousSpace (Bouquet ι) := by
  intro hhom
  obtain ⟨i₀⟩ := ‹Nontrivial ι›.to_nonempty
  obtain ⟨h, hh⟩ := hhom.out center (midpoint i₀)
  rw [homeo_fixes_center h] at hh
  exact nomatch hh

/-- When `ι` has at least two elements, `Bouquet ι` does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure [Nontrivial ι] :
    ¬AdmitsTopologicalGroupStructure (Bouquet ι) := by
  intro ⟨hgrp, htop⟩
  let _ : Group (Bouquet ι) := hgrp
  have _ : IsTopologicalGroup (Bouquet ι) := htop
  apply not_homogeneousSpace (ι := ι)
  refine ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), ?_⟩⟩
  simp only [Homeomorph.coe_mulLeft, inv_mul_cancel_right]

/-- When `ι` has at least two elements, `Bouquet ι` is not strongly locally homogeneous. -/
theorem not_stronglyLocallyHomogeneousSpace [Nontrivial ι] :
    ¬StronglyLocallyHomogeneousSpace (Bouquet ι) := by
  intro hslh
  obtain ⟨U, hUo, hcU, _, htrans⟩ := hslh.out center Set.univ isOpen_univ trivial
  obtain ⟨δ, hδpos, hδsub⟩ := exists_starNbhd_subset hUo hcU
  obtain ⟨i₀⟩ := ‹Nontrivial ι›.to_nonempty
  let r : Ioo (0 : ℝ) 1 :=
    ⟨min (δ i₀ / 2) (1 / 2), lt_min (half_pos (hδpos i₀)) (by norm_num),
      lt_of_le_of_lt (min_le_right _ _) (by norm_num)⟩
  have hrU : pt i₀ r ∈ U :=
    hδsub (Or.inl (lt_of_le_of_lt (min_le_left _ _) (half_lt_self (hδpos i₀))))
  obtain ⟨h, hh, _⟩ := htrans center hcU (pt i₀ r) hrU
  rw [homeo_fixes_center h] at hh
  exact nomatch hh

/-- Permuting petals induces an autohomeomorphism of `Bouquet ι`. -/
def permHomeo (e : ι ≃ ι) : Bouquet ι ≃ₜ Bouquet ι where
  toFun
    | center => center
    | pt i r => pt (e i) r
  invFun
    | center => center
    | pt i r => pt (e.symm i) r
  left_inv x := by cases x <;> simp
  right_inv x := by cases x <;> simp
  continuous_toFun := by
    rw [continuous_iff]
    intro i
    have hfun : (fun t : I ↦ match petal i t with | center => center | pt j r => pt (e j) r) =
        petal (e i) := by
      funext t
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [petal_of_mem_Ioo i ht.1 ht.2, petal_of_mem_Ioo (e i) ht.1 ht.2]
      · rw [petal_of_not_mem_Ioo i ht, petal_of_not_mem_Ioo (e i) ht]
    change Continuous (fun t : I ↦ match petal i t with | center => center | pt j r => pt (e j) r)
    rw [hfun]
    exact continuous_petal (e i)
  continuous_invFun := by
    rw [continuous_iff]
    intro i
    have hfun : (fun t : I ↦ match petal i t with | center => center | pt j r => pt (e.symm j) r) =
        petal (e.symm i) := by
      funext t
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [petal_of_mem_Ioo i ht.1 ht.2, petal_of_mem_Ioo (e.symm i) ht.1 ht.2]
      · rw [petal_of_not_mem_Ioo i ht, petal_of_not_mem_Ioo (e.symm i) ht]
    change Continuous
      (fun t : I ↦ match petal i t with | center => center | pt j r => pt (e.symm j) r)
    rw [hfun]
    exact continuous_petal (e.symm i)

/-- Re-parametrizing every petal by an endpoint-fixing homeomorphism `φ : I ≃ₜ I`. -/
def radialHomeo (φ : I ≃ₜ I) (h0 : φ 0 = 0) (h1 : φ 1 = 1) : Bouquet ι ≃ₜ Bouquet ι where
  toFun
    | center => center
    | pt i r => petal i (φ ⟨r.val, r.property.1.le, r.property.2.le⟩)
  invFun
    | center => center
    | pt i r => petal i (φ.symm ⟨r.val, r.property.1.le, r.property.2.le⟩)
  left_inv x := by
    cases x with
    | center => rfl
    | pt i r =>
      let rI : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have hne0 : φ rI ≠ 0 := fun h ↦
        r.property.1.ne' (congrArg Subtype.val (φ.injective (h.trans h0.symm)))
      have hne1 : φ rI ≠ 1 := fun h ↦
        r.property.2.ne (congrArg Subtype.val (φ.injective (h.trans h1.symm)))
      have hgt : 0 < (φ rI).val :=
        lt_of_le_of_ne (φ rI).property.1 (Ne.symm fun h ↦ hne0 (Subtype.ext h))
      have hlt : (φ rI).val < 1 := lt_of_le_of_ne (φ rI).property.2 (fun h ↦ hne1 (Subtype.ext h))
      dsimp only
      rw [petal_of_mem_Ioo i (t := φ rI) hgt hlt]
      have hsub : (⟨(φ rI).val, hgt.le, hlt.le⟩ : I) = φ rI := Subtype.ext rfl
      dsimp only
      rw [hsub, φ.symm_apply_apply]
      exact petal_of_mem_Ioo i (t := rI) r.property.1 r.property.2
  right_inv x := by
    cases x with
    | center => rfl
    | pt i r =>
      let rI : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have h0' : φ.symm 0 = 0 := φ.symm_apply_eq.mpr h0.symm
      have h1' : φ.symm 1 = 1 := φ.symm_apply_eq.mpr h1.symm
      have hne0 : φ.symm rI ≠ 0 := fun h ↦
        r.property.1.ne' (congrArg Subtype.val (φ.symm.injective (h.trans h0'.symm)))
      have hne1 : φ.symm rI ≠ 1 := fun h ↦
        r.property.2.ne (congrArg Subtype.val (φ.symm.injective (h.trans h1'.symm)))
      have hgt : 0 < (φ.symm rI).val :=
        lt_of_le_of_ne (φ.symm rI).property.1 (Ne.symm fun h ↦ hne0 (Subtype.ext h))
      have hlt : (φ.symm rI).val < 1 :=
        lt_of_le_of_ne (φ.symm rI).property.2 (fun h ↦ hne1 (Subtype.ext h))
      dsimp only
      rw [petal_of_mem_Ioo i (t := φ.symm rI) hgt hlt]
      have hsub : (⟨(φ.symm rI).val, hgt.le, hlt.le⟩ : I) = φ.symm rI := Subtype.ext rfl
      dsimp only
      rw [hsub, φ.apply_symm_apply]
      exact petal_of_mem_Ioo i (t := rI) r.property.1 r.property.2
  continuous_toFun := by
    rw [continuous_iff]
    intro i
    have hfun : (fun t : I ↦ match petal i t with
        | center => center | pt j r => petal j (φ ⟨r.val, r.property.1.le, r.property.2.le⟩)) =
        fun t ↦ petal i (φ t) := by
      funext t
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [petal_of_mem_Ioo i ht.1 ht.2]
      · rw [petal_of_not_mem_Ioo i ht]
        rcases eq_or_lt_of_le t.property.1 with h0t | h0t
        · have ht0 : t = 0 := Subtype.ext h0t.symm
          subst ht0; rw [h0, petal_zero]
        · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp fun h ↦ ht ⟨h0t, h⟩))
          subst ht1; rw [h1, petal_one]
    change Continuous (fun t : I ↦ match petal i t with
      | center => center | pt j r => petal j (φ ⟨r.val, r.property.1.le, r.property.2.le⟩))
    rw [hfun]
    exact (continuous_petal i).comp φ.continuous
  continuous_invFun := by
    have h0' : φ.symm 0 = 0 := φ.symm_apply_eq.mpr h0.symm
    have h1' : φ.symm 1 = 1 := φ.symm_apply_eq.mpr h1.symm
    rw [continuous_iff]
    intro i
    have hfun : (fun t : I ↦ match petal i t with
        | center => center | pt j r => petal j (φ.symm ⟨r.val, r.property.1.le, r.property.2.le⟩)) =
        fun t ↦ petal i (φ.symm t) := by
      funext t
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [petal_of_mem_Ioo i ht.1 ht.2]
      · rw [petal_of_not_mem_Ioo i ht]
        rcases eq_or_lt_of_le t.property.1 with h0t | h0t
        · have ht0 : t = 0 := Subtype.ext h0t.symm
          subst ht0; rw [h0', petal_zero]
        · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp fun h ↦ ht ⟨h0t, h⟩))
          subst ht1; rw [h1', petal_one]
    change Continuous (fun t : I ↦ match petal i t with
      | center => center | pt j r => petal j (φ.symm ⟨r.val, r.property.1.le, r.property.2.le⟩))
    rw [hfun]
    exact (continuous_petal i).comp φ.symm.continuous

/-- Piecewise-linear endpoint-fixing homeomorphism of `I` mapping `1/2 ↦ r` for `r ∈ (0, 1)`. -/
private def intervalMidHomeo (r : Ioo (0 : ℝ) 1) : I ≃ₜ I :=
  let φfun (t : I) : I :=
    if h : t.val ≤ 1 / 2 then ⟨2 * r.val * t.val, by nlinarith [r.property.1, t.property.1],
      by nlinarith [r.property.2, t.property.1]⟩
    else ⟨r.val + 2 * (1 - r.val) * (t.val - 1 / 2),
      by nlinarith [r.property.1, r.property.2, t.property.2],
      by nlinarith [r.property.1, r.property.2, t.property.2]⟩
  let ψfun (s : I) : I :=
    if h : s.val ≤ r.val then ⟨s.val / (2 * r.val),
      div_nonneg s.property.1 (by linarith [r.property.1]),
      (div_le_one (by linarith [r.property.1])).mpr (by linarith [r.property.1])⟩
    else ⟨1 / 2 + (s.val - r.val) / (2 * (1 - r.val)),
      by have : 0 ≤ (s.val - r.val) / (2 * (1 - r.val)) :=
          div_nonneg (by linarith) (by linarith [r.property.2]); linarith,
      by have : (s.val - r.val) / (2 * (1 - r.val)) ≤ 1 / 2 :=
          (div_le_div_iff₀ (by linarith [r.property.2]) zero_lt_two).mpr
            (by linarith [s.property.2])
         linarith⟩
  { toFun := φfun
    invFun := ψfun
    left_inv := fun t ↦ by
      apply Subtype.ext
      dsimp only [φfun, ψfun]
      have hrpos : 0 < r.val := r.property.1
      have h1mr : 0 < 1 - r.val := by linarith [r.property.2]
      by_cases ht : t.val ≤ 1 / 2
      · rw [dite_eq_left ht]
        have hle : 2 * r.val * t.val ≤ r.val := by nlinarith
        rw [dite_eq_left hle]; field_simp
      · rw [dite_eq_right ht]
        have hgt : ¬(r.val + 2 * (1 - r.val) * (t.val - 1 / 2) ≤ r.val) := by nlinarith
        rw [dite_eq_right hgt]; field_simp; ring
    right_inv := fun s ↦ by
      apply Subtype.ext
      dsimp only [φfun, ψfun]
      have hrpos : 0 < r.val := r.property.1
      have h1mr : 0 < 1 - r.val := by linarith [r.property.2]
      by_cases hs : s.val ≤ r.val
      · rw [dite_eq_left hs]
        have hle : s.val / (2 * r.val) ≤ 1 / 2 :=
          (div_le_div_iff₀ (by linarith) zero_lt_two).mpr (by linarith)
        rw [dite_eq_left hle]; field_simp
      · rw [dite_eq_right hs]
        have hgt : ¬(1 / 2 + (s.val - r.val) / (2 * (1 - r.val)) ≤ 1 / 2) := by
          have : 0 < (s.val - r.val) / (2 * (1 - r.val)) :=
            div_pos (by linarith) (by linarith)
          linarith
        rw [dite_eq_right hgt]; field_simp; ring
    continuous_toFun := by
      refine Continuous.subtype_mk ?_ _
      have hfun : (fun t : I ↦ (φfun t : ℝ)) = fun t ↦
          if t.val ≤ 1 / 2 then 2 * r.val * t.val
          else r.val + 2 * (1 - r.val) * (t.val - 1 / 2) := by
        funext t; dsimp [φfun]; split_ifs <;> rfl
      change Continuous (fun t : I ↦ (φfun t : ℝ))
      rw [hfun]
      refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_subtypeVal
        continuous_const fun t ht ↦ by rw [ht]; ring
    continuous_invFun := by
      refine Continuous.subtype_mk ?_ _
      have hfun : (fun s : I ↦ (ψfun s : ℝ)) = fun s ↦
          if s.val ≤ r.val then s.val / (2 * r.val)
          else 1 / 2 + (s.val - r.val) / (2 * (1 - r.val)) := by
        funext s; dsimp [ψfun]; split_ifs <;> rfl
      change Continuous (fun s : I ↦ (ψfun s : ℝ))
      rw [hfun]
      refine Continuous.if_le (by fun_prop) (by fun_prop) continuous_subtypeVal
        continuous_const fun s hs ↦ by
          have hrne : r.val ≠ 0 := r.property.1.ne'
          rw [hs]; field_simp; ring }

private lemma intervalMidHomeo_zero (r : Ioo (0 : ℝ) 1) : intervalMidHomeo r 0 = 0 := by
  apply Subtype.ext
  have hle : ((0 : I) : ℝ) ≤ 1 / 2 := by norm_num
  change (if h : ((0 : I) : ℝ) ≤ 1 / 2 then
      (⟨2 * r.val * ((0 : I) : ℝ), by nlinarith [r.property.1, (0 : I).property.1],
        by nlinarith [r.property.2, (0 : I).property.1]⟩ : I)
    else ⟨r.val + 2 * (1 - r.val) * (((0 : I) : ℝ) - 1 / 2),
      by nlinarith [r.property.1, r.property.2, (0 : I).property.2],
      by nlinarith [r.property.1, r.property.2, (0 : I).property.2]⟩).val = 0
  rw [dite_eq_left hle]
  change 2 * r.val * 0 = 0
  ring

private lemma intervalMidHomeo_one (r : Ioo (0 : ℝ) 1) : intervalMidHomeo r 1 = 1 := by
  apply Subtype.ext
  have hnot : ¬(((1 : I) : ℝ) ≤ 1 / 2) := by norm_num
  change (if h : ((1 : I) : ℝ) ≤ 1 / 2 then
      (⟨2 * r.val * ((1 : I) : ℝ), by nlinarith [r.property.1, (1 : I).property.1],
        by nlinarith [r.property.2, (1 : I).property.1]⟩ : I)
    else ⟨r.val + 2 * (1 - r.val) * (((1 : I) : ℝ) - 1 / 2),
      by nlinarith [r.property.1, r.property.2, (1 : I).property.2],
      by nlinarith [r.property.1, r.property.2, (1 : I).property.2]⟩).val = 1
  rw [dite_eq_right hnot]
  change r.val + 2 * (1 - r.val) * (1 - 1 / 2) = 1
  ring

private lemma intervalMidHomeo_half (r : Ioo (0 : ℝ) 1) :
    intervalMidHomeo r ⟨1 / 2, by norm_num, by norm_num⟩ =
      ⟨r.val, r.property.1.le, r.property.2.le⟩ := by
  apply Subtype.ext
  let halfI : I := ⟨1 / 2, by norm_num, by norm_num⟩
  have hhalf : halfI.val = 1 / 2 := rfl
  have hle : halfI.val ≤ 1 / 2 := le_rfl
  change (if h : halfI.val ≤ 1 / 2 then
      (⟨2 * r.val * halfI.val, by nlinarith [r.property.1, halfI.property.1],
        by rw [hhalf]; linarith [r.property.2]⟩ : I)
    else ⟨r.val + 2 * (1 - r.val) * (halfI.val - 1 / 2),
      by rw [hhalf]; linarith [r.property.1],
      by rw [hhalf]; linarith [r.property.2]⟩).val = r.val
  rw [dite_eq_left hle]
  change 2 * r.val * (1 / 2) = r.val
  ring

/-- `Bouquet ι` has finitely many homeomorphism orbits (at most 2: `{center}` and all open petals).
-/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace (Bouquet ι) := by
  classical
  by_cases hemp : IsEmpty ι
  · rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
    refine ⟨{center}, finite_singleton _, fun x ↦ ?_⟩
    cases x with
    | center => exact ⟨center, rfl, Homeomorph.refl _, rfl⟩
    | pt i _ => exact (hemp.false i).elim
  · rw [not_isEmpty_iff] at hemp
    obtain ⟨i₀⟩ := hemp
    rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
    refine ⟨{center, midpoint i₀}, (finite_singleton _).insert _, fun x ↦ ?_⟩
    cases x with
    | center => exact ⟨center, Or.inl rfl, Homeomorph.refl _, rfl⟩
    | pt i r =>
      let φ := intervalMidHomeo r
      let h : Bouquet ι ≃ₜ Bouquet ι :=
        (radialHomeo φ (intervalMidHomeo_zero r) (intervalMidHomeo_one r)).trans
          (permHomeo (Equiv.swap i₀ i))
      refine ⟨midpoint i₀, Or.inr rfl, h, ?_⟩
      change permHomeo (Equiv.swap i₀ i)
        (petal i₀ (φ ⟨1 / 2, by norm_num, by norm_num⟩)) = pt i r
      rw [intervalMidHomeo_half r,
        petal_of_mem_Ioo i₀ (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
          r.property.1 r.property.2]
      simp only [permHomeo, Equiv.symm_swap, Subtype.coe_eta, Homeomorph.homeomorph_mk_coe,
          Equiv.coe_fn_mk, Equiv.swap_apply_left]

/-- When `ι` is nonempty, `Bouquet ι` is not rigid. -/
theorem not_rigidSpace [Nonempty ι] : ¬RigidSpace (Bouquet ι) := by
  have := cwComplexSpace (ι := ι)
  have := finiteDimensionalSpace (ι := ι)
  have hnt := nontrivial (ι := ι)
  have hns : ¬Subsingleton (Bouquet ι) := not_subsingleton_iff_nontrivial.mpr hnt
  exact CWComplexes.cw_connected_finiteDimensional_not_subsingleton_not_rigid hns

/-- When `ι` is finite, `Homeo(Bouquet ι)` with the compact-open topology is a topological group.
-/
theorem compactOpenHomeoGroup_of_finite [Finite ι] : CompactOpenHomeoGroup (Bouquet ι) := by
  have := cwComplexSpace (ι := ι)
  have := locallyCompactSpace (ι := ι)
  exact CWComplexes.cw_locallyCompact_compactOpenHomeoGroup

/-- Every autohomeomorphism of `Bouquet ι` (`[Nontrivial ι]`) maps each closed petal bijectively
onto a unique closed petal. -/
private lemma homeo_maps_petal [Nontrivial ι] (h : Bouquet ι ≃ₜ Bouquet ι) (i : ι) :
    ∃ j : ι, h '' range (petal i) = range (petal j) := by
  have hmid : h (midpoint i) ≠ center := fun hc ↦ by
    have := h.injective (hc.trans (homeo_fixes_center h).symm)
    exact nomatch this
  cases hmid_eq : h (midpoint i) with
  | center => exact (hmid hmid_eq).elim
  | pt j r₀ =>
    have hmap_sub : ∀ (k : Bouquet ι ≃ₜ Bouquet ι) (a b : ι) (s₀ : Ioo (0 : ℝ) 1),
        k (midpoint a) = pt b s₀ → k '' range (petal a) ⊆ range (petal b) := by
      rintro k a b s₀ hka _ ⟨_, ⟨t, rfl⟩, rfl⟩
      by_cases ht : 0 < t.val ∧ t.val < 1
      · have hSconn : IsConnected (openPetal a) := by
          have heq : openPetal a =
              (fun r : Ioo (0 : ℝ) 1 ↦ pt a r) '' Set.univ := by ext x; simp only [openPetal,
                  Subtype.exists, mem_Ioo, mem_ofPred_eq, image_univ, mem_range, eq_comm]
          have hcont : Continuous (fun r : Ioo (0 : ℝ) 1 ↦ pt a r) := by
            have hfun : (fun r : Ioo (0 : ℝ) 1 ↦ pt a r) =
                fun r ↦ petal a ⟨r.val, r.property.1.le, r.property.2.le⟩ :=
              funext fun r ↦ (petal_of_mem_Ioo a
                (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
                r.property.1 r.property.2).symm
            rw [hfun]
            exact (continuous_petal a).comp (continuous_subtypeVal.subtype_mk _)
          rw [heq]
          have : ContractibleSpace (Ioo (0 : ℝ) 1) := contractibleSpace_Ioo zero_lt_one
          exact (isConnected_univ (α := Ioo (0 : ℝ) 1)).image _ hcont.continuousOn
        have himg : IsConnected (k '' openPetal a) := hSconn.image k k.continuous.continuousOn
        let Ub : Set (Bouquet ι) := openPetal b
        let Vb : Set (Bouquet ι) := ⋃ c ≠ b, openPetal c
        have hcov : k '' openPetal a ⊆ Ub ∪ Vb := by
          rintro _ ⟨x, hxS, rfl⟩
          have hne : k x ≠ center := fun hc ↦ by
            have hx0 : x = center := k.injective (hc.trans (homeo_fixes_center k).symm)
            rcases hxS with ⟨r, rfl⟩
            exact nomatch hx0
          cases hkx : k x with
          | center => exact (hne hkx).elim
          | pt c s =>
            by_cases hcb : c = b
            · subst hcb; exact Or.inl ⟨s, rfl⟩
            · exact Or.inr (mem_iUnion₂.mpr ⟨c, hcb, ⟨s, rfl⟩⟩)
        have hdisj : Disjoint Ub Vb := by
          rw [Set.disjoint_left]
          rintro _ ⟨r₁, rfl⟩ hv
          obtain ⟨c, hcb, r₂, hEq⟩ := mem_iUnion₂.mp hv
          exact hcb (pt.injEq .. |>.mp hEq.symm).1
        have hmeetU : (k '' openPetal a ∩ Ub).Nonempty :=
          ⟨k (midpoint a), ⟨midpoint a, ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩, rfl⟩,
            ⟨s₀, hka⟩⟩
        have hsubU : k '' openPetal a ⊆ Ub := by
          by_contra hnot
          obtain ⟨y, hyS, hyU⟩ := Set.not_subset.mp hnot
          have hyV : y ∈ Vb := (hcov hyS).resolve_left hyU
          obtain ⟨z, _, hzU, hzV⟩ := himg.isPreconnected Ub Vb (isOpen_openPetal b)
            (isOpen_iUnion fun c ↦ isOpen_iUnion fun _ ↦ isOpen_openPetal c)
            hcov hmeetU ⟨y, hyS, hyV⟩
          exact Set.disjoint_left.mp hdisj hzU hzV
        have hmemS : petal a t ∈ openPetal a := ⟨⟨t.val, ht.1, ht.2⟩, petal_of_mem_Ioo a ht.1 ht.2⟩
        obtain ⟨r, hr⟩ := hsubU ⟨petal a t, hmemS, rfl⟩
        exact ⟨⟨r.val, r.property.1.le, r.property.2.le⟩,
          (petal_of_mem_Ioo b (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
            r.property.1 r.property.2).trans hr.symm⟩
      · rw [petal_of_not_mem_Ioo a ht, homeo_fixes_center k]
        exact ⟨0, petal_zero b⟩
    refine ⟨j, subset_antisymm (hmap_sub h i j r₀ hmid_eq) ?_⟩
    -- For the reverse inclusion, show `h.symm (midpoint j) ∈ openPetal i`.
    have hsym_pt : h.symm (pt j r₀) = midpoint i := by
      rw [← hmid_eq, h.symm_apply_apply]
    have hsym_mid : ∃ s₀, h.symm (midpoint j) = pt i s₀ := by
      have hSconn : IsConnected (openPetal j) := by
        have heq : openPetal j = (fun r : Ioo (0 : ℝ) 1 ↦ pt j r) '' Set.univ := by
          ext x; simp only [openPetal, Subtype.exists, mem_Ioo, mem_ofPred_eq, image_univ,
              mem_range, eq_comm]
        have hcont : Continuous (fun r : Ioo (0 : ℝ) 1 ↦ pt j r) := by
          have hfun : (fun r : Ioo (0 : ℝ) 1 ↦ pt j r) =
              fun r ↦ petal j ⟨r.val, r.property.1.le, r.property.2.le⟩ :=
            funext fun r ↦ (petal_of_mem_Ioo j
              (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
              r.property.1 r.property.2).symm
          rw [hfun]
          exact (continuous_petal j).comp (continuous_subtypeVal.subtype_mk _)
        rw [heq]
        have : ContractibleSpace (Ioo (0 : ℝ) 1) := contractibleSpace_Ioo zero_lt_one
        exact (isConnected_univ (α := Ioo (0 : ℝ) 1)).image _ hcont.continuousOn
      have himg : IsConnected (h.symm '' openPetal j) :=
        hSconn.image h.symm h.symm.continuous.continuousOn
      let Ui : Set (Bouquet ι) := openPetal i
      let Vi : Set (Bouquet ι) := ⋃ c ≠ i, openPetal c
      have hcov : h.symm '' openPetal j ⊆ Ui ∪ Vi := by
        rintro _ ⟨x, hxS, rfl⟩
        have hne : h.symm x ≠ center := fun hc ↦ by
          have hx0 : x = center := h.symm.injective (hc.trans (homeo_fixes_center h.symm).symm)
          rcases hxS with ⟨r, rfl⟩; exact nomatch hx0
        cases hkx : h.symm x with
        | center => exact (hne hkx).elim
        | pt c s =>
          by_cases hci : c = i
          · subst hci; exact Or.inl ⟨s, rfl⟩
          · exact Or.inr (mem_iUnion₂.mpr ⟨c, hci, ⟨s, rfl⟩⟩)
      have hdisj : Disjoint Ui Vi := by
        rw [Set.disjoint_left]
        rintro _ ⟨r₁, rfl⟩ hv
        obtain ⟨c, hci, r₂, hEq⟩ := mem_iUnion₂.mp hv
        exact hci (pt.injEq .. |>.mp hEq.symm).1
      have hmeetU : (h.symm '' openPetal j ∩ Ui).Nonempty :=
        ⟨midpoint i, ⟨pt j r₀, ⟨r₀, rfl⟩, hsym_pt⟩, ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩⟩
      have hsubU : h.symm '' openPetal j ⊆ Ui := by
        by_contra hnot
        obtain ⟨y, hyS, hyU⟩ := Set.not_subset.mp hnot
        have hyV : y ∈ Vi := (hcov hyS).resolve_left hyU
        obtain ⟨z, _, hzU, hzV⟩ := himg.isPreconnected Ui Vi (isOpen_openPetal i)
          (isOpen_iUnion fun c ↦ isOpen_iUnion fun _ ↦ isOpen_openPetal c)
          hcov hmeetU ⟨y, hyS, hyV⟩
        exact Set.disjoint_left.mp hdisj hzU hzV
      exact hsubU ⟨midpoint j, ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩, rfl⟩
    obtain ⟨s₀, hs₀⟩ := hsym_mid
    intro y hy
    have hmem := hmap_sub h.symm j i s₀ hs₀ ⟨y, hy, rfl⟩
    exact ⟨h.symm y, hmem, h.apply_symm_apply y⟩

/-- Helper for `compactOpenHomeoGroup_of_infinite`: lock petal images on a finite petal set. -/
private lemma homeo_petal_lock [Nontrivial ι] (F : Finset ι) (h₀ : Bouquet ι ≃ₜ Bouquet ι) :
    let : TopologicalSpace (Bouquet ι ≃ₜ Bouquet ι) := compactOpenHomeoTopology (Bouquet ι)
    ∃ N : Set (Bouquet ι ≃ₜ Bouquet ι), IsOpen N ∧ h₀ ∈ N ∧
      ∀ h ∈ N, ∀ i ∈ F, h '' range (petal i) = h₀ '' range (petal i) := by
  classical
  let : TopologicalSpace (Bouquet ι ≃ₜ Bouquet ι) := compactOpenHomeoTopology (Bouquet ι)
  choose tau htau using fun i ↦ homeo_maps_petal h₀ i
  let N : Set (Bouquet ι ≃ₜ Bouquet ι) :=
    ⋂ i ∈ F, Homeomorph.toContinuousMap ⁻¹'
      {f : C(Bouquet ι, Bouquet ι) | MapsTo f {midpoint i} (openPetal (tau i))}
  refine ⟨N, isOpen_biInter_finset fun i _ ↦
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton (isOpen_openPetal (tau i))).preimage
      continuous_induced_dom, ?_, ?_⟩
  · refine mem_biInter fun i _ ↦ ?_
    intro y hy
    rw [mem_singleton_iff.mp hy]
    change h₀ (midpoint i) ∈ openPetal (tau i)
    have hmem : h₀ (midpoint i) ∈ range (petal (tau i)) :=
      htau i ▸ ⟨midpoint i, ⟨⟨1 / 2, by norm_num, by norm_num⟩, petal_half i⟩, rfl⟩
    obtain ⟨t, ht⟩ := hmem
    have hne : h₀ (midpoint i) ≠ center := fun hc ↦ by
      have := h₀.injective (hc.trans (homeo_fixes_center h₀).symm)
      exact nomatch this
    have hI : 0 < t.val ∧ t.val < 1 := by
      by_contra hnot
      rw [petal_of_not_mem_Ioo (tau i) hnot] at ht
      exact hne ht.symm
    exact ⟨⟨t.val, hI.1, hI.2⟩, ht.symm.trans (petal_of_mem_Ioo (tau i) hI.1 hI.2)⟩
  · intro h hhN i hiF
    obtain ⟨j, hj⟩ := homeo_maps_petal h i
    have hmid_in : h (midpoint i) ∈ openPetal (tau i) :=
      (Set.mem_iInter₂.mp hhN i hiF) (mem_singleton (midpoint i))
    have hmid_j : h (midpoint i) ∈ range (petal j) :=
      hj ▸ ⟨midpoint i, ⟨⟨1 / 2, by norm_num, by norm_num⟩, petal_half i⟩, rfl⟩
    obtain ⟨r, hr⟩ := hmid_in
    obtain ⟨t, ht⟩ := hmid_j
    have hI : 0 < t.val ∧ t.val < 1 := by
      by_contra hnot
      rw [petal_of_not_mem_Ioo j hnot] at ht
      exact nomatch (ht.trans hr)
    rw [petal_of_mem_Ioo j hI.1 hI.2] at ht
    have hjtau : j = tau i := (pt.injEq .. |>.mp (ht.trans hr)).1
    rw [hj, hjtau, ← htau i]

/-- For any infinite `ι`, `Homeo(Bouquet ι)` with the compact-open topology is a topological group.
-/
theorem compactOpenHomeoGroup_of_infinite [Infinite ι] : CompactOpenHomeoGroup (Bouquet ι) := by
  classical
  let : TopologicalSpace (Bouquet ι ≃ₜ Bouquet ι) := compactOpenHomeoTopology (Bouquet ι)
  constructor
  · rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    rintro ⟨f₀, g₀⟩ hfg₀
    let F : Finset ι := (isCompact_finite_petals hK).toFinset
    let SF : Set (Bouquet ι) := {center} ∪ ⋃ i ∈ F, range (petal i)
    have hKsub : K ⊆ SF := fun x hx ↦ by
      cases x with
      | center => exact Or.inl rfl
      | pt i r =>
        right
        refine mem_biUnion ((Finite.mem_toFinset _).mpr ⟨r, hx⟩) ?_
        exact ⟨⟨r.val, r.property.1.le, r.property.2.le⟩,
          petal_of_mem_Ioo i (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
            r.property.1 r.property.2⟩
    have hSF_cmp : IsCompact SF :=
      isCompact_singleton.union (F.finite_toSet.isCompact_biUnion fun i _ ↦
        isCompact_range (continuous_petal i))
    obtain ⟨Nf, hNfo, hf₀Nf, hfLock⟩ := homeo_petal_lock F f₀
    let L : Set (Bouquet ι) := f₀ '' SF
    have hLcmp : IsCompact L := hSF_cmp.image f₀.continuous
    have hK1 : IsCompact (f₀ '' K) := hK.image f₀.continuous
    have hK1_sub : f₀ '' K ⊆ g₀ ⁻¹' U := by rintro _ ⟨x, hx, rfl⟩; exact hfg₀ hx
    have hdisj : Disjoint (f₀ '' K) (L \ g₀ ⁻¹' U) :=
      Set.disjoint_left.mpr fun y hy1 hy2 ↦ hy2.2 (hK1_sub hy1)
    have hK2_cmp : IsCompact (L \ g₀ ⁻¹' U) := hLcmp.diff (hU.preimage g₀.continuous)
    obtain ⟨V, W, hVo, hWo, hsubV, hsubW, hVW⟩ :=
      SeparatedNhds.of_isCompact_isCompact hK1 hK2_cmp hdisj
    let K₂ : Set (Bouquet ι) := L \ W
    have hK₂cmp : IsCompact K₂ := hLcmp.diff hWo
    have hVLK₂ : V ∩ L ⊆ K₂ := fun y ⟨hyV, hyL⟩ ↦ ⟨hyL, fun hyW ↦ Set.disjoint_left.mp hVW hyV hyW⟩
    have hg₀K₂U : MapsTo g₀ K₂ U := fun y ⟨hyL, hyW⟩ ↦ by
      by_contra hnotU; exact hyW (hsubW ⟨hyL, hnotU⟩)
    let Af : Set (Bouquet ι ≃ₜ Bouquet ι) :=
      Nf ∩ (Homeomorph.toContinuousMap ⁻¹' {f : C(Bouquet ι, Bouquet ι) | MapsTo f K V})
    let Bg : Set (Bouquet ι ≃ₜ Bouquet ι) :=
      Homeomorph.toContinuousMap ⁻¹' {g : C(Bouquet ι, Bouquet ι) | MapsTo g K₂ U}
    have hAfo : IsOpen Af := hNfo.inter
      ((ContinuousMap.isOpen_setOfPred_mapsTo hK hVo).preimage continuous_induced_dom)
    have hBgo : IsOpen Bg :=
      (ContinuousMap.isOpen_setOfPred_mapsTo hK₂cmp hU).preimage continuous_induced_dom
    refine Filter.mem_of_superset
      (prod_mem_nhds (hAfo.mem_nhds ⟨hf₀Nf, fun x hx ↦ hsubV ⟨x, hx, rfl⟩⟩)
        (hBgo.mem_nhds hg₀K₂U)) ?_
    rintro ⟨f, g⟩ ⟨⟨hfNf, hfKV⟩, hgK₂U⟩ x hxK
    have hfxL : f x ∈ L := by
      rcases hKsub hxK with rfl | hmem
      · rw [homeo_fixes_center f]
        exact ⟨center, Or.inl rfl, homeo_fixes_center f₀⟩
      · obtain ⟨i, hiF, hxi⟩ := mem_iUnion₂.mp hmem
        have hmem_img : f x ∈ f₀ '' range (petal i) := by
          rw [← hfLock f hfNf i hiF]; exact ⟨x, hxi, rfl⟩
        obtain ⟨y, hy, hyf⟩ := hmem_img
        exact ⟨y, Or.inr (mem_biUnion hiF hy), hyf⟩
    exact hgK₂U (hVLK₂ ⟨hfKV hxK, hfxL⟩)
  · rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro f₀ hf₀KU
    have hK'cmp : IsCompact (f₀.symm '' K) := hK.image f₀.symm.continuous
    let F : Finset ι := (isCompact_finite_petals hK'cmp).toFinset
    let SF : Set (Bouquet ι) := {center} ∪ ⋃ i ∈ F, range (petal i)
    have hSF_cmp : IsCompact SF :=
      isCompact_singleton.union (F.finite_toSet.isCompact_biUnion fun i _ ↦
        isCompact_range (continuous_petal i))
    have hK'sub : f₀.symm '' K ⊆ SF := fun y hy ↦ by
      cases y with
      | center => exact Or.inl rfl
      | pt i r =>
        right
        refine mem_biUnion ((Finite.mem_toFinset _).mpr ⟨r, hy⟩) ?_
        exact ⟨⟨r.val, r.property.1.le, r.property.2.le⟩,
          petal_of_mem_Ioo i (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
            r.property.1 r.property.2⟩
    obtain ⟨Nf, hNfo, hf₀Nf, hfLock⟩ := homeo_petal_lock F f₀
    let Kbad : Set (Bouquet ι) := SF \ U
    have hKbad_cmp : IsCompact Kbad := hSF_cmp.diff hU
    have hf₀_bad : MapsTo f₀ Kbad Kᶜ := fun y ⟨_, hyU⟩ hfyK ↦ by
      have : f₀.symm (f₀ y) ∈ U := hf₀KU hfyK
      rw [f₀.symm_apply_apply] at this
      exact hyU this
    let A : Set (Bouquet ι ≃ₜ Bouquet ι) :=
      Nf ∩ (Homeomorph.toContinuousMap ⁻¹' {f : C(Bouquet ι, Bouquet ι) | MapsTo f Kbad Kᶜ})
    have hAo : IsOpen A := hNfo.inter
      ((ContinuousMap.isOpen_setOfPred_mapsTo hKbad_cmp hK.isClosed.isOpen_compl).preimage
        continuous_induced_dom)
    refine Filter.mem_of_superset (hAo.mem_nhds ⟨hf₀Nf, hf₀_bad⟩) ?_
    rintro f ⟨hfNf, hfbad⟩ x hxK
    have hx_img : x ∈ f '' SF := by
      have hx0 : x ∈ f₀ '' SF := ⟨f₀.symm x, hK'sub ⟨x, hxK, rfl⟩, f₀.apply_symm_apply x⟩
      obtain ⟨y, hySF, rfl⟩ := hx0
      rcases hySF with rfl | hmem
      · rw [homeo_fixes_center f₀]; exact ⟨center, Or.inl rfl, homeo_fixes_center f⟩
      · obtain ⟨i, hiF, hyi⟩ := mem_iUnion₂.mp hmem
        have : f₀ y ∈ f '' range (petal i) := by
          rw [hfLock f hfNf i hiF]; exact ⟨y, hyi, rfl⟩
        obtain ⟨z, hzi, hfz⟩ := this
        exact ⟨z, Or.inr (mem_biUnion hiF hzi), hfz⟩
    obtain ⟨y, hySF, hfy⟩ := hx_img
    have hsym : f.symm x = y := by rw [← hfy, f.symm_apply_apply]
    change f.symm x ∈ U
    rw [hsym]
    by_contra hyU
    exact hfbad ⟨hySF, hyU⟩ (hfy ▸ hxK)

end Bouquet

/-! ### Part 6: `CountableBouquet ≃ₜ Bouquet ℤ` and full profiles for the three bouquets -/

/-- The countable bouquet of circles `ℝ / ℤ` is homeomorphic to `Bouquet ℤ`. -/
def countableBouquetHomeomorph : CountableBouquet ≃ₜ Bouquet ℤ := by
  let realToBouquet (x : ℝ) : Bouquet ℤ :=
    Bouquet.petal ⌊x⌋ ⟨Int.fract x, Int.fract_nonneg x, (Int.fract_lt_one x).le⟩
  have hreal_int : ∀ n : ℤ, realToBouquet (n : ℝ) = Bouquet.center := fun n ↦ by
    have h0 : (⟨Int.fract (n : ℝ), Int.fract_nonneg _, (Int.fract_lt_one _).le⟩ : I) = 0 :=
      Subtype.ext (Int.fract_intCast n)
    simp only [realToBouquet, h0, Bouquet.petal_zero]
  have hreal_cont : Continuous realToBouquet := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : ∃ n : ℤ, (n : ℝ) = x
    · obtain ⟨n, rfl⟩ := hx
      rw [ContinuousAt, hreal_int n, tendsto_def]
      intro W hW
      obtain ⟨O, hOW, hOo, hcO⟩ := _root_.mem_nhds_iff.mp hW
      obtain ⟨δ, hδpos, hδsub⟩ := Bouquet.exists_starNbhd_subset hOo hcO
      let ε : ℝ := min (min (δ n) (δ (n - 1))) (1 / 2)
      have hεpos : 0 < ε := lt_min (lt_min (hδpos n) (hδpos (n - 1))) (by norm_num)
      refine Filter.mem_of_superset (Metric.ball_mem_nhds (n : ℝ) hεpos) fun y hy ↦ ?_
      rw [Metric.mem_ball, Real.dist_eq] at hy
      rcases abs_lt.mp hy with ⟨hlo, hhi⟩
      have hε_le : ε ≤ 1 / 2 := min_le_right _ _
      have hε_n : ε ≤ δ n := (min_le_left _ _).trans (min_le_left _ _)
      have hε_nm1 : ε ≤ δ (n - 1) := (min_le_left _ _).trans (min_le_right _ _)
      apply hOW; apply hδsub
      rcases lt_trichotomy y (n : ℝ) with hlt | rfl | hgt
      · have hfl : ⌊y⌋ = n - 1 :=
          Int.floor_eq_iff.mpr ⟨by push_cast; linarith, by push_cast; linarith⟩
        have hfr : Int.fract y = y - ((n - 1 : ℤ) : ℝ) := by rw [Int.fract, hfl]
        have h0 : 0 < Int.fract y := by rw [hfr]; push_cast; linarith
        have h1 : Int.fract y < 1 := Int.fract_lt_one y
        dsimp only [realToBouquet]
        rw [hfl, Bouquet.petal_of_mem_Ioo (n - 1)
          (t := ⟨Int.fract y, Int.fract_nonneg y, h1.le⟩) h0 h1]
        right
        change 1 - δ (n - 1) < Int.fract y
        rw [hfr]; push_cast; linarith
      · rw [hreal_int n]; trivial
      · have hfl : ⌊y⌋ = n := Int.floor_eq_iff.mpr ⟨hgt.le, by linarith⟩
        have hfr : Int.fract y = y - (n : ℝ) := by rw [Int.fract, hfl]
        have h0 : 0 < Int.fract y := by rw [hfr]; linarith
        have h1 : Int.fract y < 1 := Int.fract_lt_one y
        dsimp only [realToBouquet]
        rw [hfl, Bouquet.petal_of_mem_Ioo n (t := ⟨Int.fract y, Int.fract_nonneg y, h1.le⟩) h0 h1]
        left
        change Int.fract y < δ n
        rw [hfr]; linarith
    · let n : ℤ := ⌊x⌋
      have hlo : (n : ℝ) < x := lt_of_le_of_ne (Int.floor_le x) (fun h ↦ hx ⟨n, h⟩)
      have hhi : x < (n : ℝ) + 1 := Int.lt_floor_add_one x
      let O : Set ℝ := Ioo (n : ℝ) ((n : ℝ) + 1)
      have hcont_n : Continuous (fun y : ℝ ↦
          Bouquet.petal n (Set.projIcc 0 1 zero_le_one (y - (n : ℝ)))) :=
        (Bouquet.continuous_petal n).comp
          (continuous_projIcc.comp (continuous_id.sub continuous_const))
      refine hcont_n.continuousAt.congr ?_
      filter_upwards [isOpen_Ioo.mem_nhds ⟨hlo, hhi⟩] with y ⟨hy1, hy2⟩
      have hfl : ⌊y⌋ = n := Int.floor_eq_iff.mpr ⟨hy1.le, hy2⟩
      have hfr : Int.fract y = y - (n : ℝ) := by rw [Int.fract, hfl]
      have hmem : y - (n : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
      dsimp only [realToBouquet]
      rw [hfl, Set.projIcc_of_mem zero_le_one hmem]
      congr 1; exact Subtype.ext hfr.symm
  let toFun : CountableBouquet → Bouquet ℤ :=
    Quotient.lift realToBouquet fun a b hab ↦ by
      rcases hab with rfl | ⟨⟨m, rfl⟩, ⟨n, rfl⟩⟩
      · rfl
      · rw [hreal_int m, hreal_int n]
  let invFun : Bouquet ℤ → CountableBouquet
    | Bouquet.center => Collapse.mk integerPoints 0
    | Bouquet.pt n r => Collapse.mk integerPoints ((n : ℝ) + r.val)
  have hinv_petal : ∀ (n : ℤ) (t : I),
      invFun (Bouquet.petal n t) = Collapse.mk integerPoints ((n : ℝ) + t.val) := fun n t ↦ by
    by_cases ht : 0 < t.val ∧ t.val < 1
    · rw [Bouquet.petal_of_mem_Ioo n ht.1 ht.2]
    · rw [Bouquet.petal_of_not_mem_Ioo n ht]
      rcases eq_or_lt_of_le t.property.1 with h0 | h0
      · rw [← h0, add_zero]
        exact Collapse.mk_eq_mk_of_mem ⟨0, by simp only [Int.cast_zero]⟩ ⟨n, rfl⟩
      · have h1 : t.val = 1 := le_antisymm t.property.2 (not_lt.mp fun h ↦ ht ⟨h0, h⟩)
        rw [h1]
        exact Collapse.mk_eq_mk_of_mem ⟨0, by simp only [Int.cast_zero]⟩ ⟨n + 1, by push_cast; rfl⟩
  refine
    { toFun := toFun
      invFun := invFun
      left_inv := fun q ↦ by
        obtain ⟨x, rfl⟩ := Collapse.surjective_mk q
        change invFun (realToBouquet x) = Collapse.mk integerPoints x
        rw [hinv_petal, Int.floor_add_fract]
      right_inv := fun y ↦ by
        cases y with
        | center =>
          change realToBouquet 0 = Bouquet.center
          simpa only [Int.cast_zero] using hreal_int 0
        | pt n r =>
          change realToBouquet ((n : ℝ) + r.val) = Bouquet.pt n r
          have hfl : ⌊(n : ℝ) + r.val⌋ = n :=
            Int.floor_eq_iff.mpr ⟨by linarith [r.property.1], by linarith [r.property.2]⟩
          have hfr : Int.fract ((n : ℝ) + r.val) = r.val := by
            rw [Int.fract, hfl]; ring
          have ht_eq : (⟨Int.fract ((n : ℝ) + r.val), Int.fract_nonneg _,
              (Int.fract_lt_one _).le⟩ : I) = ⟨r.val, r.property.1.le, r.property.2.le⟩ :=
            Subtype.ext hfr
          dsimp only [realToBouquet]
          rw [hfl, ht_eq, Bouquet.petal_of_mem_Ioo n
            (t := ⟨r.val, r.property.1.le, r.property.2.le⟩) r.property.1 r.property.2]
      continuous_toFun := hreal_cont.quotient_lift _
      continuous_invFun := by
        rw [Bouquet.continuous_iff]
        intro n
        have hfun : invFun ∘ Bouquet.petal n = fun t : I ↦
            Collapse.mk integerPoints ((n : ℝ) + t.val) := funext (hinv_petal n)
        rw [hfun]
        exact Collapse.continuous_mk.comp (continuous_const.add continuous_subtypeVal) }

/-! #### Full study profiles for `FigureEight`, `CountableBouquet`, and `UncountableBouquet` -/

namespace FigureEight

/-- `FigureEight` is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace FigureEight := Bouquet.cwComplexSpace
/-- `FigureEight` is compact. -/
theorem compactSpace : CompactSpace FigureEight := Bouquet.compactSpace
/-- `FigureEight` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace FigureEight := Bouquet.locallyCompactSpace
/-- `FigureEight` is separable. -/
theorem separableSpace : SeparableSpace FigureEight := Bouquet.separableSpace
/-- `FigureEight` has covering dimension at most 1. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace FigureEight := Bouquet.dimAtMostOneSpace
/-- `FigureEight` is finite-dimensional. -/
theorem finiteDimensionalSpace : FiniteDimensionalSpace FigureEight :=
  Bouquet.finiteDimensionalSpace
/-- `FigureEight` is aspherical. -/
theorem asphericalSpace : AsphericalSpace FigureEight := Bouquet.asphericalSpace
/-- `FigureEight` has finitely generated fundamental group. -/
theorem finitelyGeneratedFundamentalGroupSpace :
    FinitelyGeneratedFundamentalGroupSpace FigureEight :=
  Bouquet.finitelyGeneratedFundamentalGroupSpace
/-- `FigureEight` has torsion-free fundamental group. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace FigureEight :=
  Bouquet.torsionFreeFundamentalGroupSpace
/-- `FigureEight` does not have abelian fundamental group. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace FigureEight :=
  Bouquet.not_abelianFundamentalGroupSpace
/-- `FigureEight` does not have finite fundamental group. -/
theorem not_finiteFundamentalGroupSpace : ¬FiniteFundamentalGroupSpace FigureEight :=
  Bouquet.not_finiteFundamentalGroupSpace
/-- `FigureEight` is not simply connected. -/
theorem not_simplyConnectedSpace : ¬SimplyConnectedSpace FigureEight :=
  Bouquet.not_simplyConnectedSpace
/-- `FigureEight` is not contractible. -/
theorem not_contractibleSpace : ¬ContractibleSpace FigureEight := Bouquet.not_contractibleSpace
/-- `FigureEight` does not admit an H-space structure. -/
theorem not_admitsHSpaceStructure : ¬AdmitsHSpaceStructure FigureEight :=
  Bouquet.not_admitsHSpaceStructure
/-- `FigureEight` does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure FigureEight :=
  Bouquet.not_admitsTopologicalGroupStructure
/-- `FigureEight` has torsion-free homology. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace FigureEight :=
  Bouquet.torsionFreeHomologySpace
/-- `FigureEight` has finitely generated homology. -/
theorem finitelyGeneratedHomologySpace : FinitelyGeneratedHomologySpace FigureEight :=
  Bouquet.finitelyGeneratedHomologySpace
/-- `FigureEight` does not have trivial first homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace FigureEight :=
  Bouquet.not_trivialFirstHomologySpace
/-- `FigureEight` is not acyclic. -/
theorem not_acyclicSpace : ¬AcyclicSpace FigureEight := Bouquet.not_acyclicSpace
/-- `FigureEight` is not rationally acyclic. -/
theorem not_rationallyAcyclicSpace : ¬RationallyAcyclicSpace FigureEight :=
  Bouquet.not_rationallyAcyclicSpace
/-- `FigureEight` does not have vanishing Euler characteristic (`χ = -1`). -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace FigureEight :=
  Bouquet.not_eulerCharacteristicZeroSpace_figureEight
/-- `FigureEight` does not have the fixed-point property. -/
theorem not_fixedPointProperty : ¬FixedPointProperty FigureEight := Bouquet.not_fixedPointProperty
/-- `FigureEight` has the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty FigureEight :=
  Bouquet.homeomorphismFixedPointProperty
/-- `FigureEight` has finitely many homeomorphism orbits. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace FigureEight :=
  Bouquet.finitelyManyOrbitsSpace
/-- `FigureEight` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace FigureEight := Bouquet.not_homogeneousSpace
/-- `FigureEight` is not strongly locally homogeneous. -/
theorem not_stronglyLocallyHomogeneousSpace : ¬StronglyLocallyHomogeneousSpace FigureEight :=
  Bouquet.not_stronglyLocallyHomogeneousSpace
/-- `FigureEight` is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace FigureEight := Bouquet.not_rigidSpace
/-- `FigureEight` has a compact-open topological homeomorphism group. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup FigureEight :=
  Bouquet.compactOpenHomeoGroup_of_finite

end FigureEight

namespace CountableBouquet

/-- `CountableBouquet` is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace CountableBouquet :=
  (Homeomorph.cwComplexSpace_iff countableBouquetHomeomorph).mpr Bouquet.cwComplexSpace
/-- `CountableBouquet` is not compact. -/
theorem not_compactSpace : ¬CompactSpace CountableBouquet := fun _ ↦
  Bouquet.not_compactSpace (ι := ℤ)
    ((Homeomorph.compactSpace_iff countableBouquetHomeomorph).mp inferInstance)
/-- `CountableBouquet` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace CountableBouquet := fun _ ↦
  Bouquet.not_locallyCompactSpace (ι := ℤ)
    ((Homeomorph.locallyCompactSpace_iff countableBouquetHomeomorph).mp inferInstance)
/-- `CountableBouquet` is separable. -/
theorem separableSpace : SeparableSpace CountableBouquet :=
  (Homeomorph.separableSpace_iff countableBouquetHomeomorph).mpr Bouquet.separableSpace
/-- `CountableBouquet` has covering dimension at most 1. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace CountableBouquet :=
  (Homeomorph.dimAtMostOneSpace_iff countableBouquetHomeomorph).mpr Bouquet.dimAtMostOneSpace
/-- `CountableBouquet` is finite-dimensional. -/
theorem finiteDimensionalSpace : FiniteDimensionalSpace CountableBouquet :=
  (Homeomorph.finiteDimensionalSpace_iff countableBouquetHomeomorph).mpr
    Bouquet.finiteDimensionalSpace
/-- `CountableBouquet` is aspherical. -/
theorem asphericalSpace : AsphericalSpace CountableBouquet :=
  (Homeomorph.asphericalSpace_iff countableBouquetHomeomorph).mpr Bouquet.asphericalSpace
/-- `CountableBouquet` does not have finitely generated fundamental group. -/
theorem not_finitelyGeneratedFundamentalGroupSpace :
    ¬FinitelyGeneratedFundamentalGroupSpace CountableBouquet := fun h ↦
  Bouquet.not_finitelyGeneratedFundamentalGroupSpace (ι := ℤ)
    ((Homeomorph.finitelyGeneratedFundamentalGroupSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` has torsion-free fundamental group. -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace CountableBouquet :=
  (Homeomorph.torsionFreeFundamentalGroupSpace_iff countableBouquetHomeomorph).mpr
    Bouquet.torsionFreeFundamentalGroupSpace
/-- `CountableBouquet` does not have abelian fundamental group. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace CountableBouquet := fun h ↦
  Bouquet.not_abelianFundamentalGroupSpace (ι := ℤ)
    ((Homeomorph.abelianFundamentalGroupSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` does not have finite fundamental group. -/
theorem not_finiteFundamentalGroupSpace : ¬FiniteFundamentalGroupSpace CountableBouquet := fun h ↦
  Bouquet.not_finiteFundamentalGroupSpace (ι := ℤ)
    ((Homeomorph.finiteFundamentalGroupSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` is not simply connected. -/
theorem not_simplyConnectedSpace : ¬SimplyConnectedSpace CountableBouquet := fun h ↦
  Bouquet.not_simplyConnectedSpace (ι := ℤ)
    ((Homeomorph.simplyConnectedSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` is not contractible. -/
theorem not_contractibleSpace : ¬ContractibleSpace CountableBouquet := fun h ↦
  Bouquet.not_contractibleSpace (ι := ℤ)
    ((Homeomorph.contractibleSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` does not admit an H-space structure. -/
theorem not_admitsHSpaceStructure : ¬AdmitsHSpaceStructure CountableBouquet := fun h ↦
  Bouquet.not_admitsHSpaceStructure (ι := ℤ)
    ((Homeomorph.admitsHSpaceStructure_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure CountableBouquet :=
  fun h ↦ Bouquet.not_admitsTopologicalGroupStructure (ι := ℤ)
    ((Homeomorph.admitsTopologicalGroupStructure_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` has torsion-free homology. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace CountableBouquet :=
  (Homeomorph.torsionFreeHomologySpace_iff countableBouquetHomeomorph).mpr
    Bouquet.torsionFreeHomologySpace
/-- `CountableBouquet` does not have finitely generated homology. -/
theorem not_finitelyGeneratedHomologySpace : ¬FinitelyGeneratedHomologySpace CountableBouquet :=
  fun h ↦ Bouquet.not_finitelyGeneratedHomologySpace (ι := ℤ)
    ((Homeomorph.finitelyGeneratedHomologySpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` does not have trivial first homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace CountableBouquet := fun h ↦
  Bouquet.not_trivialFirstHomologySpace (ι := ℤ)
    ((Homeomorph.trivialFirstHomologySpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` is not acyclic. -/
theorem not_acyclicSpace : ¬AcyclicSpace CountableBouquet := fun h ↦
  Bouquet.not_acyclicSpace (ι := ℤ)
    ((Homeomorph.acyclicSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` is not rationally acyclic. -/
theorem not_rationallyAcyclicSpace : ¬RationallyAcyclicSpace CountableBouquet := fun h ↦
  Bouquet.not_rationallyAcyclicSpace (ι := ℤ)
    ((Homeomorph.rationallyAcyclicSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` does not have vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace CountableBouquet :=
  fun h ↦ Bouquet.not_eulerCharacteristicZeroSpace_of_infinite (ι := ℤ)
    ((Homeomorph.eulerCharacteristicZeroSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` does not have the fixed-point property. -/
theorem not_fixedPointProperty : ¬FixedPointProperty CountableBouquet := fun h ↦
  Bouquet.not_fixedPointProperty (ι := ℤ)
    ((Homeomorph.fixedPointProperty_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` has the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty CountableBouquet :=
  (Homeomorph.homeomorphismFixedPointProperty_iff countableBouquetHomeomorph).mpr
    Bouquet.homeomorphismFixedPointProperty
/-- `CountableBouquet` has finitely many homeomorphism orbits. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace CountableBouquet :=
  (Homeomorph.finitelyManyOrbitsSpace_iff countableBouquetHomeomorph).mpr
    Bouquet.finitelyManyOrbitsSpace
/-- `CountableBouquet` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace CountableBouquet := fun h ↦
  Bouquet.not_homogeneousSpace (ι := ℤ)
    ((Homeomorph.homogeneousSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` is not strongly locally homogeneous. -/
theorem not_stronglyLocallyHomogeneousSpace :
    ¬StronglyLocallyHomogeneousSpace CountableBouquet := fun h ↦
  Bouquet.not_stronglyLocallyHomogeneousSpace (ι := ℤ)
    ((Homeomorph.stronglyLocallyHomogeneousSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace CountableBouquet := fun h ↦
  Bouquet.not_rigidSpace (ι := ℤ)
    ((Homeomorph.rigidSpace_iff countableBouquetHomeomorph).mp h)
/-- `CountableBouquet` has a compact-open topological homeomorphism group. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup CountableBouquet :=
  (Homeomorph.compactOpenHomeoGroup_iff countableBouquetHomeomorph).mpr
    Bouquet.compactOpenHomeoGroup_of_infinite

end CountableBouquet

namespace UncountableBouquet

/-- `UncountableBouquet` is a CW-complex. -/
theorem cwComplexSpace : CWComplexSpace UncountableBouquet := Bouquet.cwComplexSpace
/-- `UncountableBouquet` is not compact. -/
theorem not_compactSpace : ¬CompactSpace UncountableBouquet := Bouquet.not_compactSpace
/-- `UncountableBouquet` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace UncountableBouquet :=
  Bouquet.not_locallyCompactSpace
/-- `UncountableBouquet` is not separable. -/
theorem not_separableSpace : ¬SeparableSpace UncountableBouquet :=
  Bouquet.not_separableSpace_uncountableBouquet
/-- `UncountableBouquet` has covering dimension at most 1. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace UncountableBouquet := Bouquet.dimAtMostOneSpace
/-- `UncountableBouquet` is finite-dimensional. -/
theorem finiteDimensionalSpace : FiniteDimensionalSpace UncountableBouquet :=
  Bouquet.finiteDimensionalSpace
/-- `UncountableBouquet` is aspherical. -/
theorem asphericalSpace : AsphericalSpace UncountableBouquet := Bouquet.asphericalSpace
/-- `UncountableBouquet` does not have finitely generated fundamental group. -/
theorem not_finitelyGeneratedFundamentalGroupSpace :
    ¬FinitelyGeneratedFundamentalGroupSpace UncountableBouquet :=
  Bouquet.not_finitelyGeneratedFundamentalGroupSpace
/-- `UncountableBouquet` has torsion-free fundamental group. -/
theorem torsionFreeFundamentalGroupSpace :
    TorsionFreeFundamentalGroupSpace UncountableBouquet :=
  Bouquet.torsionFreeFundamentalGroupSpace
/-- `UncountableBouquet` does not have abelian fundamental group. -/
theorem not_abelianFundamentalGroupSpace : ¬AbelianFundamentalGroupSpace UncountableBouquet :=
  Bouquet.not_abelianFundamentalGroupSpace
/-- `UncountableBouquet` does not have finite fundamental group. -/
theorem not_finiteFundamentalGroupSpace : ¬FiniteFundamentalGroupSpace UncountableBouquet :=
  Bouquet.not_finiteFundamentalGroupSpace
/-- `UncountableBouquet` is not simply connected. -/
theorem not_simplyConnectedSpace : ¬SimplyConnectedSpace UncountableBouquet :=
  Bouquet.not_simplyConnectedSpace
/-- `UncountableBouquet` is not contractible. -/
theorem not_contractibleSpace : ¬ContractibleSpace UncountableBouquet :=
  Bouquet.not_contractibleSpace
/-- `UncountableBouquet` does not admit an H-space structure. -/
theorem not_admitsHSpaceStructure : ¬AdmitsHSpaceStructure UncountableBouquet :=
  Bouquet.not_admitsHSpaceStructure
/-- `UncountableBouquet` does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure :
    ¬AdmitsTopologicalGroupStructure UncountableBouquet :=
  Bouquet.not_admitsTopologicalGroupStructure
/-- `UncountableBouquet` has torsion-free homology. -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace UncountableBouquet :=
  Bouquet.torsionFreeHomologySpace
/-- `UncountableBouquet` does not have finitely generated homology. -/
theorem not_finitelyGeneratedHomologySpace : ¬FinitelyGeneratedHomologySpace UncountableBouquet :=
  Bouquet.not_finitelyGeneratedHomologySpace
/-- `UncountableBouquet` does not have trivial first homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace UncountableBouquet :=
  Bouquet.not_trivialFirstHomologySpace
/-- `UncountableBouquet` is not acyclic. -/
theorem not_acyclicSpace : ¬AcyclicSpace UncountableBouquet := Bouquet.not_acyclicSpace
/-- `UncountableBouquet` is not rationally acyclic. -/
theorem not_rationallyAcyclicSpace : ¬RationallyAcyclicSpace UncountableBouquet :=
  Bouquet.not_rationallyAcyclicSpace
/-- `UncountableBouquet` does not have vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZeroSpace : ¬EulerCharacteristicZeroSpace UncountableBouquet :=
  Bouquet.not_eulerCharacteristicZeroSpace_of_infinite
/-- `UncountableBouquet` does not have the fixed-point property. -/
theorem not_fixedPointProperty : ¬FixedPointProperty UncountableBouquet :=
  Bouquet.not_fixedPointProperty
/-- `UncountableBouquet` has the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty UncountableBouquet :=
  Bouquet.homeomorphismFixedPointProperty
/-- `UncountableBouquet` has finitely many homeomorphism orbits. -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace UncountableBouquet :=
  Bouquet.finitelyManyOrbitsSpace
/-- `UncountableBouquet` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace UncountableBouquet := Bouquet.not_homogeneousSpace
/-- `UncountableBouquet` is not strongly locally homogeneous. -/
theorem not_stronglyLocallyHomogeneousSpace :
    ¬StronglyLocallyHomogeneousSpace UncountableBouquet :=
  Bouquet.not_stronglyLocallyHomogeneousSpace
/-- `UncountableBouquet` is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace UncountableBouquet := Bouquet.not_rigidSpace
/-- `UncountableBouquet` has a compact-open topological homeomorphism group. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup UncountableBouquet :=
  Bouquet.compactOpenHomeoGroup_of_infinite

end UncountableBouquet

/-! ### Part 7: The tadpole space `Tadpole` (`S¹ ∨ [0, 1]`) -/

/-- The tadpole space `S¹ ∨ [0, 1]`: a circle with a closed interval (tail/stem) attached at a
single branch point. It is a compact 1-dimensional CW-complex homotopy equivalent to `Circle`
(hence aspherical and an H-space with `χ = 0`), yet non-homogeneous with the homeomorphism
fixed-point property. -/
inductive Tadpole : Type
  | branch : Tadpole
  | loopPt (r : Ioo (0 : ℝ) 1) : Tadpole
  | stemPt (r : Ioc (0 : ℝ) 1) : Tadpole

namespace Tadpole

/-- The characteristic map `I → Tadpole` of the loop, sending `0, 1 ↦ branch`. -/
def loop (t : I) : Tadpole :=
  if h : 0 < t.val ∧ t.val < 1 then loopPt ⟨t.val, h.1, h.2⟩ else branch

/-- The characteristic map `I → Tadpole` of the stem, sending `0 ↦ branch` and `t > 0 ↦ stemPt t`.
-/
def stem (t : I) : Tadpole :=
  if h : 0 < t.val then stemPt ⟨t.val, h, t.property.2⟩ else branch

/-- The free endpoint (`tip`) of the stem of `Tadpole`. -/
def tip : Tadpole := stemPt ⟨1, zero_lt_one, le_rfl⟩

/-- The midpoint of the loop of `Tadpole`. -/
def loopMid : Tadpole := loopPt ⟨1 / 2, by norm_num, by norm_num⟩

/-- The midpoint of the stem of `Tadpole`. -/
def stemMid : Tadpole := stemPt ⟨1 / 2, by norm_num, by norm_num⟩

/-- Loop map sends `0` to `branch`. -/
lemma loop_zero : loop 0 = branch := by simp only [loop, Icc.coe_zero, lt_self_iff_false,
    zero_lt_one, and_true, ↓reduceDIte]
/-- Loop map sends `1` to `branch`. -/
lemma loop_one : loop 1 = branch := by simp only [loop, Icc.coe_one, zero_lt_one,
    lt_self_iff_false, and_false, ↓reduceDIte]

/-- Loop map on the open unit interval `(0, 1)`. -/
lemma loop_of_mem_Ioo {t : I} (h0 : 0 < t.val) (h1 : t.val < 1) :
    loop t = loopPt ⟨t.val, h0, h1⟩ := by
  unfold loop; exact dite_eq_left ⟨h0, h1⟩

/-- Loop map sends endpoints outside `(0, 1)` to `branch`. -/
lemma loop_of_not_mem_Ioo {t : I} (h : ¬(0 < t.val ∧ t.val < 1)) : loop t = branch := by
  unfold loop; exact dite_eq_right h

/-- Loop map sends `1/2` to `loopMid`. -/
lemma loop_half : loop ⟨1 / 2, by norm_num, by norm_num⟩ = loopMid :=
  loop_of_mem_Ioo (by norm_num) (by norm_num)

/-- Stem map sends `0` to `branch`. -/
lemma stem_zero : stem 0 = branch := by simp only [stem, Icc.coe_zero, lt_self_iff_false,
    ↓reduceDIte]

/-- Stem map on `(0, 1]`. -/
lemma stem_of_pos {t : I} (h0 : 0 < t.val) : stem t = stemPt ⟨t.val, h0, t.property.2⟩ := by
  unfold stem; exact dite_eq_left h0

/-- Stem map sends `1` to `tip`. -/
lemma stem_one : stem 1 = tip := stem_of_pos zero_lt_one

/-- Stem map sends `1/2` to `stemMid`. -/
lemma stem_half : stem ⟨1 / 2, by norm_num, by norm_num⟩ = stemMid := stem_of_pos (by norm_num)

/-- The CW (weak) topology on `Tadpole` coinduced by `loop` and `stem`. -/
instance instTopologicalSpace : TopologicalSpace Tadpole :=
  TopologicalSpace.coinduced loop inferInstance ⊔ TopologicalSpace.coinduced stem inferInstance

/-- A set in `Tadpole` is open iff its preimages under `loop` and `stem` are open in `I`. -/
lemma isOpen_iff (U : Set Tadpole) :
    IsOpen U ↔ IsOpen (loop ⁻¹' U) ∧ IsOpen (stem ⁻¹' U) :=
  Iff.rfl

/-- A set in `Tadpole` is closed iff its preimages under `loop` and `stem` are closed in `I`. -/
lemma isClosed_iff (F : Set Tadpole) :
    IsClosed F ↔ IsClosed (loop ⁻¹' F) ∧ IsClosed (stem ⁻¹' F) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- The loop characteristic map `loop : I → Tadpole` is continuous. -/
lemma continuous_loop : Continuous loop := by
  rw [continuous_def]; intro U hU; exact ((isOpen_iff U).mp hU).1

/-- The stem characteristic map `stem : I → Tadpole` is continuous. -/
lemma continuous_stem : Continuous stem := by
  rw [continuous_def]; intro U hU; exact ((isOpen_iff U).mp hU).2

/-- A map out of `Tadpole` is continuous iff its compositions with `loop` and `stem` are
continuous. -/
lemma continuous_iff {Z : Type*} [TopologicalSpace Z] (f : Tadpole → Z) :
    Continuous f ↔ Continuous (f ∘ loop) ∧ Continuous (f ∘ stem) := by
  constructor
  · intro hf; exact ⟨hf.comp continuous_loop, hf.comp continuous_stem⟩
  · rintro ⟨hl, hs⟩
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff]
    exact ⟨hl.isOpen_preimage U hU, hs.isOpen_preimage U hU⟩

/-- The open loop `{loopPt r | r ∈ (0, 1)}`. -/
def openLoop : Set Tadpole := {x | ∃ r, x = loopPt r}

/-- The open stem `{stemPt r | r ∈ (0, 1]}`. -/
def openStem : Set Tadpole := {x | ∃ r, x = stemPt r}

/-- The open stem interior `{stemPt r | r ∈ (0, 1)}`. -/
def openStemInt : Set Tadpole :=
  {x | ∃ r : Ioo (0 : ℝ) 1, x = stemPt ⟨r.val, r.property.1, r.property.2.le⟩}

/-- `openLoop` is open in `Tadpole`. -/
lemma isOpen_openLoop : IsOpen openLoop := by
  rw [isOpen_iff]
  constructor
  · have heq : loop ⁻¹' openLoop = {t : I | 0 < t.val ∧ t.val < 1} := by
      ext t
      simp only [mem_preimage, openLoop, mem_ofPred_eq]
      constructor
      · rintro ⟨r, hr⟩
        by_contra hnot
        rw [loop_of_not_mem_Ioo hnot] at hr; exact nomatch hr
      · rintro ⟨h0, h1⟩; exact ⟨⟨t.val, h0, h1⟩, loop_of_mem_Ioo h0 h1⟩
    rw [heq]
    exact (isOpen_Ioi.preimage continuous_subtypeVal).inter
      (isOpen_Iio.preimage continuous_subtypeVal)
  · have heq : stem ⁻¹' openLoop = ∅ := by
      ext t
      simp only [mem_preimage, openLoop, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_exists]
      intro r hr
      by_cases ht : 0 < t.val
      · rw [stem_of_pos ht] at hr; exact nomatch hr
      · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
        subst h0; rw [stem_zero] at hr; exact nomatch hr
    rw [heq]; exact isOpen_empty

/-- `openStem` is open in `Tadpole`. -/
lemma isOpen_openStem : IsOpen openStem := by
  rw [isOpen_iff]
  constructor
  · have heq : loop ⁻¹' openStem = ∅ := by
      ext t
      simp only [mem_preimage, openStem, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_exists]
      intro r hr
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [loop_of_mem_Ioo ht.1 ht.2] at hr; exact nomatch hr
      · rw [loop_of_not_mem_Ioo ht] at hr; exact nomatch hr
    rw [heq]; exact isOpen_empty
  · have heq : stem ⁻¹' openStem = {t : I | 0 < t.val} := by
      ext t
      simp only [mem_preimage, openStem, mem_ofPred_eq]
      constructor
      · rintro ⟨r, hr⟩
        by_contra hnot
        have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp hnot) t.property.1)
        subst h0; rw [stem_zero] at hr; exact nomatch hr
      · intro h0; exact ⟨⟨t.val, h0, t.property.2⟩, stem_of_pos h0⟩
    rw [heq]; exact isOpen_Ioi.preimage continuous_subtypeVal

/-- `openStemInt` is open in `Tadpole`. -/
lemma isOpen_openStemInt : IsOpen openStemInt := by
  rw [isOpen_iff]
  constructor
  · have heq : loop ⁻¹' openStemInt = ∅ := by
      ext t
      simp only [mem_preimage, openStemInt, mem_ofPred_eq, mem_empty_iff_false, iff_false,
        not_exists]
      intro r hr
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [loop_of_mem_Ioo ht.1 ht.2] at hr; exact nomatch hr
      · rw [loop_of_not_mem_Ioo ht] at hr; exact nomatch hr
    rw [heq]; exact isOpen_empty
  · have heq : stem ⁻¹' openStemInt = {t : I | 0 < t.val ∧ t.val < 1} := by
      ext t
      simp only [mem_preimage, openStemInt, mem_ofPred_eq]
      constructor
      · rintro ⟨r, hr⟩
        by_cases h0 : 0 < t.val
        · rw [stem_of_pos h0] at hr
          have hval : t.val = r.val := congrArg Subtype.val (stemPt.injEq .. |>.mp hr)
          exact ⟨h0, hval ▸ r.property.2⟩
        · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp h0) t.property.1)
          subst ht0; rw [stem_zero] at hr; exact nomatch hr
      · rintro ⟨h0, h1⟩; exact ⟨⟨t.val, h0, h1⟩, stem_of_pos h0⟩
    rw [heq]
    exact (isOpen_Ioi.preimage continuous_subtypeVal).inter
      (isOpen_Iio.preimage continuous_subtypeVal)

/-- Star neighbourhood around `branch` of radius `δ > 0`. -/
def starNbhd (δ : ℝ) : Set Tadpole :=
  {x | match x with
    | branch => True
    | loopPt r => r.val < δ ∨ 1 - δ < r.val
    | stemPt r => r.val < δ}

/-- Every star neighbourhood of radius `δ > 0` around `branch` is open in `Tadpole`. -/
lemma isOpen_starNbhd {δ : ℝ} (hδ : 0 < δ) : IsOpen (starNbhd δ) := by
  rw [isOpen_iff]
  constructor
  · have heq : loop ⁻¹' starNbhd δ = {t : I | t.val < δ ∨ 1 - δ < t.val} := by
      ext t
      simp only [mem_preimage, starNbhd, mem_ofPred_eq]
      by_cases ht : 0 < t.val ∧ t.val < 1
      · simp only [loop, ht, and_self, ↓reduceDIte]
      · simp only [loop, ht, ↓reduceDIte, true_iff]
        rcases eq_or_lt_of_le t.property.1 with h0 | h0
        · left; linarith
        · have h1 : t.val = 1 := le_antisymm t.property.2 (not_lt.mp fun h ↦ ht ⟨h0, h⟩)
          right; linarith
    rw [heq]
    exact (isOpen_Iio.preimage continuous_subtypeVal).union
      (isOpen_Ioi.preimage continuous_subtypeVal)
  · have heq : stem ⁻¹' starNbhd δ = {t : I | t.val < δ} := by
      ext t
      simp only [mem_preimage, starNbhd, mem_ofPred_eq]
      by_cases ht : 0 < t.val
      · simp only [stem, ht, ↓reduceDIte]
      · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
        subst h0; simp only [stem_zero, Icc.coe_zero, hδ]
    rw [heq]; exact isOpen_Iio.preimage continuous_subtypeVal

/-- Every open neighbourhood of `branch` in `Tadpole` contains a `starNbhd δ` (`0 < δ < 1/2`). -/
lemma exists_starNbhd_subset {U : Set Tadpole} (hUo : IsOpen U) (hb : branch ∈ U) :
    ∃ δ : ℝ, 0 < δ ∧ δ < 1 / 2 ∧ starNbhd δ ⊆ U := by
  have h1 : IsOpen (loop ⁻¹' U) := ((isOpen_iff U).mp hUo).1
  have h2 : IsOpen (stem ⁻¹' U) := ((isOpen_iff U).mp hUo).2
  have h0l : (0 : I) ∈ loop ⁻¹' U := by simp only [mem_preimage, loop_zero, hb]
  have h1l : (1 : I) ∈ loop ⁻¹' U := by simp only [mem_preimage, loop_one, hb]
  have h0s : (0 : I) ∈ stem ⁻¹' U := by simp only [mem_preimage, stem_zero, hb]
  obtain ⟨r1, hr1pos, hr1⟩ := Metric.isOpen_iff.mp h1 0 h0l
  obtain ⟨r2, hr2pos, hr2⟩ := Metric.isOpen_iff.mp h1 1 h1l
  obtain ⟨r3, hr3pos, hr3⟩ := Metric.isOpen_iff.mp h2 0 h0s
  let δ : ℝ := min (min (min r1 r2) r3) (1 / 4)
  have hδpos : 0 < δ := lt_min (lt_min (lt_min hr1pos hr2pos) hr3pos) (by norm_num)
  have hδhalf : δ < 1 / 2 := lt_of_le_of_lt (min_le_right _ _) (by norm_num)
  refine ⟨δ, hδpos, hδhalf, fun x hx ↦ ?_⟩
  cases x with
  | branch => exact hb
  | loopPt r =>
    have hδr1 : δ ≤ r1 := ((min_le_left _ _).trans (min_le_left _ _)).trans (min_le_left _ _)
    have hδr2 : δ ≤ r2 := ((min_le_left _ _).trans (min_le_left _ _)).trans (min_le_right _ _)
    rcases hx with hlt | hgt
    · have hmem : (⟨r.val, r.property.1.le, r.property.2.le⟩ : I) ∈ Metric.ball (0 : I) r1 := by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        change |r.val - 0| < r1
        rw [sub_zero, abs_of_pos r.property.1]; linarith
      have := hr1 hmem
      rwa [mem_preimage, loop_of_mem_Ioo r.property.1 r.property.2] at this
    · have hmem : (⟨r.val, r.property.1.le, r.property.2.le⟩ : I) ∈ Metric.ball (1 : I) r2 := by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        change |r.val - 1| < r2
        rw [abs_of_neg (by linarith [r.property.2])]; linarith
      have := hr2 hmem
      rwa [mem_preimage, loop_of_mem_Ioo r.property.1 r.property.2] at this
  | stemPt r =>
    have hδr3 : δ ≤ r3 := (min_le_left _ _).trans (min_le_right _ _)
    change r.val < δ at hx
    have hmem : (⟨r.val, r.property.1.le, r.property.2⟩ : I) ∈ Metric.ball (0 : I) r3 := by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      change |r.val - 0| < r3
      rw [sub_zero, abs_of_pos r.property.1]; linarith
    have := hr3 hmem
    rwa [mem_preimage, stem_of_pos r.property.1] at this

/-- Retraction `Tadpole → Circle` collapsing the stem to `1` and mapping the loop around `Circle`.
-/
def toCircleFun : Tadpole → Circle
  | branch => 1
  | loopPt r => Circle.exp (2 * Real.pi * r.val)
  | stemPt _ => 1

/-- `toCircleFun : Tadpole → Circle` is continuous. -/
lemma continuous_toCircleFun : Continuous toCircleFun := by
  rw [continuous_iff]
  constructor
  · have hfun : toCircleFun ∘ loop = Bouquet.unitToCircle := by
      funext t
      dsimp only [Function.comp_apply, Bouquet.unitToCircle]
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [loop_of_mem_Ioo ht.1 ht.2]; rfl
      · rw [loop_of_not_mem_Ioo ht]
        rcases eq_or_lt_of_le t.property.1 with h0 | h0
        · rw [← h0]; simp only [toCircleFun, mul_zero, Circle.exp_zero]
        · have h1 : t.val = 1 := le_antisymm t.property.2 (not_lt.mp fun h ↦ ht ⟨h0, h⟩)
          rw [h1, mul_one]; simp only [toCircleFun, Circle.exp_two_pi]
    rw [hfun]; exact Bouquet.continuous_unitToCircle
  · have hfun : toCircleFun ∘ stem = fun _ ↦ (1 : Circle) := by
      funext t
      dsimp only [Function.comp_apply]
      by_cases ht : 0 < t.val
      · rw [stem_of_pos ht]; rfl
      · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
        subst h0; rw [stem_zero]; rfl
    rw [hfun]; exact continuous_const

/-- Continuous retraction `Tadpole → Circle`. -/
def toCircle : C(Tadpole, Circle) := ⟨toCircleFun, continuous_toCircleFun⟩

/-- Inclusion `Circle → Tadpole` mapping `Circle` onto the loop, sending `1 ↦ branch`. -/
def fromCircleFun (z : Circle) : Tadpole :=
  loop (surjInv Bouquet.surjective_unitToCircle z)

/-- `fromCircleFun ∘ Bouquet.unitToCircle = loop`. -/
lemma fromCircleFun_unitToCircle (t : I) : fromCircleFun (Bouquet.unitToCircle t) = loop t := by
  have heq := surjInv_eq Bouquet.surjective_unitToCircle (Bouquet.unitToCircle t)
  rcases Bouquet.unitToCircle_eq_iff.mp heq with h | ⟨h1, h2⟩ | ⟨h1, h2⟩
  · simp only [fromCircleFun, h]
  · dsimp only [fromCircleFun]; rw [h1, h2, loop_zero, loop_one]
  · dsimp only [fromCircleFun]; rw [h1, h2, loop_zero, loop_one]

/-- `fromCircleFun : Circle → Tadpole` is continuous. -/
lemma continuous_fromCircleFun : Continuous fromCircleFun := by
  rw [Bouquet.isQuotientMap_unitToCircle.continuous_iff]
  have hfun : fromCircleFun ∘ Bouquet.unitToCircle = loop := funext fromCircleFun_unitToCircle
  rw [hfun]; exact continuous_loop

/-- Continuous inclusion `Circle → Tadpole` onto the loop. -/
def fromCircle : C(Circle, Tadpole) := ⟨fromCircleFun, continuous_fromCircleFun⟩

/-- `toCircle` is a left inverse to `fromCircle`. -/
lemma toCircle_fromCircle (z : Circle) : toCircle (fromCircle z) = z := by
  obtain ⟨t, rfl⟩ := Bouquet.surjective_unitToCircle z
  change toCircleFun (fromCircleFun (Bouquet.unitToCircle t)) = Bouquet.unitToCircle t
  rw [fromCircleFun_unitToCircle]
  by_cases ht : 0 < t.val ∧ t.val < 1
  · rw [loop_of_mem_Ioo ht.1 ht.2]; rfl
  · rw [loop_of_not_mem_Ioo ht]
    rcases eq_or_lt_of_le t.property.1 with h0 | h0
    · simp only [toCircleFun, Bouquet.unitToCircle, ← h0, mul_zero, Circle.exp_zero]
    · have h1 : t.val = 1 := le_antisymm t.property.2 (not_lt.mp fun h ↦ ht ⟨h0, h⟩)
      simp only [toCircleFun, Bouquet.unitToCircle, h1, mul_one, Circle.exp_two_pi]

/-- Continuous projection of `Tadpole` onto the stem coordinate `I`, collapsing the loop to `0`. -/
private def stemCoord : Tadpole → I
  | branch => 0
  | loopPt _ => 0
  | stemPt r => ⟨r.val, r.property.1.le, r.property.2⟩

private lemma continuous_stemCoord : Continuous stemCoord := by
  rw [continuous_iff]
  constructor
  · have hfun : stemCoord ∘ loop = fun _ ↦ (0 : I) := by
      funext t
      dsimp only [Function.comp_apply]
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [loop_of_mem_Ioo ht.1 ht.2]; rfl
      · rw [loop_of_not_mem_Ioo ht]; rfl
    rw [hfun]; exact continuous_const
  · have hfun : stemCoord ∘ stem = id := by
      funext t
      dsimp only [Function.comp_apply, id_eq]
      by_cases ht : 0 < t.val
      · rw [stem_of_pos ht]; rfl
      · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
        subst h0; rw [stem_zero]; rfl
    rw [hfun]; exact continuous_id

/-- `Tadpole` is Hausdorff (injects continuously into `Circle × I`). -/
instance instT2Space : T2Space Tadpole := by
  refine T2Space.of_injective_continuous (f := fun x : Tadpole ↦ (toCircleFun x, stemCoord x)) ?_
    (continuous_toCircleFun.prodMk continuous_stemCoord)
  intro x y hxy
  rcases Prod.mk.inj hxy with ⟨hc, hs⟩
  cases x with
  | branch =>
    cases y with
    | branch => rfl
    | loopPt r =>
      exact (Bouquet.circle_exp_two_pi_ne_one r.property.1 r.property.2 hc.symm).elim
    | stemPt r =>
      have : (0 : ℝ) = r.val := congrArg Subtype.val hs
      linarith [r.property.1]
  | loopPt r =>
    cases y with
    | branch =>
      exact (Bouquet.circle_exp_two_pi_ne_one r.property.1 r.property.2 hc).elim
    | loopPt s =>
      exact congrArg loopPt (Subtype.ext (Bouquet.circle_exp_two_pi_injOn r.property s.property hc))
    | stemPt s =>
      have : (0 : ℝ) = s.val := congrArg Subtype.val hs
      linarith [s.property.1]
  | stemPt r =>
    cases y with
    | branch =>
      have : r.val = 0 := congrArg Subtype.val hs
      linarith [r.property.1]
    | loopPt s =>
      have : r.val = 0 := congrArg Subtype.val hs
      linarith [r.property.1]
    | stemPt s =>
      have hval : r.val = s.val :=
        congrArg (fun t : I ↦ t.val) (show (⟨r.val, r.property.1.le, r.property.2⟩ : I) =
          ⟨s.val, s.property.1.le, s.property.2⟩ from hs)
      exact congrArg stemPt (Subtype.ext hval)

/-- `Tadpole` is nonempty. -/
instance instNonempty : Nonempty Tadpole := ⟨branch⟩

/-- `Tadpole` is nontrivial. -/
theorem nontrivial : Nontrivial Tadpole := ⟨⟨branch, tip, by simp [tip]⟩⟩

/-- `Tadpole` is path-connected. -/
instance instPathConnectedSpace : PathConnectedSpace Tadpole := by
  refine ⟨⟨branch⟩, fun x y ↦ ?_⟩
  have hjoin : ∀ z : Tadpole, Joined branch z := fun z ↦ by
    cases z with
    | branch => exact Joined.refl branch
    | loopPt r =>
      refine ⟨{
        toFun := fun s ↦ loop ⟨s.val * r.val,
          mul_nonneg s.property.1 r.property.1.le,
          (mul_le_of_le_one_left r.property.1.le s.property.2).trans r.property.2.le⟩
        continuous_toFun := continuous_loop.comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
        source' := (congrArg loop (Subtype.ext (zero_mul r.val))).trans loop_zero
        target' := (congrArg loop (Subtype.ext (one_mul r.val))).trans
          (loop_of_mem_Ioo (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
            r.property.1 r.property.2)
      }⟩
    | stemPt r =>
      refine ⟨{
        toFun := fun s ↦ stem ⟨s.val * r.val,
          mul_nonneg s.property.1 r.property.1.le,
          (mul_le_of_le_one_left r.property.1.le s.property.2).trans r.property.2⟩
        continuous_toFun := continuous_stem.comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
        source' := (congrArg stem (Subtype.ext (zero_mul r.val))).trans stem_zero
        target' := (congrArg stem (Subtype.ext (one_mul r.val))).trans
          (stem_of_pos (t := ⟨r.val, r.property.1.le, r.property.2⟩) r.property.1)
      }⟩
  exact (hjoin x).symm.trans (hjoin y)

/-- `Tadpole` is compact. -/
theorem compactSpace : CompactSpace Tadpole := by
  rw [← isCompact_univ_iff]
  have huniv : (Set.univ : Set Tadpole) = range loop ∪ range stem := by
    ext x
    simp only [mem_univ, mem_union, mem_range, true_iff]
    cases x with
    | branch => exact Or.inl ⟨0, loop_zero⟩
    | loopPt r =>
      exact Or.inl ⟨⟨r.val, r.property.1.le, r.property.2.le⟩,
        loop_of_mem_Ioo r.property.1 r.property.2⟩
    | stemPt r =>
      exact Or.inr ⟨⟨r.val, r.property.1.le, r.property.2⟩, stem_of_pos r.property.1⟩
  rw [huniv]
  exact (isCompact_range continuous_loop).union (isCompact_range continuous_stem)

/-- `Tadpole` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace Tadpole := by
  have := compactSpace
  infer_instance

/-- 0-cell characteristic maps for `Tadpole` (`false ↦ branch`, `true ↦ tip`). -/
private def cwMap0 : Bool → PartialEquiv (Fin 0 → ℝ) Tadpole
  | false =>
    { toFun := fun _ ↦ branch
      invFun := fun _ ↦ Fin.elim0
      source := Metric.ball 0 1
      target := {branch}
      map_source' := fun _ _ ↦ rfl
      map_target' := fun _ _ ↦ by
        rw [Metric.mem_ball, dist_zero_right]
        have : Fin.elim0 = (0 : Fin 0 → ℝ) := Subsingleton.elim _ _
        rw [this, norm_zero]; exact zero_lt_one
      left_inv' := fun _ _ ↦ by ext i; exact i.elim0
      right_inv' := fun _ hx ↦ hx.symm }
  | true =>
    { toFun := fun _ ↦ tip
      invFun := fun _ ↦ Fin.elim0
      source := Metric.ball 0 1
      target := {tip}
      map_source' := fun _ _ ↦ rfl
      map_target' := fun _ _ ↦ by
        rw [Metric.mem_ball, dist_zero_right]
        have : Fin.elim0 = (0 : Fin 0 → ℝ) := Subsingleton.elim _ _
        rw [this, norm_zero]; exact zero_lt_one
      left_inv' := fun _ _ ↦ by ext i; exact i.elim0
      right_inv' := fun _ hx ↦ hx.symm }

/-- 1-cell characteristic maps for `Tadpole` (`false ↦ loop`, `true ↦ stem`). -/
private def cwMap1 : Bool → PartialEquiv (Fin 1 → ℝ) Tadpole
  | false =>
    { toFun := fun v ↦ loop (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2))
      invFun := fun x ↦ match x with | loopPt r => fun _ ↦ 2 * r.val - 1 | _ => fun _ ↦ 0
      source := Metric.ball 0 1
      target := openLoop
      map_source' := fun v hv ↦ by
        have hv0 : |v 0| < 1 := by
          have := Metric.mem_ball.mp hv; rw [dist_zero_right] at this
          exact lt_of_le_of_lt (norm_le_pi_norm v 0) this
        rcases abs_lt.mp hv0 with ⟨h1, h2⟩
        have hmem : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
        refine ⟨⟨(v 0 + 1) / 2, by linarith, by linarith⟩, ?_⟩
        rw [Set.projIcc_of_mem zero_le_one hmem]
        exact loop_of_mem_Ioo (by linarith) (by linarith)
      map_target' := fun x ⟨r, hxr⟩ ↦ by
        rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
        intro _; rw [hxr]; dsimp only
        exact abs_lt.mpr ⟨by linarith [r.property.1], by linarith [r.property.2]⟩
      left_inv' := fun v hv ↦ by
        ext j; have hj : j = 0 := Subsingleton.elim j 0; subst hj
        have hv0 : |v 0| < 1 := by
          have := Metric.mem_ball.mp hv; rw [dist_zero_right] at this
          exact lt_of_le_of_lt (norm_le_pi_norm v 0) this
        rcases abs_lt.mp hv0 with ⟨h1, h2⟩
        have hmem : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
        rw [Set.projIcc_of_mem zero_le_one hmem,
          loop_of_mem_Ioo (by linarith) (by linarith)]
        dsimp only; ring
      right_inv' := fun x ⟨r, hxr⟩ ↦ by
        rw [hxr]; dsimp only
        have heq : ((2 * r.val - 1) + 1) / 2 = r.val := by ring
        have hmem : r.val ∈ Icc (0 : ℝ) 1 := ⟨r.property.1.le, r.property.2.le⟩
        rw [heq, Set.projIcc_of_mem zero_le_one hmem]
        exact loop_of_mem_Ioo r.property.1 r.property.2 }
  | true =>
    { toFun := fun v ↦ stem (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2))
      invFun := fun x ↦ match x with | stemPt r => fun _ ↦ 2 * r.val - 1 | _ => fun _ ↦ 0
      source := Metric.ball 0 1
      target := openStemInt
      map_source' := fun v hv ↦ by
        have hv0 : |v 0| < 1 := by
          have := Metric.mem_ball.mp hv; rw [dist_zero_right] at this
          exact lt_of_le_of_lt (norm_le_pi_norm v 0) this
        rcases abs_lt.mp hv0 with ⟨h1, h2⟩
        have hmem : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
        refine ⟨⟨(v 0 + 1) / 2, by linarith, by linarith⟩, ?_⟩
        rw [Set.projIcc_of_mem zero_le_one hmem]
        exact stem_of_pos (by linarith)
      map_target' := fun x ⟨r, hxr⟩ ↦ by
        rw [Metric.mem_ball, dist_zero_right, pi_norm_lt_iff zero_lt_one]
        intro _; rw [hxr]; dsimp only
        exact abs_lt.mpr ⟨by linarith [r.property.1], by linarith [r.property.2]⟩
      left_inv' := fun v hv ↦ by
        ext j; have hj : j = 0 := Subsingleton.elim j 0; subst hj
        have hv0 : |v 0| < 1 := by
          have := Metric.mem_ball.mp hv; rw [dist_zero_right] at this
          exact lt_of_le_of_lt (norm_le_pi_norm v 0) this
        rcases abs_lt.mp hv0 with ⟨h1, h2⟩
        have hmem : (v 0 + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
        rw [Set.projIcc_of_mem zero_le_one hmem, stem_of_pos (by linarith)]
        dsimp only; ring
      right_inv' := fun x ⟨r, hxr⟩ ↦ by
        rw [hxr]; dsimp only
        have heq : ((2 * r.val - 1) + 1) / 2 = r.val := by ring
        have hmem : r.val ∈ Icc (0 : ℝ) 1 := ⟨r.property.1.le, r.property.2.le⟩
        rw [heq, Set.projIcc_of_mem zero_le_one hmem]
        exact stem_of_pos r.property.1 }

private lemma cwMap1_closedBall_false : cwMap1 false '' Metric.closedBall 0 1 = range loop := by
  ext x
  constructor
  · rintro ⟨v, _, rfl⟩; exact ⟨_, rfl⟩
  · rintro ⟨t, rfl⟩
    refine ⟨fun _ ↦ 2 * t.val - 1, ?_, ?_⟩
    · rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
      intro _; exact abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
    · change loop (Set.projIcc (0 : ℝ) 1 zero_le_one (((2 * t.val - 1) + 1) / 2)) = loop t
      have heq : ((2 * t.val - 1) + 1) / 2 = t.val := by ring
      rw [heq, Set.projIcc_of_mem zero_le_one t.property]

private lemma cwMap1_closedBall_true : cwMap1 true '' Metric.closedBall 0 1 = range stem := by
  ext x
  constructor
  · rintro ⟨v, _, rfl⟩; exact ⟨_, rfl⟩
  · rintro ⟨t, rfl⟩
    refine ⟨fun _ ↦ 2 * t.val - 1, ?_, ?_⟩
    · rw [Metric.mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
      intro _; exact abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
    · change stem (Set.projIcc (0 : ℝ) 1 zero_le_one (((2 * t.val - 1) + 1) / 2)) = stem t
      have heq : ((2 * t.val - 1) + 1) / 2 = t.val := by ring
      rw [heq, Set.projIcc_of_mem zero_le_one t.property]

private lemma cwMap1_continuousOn_symm (c : Bool) :
    ContinuousOn (cwMap1 c).symm (cwMap1 c).target := by
  cases c
  · change ContinuousOn (cwMap1 false).symm openLoop
    rw [continuousOn_open_iff isOpen_openLoop]
    intro W hWo; rw [isOpen_iff]
    constructor
    · have heq : loop ⁻¹' (openLoop ∩ (cwMap1 false).symm ⁻¹' W) =
          {t : I | 0 < t.val ∧ t.val < 1} ∩
            (fun t : I ↦ (fun _ : Fin 1 ↦ 2 * t.val - 1)) ⁻¹' W := by
        ext t; simp only [mem_preimage, mem_inter_iff, openLoop, mem_ofPred_eq]
        constructor
        · rintro ⟨⟨r, hr⟩, hW⟩
          by_cases ht : 0 < t.val ∧ t.val < 1
          · rw [loop_of_mem_Ioo ht.1 ht.2] at hW
            exact ⟨ht, by simpa only [cwMap1, Fin.isValue, PartialEquiv.coe_symm_mk] using hW⟩
          · rw [loop_of_not_mem_Ioo ht] at hr; exact nomatch hr
        · rintro ⟨⟨h0, h1⟩, hW⟩
          rw [loop_of_mem_Ioo h0 h1]
          exact ⟨⟨⟨t.val, h0, h1⟩, rfl⟩, by simpa [cwMap1] using hW⟩
      rw [heq]
      exact ((isOpen_Ioi.preimage continuous_subtypeVal).inter
        (isOpen_Iio.preimage continuous_subtypeVal)).inter
        (hWo.preimage (continuous_pi fun _ ↦
          (continuous_const.mul continuous_subtypeVal).sub continuous_const))
    · have heq : stem ⁻¹' (openLoop ∩ (cwMap1 false).symm ⁻¹' W) = ∅ := by
        ext t; simp only [mem_preimage, mem_inter_iff, openLoop, mem_ofPred_eq,
          mem_empty_iff_false, iff_false]
        rintro ⟨⟨r, hr⟩, _⟩
        by_cases ht : 0 < t.val
        · rw [stem_of_pos ht] at hr; exact nomatch hr
        · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
          subst h0; rw [stem_zero] at hr; exact nomatch hr
      rw [heq]; exact isOpen_empty
  · change ContinuousOn (cwMap1 true).symm openStemInt
    rw [continuousOn_open_iff isOpen_openStemInt]
    intro W hWo; rw [isOpen_iff]
    constructor
    · have heq : loop ⁻¹' (openStemInt ∩ (cwMap1 true).symm ⁻¹' W) = ∅ := by
        ext t; simp only [mem_preimage, mem_inter_iff, openStemInt, mem_ofPred_eq,
          mem_empty_iff_false, iff_false]
        rintro ⟨⟨r, hr⟩, _⟩
        by_cases ht : 0 < t.val ∧ t.val < 1
        · rw [loop_of_mem_Ioo ht.1 ht.2] at hr; exact nomatch hr
        · rw [loop_of_not_mem_Ioo ht] at hr; exact nomatch hr
      rw [heq]; exact isOpen_empty
    · have heq : stem ⁻¹' (openStemInt ∩ (cwMap1 true).symm ⁻¹' W) =
          {t : I | 0 < t.val ∧ t.val < 1} ∩
            (fun t : I ↦ (fun _ : Fin 1 ↦ 2 * t.val - 1)) ⁻¹' W := by
        ext t; simp only [mem_preimage, mem_inter_iff, openStemInt, mem_ofPred_eq]
        constructor
        · rintro ⟨⟨r, hr⟩, hW⟩
          by_cases ht : 0 < t.val
          · rw [stem_of_pos ht] at hr hW
            have hval : t.val = r.val := congrArg Subtype.val (stemPt.injEq .. |>.mp hr)
            exact ⟨⟨ht, hval ▸ r.property.2⟩, by simpa [cwMap1] using hW⟩
          · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
            subst h0; rw [stem_zero] at hr; exact nomatch hr
        · rintro ⟨⟨h0, h1⟩, hW⟩
          rw [stem_of_pos h0]
          exact ⟨⟨⟨t.val, h0, h1⟩, rfl⟩, by simpa [cwMap1] using hW⟩
      rw [heq]
      exact ((isOpen_Ioi.preimage continuous_subtypeVal).inter
        (isOpen_Iio.preimage continuous_subtypeVal)).inter
        (hWo.preimage (continuous_pi fun _ ↦
          (continuous_const.mul continuous_subtypeVal).sub continuous_const))

/-- `Tadpole` is a CW-complex with two 0-cells (`branch`, `tip`) and two 1-cells (`openLoop`,
`openStemInt`). -/
theorem cwComplexSpace : CWComplexSpace Tadpole := by
  classical
  refine ⟨inferInstance, ⟨?_⟩⟩
  let Cell : ℕ → Type
    | 0 => Bool
    | 1 => Bool
    | _ + 2 => PEmpty
  let mapCell : (n : ℕ) → Cell n → PartialEquiv (Fin n → ℝ) Tadpole
    | 0 => cwMap0
    | 1 => cwMap1
    | _ + 2 => fun c ↦ c.elim
  exact Topology.CWComplex.mk
    (cell := Cell)
    (map := mapCell)
    (source_eq := fun n c ↦ by cases n with
      | zero => cases c <;> rfl
      | succ n => cases n with | zero => cases c <;> rfl | succ n => exact c.elim)
    (continuousOn := fun n c ↦ by cases n with
      | zero => cases c <;> exact continuousOn_const
      | succ n => cases n with
        | zero =>
          cases c
          · exact (continuous_loop.comp (continuous_projIcc.comp
              (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn
          · exact (continuous_stem.comp (continuous_projIcc.comp
              (((continuous_apply 0).add continuous_const).div_const 2))).continuousOn
        | succ n => exact c.elim)
    (continuousOn_symm := fun n c ↦ by cases n with
      | zero => cases c <;> exact continuousOn_const
      | succ n => cases n with
        | zero => exact cwMap1_continuousOn_symm c
        | succ n => exact c.elim)
    (pairwiseDisjoint' := by
      rintro ⟨n₁, c₁⟩ _ ⟨n₂, c₂⟩ _ hne
      dsimp only [Function.onFun]
      rw [Set.disjoint_left]
      rintro x ⟨v₁, hv₁, rfl⟩ ⟨v₂, hv₂, hx₂⟩
      cases n₁ with
      | zero =>
        cases n₂ with
        | zero =>
          cases c₁ <;> cases c₂
          · exact hne rfl
          · exact nomatch hx₂
          · exact nomatch hx₂
          · exact hne rfl
        | succ n₂ =>
          cases n₂ with
          | zero =>
            cases c₁ <;> cases c₂
            · obtain ⟨r, hr⟩ := (cwMap1 false).map_source hv₂
              rw [hx₂] at hr; exact nomatch hr
            · obtain ⟨r, hr⟩ := (cwMap1 true).map_source hv₂
              rw [hx₂] at hr; exact nomatch hr
            · obtain ⟨r, hr⟩ := (cwMap1 false).map_source hv₂
              rw [hx₂] at hr; exact nomatch hr
            · obtain ⟨r, hr⟩ := (cwMap1 true).map_source hv₂
              rw [hx₂] at hr
              have hval : (1 : ℝ) = r.val := congrArg Subtype.val (stemPt.injEq .. |>.mp hr)
              linarith [r.property.2]
          | succ n₂ => exact c₂.elim
      | succ n₁ =>
        cases n₁ with
        | zero =>
          cases n₂ with
          | zero =>
            cases c₁ <;> cases c₂
            · obtain ⟨r, hr⟩ := (cwMap1 false).map_source hv₁
              rw [← hx₂] at hr; exact nomatch hr
            · obtain ⟨r, hr⟩ := (cwMap1 false).map_source hv₁
              rw [← hx₂] at hr; exact nomatch hr
            · obtain ⟨r, hr⟩ := (cwMap1 true).map_source hv₁
              rw [← hx₂] at hr; exact nomatch hr
            · obtain ⟨r, hr⟩ := (cwMap1 true).map_source hv₁
              rw [← hx₂] at hr
              have hval : (1 : ℝ) = r.val := congrArg Subtype.val (stemPt.injEq .. |>.mp hr)
              linarith [r.property.2]
          | succ n₂ =>
            cases n₂ with
            | zero =>
              cases c₁ <;> cases c₂
              · exact hne rfl
              · obtain ⟨r, hr⟩ := (cwMap1 false).map_source hv₁
                obtain ⟨s, hs⟩ := (cwMap1 true).map_source hv₂
                rw [← hx₂] at hr; rw [hr] at hs; exact nomatch hs
              · obtain ⟨r, hr⟩ := (cwMap1 true).map_source hv₁
                obtain ⟨s, hs⟩ := (cwMap1 false).map_source hv₂
                rw [← hx₂] at hr; rw [hr] at hs; exact nomatch hs
              · exact hne rfl
            | succ n₂ => exact c₂.elim
        | succ n₁ => exact c₁.elim)
    (mapsTo' := fun n c ↦ by
      cases n with
      | zero =>
        refine ⟨fun _ ↦ ∅, ?_⟩
        intro v hv
        rw [Metric.mem_sphere, dist_zero_right] at hv
        have : v = 0 := Subsingleton.elim v 0
        rw [this, norm_zero] at hv; norm_num at hv
      | succ n =>
        cases n with
        | zero =>
          let I0 : (m : ℕ) → Finset (Cell m)
            | 0 => {false, true}
            | _ + 1 => ∅
          refine ⟨I0, ?_⟩
          intro v hv
          rw [Metric.mem_sphere, dist_zero_right] at hv
          have hv0 : |v 0| = 1 := by
            have hle : |v 0| ≤ 1 := by rw [← hv]; exact norm_le_pi_norm v 0
            have hge : 1 ≤ |v 0| := by
              rw [← hv, pi_norm_le_iff_of_nonneg (abs_nonneg _)]
              intro j; rw [Fin.eq_zero j]; rfl
            exact le_antisymm hle hge
          cases c
          · refine mem_iUnion.mpr ⟨0, mem_iUnion.mpr ⟨by omega,
              mem_iUnion.mpr ⟨false, mem_iUnion.mpr ⟨by simp [I0], ?_⟩⟩⟩⟩
            rcases (abs_eq zero_le_one).mp hv0 with h1 | hm1
            · refine ⟨0, by simp [Metric.mem_closedBall], ?_⟩
              change branch = loop (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2))
              have hval : (v 0 + 1) / 2 = 1 := by linarith
              rw [hval, Set.projIcc_right zero_le_one]; exact loop_one.symm
            · refine ⟨0, by simp [Metric.mem_closedBall], ?_⟩
              change branch = loop (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2))
              have hval : (v 0 + 1) / 2 = 0 := by linarith
              rw [hval, Set.projIcc_left zero_le_one]; exact loop_zero.symm
          · rcases (abs_eq zero_le_one).mp hv0 with h1 | hm1
            · refine mem_iUnion.mpr ⟨0, mem_iUnion.mpr ⟨by omega,
                mem_iUnion.mpr ⟨true, mem_iUnion.mpr ⟨by simp [I0],
                  ⟨0, by simp [Metric.mem_closedBall], ?_⟩⟩⟩⟩⟩
              change tip = stem (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2))
              have hval : (v 0 + 1) / 2 = 1 := by linarith
              rw [hval, Set.projIcc_right zero_le_one]; exact stem_one.symm
            · refine mem_iUnion.mpr ⟨0, mem_iUnion.mpr ⟨by omega,
                mem_iUnion.mpr ⟨false, mem_iUnion.mpr ⟨by simp [I0],
                  ⟨0, by simp [Metric.mem_closedBall], ?_⟩⟩⟩⟩⟩
              change branch = stem (Set.projIcc (0 : ℝ) 1 zero_le_one ((v 0 + 1) / 2))
              have hval : (v 0 + 1) / 2 = 0 := by linarith
              rw [hval, Set.projIcc_left zero_le_one]; exact stem_zero.symm
        | succ n => exact c.elim)
    (closed' := fun F _ hF ↦ by
      rw [isClosed_iff]
      constructor
      · have hcl : IsClosed (F ∩ range loop) := by
          simpa only [cwMap1_closedBall_false, mapCell] using hF 1 false
        have hpre : loop ⁻¹' (F ∩ range loop) = loop ⁻¹' F := by ext t; simp only [preimage_inter,
            preimage_range, subset_univ, inf_of_le_left, mem_preimage]
        rw [← hpre]; exact hcl.preimage continuous_loop
      · have hcl : IsClosed (F ∩ range stem) := by
          simpa only [cwMap1_closedBall_true, mapCell] using hF 1 true
        have hpre : stem ⁻¹' (F ∩ range stem) = stem ⁻¹' F := by ext t; simp only [preimage_inter,
            preimage_range, subset_univ, inf_of_le_left, mem_preimage]
        rw [← hpre]; exact hcl.preimage continuous_stem)
    (union' := by
      ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      cases x with
      | branch => exact ⟨0, false, 0, by simp [Metric.mem_closedBall], rfl⟩
      | loopPt r =>
        refine ⟨1, false, ?_⟩
        rw [show mapCell 1 false '' Metric.closedBall 0 1 = range loop from cwMap1_closedBall_false]
        exact ⟨⟨r.val, r.property.1.le, r.property.2.le⟩, loop_of_mem_Ioo r.property.1 r.property.2⟩
      | stemPt r =>
        refine ⟨1, true, ?_⟩
        rw [show mapCell 1 true '' Metric.closedBall 0 1 = range stem from cwMap1_closedBall_true]
        exact ⟨⟨r.val, r.property.1.le, r.property.2⟩, stem_of_pos r.property.1⟩)

/-- `Tadpole` is separable. -/
theorem separableSpace : SeparableSpace Tadpole := by
  have := cwComplexSpace
  have := compactSpace
  exact CWComplexes.cw_compact_separable

/-- `Homeo(Tadpole)` with the compact-open topology is a topological group. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup Tadpole := by
  have := cwComplexSpace
  have := locallyCompactSpace
  exact CWComplexes.cw_locallyCompact_compactOpenHomeoGroup

/-- Continuous closed embedding of `Tadpole` into `FigureEight` (`loop ↦ petal false`,
`stem ↦ first half of petal true`). -/
private def embedFigureEight : Tadpole → FigureEight
  | branch => Bouquet.center
  | loopPt r => Bouquet.pt false r
  | stemPt r => Bouquet.pt true ⟨r.val / 2, by linarith [r.property.1], by linarith [r.property.2]⟩

private lemma continuous_embedFigureEight : Continuous embedFigureEight := by
  rw [continuous_iff]
  constructor
  · have hfun : embedFigureEight ∘ loop = Bouquet.petal false := by
      funext t; dsimp only [Function.comp_apply]
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [loop_of_mem_Ioo ht.1 ht.2, Bouquet.petal_of_mem_Ioo false ht.1 ht.2]; rfl
      · rw [loop_of_not_mem_Ioo ht, Bouquet.petal_of_not_mem_Ioo false ht]; rfl
    rw [hfun]; exact Bouquet.continuous_petal false
  · have hfun : embedFigureEight ∘ stem = fun t : I ↦
        Bouquet.petal true ⟨t.val / 2, by linarith [t.property.1], by linarith [t.property.2]⟩ := by
      funext t; dsimp only [Function.comp_apply]
      by_cases ht : 0 < t.val
      · rw [stem_of_pos ht,
          Bouquet.petal_of_mem_Ioo true (t := ⟨t.val / 2, by linarith [t.property.1],
            by linarith [t.property.2]⟩) (by linarith) (by linarith [t.property.2])]
        rfl
      · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
        subst h0
        have hzero : (⟨((0 : I) : ℝ) / 2, by norm_num, by norm_num⟩ : I) = 0 :=
          Subtype.ext (by simp only [Icc.coe_zero, zero_div])
        rw [stem_zero, hzero, Bouquet.petal_zero]; rfl
    rw [hfun]
    exact (Bouquet.continuous_petal true).comp
      ((continuous_subtypeVal.div_const 2).subtype_mk _)

private lemma injective_embedFigureEight : Function.Injective embedFigureEight := by
  intro x y hxy
  cases x with
  | branch =>
    cases y with
    | branch => rfl
    | loopPt _ => exact nomatch hxy
    | stemPt _ => exact nomatch hxy
  | loopPt r =>
    cases y with
    | branch => exact nomatch hxy
    | loopPt s => exact congrArg loopPt (Bouquet.pt.injEq .. |>.mp hxy).2
    | stemPt s => exact Bool.noConfusion (Bouquet.pt.injEq .. |>.mp hxy).1
  | stemPt r =>
    cases y with
    | branch => exact nomatch hxy
    | loopPt s => exact Bool.noConfusion (Bouquet.pt.injEq .. |>.mp hxy).1
    | stemPt s =>
      have hval := congrArg Subtype.val (Bouquet.pt.injEq .. |>.mp hxy).2
      exact congrArg stemPt (Subtype.ext (by linarith))

/-- `Tadpole` has covering dimension at most 1 (as a closed subspace of `FigureEight`). -/
theorem coveringDimLe_one : CoveringDimLe Tadpole 1 := by
  have := compactSpace
  have hclMap : IsClosedMap embedFigureEight := continuous_embedFigureEight.isClosedMap
  have hclEmb : Topology.IsClosedEmbedding embedFigureEight :=
    Topology.IsClosedEmbedding.of_continuous_injective_isClosedMap
      continuous_embedFigureEight injective_embedFigureEight hclMap
  intro m U hUo hUcov
  cases m with
  | zero =>
    exfalso
    have hmem : branch ∈ ⋃ j : Fin 0, U j := hUcov ▸ mem_univ branch
    obtain ⟨j, _⟩ := mem_iUnion.mp hmem
    exact Fin.elim0 j
  | succ m =>
    choose V hVo hVeq using fun j ↦ hclEmb.isInducing.isOpen_iff.mp (hUo j)
    let V' : Fin (m + 1) → Set FigureEight := fun j ↦
      if j = 0 then V 0 ∪ (range embedFigureEight)ᶜ else V j
    have hV'o : ∀ j, IsOpen (V' j) := fun j ↦ by
      dsimp only [V']
      split_ifs
      · exact (hVo 0).union hclEmb.isClosed_range.isOpen_compl
      · exact hVo j
    have hV'cov : (⋃ j, V' j) = Set.univ := by
      ext y
      simp only [mem_iUnion, mem_univ, iff_true]
      by_cases hy : y ∈ range embedFigureEight
      · obtain ⟨x, rfl⟩ := hy
        obtain ⟨j, hj⟩ := mem_iUnion.mp (hUcov ▸ mem_univ x)
        refine ⟨j, ?_⟩
        dsimp only [V']
        split_ifs with h0
        · subst h0; left; rw [← hVeq 0] at hj; exact hj
        · rw [← hVeq j] at hj; exact hj
      · exact ⟨0, by simp [V', hy]⟩
    obtain ⟨W, hWo, hWsub, hWcov, hWord⟩ :=
      Bouquet.coveringDimLe_one (ι := Bool) (m + 1) V' hV'o hV'cov
    refine ⟨fun j ↦ embedFigureEight ⁻¹' W j, fun j ↦ (hWo j).preimage continuous_embedFigureEight,
      fun j x hx ↦ ?_, ?_, fun x ↦ hWord (embedFigureEight x)⟩
    · have hmem := hWsub j hx
      dsimp only [V'] at hmem
      split_ifs at hmem with h0
      · subst h0
        rcases hmem with hV0 | hnot
        · rw [← hVeq 0]; exact hV0
        · exact (hnot ⟨x, rfl⟩).elim
      · rw [← hVeq j]; exact hmem
    · ext x
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      exact mem_iUnion.mp (hWcov ▸ mem_univ (embedFigureEight x))

/-- `Tadpole` has covering dimension at most 1. -/
theorem dimAtMostOneSpace : DimAtMostOneSpace Tadpole := ⟨coveringDimLe_one⟩

/-- `Tadpole` is finite-dimensional. -/
theorem finiteDimensionalSpace : FiniteDimensionalSpace Tadpole := ⟨1, coveringDimLe_one⟩

/-- `Tadpole` is not rigid. -/
theorem not_rigidSpace : ¬RigidSpace Tadpole := by
  have := cwComplexSpace
  have := finiteDimensionalSpace
  have hns : ¬Subsingleton Tadpole := not_subsingleton_iff_nontrivial.mpr nontrivial
  exact CWComplexes.cw_connected_finiteDimensional_not_subsingleton_not_rigid hns

/-- Quotient map `I ⊕ I → Tadpole` given by `loop` on the left and `stem` on the right. -/
def sumMap : I ⊕ I → Tadpole := Sum.elim loop stem

/-- `sumMap : I ⊕ I → Tadpole` is a quotient map. -/
lemma isQuotientMap_sumMap : Topology.IsQuotientMap sumMap := by
  refine
    { eq_coinduced := by
        apply TopologicalSpace.ext
        funext U
        exact propext (by rw [isOpen_coinduced, isOpen_iff, isOpen_sum_iff]; rfl)
      surjective := fun x ↦ by
        cases x with
        | branch => exact ⟨Sum.inl 0, loop_zero⟩
        | loopPt r =>
          exact ⟨Sum.inl ⟨r.val, r.property.1.le, r.property.2.le⟩,
            loop_of_mem_Ioo r.property.1 r.property.2⟩
        | stemPt r =>
          exact ⟨Sum.inr ⟨r.val, r.property.1.le, r.property.2⟩, stem_of_pos r.property.1⟩ }

/-- Continuity criterion on `I × Tadpole` via the loop and stem characteristic maps. -/
lemma continuous_prod {Z : Type*} [TopologicalSpace Z] (f : I × Tadpole → Z)
    (hl : Continuous fun p : I × I ↦ f (p.1, loop p.2))
    (hs : Continuous fun p : I × I ↦ f (p.1, stem p.2)) : Continuous f := by
  let e : I × (I ⊕ I) ≃ₜ I × I ⊕ I × I := Homeomorph.prodSumDistrib
  have hcomp : Continuous (fun p : I × (I ⊕ I) ↦ f (p.1, sumMap p.2)) := by
    have heq : (fun p : I × (I ⊕ I) ↦ f (p.1, sumMap p.2)) =
        (Sum.elim (fun p : I × I ↦ f (p.1, loop p.2)) (fun p : I × I ↦ f (p.1, stem p.2))) ∘ e := by
      funext ⟨s, q⟩; cases q <;> rfl
    rw [heq]
    exact (Continuous.sumElim hl hs).comp e.continuous
  exact isQuotientMap_sumMap.continuous_lift_prod_right hcomp

/-- Strong deformation retraction of `Tadpole` onto its loop (`fromCircle ∘ toCircle ≃ id`). -/
def retractHomotopy : (fromCircle.comp toCircle).Homotopy (ContinuousMap.id Tadpole) where
  toContinuousMap :=
    ⟨fun p ↦ match p.2 with
      | branch => branch
      | loopPt r => loopPt r
      | stemPt r => stem ⟨p.1.val * r.val,
          mul_nonneg p.1.property.1 r.property.1.le,
          (mul_le_of_le_one_left r.property.1.le p.1.property.2).trans r.property.2⟩,
     continuous_prod _
      (by
        have hfun : (fun p : I × I ↦ match loop p.2 with
            | branch => branch
            | loopPt r => loopPt r
            | stemPt r => stem ⟨p.1.val * r.val,
                mul_nonneg p.1.property.1 r.property.1.le,
                (mul_le_of_le_one_left r.property.1.le p.1.property.2).trans r.property.2⟩) =
            fun p : I × I ↦ loop p.2 := by
          funext ⟨s, t⟩
          by_cases ht : 0 < t.val ∧ t.val < 1
          · rw [loop_of_mem_Ioo ht.1 ht.2]
          · rw [loop_of_not_mem_Ioo ht]
        rw [hfun]; exact continuous_loop.comp continuous_snd)
      (by
        have hfun : (fun p : I × I ↦ match stem p.2 with
            | branch => branch
            | loopPt r => loopPt r
            | stemPt r => stem ⟨p.1.val * r.val,
                mul_nonneg p.1.property.1 r.property.1.le,
                (mul_le_of_le_one_left r.property.1.le p.1.property.2).trans r.property.2⟩) =
            fun p : I × I ↦ stem ⟨p.1.val * p.2.val,
              mul_nonneg p.1.property.1 p.2.property.1,
              by nlinarith [p.1.property.1, p.1.property.2, p.2.property.1, p.2.property.2]⟩ := by
          funext ⟨s, t⟩
          by_cases ht : 0 < t.val
          · rw [stem_of_pos ht]
          · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
            subst h0
            have hzero : (⟨s.val * ((0 : I) : ℝ), mul_nonneg s.property.1 (0 : I).property.1,
                by nlinarith [s.property.1, s.property.2, (0 : I).property.1, (0 : I).property.2]⟩ :
                I) = 0 := Subtype.ext (mul_zero _)
            rw [stem_zero, hzero, stem_zero]
        rw [hfun]
        exact continuous_stem.comp
          (((continuous_subtypeVal.comp continuous_fst).mul
            (continuous_subtypeVal.comp continuous_snd)).subtype_mk _) )⟩
  map_zero_left x := by
    cases x with
    | branch =>
      change branch = fromCircleFun 1
      have h0 : (1 : Circle) = Bouquet.unitToCircle 0 := by simp only [Bouquet.unitToCircle,
          Icc.coe_zero, mul_zero, Circle.exp_zero]
      rw [h0, fromCircleFun_unitToCircle, loop_zero]
    | loopPt r =>
      change loopPt r =
        fromCircleFun (Bouquet.unitToCircle ⟨r.val, r.property.1.le, r.property.2.le⟩)
      rw [fromCircleFun_unitToCircle, loop_of_mem_Ioo r.property.1 r.property.2]
    | stemPt r =>
      change stem _ = fromCircleFun 1
      have h1 : (1 : Circle) = Bouquet.unitToCircle 0 := by simp only [Bouquet.unitToCircle,
          Icc.coe_zero, mul_zero, Circle.exp_zero]
      rw [h1, fromCircleFun_unitToCircle, loop_zero]
      exact (congrArg stem (Subtype.ext (zero_mul r.val))).trans stem_zero
  map_one_left x := by
    cases x with
    | branch => rfl
    | loopPt r => rfl
    | stemPt r =>
      change stem _ = stemPt r
      exact (congrArg stem (Subtype.ext (one_mul r.val))).trans
        (stem_of_pos (t := ⟨r.val, r.property.1.le, r.property.2⟩) r.property.1)

/-- Homotopy equivalence `Tadpole ≃ₕ Circle`. -/
def homotopyEquivCircle : ContinuousMap.HomotopyEquiv Tadpole Circle where
  toFun := toCircle
  invFun := fromCircle
  left_inv := ⟨retractHomotopy⟩
  right_inv := ⟨by
    have hcomp : toCircle.comp fromCircle = ContinuousMap.id Circle :=
      ContinuousMap.ext toCircle_fromCircle
    rw [hcomp]
    exact ContinuousMap.Homotopy.refl _⟩

/-- `Tadpole` admits an H-space structure (pulled back from `Circle` via the deformation retraction
`retractHomotopy`). -/
theorem admitsHSpaceStructure : AdmitsHSpaceStructure Tadpole := by
  let hmul : C(Tadpole × Tadpole, Tadpole) :=
    ⟨fun p ↦ fromCircle (toCircle p.1 * toCircle p.2),
     fromCircle.continuous.comp
       ((toCircle.continuous.comp continuous_fst).mul (toCircle.continuous.comp continuous_snd))⟩
  have hbranch : fromCircle (toCircle branch) = branch := by
    change fromCircleFun 1 = branch
    have h0 : (1 : Circle) = Bouquet.unitToCircle 0 := by simp only [Bouquet.unitToCircle,
        Icc.coe_zero, mul_zero, Circle.exp_zero]
    rw [h0, fromCircleFun_unitToCircle, loop_zero]
  have hmul_ee : hmul (branch, branch) = branch := by
    change fromCircle (toCircle branch * toCircle branch) = branch
    have hb : toCircle branch = 1 := rfl
    rw [hb, mul_one]; exact hbranch
  refine ⟨⟨{
    hmul := hmul
    e := branch
    hmul_e_e := hmul_ee
    eHmul := {
      toContinuousMap := retractHomotopy.toContinuousMap
      map_zero_left := fun x ↦ by
        have hb : toCircle branch = 1 := rfl
        simp only [ContinuousMap.toFun_eq_coe, ContinuousMap.Homotopy.coe_toContinuousMap,
            ContinuousMap.Homotopy.apply_zero, ContinuousMap.comp_apply, ContinuousMap.prod_eval,
            ContinuousMap.const_apply, ContinuousMap.id_apply, ContinuousMap.coe_mk, hb, one_mul,
            hmul]
      map_one_left := fun x ↦ retractHomotopy.map_one_left x
      prop' := fun s x hx ↦ by
        rw [mem_singleton_iff] at hx; subst hx
        have hb : toCircle branch = 1 := rfl
        change branch = hmul (branch, branch)
        simpa only [ContinuousMap.coe_mk, hb, mul_one, hmul] using hbranch.symm
    }
    hmulE := {
      toContinuousMap := retractHomotopy.toContinuousMap
      map_zero_left := fun x ↦ by
        have hb : toCircle branch = 1 := rfl
        simp only [ContinuousMap.toFun_eq_coe, ContinuousMap.Homotopy.coe_toContinuousMap,
            ContinuousMap.Homotopy.apply_zero, ContinuousMap.comp_apply, ContinuousMap.prod_eval,
            ContinuousMap.id_apply, ContinuousMap.const_apply, ContinuousMap.coe_mk, hb, mul_one,
            hmul]
      map_one_left := fun x ↦ retractHomotopy.map_one_left x
      prop' := fun s x hx ↦ by
        rw [mem_singleton_iff] at hx; subst hx
        have hb : toCircle branch = 1 := rfl
        change branch = hmul (branch, branch)
        simpa only [ContinuousMap.coe_mk, hb, mul_one, hmul] using hbranch.symm
    }
  }⟩⟩

/-- `Tadpole` has torsion-free integral homology (homotopy equivalent to `Circle`). -/
theorem torsionFreeHomologySpace : TorsionFreeHomologySpace Tadpole := by
  rw [CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv homotopyEquivCircle]
  refine ⟨fun n x k hk hkx ↦ ?_⟩
  match n with
  | 0 =>
    let φ := (singularHomologyCircleEquiv ℤ).1
    apply φ.injective
    rw [map_zero]
    have h0 : k • φ x = 0 := by rw [← map_nsmul, hkx, map_zero]
    rw [nsmul_eq_mul] at h0
    exact (mul_eq_zero.mp h0).resolve_left (Nat.cast_ne_zero.mpr hk)
  | 1 =>
    let φ := (singularHomologyCircleEquiv ℤ).2.1
    apply φ.injective
    rw [map_zero]
    have h0 : k • φ x = 0 := by rw [← map_nsmul, hkx, map_zero]
    rw [nsmul_eq_mul] at h0
    exact (mul_eq_zero.mp h0).resolve_left (Nat.cast_ne_zero.mpr hk)
  | m + 2 =>
    have := (singularHomologyCircleEquiv ℤ).2.2 (m + 2) (by omega)
    exact Subsingleton.elim x 0

/-- `Tadpole` has finitely generated integral homology (homotopy equivalent to `Circle`). -/
theorem finitelyGeneratedHomologySpace : FinitelyGeneratedHomologySpace Tadpole := by
  rw [CWComplexes.finitelyGeneratedHomologySpace_iff_of_homotopyEquiv homotopyEquivCircle]
  refine ⟨⟨2, fun n hn ↦ (singularHomologyCircleEquiv ℤ).2.2 n hn⟩, fun n ↦ ?_⟩
  match n with
  | 0 => exact Module.Finite.equiv (singularHomologyCircleEquiv ℤ).1.symm
  | 1 => exact Module.Finite.equiv (singularHomologyCircleEquiv ℤ).2.1.symm
  | m + 2 =>
    have := (singularHomologyCircleEquiv ℤ).2.2 (m + 2) (by omega)
    exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩

/-- `Tadpole` does not have trivial first integral homology. -/
theorem not_trivialFirstHomologySpace : ¬TrivialFirstHomologySpace Tadpole := by
  rw [CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv homotopyEquivCircle]
  intro htriv
  have hsub := htriv.out
  let e := (singularHomologyCircleEquiv ℤ).2.1
  have h0 : e (e.symm 1) = e 0 := congrArg e (Subsingleton.elim _ _)
  rw [e.apply_symm_apply, map_zero] at h0
  exact one_ne_zero h0

/-- `Tadpole` is not integrally acyclic. -/
theorem not_acyclicSpace : ¬AcyclicSpace Tadpole := fun _ ↦
  not_trivialFirstHomologySpace CWComplexes.acyclic_trivialFirstHomology

/-- `Tadpole` is not rationally acyclic. -/
theorem not_rationallyAcyclicSpace : ¬RationallyAcyclicSpace Tadpole := by
  rw [CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv homotopyEquivCircle]
  intro hrat
  have hsub := hrat.vanish 1 le_rfl
  let e := (singularHomologyCircleEquiv ℚ).2.1
  have h0 : e (e.symm 1) = e 0 := congrArg e (Subsingleton.elim _ _)
  rw [e.apply_symm_apply, map_zero] at h0
  exact one_ne_zero h0

/-- `Tadpole` has vanishing Euler characteristic (`χ(S¹ ∨ [0, 1]) = χ(S¹) = 1 - 1 = 0`). -/
theorem eulerCharacteristicZeroSpace : EulerCharacteristicZeroSpace Tadpole := by
  rw [CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv homotopyEquivCircle]
  refine ⟨⟨2, fun n hn ↦ (singularHomologyCircleEquiv ℚ).2.2 n hn, fun n ↦ ?_, ?_⟩⟩
  · match n with
    | 0 => exact Module.Finite.equiv (singularHomologyCircleEquiv ℚ).1.symm
    | 1 => exact Module.Finite.equiv (singularHomologyCircleEquiv ℚ).2.1.symm
    | m + 2 =>
      have := (singularHomologyCircleEquiv ℚ).2.2 (m + 2) (by omega)
      exact ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  · have h0 : Module.finrank ℚ (SingularHomology ℚ Circle 0) = 1 := by
      rw [LinearEquiv.finrank_eq (singularHomologyCircleEquiv ℚ).1, Module.finrank_self]
    have h1 : Module.finrank ℚ (SingularHomology ℚ Circle 1) = 1 := by
      rw [LinearEquiv.finrank_eq (singularHomologyCircleEquiv ℚ).2.1, Module.finrank_self]
    simp only [Int.reduceNeg, Finset.sum_range_succ, Finset.range_one, Finset.sum_singleton,
        pow_zero, h0, Nat.cast_one, mul_one, pow_one, h1, add_neg_cancel]

end Tadpole

/-! #### Universal cover `TadpoleCover` of `Tadpole`, asphericity, and `π₁(Tadpole) ≃ ℤ` -/

/-- The universal cover of `Tadpole`: the real line `ℝ` with a unit interval stem `[0, 1]` attached
at every integer point `n ∈ ℤ`. -/
inductive TadpoleCover : Type
  | linePt (x : ℝ) : TadpoleCover
  | stemPt (n : ℤ) (r : Ioc (0 : ℝ) 1) : TadpoleCover

namespace TadpoleCover

/-- Characteristic map `I → TadpoleCover` of the stem attached at integer `n ∈ ℤ`. -/
def stemCover (n : ℤ) (t : I) : TadpoleCover :=
  if h : 0 < t.val then stemPt n ⟨t.val, h, t.property.2⟩ else linePt (n : ℝ)

/-- The stem characteristic map at `n` sends `0` to `linePt n`. -/
lemma stemCover_zero (n : ℤ) : stemCover n 0 = linePt (n : ℝ) := by simp only [stemCover,
    Icc.coe_zero, lt_self_iff_false, ↓reduceDIte]

/-- The stem characteristic map at `n` on `(0, 1]`. -/
lemma stemCover_of_pos (n : ℤ) {t : I} (h0 : 0 < t.val) :
    stemCover n t = stemPt n ⟨t.val, h0, t.property.2⟩ := by
  unfold stemCover; exact dite_eq_left h0

/-- The CW (weak) topology on `TadpoleCover` coinduced by `linePt` and all `stemCover n`. -/
instance instTopologicalSpace : TopologicalSpace TadpoleCover :=
  TopologicalSpace.coinduced linePt inferInstance ⊔
    ⨆ n : ℤ, TopologicalSpace.coinduced (stemCover n) inferInstance

/-- A set in `TadpoleCover` is open iff its preimages under `linePt` and all `stemCover n` are
open. -/
lemma isOpen_iff (U : Set TadpoleCover) :
    IsOpen U ↔ IsOpen (linePt ⁻¹' U) ∧ ∀ n : ℤ, IsOpen (stemCover n ⁻¹' U) := by
  change (IsOpen[TopologicalSpace.coinduced linePt inferInstance] U ∧
      IsOpen[⨆ n : ℤ, TopologicalSpace.coinduced (stemCover n) inferInstance] U) ↔ _
  simp only [isOpen_coinduced, isOpen_iSup_iff]

/-- The base-line map `linePt : ℝ → TadpoleCover` is continuous. -/
lemma continuous_linePt : Continuous linePt := by
  rw [continuous_def]; intro U hU; exact ((isOpen_iff U).mp hU).1

/-- Each lifted stem map `stemCover n : I → TadpoleCover` is continuous. -/
lemma continuous_stemCover (n : ℤ) : Continuous (stemCover n) := by
  rw [continuous_def]; intro U hU; exact ((isOpen_iff U).mp hU).2 n

/-- A map out of `TadpoleCover` is continuous iff its compositions with `linePt` and every
`stemCover n` are continuous. -/
lemma continuous_iff {Z : Type*} [TopologicalSpace Z] (f : TadpoleCover → Z) :
    Continuous f ↔ Continuous (f ∘ linePt) ∧ ∀ n : ℤ, Continuous (f ∘ stemCover n) := by
  constructor
  · intro hf; exact ⟨hf.comp continuous_linePt, fun n ↦ hf.comp (continuous_stemCover n)⟩
  · rintro ⟨hl, hs⟩
    rw [continuous_def]
    intro U hU
    rw [isOpen_iff]
    exact ⟨hl.isOpen_preimage U hU, fun n ↦ (hs n).isOpen_preimage U hU⟩

/-- Deck action of `Multiplicative ℤ` on `TadpoleCover` by integer translation. -/
instance instMulAction : MulAction (Multiplicative ℤ) TadpoleCover where
  smul g p :=
    let k : ℤ := Multiplicative.toAdd g
    match p with
    | linePt x => linePt ((k : ℝ) + x)
    | stemPt n r => stemPt (k + n) r
  one_smul p := by
    cases p with
    | linePt x => change linePt ((0 : ℤ) + x) = linePt x; simp only [Int.cast_zero, zero_add]
    | stemPt n r => change stemPt (0 + n) r = stemPt n r; simp only [zero_add]
  mul_smul g₁ g₂ p := by
    let k₁ : ℤ := Multiplicative.toAdd g₁
    let k₂ : ℤ := Multiplicative.toAdd g₂
    cases p with
    | linePt x =>
      change linePt (((k₁ + k₂ : ℤ) : ℝ) + x) = linePt ((k₁ : ℝ) + ((k₂ : ℝ) + x))
      push_cast; ring_nf
    | stemPt n r =>
      change stemPt (k₁ + k₂ + n) r = stemPt (k₁ + (k₂ + n)) r
      rw [add_assoc]

/-- Each deck transformation of `TadpoleCover` is continuous. -/
instance instContinuousConstSMul : ContinuousConstSMul (Multiplicative ℤ) TadpoleCover := by
  constructor
  intro g
  rw [continuous_iff]
  let k : ℤ := Multiplicative.toAdd g
  constructor
  · have hfun : ((g • ·) : TadpoleCover → TadpoleCover) ∘ linePt =
        fun x : ℝ ↦ linePt ((k : ℝ) + x) :=
      rfl
    rw [hfun]
    exact continuous_linePt.comp (continuous_const.add continuous_id)
  · intro n
    have hfun : ((g • ·) : TadpoleCover → TadpoleCover) ∘ stemCover n = stemCover (k + n) := by
      funext t
      dsimp only [Function.comp_apply]
      by_cases ht : 0 < t.val
      · rw [stemCover_of_pos n ht, stemCover_of_pos (k + n) ht]; rfl
      · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
        subst h0
        rw [stemCover_zero n, stemCover_zero (k + n)]
        change linePt ((k : ℝ) + (n : ℝ)) = linePt (((k + n : ℤ) : ℝ))
        push_cast; rfl
    rw [hfun]
    exact continuous_stemCover (k + n)

/-- Covering projection `TadpoleCover → Tadpole`. -/
def proj : TadpoleCover → Tadpole
  | linePt x => Tadpole.loop ⟨Int.fract x, Int.fract_nonneg x, (Int.fract_lt_one x).le⟩
  | stemPt _ r => Tadpole.stemPt r

/-- `proj` maps every integer point `linePt n` to `Tadpole.branch`. -/
lemma proj_linePt_int (n : ℤ) : proj (linePt (n : ℝ)) = Tadpole.branch := by
  have h0 : (⟨Int.fract (n : ℝ), Int.fract_nonneg _, (Int.fract_lt_one _).le⟩ : I) = 0 :=
    Subtype.ext (Int.fract_intCast n)
  change Tadpole.loop _ = Tadpole.branch
  rw [h0, Tadpole.loop_zero]

/-- On `I ⊆ ℝ`, `proj ∘ linePt` agrees with `Tadpole.loop`. -/
lemma proj_linePt_I (t : I) : proj (linePt t.val) = Tadpole.loop t := by
  by_cases h1 : t.val < 1
  · have hfl : ⌊t.val⌋ = 0 := Int.floor_eq_iff.mpr ⟨by simpa using t.property.1, by simpa using h1⟩
    have hfr : Int.fract t.val = t.val := by rw [Int.fract, hfl]; simp only [Int.cast_zero,
        sub_zero]
    have ht : (⟨Int.fract t.val, Int.fract_nonneg _, (Int.fract_lt_one _).le⟩ : I) = t :=
      Subtype.ext hfr
    change Tadpole.loop _ = Tadpole.loop t
    rw [ht]
  · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp h1))
    subst ht1
    have h1' : ((1 : I) : ℝ) = ((1 : ℤ) : ℝ) := by norm_num
    rw [h1', proj_linePt_int 1, Tadpole.loop_one]

/-- `proj ∘ stemCover n = Tadpole.stem`. -/
lemma proj_stemCover (n : ℤ) (t : I) : proj (stemCover n t) = Tadpole.stem t := by
  by_cases ht : 0 < t.val
  · rw [stemCover_of_pos n ht, Tadpole.stem_of_pos ht]; rfl
  · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
    subst h0
    rw [stemCover_zero n, proj_linePt_int n, Tadpole.stem_zero]

/-- The covering projection `proj : TadpoleCover → Tadpole` is continuous. -/
lemma continuous_proj : Continuous proj := by
  rw [continuous_iff]
  constructor
  · rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : ∃ n : ℤ, (n : ℝ) = x
    · obtain ⟨n, rfl⟩ := hx
      rw [ContinuousAt, Function.comp_apply, proj_linePt_int n, tendsto_def]
      intro W hW
      obtain ⟨O, hOW, hOo, hbO⟩ := _root_.mem_nhds_iff.mp hW
      obtain ⟨δ, hδpos, hδhalf, hδsub⟩ := Tadpole.exists_starNbhd_subset hOo hbO
      refine Filter.mem_of_superset (Metric.ball_mem_nhds (n : ℝ) hδpos) fun y hy ↦ ?_
      rw [Metric.mem_ball, Real.dist_eq] at hy
      rcases abs_lt.mp hy with ⟨hlo, hhi⟩
      apply hOW; apply hδsub
      rcases lt_trichotomy y (n : ℝ) with hlt | rfl | hgt
      · have hfl : ⌊y⌋ = n - 1 :=
          Int.floor_eq_iff.mpr ⟨by push_cast; linarith, by push_cast; linarith⟩
        have hfr : Int.fract y = y - ((n - 1 : ℤ) : ℝ) := by rw [Int.fract, hfl]
        have h0 : 0 < Int.fract y := by rw [hfr]; push_cast; linarith
        have h1 : Int.fract y < 1 := Int.fract_lt_one y
        change Tadpole.loop ⟨Int.fract y, Int.fract_nonneg y, h1.le⟩ ∈ Tadpole.starNbhd δ
        rw [Tadpole.loop_of_mem_Ioo (t := ⟨Int.fract y, Int.fract_nonneg y, h1.le⟩) h0 h1]
        right; change 1 - δ < Int.fract y; rw [hfr]; push_cast; linarith
      · change proj (linePt (n : ℝ)) ∈ Tadpole.starNbhd δ
        rw [proj_linePt_int n]; trivial
      · have hfl : ⌊y⌋ = n := Int.floor_eq_iff.mpr ⟨hgt.le, by linarith⟩
        have hfr : Int.fract y = y - (n : ℝ) := by rw [Int.fract, hfl]
        have h0 : 0 < Int.fract y := by rw [hfr]; linarith
        have h1 : Int.fract y < 1 := Int.fract_lt_one y
        change Tadpole.loop ⟨Int.fract y, Int.fract_nonneg y, h1.le⟩ ∈ Tadpole.starNbhd δ
        rw [Tadpole.loop_of_mem_Ioo (t := ⟨Int.fract y, Int.fract_nonneg y, h1.le⟩) h0 h1]
        left; change Int.fract y < δ; rw [hfr]; linarith
    · let n : ℤ := ⌊x⌋
      have hlo : (n : ℝ) < x := lt_of_le_of_ne (Int.floor_le x) fun h ↦ hx ⟨n, h⟩
      have hhi : x < (n : ℝ) + 1 := Int.lt_floor_add_one x
      have hcont : Continuous (fun y : ℝ ↦
          Tadpole.loop (Set.projIcc (0 : ℝ) 1 zero_le_one (y - (n : ℝ)))) :=
        Tadpole.continuous_loop.comp (continuous_projIcc.comp (continuous_id.sub continuous_const))
      refine hcont.continuousAt.congr ?_
      filter_upwards [isOpen_Ioo.mem_nhds ⟨hlo, hhi⟩] with y ⟨hy1, hy2⟩
      have hfl : ⌊y⌋ = n := Int.floor_eq_iff.mpr ⟨hy1.le, hy2⟩
      have hfr : Int.fract y = y - (n : ℝ) := by rw [Int.fract, hfl]
      have hmem : y - (n : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
      change Tadpole.loop (Set.projIcc (0 : ℝ) 1 zero_le_one (y - (n : ℝ))) =
        Tadpole.loop ⟨Int.fract y, Int.fract_nonneg y, (Int.fract_lt_one y).le⟩
      rw [Set.projIcc_of_mem zero_le_one hmem]
      congr 1; exact Subtype.ext hfr.symm
  · intro n
    have hfun : proj ∘ stemCover n = Tadpole.stem := funext (proj_stemCover n)
    rw [hfun]; exact Tadpole.continuous_stem

/-- `proj` is invariant under the deck action of `Multiplicative ℤ`. -/
lemma proj_smul (g : Multiplicative ℤ) (p : TadpoleCover) : proj (g • p) = proj p := by
  let k : ℤ := Multiplicative.toAdd g
  cases p with
  | linePt x =>
    have hfr : Int.fract ((k : ℝ) + x) = Int.fract x := by
      rw [add_comm, Int.fract_add_intCast]
    change Tadpole.loop _ = Tadpole.loop _
    congr 1; exact Subtype.ext hfr
  | stemPt n r => rfl

/-- Wandering neighbourhood around every point of `TadpoleCover` for the `ℤ` deck action. -/
private lemma isQuotientCoveringMap_proj_disjoint (p : TadpoleCover) :
    ∃ U ∈ 𝓝 p, ∀ g : Multiplicative ℤ, ((fun x ↦ g • x) '' U ∩ U).Nonempty → g = 1 := by
  have hnbhd_int : ∀ n : ℤ,
      let U : Set TadpoleCover :=
        linePt '' Ioo ((n : ℝ) - 1 / 3) ((n : ℝ) + 1 / 3) ∪ range (stemCover n)
      IsOpen U ∧ linePt (n : ℝ) ∈ U ∧ (∀ r, stemPt n r ∈ U) ∧
        ∀ g : Multiplicative ℤ, g ≠ 1 → Disjoint U ((fun x ↦ g • x) '' U) := fun n ↦ by
    let U : Set TadpoleCover :=
      linePt '' Ioo ((n : ℝ) - 1 / 3) ((n : ℝ) + 1 / 3) ∪ range (stemCover n)
    refine ⟨?_, Or.inl ⟨(n : ℝ), ⟨by linarith, by linarith⟩, rfl⟩,
      fun r ↦ Or.inr ⟨⟨r.val, r.property.1.le, r.property.2⟩, stemCover_of_pos n r.property.1⟩,
      fun g hg ↦ ?_⟩
    · rw [isOpen_iff]
      constructor
      · have heq : linePt ⁻¹' U = Ioo ((n : ℝ) - 1 / 3) ((n : ℝ) + 1 / 3) := by
          ext x
          simp only [mem_preimage, U, mem_union, mem_image, mem_range]
          constructor
          · rintro (⟨y, hy, hEq⟩ | ⟨t, ht⟩)
            · cases hEq; exact hy
            · by_cases h0 : 0 < t.val
              · rw [stemCover_of_pos n h0] at ht; exact nomatch ht
              · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp h0) t.property.1)
                subst ht0; rw [stemCover_zero n] at ht
                cases ht; exact ⟨by linarith, by linarith⟩
          · intro hx; exact Or.inl ⟨x, hx, rfl⟩
        rw [heq]; exact isOpen_Ioo
      · intro m
        by_cases hm : m = n
        · subst hm
          have heq : stemCover m ⁻¹' U = Set.univ := by ext t; simp only [one_div, preimage_union,
              preimage_range, subset_univ, sup_of_le_right, mem_univ, U]
          rw [heq]; exact isOpen_univ
        · have heq : stemCover m ⁻¹' U = ∅ := by
            ext t
            simp only [mem_preimage, U, mem_union, mem_image, mem_range, mem_empty_iff_false,
              iff_false]
            rintro (⟨y, ⟨hy1, hy2⟩, hyEq⟩ | ⟨s, hs⟩)
            · by_cases h0 : 0 < t.val
              · rw [stemCover_of_pos m h0] at hyEq; exact nomatch hyEq
              · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp h0) t.property.1)
                subst ht0; rw [stemCover_zero m] at hyEq
                have hmn : (m : ℝ) = y := (linePt.injEq .. |>.mp hyEq).symm
                have hlt : |(m : ℝ) - (n : ℝ)| < 1 := abs_lt.mpr ⟨by linarith, by linarith⟩
                have hge : (1 : ℝ) ≤ |(m - n : ℤ)| := by
                  have hne : m - n ≠ 0 := sub_ne_zero.mpr hm
                  exact_mod_cast Int.one_le_abs hne
                push_cast at hge; linarith
            · by_cases h0t : 0 < t.val
              · rw [stemCover_of_pos m h0t] at hs
                by_cases h0s : 0 < s.val
                · rw [stemCover_of_pos n h0s] at hs
                  exact hm (stemPt.injEq .. |>.mp hs).1.symm
                · have hs0 : s = 0 := Subtype.ext (le_antisymm (not_lt.mp h0s) s.property.1)
                  subst hs0; rw [stemCover_zero n] at hs; exact nomatch hs
              · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp h0t) t.property.1)
                subst ht0; rw [stemCover_zero m] at hs
                by_cases h0s : 0 < s.val
                · rw [stemCover_of_pos n h0s] at hs; exact nomatch hs
                · have hs0 : s = 0 := Subtype.ext (le_antisymm (not_lt.mp h0s) s.property.1)
                  subst hs0; rw [stemCover_zero n] at hs
                  exact hm (Int.cast_injective (linePt.injEq .. |>.mp hs).symm)
          rw [heq]; exact isOpen_empty
    · rw [Set.disjoint_left]
      rintro q hq1 ⟨p', hp', rfl⟩
      let k : ℤ := Multiplicative.toAdd g
      have hk : k ≠ 0 := fun h ↦ hg (by simpa only [toAdd_eq_zero, k] using h)
      have hk1 : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hk
      cases p' with
      | linePt x =>
        have hx : (n : ℝ) - 1 / 3 < x ∧ x < (n : ℝ) + 1 / 3 := by
          rcases hp' with ⟨y, hy, hyEq⟩ | ⟨t, ht⟩
          · cases hyEq; exact hy
          · by_cases h0 : 0 < t.val
            · rw [stemCover_of_pos n h0] at ht; exact nomatch ht
            · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp h0) t.property.1)
              subst ht0; rw [stemCover_zero n] at ht
              have hx_eq : x = (n : ℝ) := (linePt.injEq .. |>.mp ht).symm
              rw [hx_eq]; exact ⟨by linarith, by linarith⟩
        have hkx : (n : ℝ) - 1 / 3 < (k : ℝ) + x ∧ (k : ℝ) + x < (n : ℝ) + 1 / 3 := by
          rcases hq1 with ⟨y, hy, hyEq⟩ | ⟨t, ht⟩
          · cases hyEq; exact hy
          · by_cases h0 : 0 < t.val
            · rw [stemCover_of_pos n h0] at ht; exact nomatch ht
            · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp h0) t.property.1)
              subst ht0; rw [stemCover_zero n] at ht
              have hkx_eq : (k : ℝ) + x = (n : ℝ) := (linePt.injEq .. |>.mp ht).symm
              rw [hkx_eq]; exact ⟨by linarith, by linarith⟩
        have habs : |(k : ℝ)| < 2 / 3 := abs_lt.mpr ⟨by linarith, by linarith⟩
        linarith
      | stemPt m r =>
        have hmn : m = n := by
          rcases hp' with ⟨_, _, hEq⟩ | ⟨t, ht⟩
          · exact nomatch hEq
          · by_cases h0 : 0 < t.val
            · rw [stemCover_of_pos n h0] at ht; exact (stemPt.injEq .. |>.mp ht).1.symm
            · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp h0) t.property.1)
              subst ht0; rw [stemCover_zero n] at ht; exact nomatch ht
        have hkm : k + m = n := by
          rcases hq1 with ⟨_, _, hEq⟩ | ⟨t, ht⟩
          · exact nomatch hEq
          · by_cases h0 : 0 < t.val
            · rw [stemCover_of_pos n h0] at ht; exact (stemPt.injEq .. |>.mp ht).1.symm
            · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp h0) t.property.1)
              subst ht0; rw [stemCover_zero n] at ht; exact nomatch ht
        omega
  cases p with
  | stemPt n r =>
    obtain ⟨hUo, _, hrU, hdisj⟩ := hnbhd_int n
    refine ⟨_, hUo.mem_nhds (hrU r), fun g ⟨q, hqg, hq⟩ ↦ ?_⟩
    by_contra hg
    exact Set.disjoint_left.mp (hdisj g hg) hq hqg
  | linePt x =>
    by_cases hx : ∃ n : ℤ, (n : ℝ) = x
    · obtain ⟨n, rfl⟩ := hx
      obtain ⟨hUo, hnU, _, hdisj⟩ := hnbhd_int n
      refine ⟨_, hUo.mem_nhds hnU, fun g ⟨q, hqg, hq⟩ ↦ ?_⟩
      by_contra hg
      exact Set.disjoint_left.mp (hdisj g hg) hq hqg
    · let n : ℤ := ⌊x⌋
      have hlo : (n : ℝ) < x := lt_of_le_of_ne (Int.floor_le x) fun h ↦ hx ⟨n, h⟩
      have hhi : x < (n : ℝ) + 1 := Int.lt_floor_add_one x
      let U : Set TadpoleCover := linePt '' Ioo (n : ℝ) ((n : ℝ) + 1)
      have hUo : IsOpen U := by
        rw [isOpen_iff]
        constructor
        · have heq : linePt ⁻¹' U = Ioo (n : ℝ) ((n : ℝ) + 1) := by ext y; simp only [mem_preimage,
            mem_image, mem_Ioo, linePt.injEq, exists_eq_right, U]
          rw [heq]; exact isOpen_Ioo
        · intro m
          have heq : stemCover m ⁻¹' U = ∅ := by
            ext t
            simp only [mem_preimage, U, mem_image, mem_empty_iff_false, iff_false, not_exists]
            rintro y ⟨⟨hy1, hy2⟩, hyEq⟩
            by_cases h0 : 0 < t.val
            · rw [stemCover_of_pos m h0] at hyEq; exact nomatch hyEq
            · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp h0) t.property.1)
              subst ht0; rw [stemCover_zero m] at hyEq
              have hmy : y = (m : ℝ) := linePt.injEq .. |>.mp hyEq
              rw [hmy] at hy1 hy2
              have hlt1 : n < m := by exact_mod_cast hy1
              have hlt2 : m < n + 1 := by exact_mod_cast hy2
              omega
          rw [heq]; exact isOpen_empty
      refine ⟨U, hUo.mem_nhds ⟨x, ⟨hlo, hhi⟩, rfl⟩, fun g ⟨q, hqg, hq⟩ ↦ ?_⟩
      by_contra hg
      obtain ⟨y₁, ⟨hy1a, hy1b⟩, rfl⟩ := hq
      obtain ⟨_, ⟨y₂, ⟨hy2a, hy2b⟩, rfl⟩, hEq⟩ := hqg
      let k : ℤ := Multiplicative.toAdd g
      have hk : k ≠ 0 := fun h ↦ hg (by simpa only [toAdd_eq_zero, k] using h)
      have hval : (k : ℝ) + y₂ = y₁ := linePt.injEq .. |>.mp hEq
      have habs : |(k : ℝ)| < 1 := abs_lt.mpr ⟨by linarith, by linarith⟩
      have hk1 : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hk
      linarith

/-- `proj : TadpoleCover → Tadpole` is a quotient covering map with deck group `Multiplicative ℤ`.
-/
theorem isQuotientCoveringMap_proj : IsQuotientCoveringMap proj (Multiplicative ℤ) := by
  refine
    { surjective := fun y ↦ by
        cases y with
        | branch => exact ⟨linePt 0, by simpa only [Int.cast_zero] using proj_linePt_int 0⟩
        | loopPt r =>
          refine ⟨linePt r.val, ?_⟩
          have hI := proj_linePt_I ⟨r.val, r.property.1.le, r.property.2.le⟩
          rwa [Tadpole.loop_of_mem_Ioo r.property.1 r.property.2] at hI
        | stemPt r => exact ⟨stemPt 0 r, rfl⟩
      eq_coinduced := by
        apply TopologicalSpace.ext
        funext U
        exact propext <| by
          rw [isOpen_coinduced]
          constructor
          · intro hU; exact hU.preimage continuous_proj
          · intro hpre
            rw [Tadpole.isOpen_iff]
            constructor
            · have hpre_eq : Tadpole.loop ⁻¹' U = (fun t : I ↦ linePt t.val) ⁻¹' (proj ⁻¹' U) := by
                ext t; simp only [mem_preimage, proj_linePt_I]
              rw [hpre_eq]
              exact hpre.preimage (continuous_linePt.comp continuous_subtypeVal)
            · have hpre_eq : Tadpole.stem ⁻¹' U = stemCover 0 ⁻¹' (proj ⁻¹' U) := by
                ext t; simp only [mem_preimage, proj_stemCover]
              rw [hpre_eq]
              exact hpre.preimage (continuous_stemCover 0)
      continuous_const_smul := instContinuousConstSMul.continuous_const_smul
      apply_eq_iff_mem_orbit := fun {p q} ↦ by
        constructor
        · intro hpq
          cases p with
          | linePt x =>
            cases q with
            | linePt y =>
              have hfr : Int.fract x = Int.fract y := by
                by_cases hx : 0 < Int.fract x
                · have hx1 : Int.fract x < 1 := Int.fract_lt_one x
                  change Tadpole.loop _ = Tadpole.loop _ at hpq
                  rw [Tadpole.loop_of_mem_Ioo
                    (t := ⟨Int.fract x, Int.fract_nonneg x, hx1.le⟩) hx hx1] at hpq
                  by_cases hy : 0 < Int.fract y
                  · have hy1 : Int.fract y < 1 := Int.fract_lt_one y
                    rw [Tadpole.loop_of_mem_Ioo
                      (t := ⟨Int.fract y, Int.fract_nonneg y, hy1.le⟩) hy hy1] at hpq
                    exact congrArg Subtype.val (Tadpole.loopPt.injEq .. |>.mp hpq)
                  · have hy0 : Int.fract y = 0 := le_antisymm (not_lt.mp hy) (Int.fract_nonneg y)
                    have hnot : ¬(0 < Int.fract y ∧ Int.fract y < 1) := fun h ↦ by linarith [h.1]
                    rw [Tadpole.loop_of_not_mem_Ioo
                      (t := ⟨Int.fract y, Int.fract_nonneg y, (Int.fract_lt_one y).le⟩) hnot]
                      at hpq
                    exact nomatch hpq
                · have hx0 : Int.fract x = 0 := le_antisymm (not_lt.mp hx) (Int.fract_nonneg x)
                  have hnotx : ¬(0 < Int.fract x ∧ Int.fract x < 1) := fun h ↦ by linarith [h.1]
                  change Tadpole.loop _ = Tadpole.loop _ at hpq
                  rw [Tadpole.loop_of_not_mem_Ioo
                    (t := ⟨Int.fract x, Int.fract_nonneg x, (Int.fract_lt_one x).le⟩) hnotx]
                    at hpq
                  by_cases hy : 0 < Int.fract y
                  · have hy1 : Int.fract y < 1 := Int.fract_lt_one y
                    rw [Tadpole.loop_of_mem_Ioo
                      (t := ⟨Int.fract y, Int.fract_nonneg y, hy1.le⟩) hy hy1] at hpq
                    exact nomatch hpq
                  · have hy0 : Int.fract y = 0 := le_antisymm (not_lt.mp hy) (Int.fract_nonneg y)
                    linarith
              refine ⟨Multiplicative.ofAdd (⌊x⌋ - ⌊y⌋), ?_⟩
              change linePt (((⌊x⌋ - ⌊y⌋ : ℤ) : ℝ) + y) = linePt x
              apply congrArg linePt
              have hx_eq : x = (⌊x⌋ : ℝ) + Int.fract x := (Int.floor_add_fract x).symm
              have hy_eq : y = (⌊y⌋ : ℝ) + Int.fract y := (Int.floor_add_fract y).symm
              push_cast; linarith
            | stemPt _ _ =>
              change Tadpole.loop _ = Tadpole.stemPt _ at hpq
              by_cases h0 : 0 < Int.fract x ∧ Int.fract x < 1
              · rw [Tadpole.loop_of_mem_Ioo
                  (t := ⟨Int.fract x, Int.fract_nonneg x, (Int.fract_lt_one x).le⟩)
                  h0.1 h0.2] at hpq
                exact nomatch hpq
              · rw [Tadpole.loop_of_not_mem_Ioo
                  (t := ⟨Int.fract x, Int.fract_nonneg x, (Int.fract_lt_one x).le⟩) h0] at hpq
                exact nomatch hpq
          | stemPt n r =>
            cases q with
            | linePt y =>
              change Tadpole.stemPt r = Tadpole.loop _ at hpq
              by_cases h0 : 0 < Int.fract y ∧ Int.fract y < 1
              · rw [Tadpole.loop_of_mem_Ioo
                  (t := ⟨Int.fract y, Int.fract_nonneg y, (Int.fract_lt_one y).le⟩)
                  h0.1 h0.2] at hpq
                exact nomatch hpq
              · rw [Tadpole.loop_of_not_mem_Ioo
                  (t := ⟨Int.fract y, Int.fract_nonneg y, (Int.fract_lt_one y).le⟩) h0] at hpq
                exact nomatch hpq
            | stemPt m s =>
              have hrs : r = s := Tadpole.stemPt.injEq .. |>.mp hpq
              subst hrs
              refine ⟨Multiplicative.ofAdd (n - m), ?_⟩
              change stemPt ((n - m) + m) r = stemPt n r
              rw [sub_add_cancel]
        · rintro ⟨g, rfl⟩; exact proj_smul g q
      disjoint := isQuotientCoveringMap_proj_disjoint }

/-- Quotient map `ℝ ⊕ (Σ _ : ℤ, I) → TadpoleCover`. -/
private def coverSum : ℝ ⊕ (Σ _ : ℤ, I) → TadpoleCover :=
  Sum.elim linePt (fun p ↦ stemCover p.1 p.2)

private lemma isQuotientMap_coverSum : Topology.IsQuotientMap coverSum := by
  refine
    { eq_coinduced := by
        apply TopologicalSpace.ext
        funext U
        exact propext (by rw [isOpen_coinduced, isOpen_iff, isOpen_sum_iff, isOpen_sigma_iff]; rfl)
      surjective := fun p ↦ by
        cases p with
        | linePt x => exact ⟨Sum.inl x, rfl⟩
        | stemPt n r =>
          exact ⟨Sum.inr ⟨n, ⟨r.val, r.property.1.le, r.property.2⟩⟩,
            stemCover_of_pos n r.property.1⟩ }

private lemma continuous_prod {Z : Type*} [TopologicalSpace Z] (f : I × TadpoleCover → Z)
    (hl : Continuous fun p : I × ℝ ↦ f (p.1, linePt p.2))
    (hs : ∀ n : ℤ, Continuous fun p : I × I ↦ f (p.1, stemCover n p.2)) : Continuous f := by
  let e : I × (ℝ ⊕ (Σ _ : ℤ, I)) ≃ₜ I × ℝ ⊕ I × (Σ _ : ℤ, I) := Homeomorph.prodSumDistrib
  have hcomp : Continuous (fun p : I × (ℝ ⊕ (Σ _ : ℤ, I)) ↦ f (p.1, coverSum p.2)) := by
    have heq : (fun p : I × (ℝ ⊕ (Σ _ : ℤ, I)) ↦ f (p.1, coverSum p.2)) =
        (Sum.elim (fun p : I × ℝ ↦ f (p.1, linePt p.2))
          (fun p : I × (Σ _ : ℤ, I) ↦ f (p.1, stemCover p.2.1 p.2.2))) ∘ e := by
      funext ⟨s, q⟩; cases q <;> rfl
    rw [heq]
    exact (Continuous.sumElim hl (CayleyTree.continuous_prod_sigma hs)).comp e.continuous
  exact isQuotientMap_coverSum.continuous_lift_prod_right hcomp

/-- `TadpoleCover` is contractible (first retract all stems onto `ℝ`, then contract `ℝ` to `0`).
-/
theorem contractibleSpace : ContractibleSpace TadpoleCover := by
  let Hfun : I × TadpoleCover → TadpoleCover := fun p ↦
    if h : p.1.val ≤ 1 / 2 then
      match p.2 with
      | linePt x => linePt x
      | stemPt n r => stemCover n ⟨(1 - 2 * p.1.val) * r.val,
          mul_nonneg (by linarith) r.property.1.le,
          by nlinarith [p.1.property.1, r.property.1, r.property.2]⟩
    else
      match p.2 with
      | linePt x => linePt ((2 - 2 * p.1.val) * x)
      | stemPt n _ => linePt ((2 - 2 * p.1.val) * (n : ℝ))
  have hH_cont : Continuous Hfun := by
    refine continuous_prod Hfun ?_ fun n ↦ ?_
    · have hfun : (fun p : I × ℝ ↦ Hfun (p.1, linePt p.2)) = fun p : I × ℝ ↦
          if p.1.val ≤ 1 / 2 then linePt p.2 else linePt ((2 - 2 * p.1.val) * p.2) := by
        funext ⟨s, x⟩; dsimp only [Hfun]; split_ifs <;> rfl
      rw [hfun]
      refine Continuous.if_le (continuous_linePt.comp continuous_snd)
        (continuous_linePt.comp (((continuous_const.sub
          (continuous_const.mul (continuous_subtypeVal.comp continuous_fst))).mul continuous_snd)))
        (continuous_subtypeVal.comp continuous_fst) continuous_const fun ⟨s, x⟩ hs ↦ ?_
      change linePt x = linePt ((2 - 2 * s.val) * x)
      rw [hs]; ring_nf
    · have hfun : (fun p : I × I ↦ Hfun (p.1, stemCover n p.2)) = fun p : I × I ↦
          if p.1.val ≤ 1 / 2 then
            stemCover n (Set.projIcc (0 : ℝ) 1 zero_le_one ((1 - 2 * p.1.val) * p.2.val))
          else
            linePt ((2 - 2 * p.1.val) * (n : ℝ)) := by
        funext ⟨s, t⟩
        dsimp only [Hfun]
        by_cases hs : s.val ≤ 1 / 2
        · rw [dite_eq_left hs, ite_eq_left hs]
          by_cases ht : 0 < t.val
          · rw [stemCover_of_pos n ht]
            have hmem : (1 - 2 * s.val) * t.val ∈ Icc (0 : ℝ) 1 :=
              ⟨mul_nonneg (by linarith) t.property.1,
               by nlinarith [s.property.1, t.property.1, t.property.2]⟩
            rw [Set.projIcc_of_mem zero_le_one hmem]
          · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
            subst ht0
            have h0 : (1 - 2 * s.val) * ((0 : I) : ℝ) = 0 := by simp only [Icc.coe_zero, mul_zero]
            have h0I : Set.projIcc (0 : ℝ) 1 zero_le_one 0 = 0 := Subtype.ext (by simp)
            rw [stemCover_zero n, h0, h0I, stemCover_zero n]
        · rw [dite_eq_right hs, ite_eq_right hs]
          by_cases ht : 0 < t.val
          · rw [stemCover_of_pos n ht]
          · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
            subst ht0; rw [stemCover_zero n]
      rw [hfun]
      refine Continuous.if_le
        ((continuous_stemCover n).comp (continuous_projIcc.comp
          ((continuous_const.sub
            (continuous_const.mul (continuous_subtypeVal.comp continuous_fst))).mul
            (continuous_subtypeVal.comp continuous_snd))))
        (continuous_linePt.comp ((continuous_const.sub
          (continuous_const.mul (continuous_subtypeVal.comp continuous_fst))).mul continuous_const))
        (continuous_subtypeVal.comp continuous_fst) continuous_const fun ⟨s, t⟩ hs ↦ ?_
      have h0 : (1 - 2 * s.val) * t.val = 0 := by rw [hs]; ring
      have h1 : (2 - 2 * s.val) * (n : ℝ) = (n : ℝ) := by rw [hs]; ring
      have h0I : Set.projIcc (0 : ℝ) 1 zero_le_one 0 = 0 := Subtype.ext (by simp)
      rw [h0, h0I, stemCover_zero n, h1]
  refine ⟨⟨{
    toFun := ContinuousMap.const TadpoleCover PUnit.unit
    invFun := ContinuousMap.const PUnit (linePt 0)
    left_inv := ⟨{
      toContinuousMap := ⟨fun p ↦ Hfun (unitInterval.symm p.1, p.2),
        hH_cont.comp (unitInterval.continuous_symm.prodMap continuous_id)⟩
      map_zero_left := fun p ↦ by
        simp only [ContinuousMap.comp_apply, ContinuousMap.const_apply, unitInterval.symm_zero]
        have hnot : ¬(((1 : I) : ℝ) ≤ 1 / 2) := by norm_num
        dsimp only [Hfun]
        rw [dite_eq_right hnot]
        cases p with
        | linePt x => dsimp only; congr 1; change (2 - 2 * 1) * x = 0; ring
        | stemPt n r => dsimp only; congr 1; change (2 - 2 * 1) * (n : ℝ) = 0; ring
      map_one_left := fun p ↦ by
        simp only [ContinuousMap.id_apply, unitInterval.symm_one]
        have hle : ((0 : I) : ℝ) ≤ 1 / 2 := by norm_num
        dsimp only [Hfun]
        rw [dite_eq_left hle]
        cases p with
        | linePt x => rfl
        | stemPt n r =>
          dsimp only
          exact (congrArg (stemCover n)
            (Subtype.ext (by change (1 - 2 * (0 : ℝ)) * r.val = r.val; ring))).trans
            (stemCover_of_pos n (t := ⟨r.val, r.property.1.le, r.property.2⟩) r.property.1)
    }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩

end TadpoleCover

namespace Tadpole

/-- `Tadpole` is aspherical (covered by the contractible space `TadpoleCover`). -/
theorem asphericalSpace : AsphericalSpace Tadpole := by
  have : ContractibleSpace TadpoleCover := TadpoleCover.contractibleSpace
  have : AsphericalSpace TadpoleCover := CWComplexes.contractible_aspherical
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical
    TadpoleCover.isQuotientCoveringMap_proj.isCoveringMap
    TadpoleCover.isQuotientCoveringMap_proj.surjective

/-- The fundamental group of `Tadpole` at `branch` is isomorphic to `Multiplicative ℤ`. -/
def fundamentalGroupMulEquiv : FundamentalGroup Tadpole branch ≃* Multiplicative ℤ :=
  haveI : ContractibleSpace TadpoleCover := TadpoleCover.contractibleSpace
  haveI : SimplyConnectedSpace TadpoleCover := CWComplexes.contractible_simplyConnected
  (TadpoleCover.isQuotientCoveringMap_proj.fundamentalGroupEquiv (x := branch)
    ⟨TadpoleCover.linePt 0, by simpa using TadpoleCover.proj_linePt_int 0⟩).trans
    (mulOppositeInvEquiv (Multiplicative ℤ))

/-- The fundamental group of `Tadpole` at any basepoint is isomorphic to `Multiplicative ℤ`. -/
def fundamentalGroupMulEquivAt (x : Tadpole) :
    FundamentalGroup Tadpole x ≃* Multiplicative ℤ :=
  (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x branch).trans fundamentalGroupMulEquiv

/-- `Tadpole` has abelian fundamental group (`π₁(Tadpole) ≃ ℤ`). -/
theorem abelianFundamentalGroupSpace : AbelianFundamentalGroupSpace Tadpole := by
  refine ⟨fun x a b ↦ ?_⟩
  let e := fundamentalGroupMulEquivAt x
  apply e.injective
  rw [map_mul, map_mul, mul_comm]

/-- `Tadpole` has finitely generated fundamental group (`π₁(Tadpole) ≃ ℤ`). -/
theorem finitelyGeneratedFundamentalGroupSpace :
    FinitelyGeneratedFundamentalGroupSpace Tadpole := by
  refine ⟨fun x ↦ ?_⟩
  have : Group.FG (FreeGroup PUnit.{1}) := freeGroup_fg_of_finite
  let f : FreeGroup PUnit.{1} →* Multiplicative ℤ :=
    FreeGroup.lift fun _ ↦ Multiplicative.ofAdd (1 : ℤ)
  have hf0 : f (FreeGroup.of PUnit.unit) = Multiplicative.ofAdd (1 : ℤ) := by simp only [
      FreeGroup.lift_apply_of, f]
  have hf : Surjective f := fun g ↦
    ⟨(FreeGroup.of PUnit.unit) ^ (Multiplicative.toAdd g), by
      rw [map_zpow, hf0]
      change Multiplicative.ofAdd (Multiplicative.toAdd g • (1 : ℤ)) = g
      simp only [Int.zsmul_eq_mul, mul_one, ofAdd_toAdd]⟩
  have : Group.FG (Multiplicative ℤ) := Group.fg_of_surjective (f := f) hf
  exact Group.fg_of_surjective (f := (fundamentalGroupMulEquivAt x).symm.toMonoidHom)
    (fundamentalGroupMulEquivAt x).symm.surjective

/-- `Tadpole` has torsion-free fundamental group (`π₁(Tadpole) ≃ ℤ`). -/
theorem torsionFreeFundamentalGroupSpace : TorsionFreeFundamentalGroupSpace Tadpole := by
  refine ⟨fun x g n hn hgn ↦ ?_⟩
  let e := fundamentalGroupMulEquivAt x
  apply e.injective
  have hpow : (e g) ^ n = 1 := by rw [← map_pow, hgn, map_one]
  have hmul : (n : ℤ) * Multiplicative.toAdd (e g) = 0 := by
    have h1 : Multiplicative.toAdd ((e g) ^ n) = 0 := by rw [hpow]; rfl
    simpa only [mul_eq_zero, Int.natCast_eq_zero, toAdd_eq_zero, EmbeddingLike.map_eq_one_iff,
        toAdd_pow, Int.nsmul_eq_mul] using h1
  have h0 : Multiplicative.toAdd (e g) = 0 :=
    (mul_eq_zero.mp hmul).resolve_left (Nat.cast_ne_zero.mpr hn)
  exact Multiplicative.toAdd.injective (by simpa using h0)

/-- `Tadpole` does not have finite fundamental group (`π₁(Tadpole) ≃ ℤ` is infinite). -/
theorem not_finiteFundamentalGroupSpace : ¬FiniteFundamentalGroupSpace Tadpole := by
  intro hfin
  have : Finite (FundamentalGroup Tadpole branch) := hfin.out branch
  have : Finite (Multiplicative ℤ) := Finite.of_equiv _ fundamentalGroupMulEquiv.toEquiv
  exact not_finite (Multiplicative ℤ)

/-- `Tadpole` is not simply connected. -/
theorem not_simplyConnectedSpace : ¬SimplyConnectedSpace Tadpole := fun _ ↦
  not_finiteFundamentalGroupSpace CWComplexes.simplyConnected_finiteFundamentalGroup

/-- `Tadpole` is not contractible. -/
theorem not_contractibleSpace : ¬ContractibleSpace Tadpole := fun _ ↦
  not_simplyConnectedSpace CWComplexes.contractible_simplyConnected

/-! #### Fixed-point, homeomorphism-group, and orbit properties of `Tadpole` -/

/-- `Tadpole` does not have the fixed-point property (retract the stem onto the loop and rotate by
half a turn). -/
theorem not_fixedPointProperty : ¬FixedPointProperty Tadpole := by
  intro hfpp
  let f : Tadpole → Tadpole
    | branch => loopMid
    | stemPt _ => loopMid
    | loopPt r =>
      if hlt : r.val < 1 / 2 then loopPt ⟨r.val + 1 / 2, by linarith [r.property.1], by linarith⟩
      else if hgt : 1 / 2 < r.val then
        loopPt ⟨r.val - 1 / 2, by linarith, by linarith [r.property.2]⟩
      else branch
  have hf : Continuous f := by
    rw [continuous_iff]
    constructor
    · have hfun : f ∘ loop = fun t : I ↦
          if t.val ≤ 1 / 2 then loop (Set.projIcc (0 : ℝ) 1 zero_le_one (t.val + 1 / 2))
          else loop (Set.projIcc (0 : ℝ) 1 zero_le_one (t.val - 1 / 2)) := by
        funext t
        dsimp only [Function.comp_apply]
        by_cases ht : 0 < t.val ∧ t.val < 1
        · rw [loop_of_mem_Ioo ht.1 ht.2]; dsimp only [f]
          rcases lt_trichotomy t.val (1 / 2) with hlt | heq | hgt
          · have hle : t.val ≤ 1 / 2 := hlt.le
            rw [dite_eq_left hlt, ite_eq_left hle]
            have hmem : t.val + 1 / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith [ht.1], by linarith⟩
            rw [Set.projIcc_of_mem zero_le_one hmem]
            exact (loop_of_mem_Ioo (t := ⟨t.val + 1 / 2, hmem.1, hmem.2⟩)
              (by linarith [ht.1]) (by linarith)).symm
          · have hnot : ¬(t.val < 1 / 2) := by linarith
            have hnot2 : ¬(1 / 2 < t.val) := by linarith
            have hle : t.val ≤ 1 / 2 := heq.le
            rw [dite_eq_right hnot, dite_eq_right hnot2, ite_eq_left hle]
            have h1 : t.val + 1 / 2 = 1 := by linarith
            rw [h1, Set.projIcc_right zero_le_one]; exact loop_one.symm
          · have hnot : ¬(t.val < 1 / 2) := by linarith
            have hnotle : ¬(t.val ≤ 1 / 2) := not_le.mpr hgt
            rw [dite_eq_right hnot, dite_eq_left hgt, ite_eq_right hnotle]
            have hmem : t.val - 1 / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [ht.2]⟩
            rw [Set.projIcc_of_mem zero_le_one hmem]
            exact (loop_of_mem_Ioo (t := ⟨t.val - 1 / 2, hmem.1, hmem.2⟩)
              (by linarith) (by linarith [ht.2])).symm
        · rw [loop_of_not_mem_Ioo ht]; dsimp only [f]
          rcases eq_or_lt_of_le t.property.1 with h0 | h0
          · have hle : t.val ≤ 1 / 2 := by linarith
            rw [ite_eq_left hle, ← h0, zero_add]
            have hmem : (1 / 2 : ℝ) ∈ Icc (0 : ℝ) 1 := by constructor <;> norm_num
            rw [Set.projIcc_of_mem zero_le_one hmem]; exact loop_half.symm
          · have h1 : t.val = 1 := le_antisymm t.property.2 (not_lt.mp fun h ↦ ht ⟨h0, h⟩)
            have hnotle : ¬(t.val ≤ 1 / 2) := by linarith
            rw [ite_eq_right hnotle, h1]
            have hhalf : (1 : ℝ) - 1 / 2 = 1 / 2 := by norm_num
            have hmem : (1 / 2 : ℝ) ∈ Icc (0 : ℝ) 1 := by constructor <;> norm_num
            rw [hhalf, Set.projIcc_of_mem zero_le_one hmem]; exact loop_half.symm
      rw [hfun]
      refine Continuous.if_le
        (continuous_loop.comp
          (continuous_projIcc.comp (continuous_subtypeVal.add continuous_const)))
        (continuous_loop.comp
          (continuous_projIcc.comp (continuous_subtypeVal.sub continuous_const)))
        continuous_subtypeVal continuous_const fun t ht ↦ ?_
      have h1 : t.val + 1 / 2 = 1 := by linarith
      have h0 : t.val - 1 / 2 = 0 := by linarith
      rw [h1, h0, Set.projIcc_right zero_le_one, Set.projIcc_left zero_le_one]
      exact loop_one.trans loop_zero.symm
    · have hfun : f ∘ stem = fun _ ↦ loopMid := by
        funext t; dsimp only [Function.comp_apply]
        by_cases ht : 0 < t.val
        · rw [stem_of_pos ht]
        · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
          subst h0; rw [stem_zero]
      rw [hfun]; exact continuous_const
  obtain ⟨x, hx⟩ := hfpp.out f hf
  cases x with
  | branch => exact nomatch hx
  | stemPt r => exact nomatch hx
  | loopPt r =>
    dsimp only [f] at hx
    by_cases hlt : r.val < 1 / 2
    · rw [dite_eq_left hlt] at hx
      linarith [congrArg Subtype.val (loopPt.injEq .. |>.mp hx)]
    · rw [dite_eq_right hlt] at hx
      by_cases hgt : 1 / 2 < r.val
      · rw [dite_eq_left hgt] at hx
        linarith [congrArg Subtype.val (loopPt.injEq .. |>.mp hx)]
      · rw [dite_eq_right hgt] at hx; exact nomatch hx

/-- Removing `branch` from `Tadpole` yields a space homeomorphic to `(0, 1) ⊕ (0, 1]`. -/
private def complBranchHomeomorph :
    ({branch}ᶜ : Set Tadpole) ≃ₜ Ioo (0 : ℝ) 1 ⊕ Ioc (0 : ℝ) 1 where
  toFun x := match hx : x.val with
    | branch => absurd hx x.property
    | loopPt r => Sum.inl r
    | stemPt r => Sum.inr r
  invFun := Sum.elim (fun r ↦ ⟨loopPt r, by simp⟩) (fun r ↦ ⟨stemPt r, by simp⟩)
  left_inv x := by
    rcases x with ⟨x, hx⟩
    cases x with
    | branch => exact absurd rfl hx
    | loopPt r => rfl
    | stemPt r => rfl
  right_inv p := by cases p <;> rfl
  continuous_toFun := by
    rw [continuous_def]
    intro W hWo
    rw [isOpen_sum_iff] at hWo
    obtain ⟨U1, hU1o, hU1eq⟩ := isOpen_induced_iff.mp hWo.1
    obtain ⟨U2, hU2o, hU2eq⟩ := isOpen_induced_iff.mp hWo.2
    rw [isOpen_induced_iff]
    let O : Set Tadpole :=
      (loopPt '' (Sum.inl ⁻¹' W)) ∪ (stemPt '' (Sum.inr ⁻¹' W))
    refine ⟨O, ?_, ?_⟩
    · rw [isOpen_iff]
      constructor
      · have heq : loop ⁻¹' O =
            {t : I | 0 < t.val ∧ t.val < 1} ∩ ((fun t : I ↦ t.val) ⁻¹' U1) := by
          ext t
          simp only [mem_preimage, O, mem_union, mem_image, mem_inter_iff, mem_ofPred_eq]
          constructor
          · rintro (⟨r, hrW, hrEq⟩ | ⟨r, _, hrEq⟩)
            · by_cases ht : 0 < t.val ∧ t.val < 1
              · rw [loop_of_mem_Ioo ht.1 ht.2] at hrEq
                have hval : r.val = t.val := congrArg Subtype.val (loopPt.injEq .. |>.mp hrEq)
                exact ⟨ht, hval ▸ (Set.ext_iff.mp hU1eq r).mpr hrW⟩
              · rw [loop_of_not_mem_Ioo ht] at hrEq; exact nomatch hrEq
            · by_cases ht : 0 < t.val ∧ t.val < 1
              · rw [loop_of_mem_Ioo ht.1 ht.2] at hrEq; exact nomatch hrEq
              · rw [loop_of_not_mem_Ioo ht] at hrEq; exact nomatch hrEq
          · rintro ⟨⟨h0, h1⟩, htU⟩
            left
            exact ⟨⟨t.val, h0, h1⟩, (Set.ext_iff.mp hU1eq ⟨t.val, h0, h1⟩).mp htU,
              (loop_of_mem_Ioo h0 h1).symm⟩
        rw [heq]
        exact ((isOpen_Ioi.preimage continuous_subtypeVal).inter
          (isOpen_Iio.preimage continuous_subtypeVal)).inter
          (hU1o.preimage continuous_subtypeVal)
      · have heq : stem ⁻¹' O =
            {t : I | 0 < t.val} ∩ ((fun t : I ↦ t.val) ⁻¹' U2) := by
          ext t
          simp only [mem_preimage, O, mem_union, mem_image, mem_inter_iff, mem_ofPred_eq]
          constructor
          · rintro (⟨r, _, hrEq⟩ | ⟨r, hrW, hrEq⟩)
            · by_cases ht : 0 < t.val
              · rw [stem_of_pos ht] at hrEq; exact nomatch hrEq
              · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
                subst h0; rw [stem_zero] at hrEq; exact nomatch hrEq
            · by_cases ht : 0 < t.val
              · rw [stem_of_pos ht] at hrEq
                have hval : r.val = t.val := congrArg Subtype.val (stemPt.injEq .. |>.mp hrEq)
                exact ⟨ht, hval ▸ (Set.ext_iff.mp hU2eq r).mpr hrW⟩
              · have h0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
                subst h0; rw [stem_zero] at hrEq; exact nomatch hrEq
          · rintro ⟨h0, htU⟩
            right
            exact ⟨⟨t.val, h0, t.property.2⟩,
              (Set.ext_iff.mp hU2eq ⟨t.val, h0, t.property.2⟩).mp htU, (stem_of_pos h0).symm⟩
        rw [heq]
        exact (isOpen_Ioi.preimage continuous_subtypeVal).inter
          (hU2o.preimage continuous_subtypeVal)
    · ext p
      rcases p with ⟨x, hx⟩
      cases x with
      | branch => exact absurd rfl hx
      | loopPt r =>
        simp only [mem_preimage, O, mem_union, mem_image]
        constructor
        · rintro (⟨s, hs, hEq⟩ | ⟨_, _, hEq⟩)
          · cases (loopPt.injEq .. |>.mp hEq); exact hs
          · exact nomatch hEq
        · intro h; exact Or.inl ⟨r, h, rfl⟩
      | stemPt r =>
        simp only [mem_preimage, O, mem_union, mem_image]
        constructor
        · rintro (⟨_, _, hEq⟩ | ⟨s, hs, hEq⟩)
          · exact nomatch hEq
          · cases (stemPt.injEq .. |>.mp hEq); exact hs
        · intro h; exact Or.inr ⟨r, h, rfl⟩
  continuous_invFun := by
    refine Continuous.sumElim (Continuous.subtype_mk ?_ _) (Continuous.subtype_mk ?_ _)
    · have hfun : (fun r : Ioo (0 : ℝ) 1 ↦ loopPt r) =
          fun r ↦ loop ⟨r.val, r.property.1.le, r.property.2.le⟩ :=
        funext fun r ↦ (loop_of_mem_Ioo (t := ⟨r.val, r.property.1.le, r.property.2.le⟩)
          r.property.1 r.property.2).symm
      change Continuous (fun r : Ioo (0 : ℝ) 1 ↦ loopPt r)
      rw [hfun]
      exact continuous_loop.comp (continuous_subtypeVal.subtype_mk _)
    · have hfun : (fun r : Ioc (0 : ℝ) 1 ↦ stemPt r) =
          fun r ↦ stem ⟨r.val, r.property.1.le, r.property.2⟩ :=
        funext fun r ↦ (stem_of_pos (t := ⟨r.val, r.property.1.le, r.property.2⟩)
          r.property.1).symm
      change Continuous (fun r : Ioc (0 : ℝ) 1 ↦ stemPt r)
      rw [hfun]
      exact continuous_stem.comp (continuous_subtypeVal.subtype_mk _)

/-- Removing `branch` disconnects `Tadpole`. -/
private lemma not_isPreconnected_compl_branch :
    ¬IsPreconnected ({branch}ᶜ : Set Tadpole) := by
  intro hconn
  have hcov : ({branch}ᶜ : Set Tadpole) ⊆ openLoop ∪ openStem := fun x hx ↦ by
    cases x with
    | branch => exact (hx rfl).elim
    | loopPt r => exact Or.inl ⟨r, rfl⟩
    | stemPt r => exact Or.inr ⟨r, rfl⟩
  have hU_ne : (({branch}ᶜ : Set Tadpole) ∩ openLoop).Nonempty :=
    ⟨loopMid, ⟨by simp [loopMid], ⟨⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩⟩⟩
  have hV_ne : (({branch}ᶜ : Set Tadpole) ∩ openStem).Nonempty :=
    ⟨tip, ⟨by simp [tip], ⟨⟨1, zero_lt_one, le_rfl⟩, rfl⟩⟩⟩
  obtain ⟨z, _, ⟨r, hz1⟩, ⟨s, hz2⟩⟩ := hconn openLoop openStem isOpen_openLoop isOpen_openStem
    hcov hU_ne hV_ne
  rw [hz1] at hz2; exact nomatch hz2

/-- Removing any loop point `loopPt r₀` leaves a connected subspace of `Tadpole`. -/
private lemma isPreconnected_compl_loopPt (r₀ : Ioo (0 : ℝ) 1) :
    IsPreconnected ({loopPt r₀}ᶜ : Set Tadpole) := by
  have hjoin : ∀ x ∈ ({loopPt r₀}ᶜ : Set Tadpole),
      JoinedIn ({loopPt r₀}ᶜ : Set Tadpole) branch x := by
    intro x hx
    cases x with
    | branch => exact JoinedIn.refl (by simp)
    | stemPt s =>
      refine ⟨{
        toFun := fun t ↦ stem ⟨t.val * s.val,
          mul_nonneg t.property.1 s.property.1.le,
          (mul_le_of_le_one_left s.property.1.le t.property.2).trans s.property.2⟩
        continuous_toFun := continuous_stem.comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
        source' := (congrArg stem (Subtype.ext (zero_mul s.val))).trans stem_zero
        target' := (congrArg stem (Subtype.ext (one_mul s.val))).trans
          (stem_of_pos (t := ⟨s.val, s.property.1.le, s.property.2⟩) s.property.1)
      }, fun t heq ↦ ?_⟩
      dsimp only [Path.coe_mk_mk, mem_singleton_iff] at heq
      by_cases h0 : 0 < t.val * s.val
      · rw [stem_of_pos h0] at heq; exact nomatch heq
      · have ht0 : (⟨t.val * s.val, mul_nonneg t.property.1 s.property.1.le,
            (mul_le_of_le_one_left s.property.1.le t.property.2).trans s.property.2⟩ : I) = 0 :=
          Subtype.ext (le_antisymm (not_lt.mp h0) (mul_nonneg t.property.1 s.property.1.le))
        rw [ht0, stem_zero] at heq; exact nomatch heq
    | loopPt s =>
      have hsne : s.val ≠ r₀.val := fun h ↦ hx (congrArg loopPt (Subtype.ext h))
      rcases lt_or_gt_of_ne hsne with hlt | hgt
      · refine ⟨{
          toFun := fun t ↦ loop ⟨t.val * s.val,
            mul_nonneg t.property.1 s.property.1.le,
            (mul_le_of_le_one_left s.property.1.le t.property.2).trans s.property.2.le⟩
          continuous_toFun := continuous_loop.comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
          source' := (congrArg loop (Subtype.ext (zero_mul s.val))).trans loop_zero
          target' := (congrArg loop (Subtype.ext (one_mul s.val))).trans
            (loop_of_mem_Ioo (t := ⟨s.val, s.property.1.le, s.property.2.le⟩)
              s.property.1 s.property.2)
        }, fun t heq ↦ ?_⟩
        dsimp only [Path.coe_mk_mk, mem_singleton_iff] at heq
        by_cases hI : 0 < t.val * s.val ∧ t.val * s.val < 1
        · rw [loop_of_mem_Ioo hI.1 hI.2] at heq
          have hval : t.val * s.val = r₀.val := congrArg Subtype.val (loopPt.injEq .. |>.mp heq)
          have hle : t.val * s.val ≤ s.val := mul_le_of_le_one_left s.property.1.le t.property.2
          linarith
        · rw [loop_of_not_mem_Ioo hI] at heq; exact nomatch heq
      · refine ⟨{
          toFun := fun t ↦ loop ⟨1 - t.val * (1 - s.val),
            by nlinarith [t.property.1, t.property.2, s.property.1, s.property.2],
            by nlinarith [t.property.1, s.property.2]⟩
          continuous_toFun := continuous_loop.comp
            ((continuous_const.sub (continuous_subtypeVal.mul continuous_const)).subtype_mk _)
          source' := (congrArg loop (Subtype.ext
            (by change 1 - (0 : ℝ) * (1 - s.val) = 1; ring))).trans loop_one
          target' := (congrArg loop (Subtype.ext
            (by change 1 - (1 : ℝ) * (1 - s.val) = s.val; ring))).trans
            (loop_of_mem_Ioo (t := ⟨s.val, s.property.1.le, s.property.2.le⟩)
              s.property.1 s.property.2)
        }, fun t heq ↦ ?_⟩
        dsimp only [Path.coe_mk_mk, mem_singleton_iff] at heq
        by_cases hI : 0 < 1 - t.val * (1 - s.val) ∧ 1 - t.val * (1 - s.val) < 1
        · rw [loop_of_mem_Ioo hI.1 hI.2] at heq
          have hval : 1 - t.val * (1 - s.val) = r₀.val :=
            congrArg Subtype.val (loopPt.injEq .. |>.mp heq)
          have hle : t.val * (1 - s.val) ≤ 1 - s.val :=
            mul_le_of_le_one_left (by linarith [s.property.2]) t.property.2
          linarith
        · rw [loop_of_not_mem_Ioo hI] at heq; exact nomatch heq
  have hpc : IsPathConnected ({loopPt r₀}ᶜ : Set Tadpole) := ⟨branch, ⟨by simp, hjoin⟩⟩
  exact hpc.isConnected.isPreconnected

/-- `H₁({branch}ᶜ; ℤ)` vanishes because `{branch}ᶜ ≃ₜ (0, 1) ⊕ (0, 1]` is homotopy equivalent to
the discrete two-point space `Bool`. -/
private lemma singularHomology_compl_branch_one_subsingleton :
    Subsingleton (SingularHomology ℤ ({branch}ᶜ : Set Tadpole) 1) := by
  have h1 : ContractibleSpace (Ioo (0 : ℝ) 1) := contractibleSpace_Ioo zero_lt_one
  have h2 : ContractibleSpace (Ioc (0 : ℝ) 1) := by
    let p1 : Ioc (0 : ℝ) 1 := ⟨1, zero_lt_one, le_rfl⟩
    refine ⟨⟨{
      toFun := ContinuousMap.const _ PUnit.unit
      invFun := ContinuousMap.const PUnit p1
      left_inv := ⟨{
        toContinuousMap := ⟨fun q ↦ ⟨(1 - q.1.val) * 1 + q.1.val * q.2.val,
          by
            rcases eq_or_lt_of_le q.1.property.2 with h1 | hlt
            · rw [h1]; linarith [q.2.property.1]
            · nlinarith [q.1.property.1, q.2.property.1],
          by nlinarith [q.1.property.1, q.1.property.2, q.2.property.2]⟩,
          Continuous.subtype_mk (by fun_prop) _⟩
        map_zero_left := fun x ↦ by ext; simp only [Icc.coe_zero, sub_zero, mul_one, zero_mul,
            add_zero, Ioc.mk_one, ContinuousMap.const_one, ContinuousMap.comp_const,
            ContinuousMap.one_apply, Ioc.coe_one, p1]
        map_one_left := fun x ↦ by ext; simp only [Icc.coe_one, sub_self, mul_one, one_mul,
            zero_add, ContinuousMap.id_apply]
      }⟩
      right_inv := ⟨ContinuousMap.Homotopy.refl _⟩ }⟩⟩
  obtain ⟨a₀, ⟨Ha⟩⟩ := id_nullhomotopic (Ioo (0 : ℝ) 1)
  obtain ⟨b₀, ⟨Hb⟩⟩ := id_nullhomotopic (Ioc (0 : ℝ) 1)
  let eSum : ContinuousMap.HomotopyEquiv (Ioo (0 : ℝ) 1 ⊕ Ioc (0 : ℝ) 1) Bool :=
    { toFun := ⟨Sum.elim (fun _ ↦ false) (fun _ ↦ true),
        Continuous.sumElim continuous_const continuous_const⟩
      invFun := ⟨fun b ↦ if b then Sum.inr b₀ else Sum.inl a₀, continuous_of_discreteTopology⟩
      left_inv := ⟨{
        toContinuousMap := ⟨fun p ↦ match p.2 with
          | Sum.inl x => Sum.inl (Ha.symm (p.1, x))
          | Sum.inr y => Sum.inr (Hb.symm (p.1, y)),
          by
            let eDist : I × (Ioo (0 : ℝ) 1 ⊕ Ioc (0 : ℝ) 1) ≃ₜ
                I × Ioo (0 : ℝ) 1 ⊕ I × Ioc (0 : ℝ) 1 := Homeomorph.prodSumDistrib
            have hfun : (fun p : I × (Ioo (0 : ℝ) 1 ⊕ Ioc (0 : ℝ) 1) ↦ match p.2 with
                | Sum.inl x => Sum.inl (Ha.symm (p.1, x))
                | Sum.inr y => Sum.inr (Hb.symm (p.1, y))) =
                (Sum.elim (fun p : I × Ioo (0 : ℝ) 1 ↦ Sum.inl (Ha.symm p))
                  (fun p : I × Ioc (0 : ℝ) 1 ↦ Sum.inr (Hb.symm p))) ∘ eDist := by
              funext ⟨s, q⟩; cases q <;> rfl
            rw [hfun]
            exact (Continuous.sumElim (continuous_inl.comp Ha.symm.continuous)
              (continuous_inr.comp Hb.symm.continuous)).comp eDist.continuous⟩
        map_zero_left := fun q ↦ by cases q <;> simp
        map_one_left := fun q ↦ by cases q <;> simp
      }⟩
      right_inv := ⟨{
        toContinuousMap := ⟨fun p ↦ p.2, continuous_snd⟩
        map_zero_left := fun b ↦ by cases b <;> rfl
        map_one_left := fun b ↦ rfl
      }⟩ }
  let e : ContinuousMap.HomotopyEquiv ({branch}ᶜ : Set Tadpole) Bool :=
    complBranchHomeomorph.toHomotopyEquiv.trans eSum
  have : TotallyDisconnectedSpace Bool := inferInstance
  have hsub : Subsingleton (SingularHomology ℤ Bool 1) :=
    totallyDisconnected_singularHomology_subsingleton ℤ le_rfl
  exact (homotopyEquivSingularHomologyEquiv ℤ e 1).toEquiv.subsingleton

/-- Every autohomeomorphism of `Tadpole` fixes `branch`. -/
theorem homeo_fixes_branch (h : Tadpole ≃ₜ Tadpole) : h branch = branch := by
  cases hx : h branch with
  | branch => rfl
  | loopPt r₀ =>
    exfalso
    have himg : h.symm '' ({loopPt r₀}ᶜ : Set Tadpole) = ({branch}ᶜ : Set Tadpole) := by
      ext y
      simp only [mem_image, mem_compl_iff, mem_singleton_iff]
      constructor
      · rintro ⟨x, hxne, rfl⟩ heq
        exact hxne (by rw [← h.apply_symm_apply x, heq, hx])
      · intro hy
        refine ⟨h y, fun hEq ↦ hy (h.injective (hEq.trans hx.symm)), h.symm_apply_apply y⟩
    have hconn : IsPreconnected ({branch}ᶜ : Set Tadpole) := by
      rw [← himg]
      exact (isPreconnected_compl_loopPt r₀).image h.symm h.symm.continuous.continuousOn
    exact not_isPreconnected_compl_branch hconn
  | stemPt r₀ =>
    exfalso
    -- `h` induces a homeomorphism `{branch}ᶜ ≃ₜ {stemPt r₀}ᶜ`, yet `H₁({branch}ᶜ; ℤ) = 0` while
    -- `{stemPt r₀}ᶜ` retracts onto `Circle` (which has `H₁(Circle; ℤ) ≃ ℤ ≠ 0`).
    have hmaps : ∀ x : ({branch}ᶜ : Set Tadpole), h x.val ∈ ({stemPt r₀}ᶜ : Set Tadpole) := by
      rintro ⟨x, hxne⟩ hEq
      exact hxne (h.injective (hEq.trans hx.symm))
    have hmaps_symm : ∀ y : ({stemPt r₀}ᶜ : Set Tadpole),
        h.symm y.val ∈ ({branch}ᶜ : Set Tadpole) := by
      rintro ⟨y, hyne⟩ hEq
      exact hyne (by
        change y = stemPt r₀
        rw [← h.apply_symm_apply y, show h.symm y = branch from hEq, hx])
    let eCompl : ({branch}ᶜ : Set Tadpole) ≃ₜ ({stemPt r₀}ᶜ : Set Tadpole) :=
      { toFun := fun x ↦ ⟨h x.val, hmaps x⟩
        invFun := fun y ↦ ⟨h.symm y.val, hmaps_symm y⟩
        left_inv := fun ⟨x, _⟩ ↦ Subtype.ext (h.symm_apply_apply x)
        right_inv := fun ⟨y, _⟩ ↦ Subtype.ext (h.apply_symm_apply y)
        continuous_toFun := (h.continuous.comp continuous_subtypeVal).subtype_mk _
        continuous_invFun := (h.symm.continuous.comp continuous_subtypeVal).subtype_mk _ }
    have hsub : Subsingleton (SingularHomology ℤ ({stemPt r₀}ᶜ : Set Tadpole) 1) := by
      have := singularHomology_compl_branch_one_subsingleton
      exact (homotopyEquivSingularHomologyEquiv ℤ
        eCompl.symm.toHomotopyEquiv 1).toEquiv.subsingleton
    have hfrom_mem : ∀ z : Circle, fromCircle z ∈ ({stemPt r₀}ᶜ : Set Tadpole) := fun z hEq ↦ by
      obtain ⟨t, rfl⟩ := Bouquet.surjective_unitToCircle z
      change fromCircleFun (Bouquet.unitToCircle t) = stemPt r₀ at hEq
      rw [fromCircleFun_unitToCircle] at hEq
      by_cases ht : 0 < t.val ∧ t.val < 1
      · rw [loop_of_mem_Ioo ht.1 ht.2] at hEq; exact nomatch hEq
      · rw [loop_of_not_mem_Ioo ht] at hEq; exact nomatch hEq
    let incl : C(Circle, ({stemPt r₀}ᶜ : Set Tadpole)) :=
      ⟨fun z ↦ ⟨fromCircle z, hfrom_mem z⟩, fromCircle.continuous.subtype_mk _⟩
    let retr : C(({stemPt r₀}ᶜ : Set Tadpole), Circle) :=
      ⟨fun y ↦ toCircle y.val, toCircle.continuous.comp continuous_subtypeVal⟩
    have hcomp : retr.comp incl = ContinuousMap.id Circle :=
      ContinuousMap.ext toCircle_fromCircle
    have hmap : singularHomologyMap ℤ incl 1 ≫ singularHomologyMap ℤ retr 1 =
        𝟙 (SingularHomology ℤ Circle 1) := by
      rw [← singularHomologyMap_comp, hcomp, singularHomologyMap_id]
    let eC := (singularHomologyCircleEquiv ℤ).2.1
    let c : SingularHomology ℤ Circle 1 := eC.symm 1
    have hc0 : singularHomologyMap ℤ incl 1 c = 0 := Subsingleton.elim _ _
    have h1 : c = 0 := by
      have := congrArg (fun f : SingularHomology ℤ Circle 1 ⟶ _ ↦ f c) hmap
      simpa only [ModuleCat.hom_id, LinearMap.id_coe, id_eq, ModuleCat.hom_comp,
          LinearMap.coe_comp, Function.comp_apply, hc0, map_zero] using this.symm
    have hne : eC c = 1 := eC.apply_symm_apply 1
    rw [h1, map_zero] at hne
    exact zero_ne_one hne

/-- `Tadpole` has the homeomorphism fixed-point property (every autohomeomorphism fixes `branch`).
-/
theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty Tadpole :=
  ⟨fun h ↦ ⟨branch, homeo_fixes_branch h⟩⟩

/-- `Tadpole` is not homogeneous. -/
theorem not_homogeneousSpace : ¬HomogeneousSpace Tadpole := by
  intro hhom
  obtain ⟨h, hh⟩ := hhom.out branch tip
  rw [homeo_fixes_branch h] at hh
  exact nomatch hh

/-- `Tadpole` does not admit a topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬AdmitsTopologicalGroupStructure Tadpole := by
  intro ⟨hgrp, htop⟩
  let _ : Group Tadpole := hgrp
  have _ : IsTopologicalGroup Tadpole := htop
  apply not_homogeneousSpace
  refine ⟨fun x y ↦ ⟨Homeomorph.mulLeft (y * x⁻¹), ?_⟩⟩
  simp only [Homeomorph.coe_mulLeft, inv_mul_cancel_right]

/-- `Tadpole` is not strongly locally homogeneous. -/
theorem not_stronglyLocallyHomogeneousSpace : ¬StronglyLocallyHomogeneousSpace Tadpole := by
  intro hslh
  obtain ⟨U, hUo, hbU, _, htrans⟩ := hslh.out branch Set.univ isOpen_univ trivial
  obtain ⟨δ, hδpos, hδhalf, hδsub⟩ := exists_starNbhd_subset hUo hbU
  let r : Ioc (0 : ℝ) 1 := ⟨δ / 2, half_pos hδpos, by linarith⟩
  have hrU : stemPt r ∈ U := hδsub (half_lt_self hδpos)
  obtain ⟨h, hh, _⟩ := htrans branch hbU (stemPt r) hrU
  rw [homeo_fixes_branch h] at hh
  exact nomatch hh

/-- Re-parametrizing the loop of `Tadpole` by an endpoint-fixing `φ : I ≃ₜ I`, fixing the stem. -/
private def loopRadialHomeo (φ : I ≃ₜ I) (h0 : φ 0 = 0) (h1 : φ 1 = 1) : Tadpole ≃ₜ Tadpole where
  toFun
    | branch => branch
    | stemPt r => stemPt r
    | loopPt r => loop (φ ⟨r.val, r.property.1.le, r.property.2.le⟩)
  invFun
    | branch => branch
    | stemPt r => stemPt r
    | loopPt r => loop (φ.symm ⟨r.val, r.property.1.le, r.property.2.le⟩)
  left_inv x := by
    cases x with
    | branch => rfl
    | stemPt r => rfl
    | loopPt r =>
      let rI : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have hne0 : φ rI ≠ 0 := fun h ↦
        r.property.1.ne' (congrArg Subtype.val (φ.injective (h.trans h0.symm)))
      have hne1 : φ rI ≠ 1 := fun h ↦
        r.property.2.ne (congrArg Subtype.val (φ.injective (h.trans h1.symm)))
      have hgt : 0 < (φ rI).val :=
        lt_of_le_of_ne (φ rI).property.1 (Ne.symm fun h ↦ hne0 (Subtype.ext h))
      have hlt : (φ rI).val < 1 := lt_of_le_of_ne (φ rI).property.2 (fun h ↦ hne1 (Subtype.ext h))
      dsimp only
      rw [loop_of_mem_Ioo (t := φ rI) hgt hlt]
      have hsub : (⟨(φ rI).val, hgt.le, hlt.le⟩ : I) = φ rI := Subtype.ext rfl
      dsimp only
      rw [hsub, φ.symm_apply_apply]
      exact loop_of_mem_Ioo (t := rI) r.property.1 r.property.2
  right_inv x := by
    cases x with
    | branch => rfl
    | stemPt r => rfl
    | loopPt r =>
      let rI : I := ⟨r.val, r.property.1.le, r.property.2.le⟩
      have h0' : φ.symm 0 = 0 := φ.symm_apply_eq.mpr h0.symm
      have h1' : φ.symm 1 = 1 := φ.symm_apply_eq.mpr h1.symm
      have hne0 : φ.symm rI ≠ 0 := fun h ↦
        r.property.1.ne' (congrArg Subtype.val (φ.symm.injective (h.trans h0'.symm)))
      have hne1 : φ.symm rI ≠ 1 := fun h ↦
        r.property.2.ne (congrArg Subtype.val (φ.symm.injective (h.trans h1'.symm)))
      have hgt : 0 < (φ.symm rI).val :=
        lt_of_le_of_ne (φ.symm rI).property.1 (Ne.symm fun h ↦ hne0 (Subtype.ext h))
      have hlt : (φ.symm rI).val < 1 :=
        lt_of_le_of_ne (φ.symm rI).property.2 (fun h ↦ hne1 (Subtype.ext h))
      dsimp only
      rw [loop_of_mem_Ioo (t := φ.symm rI) hgt hlt]
      have hsub : (⟨(φ.symm rI).val, hgt.le, hlt.le⟩ : I) = φ.symm rI := Subtype.ext rfl
      dsimp only
      rw [hsub, φ.apply_symm_apply]
      exact loop_of_mem_Ioo (t := rI) r.property.1 r.property.2
  continuous_toFun := by
    rw [continuous_iff]
    constructor
    · have hfun : (fun t : I ↦ match loop t with
          | branch => branch | stemPt r => stemPt r
          | loopPt r => loop (φ ⟨r.val, r.property.1.le, r.property.2.le⟩)) =
          fun t ↦ loop (φ t) := by
        funext t
        by_cases ht : 0 < t.val ∧ t.val < 1
        · rw [loop_of_mem_Ioo ht.1 ht.2]
        · rw [loop_of_not_mem_Ioo ht]
          rcases eq_or_lt_of_le t.property.1 with h0t | h0t
          · have ht0 : t = 0 := Subtype.ext h0t.symm; subst ht0; rw [h0, loop_zero]
          · have ht1 : t = 1 :=
              Subtype.ext (le_antisymm t.property.2 (not_lt.mp fun h ↦ ht ⟨h0t, h⟩))
            subst ht1; rw [h1, loop_one]
      change Continuous (fun t : I ↦ match loop t with
        | branch => branch | stemPt r => stemPt r
        | loopPt r => loop (φ ⟨r.val, r.property.1.le, r.property.2.le⟩))
      rw [hfun]; exact continuous_loop.comp φ.continuous
    · have hfun : (fun t : I ↦ match stem t with
          | branch => branch | stemPt r => stemPt r
          | loopPt r => loop (φ ⟨r.val, r.property.1.le, r.property.2.le⟩)) = stem := by
        funext t
        by_cases ht : 0 < t.val
        · rw [stem_of_pos ht]
        · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
          subst ht0; rw [stem_zero]
      change Continuous (fun t : I ↦ match stem t with
        | branch => branch | stemPt r => stemPt r
        | loopPt r => loop (φ ⟨r.val, r.property.1.le, r.property.2.le⟩))
      rw [hfun]; exact continuous_stem
  continuous_invFun := by
    have h0' : φ.symm 0 = 0 := φ.symm_apply_eq.mpr h0.symm
    have h1' : φ.symm 1 = 1 := φ.symm_apply_eq.mpr h1.symm
    rw [continuous_iff]
    constructor
    · have hfun : (fun t : I ↦ match loop t with
          | branch => branch | stemPt r => stemPt r
          | loopPt r => loop (φ.symm ⟨r.val, r.property.1.le, r.property.2.le⟩)) =
          fun t ↦ loop (φ.symm t) := by
        funext t
        by_cases ht : 0 < t.val ∧ t.val < 1
        · rw [loop_of_mem_Ioo ht.1 ht.2]
        · rw [loop_of_not_mem_Ioo ht]
          rcases eq_or_lt_of_le t.property.1 with h0t | h0t
          · have ht0 : t = 0 := Subtype.ext h0t.symm; subst ht0; rw [h0', loop_zero]
          · have ht1 : t = 1 :=
              Subtype.ext (le_antisymm t.property.2 (not_lt.mp fun h ↦ ht ⟨h0t, h⟩))
            subst ht1; rw [h1', loop_one]
      change Continuous (fun t : I ↦ match loop t with
        | branch => branch | stemPt r => stemPt r
        | loopPt r => loop (φ.symm ⟨r.val, r.property.1.le, r.property.2.le⟩))
      rw [hfun]; exact continuous_loop.comp φ.symm.continuous
    · have hfun : (fun t : I ↦ match stem t with
          | branch => branch | stemPt r => stemPt r
          | loopPt r => loop (φ.symm ⟨r.val, r.property.1.le, r.property.2.le⟩)) = stem := by
        funext t
        by_cases ht : 0 < t.val
        · rw [stem_of_pos ht]
        · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
          subst ht0; rw [stem_zero]
      change Continuous (fun t : I ↦ match stem t with
        | branch => branch | stemPt r => stemPt r
        | loopPt r => loop (φ.symm ⟨r.val, r.property.1.le, r.property.2.le⟩))
      rw [hfun]; exact continuous_stem

/-- Re-parametrizing the stem of `Tadpole` by an endpoint-fixing `φ : I ≃ₜ I`, fixing the loop. -/
private def stemRadialHomeo (φ : I ≃ₜ I) (h0 : φ 0 = 0) : Tadpole ≃ₜ Tadpole where
  toFun
    | branch => branch
    | loopPt r => loopPt r
    | stemPt r => stem (φ ⟨r.val, r.property.1.le, r.property.2⟩)
  invFun
    | branch => branch
    | loopPt r => loopPt r
    | stemPt r => stem (φ.symm ⟨r.val, r.property.1.le, r.property.2⟩)
  left_inv x := by
    cases x with
    | branch => rfl
    | loopPt r => rfl
    | stemPt r =>
      let rI : I := ⟨r.val, r.property.1.le, r.property.2⟩
      have hne0 : φ rI ≠ 0 := fun h ↦
        r.property.1.ne' (congrArg Subtype.val (φ.injective (h.trans h0.symm)))
      have hgt : 0 < (φ rI).val :=
        lt_of_le_of_ne (φ rI).property.1 (Ne.symm fun h ↦ hne0 (Subtype.ext h))
      dsimp only
      rw [stem_of_pos (t := φ rI) hgt]
      have hsub : (⟨(φ rI).val, hgt.le, (φ rI).property.2⟩ : I) = φ rI := Subtype.ext rfl
      dsimp only
      rw [hsub, φ.symm_apply_apply]
      exact stem_of_pos (t := rI) r.property.1
  right_inv x := by
    cases x with
    | branch => rfl
    | loopPt r => rfl
    | stemPt r =>
      let rI : I := ⟨r.val, r.property.1.le, r.property.2⟩
      have h0' : φ.symm 0 = 0 := φ.symm_apply_eq.mpr h0.symm
      have hne0 : φ.symm rI ≠ 0 := fun h ↦
        r.property.1.ne' (congrArg Subtype.val (φ.symm.injective (h.trans h0'.symm)))
      have hgt : 0 < (φ.symm rI).val :=
        lt_of_le_of_ne (φ.symm rI).property.1 (Ne.symm fun h ↦ hne0 (Subtype.ext h))
      dsimp only
      rw [stem_of_pos (t := φ.symm rI) hgt]
      have hsub : (⟨(φ.symm rI).val, hgt.le, (φ.symm rI).property.2⟩ : I) = φ.symm rI :=
        Subtype.ext rfl
      dsimp only
      rw [hsub, φ.apply_symm_apply]
      exact stem_of_pos (t := rI) r.property.1
  continuous_toFun := by
    rw [continuous_iff]
    constructor
    · have hfun : (fun t : I ↦ match loop t with
          | branch => branch | loopPt r => loopPt r
          | stemPt r => stem (φ ⟨r.val, r.property.1.le, r.property.2⟩)) = loop := by
        funext t
        by_cases ht : 0 < t.val ∧ t.val < 1
        · rw [loop_of_mem_Ioo ht.1 ht.2]
        · rw [loop_of_not_mem_Ioo ht]
      change Continuous (fun t : I ↦ match loop t with
        | branch => branch | loopPt r => loopPt r
        | stemPt r => stem (φ ⟨r.val, r.property.1.le, r.property.2⟩))
      rw [hfun]; exact continuous_loop
    · have hfun : (fun t : I ↦ match stem t with
          | branch => branch | loopPt r => loopPt r
          | stemPt r => stem (φ ⟨r.val, r.property.1.le, r.property.2⟩)) =
          fun t ↦ stem (φ t) := by
        funext t
        by_cases ht : 0 < t.val
        · rw [stem_of_pos ht]
        · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
          subst ht0; rw [stem_zero, h0, stem_zero]
      change Continuous (fun t : I ↦ match stem t with
        | branch => branch | loopPt r => loopPt r
        | stemPt r => stem (φ ⟨r.val, r.property.1.le, r.property.2⟩))
      rw [hfun]; exact continuous_stem.comp φ.continuous
  continuous_invFun := by
    have h0' : φ.symm 0 = 0 := φ.symm_apply_eq.mpr h0.symm
    rw [continuous_iff]
    constructor
    · have hfun : (fun t : I ↦ match loop t with
          | branch => branch | loopPt r => loopPt r
          | stemPt r => stem (φ.symm ⟨r.val, r.property.1.le, r.property.2⟩)) = loop := by
        funext t
        by_cases ht : 0 < t.val ∧ t.val < 1
        · rw [loop_of_mem_Ioo ht.1 ht.2]
        · rw [loop_of_not_mem_Ioo ht]
      change Continuous (fun t : I ↦ match loop t with
        | branch => branch | loopPt r => loopPt r
        | stemPt r => stem (φ.symm ⟨r.val, r.property.1.le, r.property.2⟩))
      rw [hfun]; exact continuous_loop
    · have hfun : (fun t : I ↦ match stem t with
          | branch => branch | loopPt r => loopPt r
          | stemPt r => stem (φ.symm ⟨r.val, r.property.1.le, r.property.2⟩)) =
          fun t ↦ stem (φ.symm t) := by
        funext t
        by_cases ht : 0 < t.val
        · rw [stem_of_pos ht]
        · have ht0 : t = 0 := Subtype.ext (le_antisymm (not_lt.mp ht) t.property.1)
          subst ht0; rw [stem_zero, h0', stem_zero]
      change Continuous (fun t : I ↦ match stem t with
        | branch => branch | loopPt r => loopPt r
        | stemPt r => stem (φ.symm ⟨r.val, r.property.1.le, r.property.2⟩))
      rw [hfun]; exact continuous_stem.comp φ.symm.continuous

/-- `Tadpole` has finitely many homeomorphism orbits (4 orbits: `{branch}`, `{tip}`, open loop,
and open stem interior). -/
theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace Tadpole := by
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  refine ⟨{branch, tip, loopMid, stemMid},
    (((finite_singleton _).insert _).insert _).insert _, fun x ↦ ?_⟩
  cases x with
  | branch => exact ⟨branch, by simp, Homeomorph.refl _, rfl⟩
  | loopPt r =>
    let φ := Bouquet.intervalMidHomeo r
    refine ⟨loopMid, by simp only [mem_insert_iff, mem_singleton_iff, true_or, or_true],
      loopRadialHomeo φ (Bouquet.intervalMidHomeo_zero r) (Bouquet.intervalMidHomeo_one r), ?_⟩
    change loop (φ ⟨1 / 2, by norm_num, by norm_num⟩) = loopPt r
    rw [Bouquet.intervalMidHomeo_half r,
      loop_of_mem_Ioo (t := ⟨r.val, r.property.1.le, r.property.2.le⟩) r.property.1 r.property.2]
  | stemPt r =>
    rcases eq_or_lt_of_le r.property.2 with h1 | hlt
    · have hr : r = ⟨1, zero_lt_one, le_rfl⟩ := Subtype.ext h1
      subst hr
      exact ⟨tip, by simp, Homeomorph.refl _, rfl⟩
    · let r' : Ioo (0 : ℝ) 1 := ⟨r.val, r.property.1, hlt⟩
      let φ := Bouquet.intervalMidHomeo r'
      refine ⟨stemMid, by simp, stemRadialHomeo φ (Bouquet.intervalMidHomeo_zero r'), ?_⟩
      change stem (φ ⟨1 / 2, by norm_num, by norm_num⟩) = stemPt r
      rw [Bouquet.intervalMidHomeo_half r',
        stem_of_pos (t := ⟨r'.val, r'.property.1.le, r'.property.2.le⟩) r.property.1]

end Tadpole

end TopologyByExample
