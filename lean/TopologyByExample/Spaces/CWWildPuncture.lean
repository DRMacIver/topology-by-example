/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildBetti

/-!
# Puncturing a mapping cylinder

Remove a base point. The region above height zero retracts to the top edge,
and the region projecting away from the deleted point retracts to the remaining
base. Their intersection retracts to an interval with one puncture per preimage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

variable {f : C(I, I)} {x : I}

private abbrev P (f : C(I, I)) (x : I) := ↥({base f x}ᶜ : Set (Cylinder f))

private def U (f : C(I, I)) (x : I) : Set (P f x) := {p | proj p.val ≠ x}

private def V (f : C(I, I)) (x : I) : Set (P f x) := {p | ht p.val ≠ 0}

private theorem memP {p : Cylinder f} (h : ht p ≠ 0) : p ∈ ({base f x}ᶜ : Set (Cylinder f)) :=
  fun he ↦ h (congrArg ht (show p = base f x from he))

private theorem memP' {p : Cylinder f} (h : proj p ≠ x) : p ∈ ({base f x}ᶜ : Set (Cylinder f)) :=
  fun he ↦ h (congrArg proj (show p = base f x from he))

private def puncturedBase (f : C(I, I)) (x : I) :
    ContinuousMap.HomotopyEquiv ↥(U f x) ↥({x}ᶜ : Set I) where
  toFun := ⟨fun p ↦ ⟨proj p.val.val, p.property⟩, by fun_prop⟩
  invFun := ⟨fun y ↦ ⟨⟨base f y.val, memP' y.property⟩, y.property⟩, by fun_prop⟩
  left_inv := ⟨{
    toFun := fun z ↦ ⟨⟨scale z.1 z.2.val.val, memP' z.2.property⟩, z.2.property⟩
    continuous_toFun := by
      refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
      exact continuous_scale.comp (continuous_fst.prodMk
        (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)))
    map_zero_left := fun p ↦ Subtype.ext (Subtype.ext (scale_zero p.val.val))
    map_one_left := fun p ↦ Subtype.ext (Subtype.ext (scale_one p.val.val)) }⟩
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

private theorem desc {A : Set (P f x)} {B : Set I}
    (hA : ∀ p ∈ A, ht p.val ≠ 0)
    (hB : ∀ (t h : I) (hh : h ≠ 0), (⟨sheet f t h, memP hh⟩ : P f x) ∈ A ↔ t ∈ B)
    (p : A) : ∃ t : B, p.val.val = sheet f t.val (ht p.val.val) := by
  have hp := hA p p.property
  obtain ⟨t, h⟩ := sheet_rep hp
  refine ⟨⟨t, (hB t _ hp).mp ?_⟩, h⟩
  exact (show (⟨sheet f t _, memP hp⟩ : P f x) = p.val from Subtype.ext h.symm).symm ▸ p.property

