/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TinyBundle020
import Mathlib.Tactic.Lemma

/-!
# `TopologyByExample.Spaces.CWWild`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CWWildBetti
section _Consolidated_001

/-!
# Mayer–Vietoris estimates for punctured cylinders

First compute the zeroth Betti number of an interval with finitely many punctures.
Then use a cover with vanishing first homology on each side to bound the first
Betti number of its union from below.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function Module
open scoped unitInterval

namespace TopologyByExample.Wild

/-- The rational Betti number, with the usual convention for infinite rank. -/
abbrev betti (X : Type) [TopologicalSpace X] (n : ℕ) := finrank ℚ (SingularHomology ℚ X n)

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem betti_eq (e : ContinuousMap.HomotopyEquiv X Y) (n : ℕ) : betti X n = betti Y n :=
  (homotopyEquivSingularHomologyEquiv ℚ e n).finrank_eq

theorem betti_zero [PathConnectedSpace X] : betti X 0 = 1 :=
  (pathConnectedSingularHomologyZeroEquiv ℚ).finrank_eq.trans (finrank_self ℚ)

private theorem inj_of_exact {A B C : Type} [AddCommGroup A] [Module ℚ A]
    [AddCommGroup B] [Module ℚ B] [AddCommGroup C] [Module ℚ C]
    {a : A →ₗ[ℚ] B} {b : B →ₗ[ℚ] C} [Subsingleton A] (h : Exact a b) : Injective b := by
  intro x y hxy
  obtain ⟨z, hz⟩ := (h (x-y)).mp (by rw [map_sub, hxy, sub_self])
  rw [Subsingleton.elim z 0, map_zero] at hz
  exact sub_eq_zero.mp hz.symm

