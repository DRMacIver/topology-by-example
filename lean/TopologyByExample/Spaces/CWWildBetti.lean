/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildCylinder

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