private def puncturedTop {A : Set (P f x)} {B : Set I}
    (hA : ∀ p ∈ A, ht p.val ≠ 0)
    (hB : ∀ (t h : I) (hh : h ≠ 0), (⟨sheet f t h, memP hh⟩ : P f x) ∈ A ↔ t ∈ B) :
    ContinuousMap.HomotopyEquiv ↥A ↥B := by
  choose t ht' using desc hA hB
  have ht₀ (p : A) := hA p.val p.property
  have he (p : A) : (t p).val.val = ratio p.val.val := by
    exact (ratio_sheet (ht₀ p) (t p).val).symm.trans (congrArg ratio (ht' p).symm)
  have ct : Continuous t := by
    apply continuous_induced_rng.mpr
    apply continuous_induced_rng.mpr
    exact (continuousOn_ratio.comp_continuous
      (continuous_subtypeVal.comp continuous_subtypeVal) ht₀).congr (fun p ↦ (he p).symm)
  let j : B → A := fun y ↦
    ⟨⟨sheet f y.val 1, memP one_ne_zero⟩, (hB _ 1 one_ne_zero).mpr y.property⟩
  have cj : Continuous j := by
    refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
    exact continuous_sheet.comp (continuous_subtypeVal.prodMk continuous_const)
  have hj (y : B) : t (j y) = y := by
    exact Subtype.ext (Subtype.ext ((he (j y)).trans (ratio_sheet one_ne_zero y.val)))
  refine
    { toFun := ⟨t, ct⟩
      invFun := ⟨j, cj⟩
      left_inv := ?_
      right_inv := ?_ }
  · have hh (z : I × A) : max z.1 (ht z.2.val.val) ≠ 0 :=
      (lt_of_lt_of_le (lt_of_le_of_ne unitInterval.nonneg' (ht₀ z.2).symm) (le_max_right ..)).ne'
    refine ⟨ContinuousMap.Homotopy.symm
      { toFun := fun z ↦ ⟨⟨sheet f (t z.2).val _, memP (hh z)⟩,
          (hB _ _ (hh z)).mpr (t z.2).property⟩
        continuous_toFun := ?_
        map_zero_left := ?_
        map_one_left := ?_ }⟩
    · refine Continuous.subtype_mk (Continuous.subtype_mk ?_ _) _
      exact continuous_sheet.comp ((continuous_subtypeVal.comp (ct.comp continuous_snd)).prodMk
        (continuous_fst.max (continuous_ht.comp
          (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)))))
    · intro p
      apply Subtype.ext
      apply Subtype.ext
      change sheet f (t p).val (max 0 (ht p.val.val)) = p.val.val
      rw [max_eq_right unitInterval.nonneg']
      exact (ht' p).symm
    · intro p
      apply Subtype.ext
      apply Subtype.ext
      change sheet f (t p).val (max 1 (ht p.val.val)) = sheet f (t p).val 1
      rw [max_eq_left unitInterval.le_one']
  · have h : (⟨t, ct⟩ : C(A, B)).comp ⟨j, cj⟩ = ContinuousMap.id B :=
      ContinuousMap.ext hj
    change ContinuousMap.Homotopic ((⟨t, ct⟩ : C(A, B)).comp ⟨j, cj⟩) _
    rw [h]

/-- Each additional preimage contributes to the first Betti number of the complement. -/
theorem puncture_lower (h₀ : 0 < x) (h₁ : x < 1) (s : Finset I)
    (hs : ∀ t, t ∈ s ↔ f t = x) (hi : ∀ t ∈ s, 0 < t ∧ t < 1) :
    s.card ≤ betti ↥({base f x}ᶜ : Set (Cylinder f)) 1 + 2 := by
  have hu : IsOpen (U f x) :=
    isOpen_ne_fun (continuous_proj.comp continuous_subtypeVal) continuous_const
  have hv : IsOpen (V f x) :=
    isOpen_ne_fun (continuous_ht.comp continuous_subtypeVal) continuous_const
  have hc : U f x ∪ V f x = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases h : ht p.val = 0
    · exact Or.inl (fun he ↦ p.property ((eq_base h).trans (congrArg (base f) he)))
    · exact Or.inr h
  let eu := puncturedBase f x
  let ev := (puncturedTop (A := V f x) (B := univ) (fun _ h ↦ h)
    (fun _ _ h ↦ iff_of_true h trivial)).trans (Homeomorph.Set.univ I).toHomotopyEquiv
  let ew := puncturedTop (A := U f x ∩ V f x) (B := (s : Set I)ᶜ) (fun _ h ↦ h.2)
    (fun t h hh ↦ by
      change (f t ≠ x ∧ h ≠ 0) ↔ t ∉ s
      rw [hs, and_iff_left hh])
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  obtain ⟨h₂, h₃⟩ := singleton_betti x h₀ h₁
  have : Subsingleton (SingularHomology ℚ I 1) :=
    contractible_singularHomology_subsingleton ℚ le_rfl
  have : Subsingleton (SingularHomology ℚ ↥(U f x) 1) :=
    (homotopyEquivSingularHomologyEquiv ℚ eu 1).toEquiv.subsingleton
  have : Subsingleton (SingularHomology ℚ ↥(V f x) 1) :=
    (homotopyEquivSingularHomologyEquiv ℚ ev 1).toEquiv.subsingleton
  have bu := (betti_eq eu 0).trans h₂
  have bv := (betti_eq ev 0).trans betti_zero
  have bw := (betti_eq ew 0).trans (interval_betti s hi)
  have : Module.Finite ℚ (SingularHomology ℚ ↥(U f x) 0) :=
    Module.finite_of_finrank_pos (by change 0 < betti ↥(U f x) 0; omega)
  have : Module.Finite ℚ (SingularHomology ℚ ↥(V f x) 0) :=
    Module.finite_of_finrank_pos (by change 0 < betti ↥(V f x) 0; omega)
  have : Module.Finite ℚ (SingularHomology ℚ ↥(U f x ∩ V f x) 0) :=
    Module.finite_of_finrank_pos (by change 0 < betti ↥(U f x ∩ V f x) 0; omega)
  have h := betti_cover_lower hu hv hc
  rw [bu, bv, bw] at h
  change s.card ≤ betti (P f x) 1 + 2
  omega

/-- Unbounded Betti numbers of punctured complements force infinitely many orbits. -/
theorem infinite_orbits_of_betti {X : Type} [TopologicalSpace X] (n : ℕ)
    (h : ∀ k : ℕ, ∃ p : X, k < betti ↥({p}ᶜ : Set X) n) :
    ¬FinitelyManyOrbitsSpace X := by
  intro ho
  obtain ⟨S, hS, hs⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp ho
  let b : X → ℕ := fun p ↦ betti ↥({p}ᶜ : Set X) n
  obtain ⟨k, hk⟩ := (hS.image b).bddAbove
  obtain ⟨p, hp⟩ := h k
  obtain ⟨q, hq, e, he⟩ := hs p
  let g : ↥({q}ᶜ : Set X) ≃ₜ ↥({p}ᶜ : Set X) :=
    e.subtype (fun y ↦ by simp [← he, e.injective.eq_iff])
  exact hp.not_ge ((betti_eq g.toHomotopyEquiv n).symm.le.trans
    (hk (mem_image_of_mem b hq)))

/-- A map with arbitrarily large finite interior fibres has a cylinder
with infinitely many homeomorphism orbits. -/
theorem infinite_orbits (hf : ∀ k : ℕ, ∃ (x : I) (s : Finset I),
    0 < x ∧ x < 1 ∧ (∀ t, t ∈ s ↔ f t = x) ∧ (∀ t ∈ s, 0 < t ∧ t < 1) ∧ k ≤ s.card) :
    ¬FinitelyManyOrbitsSpace (Cylinder f) := by
  refine infinite_orbits_of_betti 1 fun k ↦ ?_
  obtain ⟨y, s, h₀, h₁, hs, hi, hk⟩ := hf (k + 3)
  have := puncture_lower h₀ h₁ s hs hi
  exact ⟨base f y, by omega⟩

end TopologyByExample.Wild