theorem betti_cover_lower {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (h : U ∪ V = univ) [Subsingleton (SingularHomology ℚ U 1)]
    [Subsingleton (SingularHomology ℚ V 1)] [Module.Finite ℚ (SingularHomology ℚ U 0)]
    [Module.Finite ℚ (SingularHomology ℚ V 0)] [Module.Finite ℚ (SingularHomology ℚ ↥(U ∩ V) 0)] :
    betti ↥(U ∩ V) 0 ≤ betti U 0 + betti V 0 + betti X 1 := by
  have hinj := inj_of_exact (mayerVietoris_exact_right ℚ hU hV h 0)
  have he := (mayerVietoris_exact_left ℚ hU hV h 0).linearMap_ker_eq
  have hw := (mayerVietorisIn ℚ U V 0).finrank_range_add_finrank_ker
  rw [he, LinearMap.finrank_range_of_inj hinj] at hw
  exact hw.ge.trans (Nat.add_le_add_right
    ((Submodule.finrank_le _).trans_eq (finrank_prod ..)) _)

private theorem singleton_cover {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (h : U ∪ V = univ) [IsEmpty ↥(U ∩ V)] [ContractibleSpace U] [ContractibleSpace V] :
    betti X 0 = 2 ∧ Subsingleton (SingularHomology ℚ X 1) := by
  have : Subsingleton (SingularHomology ℚ ↥(U ∩ V) 0) :=
    isEmpty_singularHomology_subsingleton ℚ 0
  have : Subsingleton (SingularHomology ℚ U 1) :=
    contractible_singularHomology_subsingleton ℚ le_rfl
  have : Subsingleton (SingularHomology ℚ V 1) :=
    contractible_singularHomology_subsingleton ℚ le_rfl
  constructor
  · have e := LinearEquiv.ofBijective (mayerVietorisOut ℚ U V 0)
      ⟨inj_of_exact (mayerVietoris_exact_mid ℚ hU hV h 0),
        mayerVietoris_surjective_zero ℚ hU hV h⟩
    have : Module.Finite ℚ (SingularHomology ℚ U 0) := Module.finite_of_finrank_pos (by
      change 0 < betti U 0; rw [betti_zero]; decide)
    have : Module.Finite ℚ (SingularHomology ℚ V 0) := Module.finite_of_finrank_pos (by
      change 0 < betti V 0; rw [betti_zero]; decide)
    rw [betti, ← e.finrank_eq, finrank_prod]
    exact congrArg₂ (· + ·) (betti_zero (X := U)) (betti_zero (X := V))
  · exact (inj_of_exact (mayerVietoris_exact_right ℚ hU hV h 0)).subsingleton

private theorem interval_contract {X : Type} [TopologicalSpace X] {g : X → ℝ}
    (hg : IsEmbedding g) (s : Set ℝ) (hs : Convex ℝ s) (hn : s.Nonempty)
    (he : range g = s) : ContractibleSpace X := by
  apply hg.toHomeomorph.toHomotopyEquiv.contractibleSpace_iff.mpr
  rw [he]
  exact hs.contractibleSpace hn

/-- A single interior puncture leaves two contractible components. -/
theorem singleton_betti (x : I) (h₀ : 0 < x) (h₁ : x < 1) :
    betti ↥({x}ᶜ : Set I) 0 = 2 ∧ Subsingleton (SingularHomology ℚ ↥({x}ᶜ : Set I) 1) := by
  let P := ({x}ᶜ : Set I)
  let U := {p : P | p.val < x}
  let V := {p : P | x < p.val}
  have hu : IsOpen U := isOpen_lt continuous_subtypeVal continuous_const
  have hv : IsOpen V := isOpen_lt continuous_const continuous_subtypeVal
  have hcov : U ∪ V = univ :=
    eq_univ_of_forall fun p ↦ lt_or_gt_of_ne (show p.val ≠ x from p.property)
  have : IsEmpty ↥(U ∩ V) :=
    ⟨fun z ↦ (lt_asymm (show z.val.val < x from z.property.1) z.property.2).elim⟩
  have : ContractibleSpace U := by
    apply interval_contract (g := fun z : U ↦ z.val.val.val)
      (IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal))
      (Ico 0 x.val) (convex_Ico _ _) ⟨0, le_rfl, h₀⟩
    ext t
    constructor
    · rintro ⟨z, rfl⟩
      exact ⟨z.val.val.property.1, z.property⟩
    · rintro ⟨ht, ht'⟩
      let y : I := ⟨t, ht, ht'.le.trans x.property.2⟩
      have hy : y < x := ht'
      exact ⟨⟨⟨y, hy.ne⟩, hy⟩, rfl⟩
  have : ContractibleSpace V := by
    apply interval_contract (g := fun z : V ↦ z.val.val.val)
      (IsEmbedding.subtypeVal.comp (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal))
      (Ioc x.val 1) (convex_Ioc _ _) ⟨1, h₁, le_rfl⟩
    ext t
    constructor
    · rintro ⟨z, rfl⟩
      exact ⟨z.property, z.val.val.property.2⟩
    · rintro ⟨ht, ht'⟩
      let y : I := ⟨t, x.property.1.trans ht.le, ht'⟩
      have hy : x < y := ht
      exact ⟨⟨⟨y, hy.ne'⟩, hy⟩, rfl⟩
  exact singleton_cover hu hv hcov

/-- Removing finitely many interior points from an interval. -/
theorem interval_betti (s : Finset I) (hs : ∀ x ∈ s, 0 < x ∧ x < 1) :
    betti ↥((s : Set I)ᶜ) 0 = s.card + 1 := by
  classical
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  have : Subsingleton (SingularHomology ℚ I 1) :=
    contractible_singularHomology_subsingleton ℚ le_rfl
  induction s using Finset.induction_on with
  | empty =>
    rw [Finset.coe_empty, compl_empty, Finset.card_empty, zero_add]
    exact (betti_eq (Homeomorph.Set.univ I).toHomotopyEquiv 0).trans betti_zero
  | @insert x s hx ih =>
    let U := ({x}ᶜ : Set I)
    let V := (s : Set I)ᶜ
    have hU : IsOpen U := isClosed_singleton.isOpen_compl
    have hV : IsOpen V := s.finite_toSet.isClosed.isOpen_compl
    have h : U ∪ V = univ := by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y = x
      · subst y; exact Or.inr hx
      · exact Or.inl hy
    obtain ⟨h₀, h₁⟩ := hs x (Finset.mem_insert_self ..)
    have hu : betti U 0 = 2 := (singleton_betti x h₀ h₁).1
    have hv : betti V 0 = s.card + 1 := ih (fun y hy ↦ hs y (Finset.mem_insert_of_mem hy))
    have : Module.Finite ℚ (SingularHomology ℚ U 0) := Module.finite_of_finrank_pos (by
      change 0 < betti U 0; omega)
    have : Module.Finite ℚ (SingularHomology ℚ V 0) := Module.finite_of_finrank_pos (by
      change 0 < betti V 0; omega)
    have hi := inj_of_exact (mayerVietoris_exact_left ℚ hU hV h 0)
    have he := (mayerVietoris_exact_mid ℚ hU hV h 0).linearMap_ker_eq
    have hw := (mayerVietorisOut ℚ U V 0).finrank_range_add_finrank_ker
    rw [he, LinearMap.finrank_range_of_inj hi,
      LinearMap.range_eq_top.mpr (mayerVietoris_surjective_zero ℚ hU hV h),
      finrank_top, finrank_prod] at hw
    change betti I 0 + betti ↥(U ∩ V) 0 = betti U 0 + betti V 0 at hw
    rw [betti_zero, hu, hv] at hw
    rw [Finset.card_insert_of_notMem hx, Finset.coe_insert, ← singleton_union, compl_union]
    change betti ↥(U ∩ V) 0 = _
    omega

end TopologyByExample.Wild

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CWWildPuncture
section _Consolidated_002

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

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.CWWildDistance
section _Consolidated_003

/-!
# An interval map with unbounded finite fibres

Twice the distance to the closed sequence of dyadic powers gives a self-map
of the unit interval fixing both endpoints. Each positive level meets only
finitely many teeth, but sufficiently low levels meet arbitrarily many.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Metric Topology
open scoped unitInterval

namespace TopologyByExample.Wild

private def a (n : ℕ) : ℝ := (1/2 : ℝ) ^ (n + 1)

private theorem pos (n : ℕ) : 0 < a n := by unfold a; positivity

private theorem half (n : ℕ) : a n = 2 * a (n + 1) := by
  unfold a
  rw [pow_succ _ (n + 1)]
  ring

private theorem anti : StrictAnti a :=
  strictAnti_nat_of_succ_lt fun n ↦ by linarith [half n, pos (n + 1)]

private theorem small (n : ℕ) : a n ≤ 1/2 := by
  simpa [a] using anti.antitone (Nat.zero_le n)

private theorem tends : Tendsto a atTop (𝓝 0) :=
  (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1/2)
    (by norm_num)).comp (tendsto_add_atTop_nat 1)

private def K := insert (0 : ℝ) (range a)

private theorem zero_mem : (0 : ℝ) ∈ K := Or.inl rfl

private theorem a_mem (n : ℕ) : a n ∈ K := Or.inr ⟨n, rfl⟩

private theorem bound (t : I) : infDist t.val K ≤ 1/2 := by
  apply (infDist_le_dist_of_mem (a_mem 0)).trans
  rw [Real.dist_eq, abs_le]
  have ha : a 0 = 1/2 := by norm_num [a]
  constructor <;> linarith [t.property.1, t.property.2]

/-- Twice the distance to the closed sequence of dyadic powers. -/
def teeth : C(I, I) :=
  ⟨fun t ↦ ⟨2 * infDist t.val K, by
    constructor
    · exact mul_nonneg (by norm_num) infDist_nonneg
    · linarith [bound t]⟩,
    by
      apply Continuous.subtype_mk
      exact continuous_const.mul ((continuous_infDist_pt (s := K)).comp continuous_subtypeVal)⟩

@[simp]
theorem teeth_zero : teeth 0 = 0 := by
  apply Subtype.ext
  change 2 * infDist 0 K = 0
  rw [infDist_zero_of_mem zero_mem, mul_zero]

@[simp]
theorem teeth_one : teeth 1 = 1 := by
  apply Subtype.ext
  apply le_antisymm (teeth 1).property.2
  have hl : 1/2 ≤ infDist (1 : ℝ) K := by
    apply (le_infDist ⟨0, zero_mem⟩).mpr
    rintro _ (rfl | ⟨n, rfl⟩)
    · norm_num
    rw [Real.dist_eq]
    exact le_trans (by linarith [small n] : 1/2 ≤ 1 - a n) (le_abs_self _)
  change (1 : ℝ) ≤ 2 * infDist 1 K
  linarith

private theorem finite_level {ε : ℝ} (hε : 0 < ε) :
    {t : I | infDist t.val K = ε}.Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 (tends.eventually (gt_mem_nhds
    (by linarith : (0 : ℝ) < ε/2)))
  let S := insert (0 : ℝ) (a '' Iio N)
  have hs : S.Finite := ((finite_Iio N).image a).insert 0
  have hf := ((hs.image (· + ε)).union (hs.image (· - ε))).preimage
    (Subtype.val_injective (p := (· ∈ I))).injOn
  refine hf.subset ?_
  intro t ht
  change infDist t.val K = ε at ht
  obtain ⟨y, hy, he⟩ := tends.isCompact_insert_range.exists_infDist_eq_dist ⟨0, zero_mem⟩ t.val
  change infDist t.val K = dist t.val y at he
  rw [ht, Real.dist_eq] at he
  have hym : y ∈ S := by
    rcases hy with rfl | ⟨n, rfl⟩
    · exact Or.inl rfl
    refine Or.inr ⟨n, ?_, rfl⟩
    by_contra hn
    have hn' : a n < ε/2 := hN n (not_lt.mp hn)
    have h₀ := infDist_le_dist_of_mem (x := t.val) zero_mem
    rw [ht, Real.dist_eq, sub_zero, abs_of_nonneg t.property.1] at h₀
    cases n with
    | zero =>
      have hhalf : a 0 = 1/2 := by norm_num [a]
      linarith [t.property.2]
    | succ n =>
      have h₁ := infDist_le_dist_of_mem (x := t.val) (a_mem n)
      rw [ht, Real.dist_eq, abs_of_nonneg (by linarith [half n])] at h₁
      linarith [pos (n + 1), half n, le_abs_self (t.val - a (n + 1))]
  rcases le_total 0 (t.val - y) with h | h
  · rw [abs_of_nonneg h] at he
    exact Or.inl ⟨y, hym, by linarith⟩
  · rw [abs_of_nonpos h] at he
    exact Or.inr ⟨y, hym, by linarith⟩

private theorem level (n : ℕ) {ε : ℝ} (hε : 0 < ε) (h : 2 * ε ≤ a (n + 1)) :
    infDist (a (n + 1) + ε) K = ε := by
  apply le_antisymm
  · apply (infDist_le_dist_of_mem (a_mem (n + 1))).trans
    rw [Real.dist_eq, add_sub_cancel_left, abs_of_pos hε]
  apply (le_infDist ⟨0, zero_mem⟩).mpr
  rintro y hy
  rw [Real.dist_eq]
  rcases hy with rfl | ⟨m, rfl⟩
  · exact le_trans (by linarith) (le_abs_self _)
  rcases le_or_gt m n with hm | hm
  · exact le_trans (by linarith [half n, anti.antitone hm]) (neg_le_abs _)
  · exact le_trans (by linarith [anti.antitone (show n + 1 ≤ m from hm)]) (le_abs_self _)

/-- Arbitrarily large finite fibres occur at positive levels. -/
theorem large_fibres (k : ℕ) : ∃ (x : I) (s : Finset I),
    0 < x ∧ x < 1 ∧ (∀ t, t ∈ s ↔ teeth t = x) ∧ (∀ t ∈ s, 0 < t ∧ t < 1) ∧ k ≤ s.card := by
  classical
  let ε := a k / 3
  have he : 0 < ε := by unfold ε; exact div_pos (pos k) (by norm_num)
  have hs : 2 * ε < 1 := by unfold ε; linarith [small k]
  let x : I := ⟨2 * ε, by constructor <;> linarith⟩
  have h₀ : 0 < x := show (0 : ℝ) < 2 * ε by linarith
  have h₁ : x < 1 := hs
  let s := (finite_level he).toFinset
  have hm (t : I) : t ∈ s ↔ teeth t = x := by
    rw [Set.Finite.mem_toFinset, Subtype.ext_iff]
    change infDist t.val K = ε ↔ 2 * infDist t.val K = 2 * ε
    exact (mul_right_inj' (by norm_num : (2 : ℝ) ≠ 0)).symm
  refine ⟨x, s, h₀, h₁, hm, ?_, ?_⟩
  · intro t ht
    have eq := (hm t).mp ht
    constructor
    · exact lt_of_le_of_ne unitInterval.nonneg' fun e ↦ h₀.ne
        (teeth_zero.symm.trans ((congrArg teeth e).trans eq))
    · exact lt_of_le_of_ne unitInterval.le_one' fun e ↦ h₁.ne
        (eq.symm.trans ((congrArg teeth e).trans teeth_one))
  let t : Fin k → I := fun i ↦ ⟨a (i.val+1) + ε, by
    constructor <;> linarith [small (i.val+1), pos (i.val+1)]⟩
  have hmem (i : Fin k) : t i ∈ s := by
    rw [Set.Finite.mem_toFinset]
    apply level i.val he
    unfold ε
    linarith [anti.antitone (show i.val + 1 ≤ k from i.isLt), pos k]
  have hinj : Function.Injective t := by
    intro i j hij
    have heq : a (i.val+1) + ε = a (j.val+1) + ε := congrArg Subtype.val hij
    exact Fin.ext (Nat.succ.inj (anti.injective (add_right_cancel heq)))
  simpa using Fintype.card_le_of_injective (fun i ↦ (⟨t i, hmem i⟩ : ↥s))
    (fun _ _ h ↦ hinj (congrArg Subtype.val h))

end TopologyByExample.Wild

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.CWWildCells
section _Consolidated_004

/-!
# A finite cell structure on a mapping cylinder

For an interval self-map fixing the endpoints, take four corners, four
boundary edges and one open square. The bottom edge of the characteristic
square is mapped to the base through the prescribed self-map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function Metric Filter
open scoped unitInterval

namespace TopologyByExample.Wild

private def bit (b : Bool) : I := if b then 1 else 0

private def param (x : ℝ) : I := projIcc 0 1 zero_le_one ((x+1)/2)

private lemma param_val (x : I) : param (2 * x.val - 1) = x := by
  rw [param, show (2 * x.val - 1 + 1)/2 = x.val by ring,
    projIcc_of_mem zero_le_one x.property]

private lemma interior_param {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ ball 0 1) (i : Fin n) :
    0 < (param (v i)).val ∧ (param (v i)).val < 1 ∧ 2 * (param (v i)).val - 1 = v i := by
  rw [mem_ball, dist_zero_right] at hv
  obtain ⟨hl, hr⟩ := abs_lt.mp (show |v i| < 1 from (norm_le_pi_norm v i).trans_lt hv)
  have hm : (v i + 1) / 2 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  rw [param, projIcc_of_mem zero_le_one hm]
  dsimp
  exact ⟨by linarith, by linarith, by ring⟩

private theorem boundary_param {n : ℕ} {v : Fin n → ℝ} (hv : v ∈ sphere 0 1) :
    ∃ i, param (v i) = 0 ∨ param (v i) = 1 := by
  rw [mem_sphere_zero_iff_norm] at hv
  by_contra! h
  have hw : ‖v‖ < 1 := by
    rw [pi_norm_lt_iff zero_lt_one]
    intro i
    have hi : |v i| ≤ 1 := (norm_le_pi_norm v i).trans hv.le
    rw [Real.norm_eq_abs, lt_iff_le_and_ne]
    refine ⟨hi, fun he ↦ ?_⟩
    rcases (abs_eq (by norm_num : (0 : ℝ) ≤ 1)).mp he with he | he
    · exact (h i).2 (by rw [he]; norm_num [param, projIcc, Subtype.ext_iff])
    · exact (h i).1 (by rw [he]; norm_num [param, projIcc, Subtype.ext_iff])
  exact hv.not_lt hw

variable {f : C(I, I)}

private def vertex (f : C(I, I)) (p : Bool × Bool) : Cylinder f :=
  if p.2 then sheet f (bit p.1) 1 else base f (bit p.1)

private def edge (f : C(I, I)) (e : Bool × Bool) (t : I) : Cylinder f :=
  if e.1 then (if e.2 then sheet f t 1 else base f t) else sheet f (bit e.2) t

private def label (p : Cylinder f) : ℝ :=
  if ht p = 0 then (proj p).val else ratio p

private lemma label_sheet (t h : I) (hh : h ≠ 0) : label (sheet f t h) = t.val := by
  rw [label, ite_eq_right (show ht (sheet f t h) ≠ 0 from hh), ratio_sheet hh]

private def back (e : Bool × Bool) (p : Cylinder f) : ℝ :=
  if e.1 then (if e.2 then ratio p else (proj p).val) else (ht p).val

private lemma back_edge (e : Bool × Bool) (t : I) : back e (edge f e t) = t.val := by
  rcases e with ⟨b, c⟩
  cases b
  · rfl
  cases c
  · rfl
  exact ratio_sheet one_ne_zero t

private def chart (n : ℕ) (F : (Fin n → ℝ) → Cylinder f) (G : Cylinder f → Fin n → ℝ)
    (h : ∀ v ∈ ball 0 1, G (F v) = v) : PartialEquiv (Fin n → ℝ) (Cylinder f) where
  toFun := F
  invFun := G
  source := ball 0 1
  target := F '' ball 0 1
  map_source' _ hv := mem_image_of_mem F hv
  map_target' := by rintro _ ⟨v, hv, rfl⟩; rwa [h v hv]
  left_inv' := h
  right_inv' := by rintro _ ⟨v, hv, rfl⟩; rw [h v hv]

private abbrev cells : ℕ → Type
  | 0 => Bool × Bool
  | 1 => Bool × Bool
  | 2 => Unit
  | _ + 3 => Empty

private def cell (f : C(I, I)) :
    (n : ℕ) → cells n → PartialEquiv (Fin n → ℝ) (Cylinder f)
  | 0, i => chart 0 (fun _ ↦ vertex f i) (fun _ ↦ 0) (fun _ _ ↦ Subsingleton.elim _ _)
  | 1, e => chart 1 (fun v ↦ edge f e (param (v 0))) (fun p _ ↦ 2 * back e p - 1) (by
      intro v hv
      ext i
      rw [Fin.eq_zero i, back_edge]
      exact (interior_param hv 0).2.2)
  | 2, _ => chart 2 (fun v ↦ sheet f (param (v 0)) (param (v 1)))
      (fun p ↦ ![2 * ratio p - 1, 2 * (ht p).val - 1]) (by
        intro v hv
        ext i
        have h : param (v 1) ≠ 0 :=
          (show (0 : I) < param (v 1) from (interior_param hv 1).1).ne'
        fin_cases i
        · change 2 * ratio (sheet f _ _) - 1 = v 0
          rw [ratio_sheet h]
          exact (interior_param hv 0).2.2
        · exact (interior_param hv 1).2.2)
  | _ + 3, e => nomatch e

private lemma cont (n : ℕ) (i : cells n) :
    Continuous (cell f n i) := by
  match n, i with
  | 0, _ => exact continuous_const
  | 1, (b, c) =>
    have hp : Continuous (fun v : Fin 1 → ℝ ↦ param (v 0)) := by unfold param; fun_prop
    cases b
    · exact continuous_sheet.comp (continuous_const.prodMk hp)
    cases c
    · exact continuous_base.comp hp
    exact continuous_sheet.comp (hp.prodMk continuous_const)
  | 2, _ =>
    apply continuous_sheet.comp (f := fun v : Fin 2 → ℝ ↦ (param (v 0), param (v 1)))
    unfold param; fun_prop
  | _ + 3, e => nomatch e

private lemma cont_symm (n : ℕ) (i : cells n) :
    ContinuousOn (cell f n i).symm (cell f n i).target := by
  match n, i with
  | 0, _ => exact continuousOn_const
  | 1, (b, c) =>
    refine continuousOn_pi.mpr fun _ ↦ ?_
    cases b
    · exact (continuous_const.mul (continuous_subtypeVal.comp continuous_ht)).sub
        continuous_const |>.continuousOn
    cases c
    · exact (continuous_const.mul (continuous_subtypeVal.comp continuous_proj)).sub
        continuous_const |>.continuousOn
    refine (continuousOn_const.mul (continuousOn_ratio.mono ?_)).sub continuousOn_const
    rintro _ ⟨_, _, rfl⟩
    exact one_ne_zero
  | 2, _ =>
    refine continuousOn_pi.mpr fun j ↦ ?_
    fin_cases j
    · refine (continuousOn_const.mul (continuousOn_ratio.mono ?_)).sub continuousOn_const
      rintro _ ⟨v, hv, rfl⟩
      exact (show (0 : I) < param (v 1) from (interior_param hv 1).1).ne'
    · exact (continuous_const.mul (continuous_subtypeVal.comp continuous_ht)).sub
        continuous_const |>.continuousOn
  | _ + 3, e => nomatch e

private def owner (x h : ℝ) : Σ n, cells n :=
  if h = 0 then
    if x = 0 then ⟨0, (false, false)⟩ else if x = 1 then ⟨0, (true, false)⟩
    else ⟨1, (true, false)⟩
  else if h = 1 then
    if x = 0 then ⟨0, (false, true)⟩ else if x = 1 then ⟨0, (true, true)⟩
    else ⟨1, (true, true)⟩
  else if x = 0 then ⟨1, (false, false)⟩ else if x = 1 then ⟨1, (false, true)⟩
  else ⟨2, ()⟩

private lemma label_base (t : I) : label (base f t) = t.val := by
  simp [label, ht, proj, base]

private def code (p : Cylinder f) := owner (label p) (ht p).val

private lemma code_base (t : I) : code (base f t) = owner t.val 0 := by
  rw [code, label_base]; rfl

private lemma code_sheet (t h : I) (hh : h ≠ 0) : code (sheet f t h) = owner t.val h.val := by
  rw [code, label_sheet t h hh]; rfl

private lemma code_cell (n : ℕ) (i : cells n) {v : Fin n → ℝ} (hv : v ∈ ball 0 1) :
    code (cell f n i v) = ⟨n, i⟩ := by
  match n, i with
  | 0, (b, c) =>
    change code (vertex f (b,c)) = _
    cases b <;> cases c <;> simp [vertex, bit, code_base, code_sheet _ _ one_ne_zero, owner]
  | 1, (b, c) =>
    change code (edge f (b,c) (param (v 0))) = _
    obtain ⟨h, k, _⟩ := interior_param hv 0
    have h' : param (v 0) ≠ 0 := (show (0 : I) < param (v 0) from h).ne'
    cases b <;> cases c <;>
      simp [edge, bit, code_base, code_sheet _ _ one_ne_zero, code_sheet _ _ h', owner, h.ne', k.ne]
  | 2, () =>
    change code (sheet f (param (v 0)) (param (v 1))) = _
    obtain ⟨h, k, _⟩ := interior_param hv 0
    obtain ⟨a, b, _⟩ := interior_param hv 1
    rw [code_sheet _ _ (show (0 : I) < param (v 1) from a).ne']
    simp [owner, h.ne', k.ne, a.ne', b.ne]
  | _ + 3, i => nomatch i

private lemma in_edge (e : Bool × Bool) (t : I) :
    edge f e t ∈ cell f 1 e '' closedBall 0 1 := by
  refine ⟨fun _ ↦ 2 * t.val - 1, ?_, ?_⟩
  · rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro _
    exact abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
  · change edge f e (param (2 * t.val - 1)) = _
    rw [param_val]

private lemma in_square (t h : I) :
    sheet f t h ∈ cell f 2 () '' closedBall 0 1 := by
  refine ⟨![2 * t.val - 1, 2 * h.val - 1], ?_, ?_⟩
  · rw [mem_closedBall, dist_zero_right, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    fin_cases i
    · exact abs_le.mpr ⟨by change -1 ≤ 2 * t.val - 1; linarith [t.property.1],
        by change 2 * t.val - 1 ≤ 1; linarith [t.property.2]⟩
    · exact abs_le.mpr ⟨by change -1 ≤ 2 * h.val - 1; linarith [h.property.1],
        by change 2 * h.val - 1 ≤ 1; linarith [h.property.2]⟩
  · change sheet f (param (2 * t.val - 1)) (param (2 * h.val - 1)) = _
    rw [param_val, param_val]

private lemma edge_end (h₀ : f 0 = 0) (h₁ : f 1 = 1) (e : Bool × Bool) (b : Bool) :
    ∃ i, edge f e (bit b) = vertex f i := by
  rcases e with ⟨x, y⟩
  cases x
  · refine ⟨(y, b), ?_⟩
    cases b <;> cases y <;> simp [edge, vertex, bit, h₀, h₁]
  exact ⟨(b, y), rfl⟩

private lemma frontier (h₀ : f 0 = 0) (h₁ : f 1 = 1) (n : ℕ) (i : cells n) :
    MapsTo (cell f n i) (sphere 0 1)
      (⋃ (m < n) (j : cells m), cell f m j '' closedBall 0 1) := by
  intro v hv
  obtain ⟨j, hj⟩ := boundary_param hv
  simp only [mem_iUnion, exists_prop]
  match n, i with
  | 0, _ => exact Fin.elim0 j
  | 1, e =>
    rw [Fin.eq_zero j] at hj
    obtain ⟨b, hb⟩ : ∃ b, param (v 0) = bit b := hj.elim
      (fun h ↦ ⟨false, h⟩) (fun h ↦ ⟨true, h⟩)
    obtain ⟨k, hk⟩ := edge_end h₀ h₁ e b
    refine ⟨0, by decide, k, 0, by simp, ?_⟩
    change vertex f k = edge f e (param (v 0))
    rw [hb, hk]
  | 2, () =>
    refine ⟨1, by decide, ?_⟩
    change ∃ e, sheet f (param (v 0)) (param (v 1)) ∈ cell f 1 e '' closedBall 0 1
    fin_cases j
    · change param (v 0) = 0 ∨ param (v 0) = 1 at hj
      rcases hj with h | h <;> rw [h]
      · exact ⟨(false, false), in_edge _ _⟩
      · exact ⟨(false, true), in_edge _ _⟩
    · change param (v 1) = 0 ∨ param (v 1) = 1 at hj
      rcases hj with h | h <;> rw [h]
      · rw [sheet_zero]
        exact ⟨(true, false), in_edge _ _⟩
      · exact ⟨(true, true), in_edge _ _⟩
  | _ + 3, i => nomatch i

/-- The left endpoint of the base can be taken as a vertex. -/
theorem cwVertex (h₀ : f 0 = 0) (h₁ : f 1 = 1) :
    ∃ c : CWComplex (univ : Set (Cylinder f)), ∃ i, c.map 0 i 0 = base f 0 := by
  refine ⟨CWComplex.mkFinite univ cells (cell f) ?_ ?_ ?_
    (fun n i ↦ (cont n i).continuousOn) cont_symm ?_ (frontier h₀ h₁) ?_, (false, false), rfl⟩
  · filter_upwards [eventually_ge_atTop 3] with n hn
    obtain ⟨k, rfl⟩ : ∃ k, n = k + 3 := ⟨n-3, by omega⟩
    exact inferInstanceAs (IsEmpty Empty)
  · intro n
    match n with
    | 0 | 1 => exact inferInstanceAs (_root_.Finite (Bool × Bool))
    | 2 => exact inferInstanceAs (_root_.Finite Unit)
    | _ + 3 => exact inferInstanceAs (_root_.Finite Empty)
  · intro n i
    match n, i with
    | 0, _ | 1, _ | 2, _ => rfl
    | _ + 3, e => nomatch e
  · rintro ⟨n, i⟩ _ ⟨m, j⟩ _ hne
    apply Set.disjoint_left.mpr
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, hwv⟩
    exact hne ((code_cell (f := f) n i hv).symm.trans
      ((congrArg code hwv.symm).trans (code_cell m j hw)))
  · refine eq_univ_of_forall fun p ↦ ?_
    simp only [mem_iUnion]
    by_cases h : ht p = 0
    · rw [eq_base h]
      exact ⟨1, (true, false), in_edge _ _⟩
    obtain ⟨t, hp⟩ := sheet_rep h
    rw [hp]
    exact ⟨2, (), in_square _ _⟩

/-- The mapping cylinder of an endpoint-preserving interval map is a finite CW-complex. -/
theorem cw (h₀ : f 0 = 0) (h₁ : f 1 = 1) : CWComplexSpace (Cylinder f) :=
  ⟨inferInstance, ⟨(cwVertex h₀ h₁).choose⟩⟩

end TopologyByExample.Wild

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.CWWild
section _Consolidated_005

/-!
# A contractible finite CW-complex with infinitely many homeomorphism orbits

Take the mapping cylinder of twice the distance to a closed dyadic sequence.
The first Betti numbers of punctured complements are unbounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample

/-- The mapping cylinder of a self-map with arbitrarily large finite fibres. -/
abbrev OscillatingCylinder := Wild.Cylinder Wild.teeth

namespace OscillatingCylinder

instance : Nonempty OscillatingCylinder := ⟨Wild.base Wild.teeth 0⟩

/-- The base and square are compact. -/
theorem compact : CompactSpace OscillatingCylinder := inferInstance

/-- Shrinking vertically retracts the cylinder to its base interval. -/
theorem contractible : ContractibleSpace OscillatingCylinder := Wild.contractible _

/-- The attaching map fixes both endpoints. -/
theorem cw : CWComplexSpace OscillatingCylinder := Wild.cw Wild.teeth_zero Wild.teeth_one

/-- Punctures along the base exhibit unbounded first Betti numbers. -/
theorem infinite_orbits : ¬FinitelyManyOrbitsSpace OscillatingCylinder :=
  Wild.infinite_orbits Wild.large_fibres

end OscillatingCylinder

end TopologyByExample

end
end _Consolidated_005
