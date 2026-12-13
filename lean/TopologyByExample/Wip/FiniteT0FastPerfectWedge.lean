/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastWedge
public import TopologyByExample.Wip.FiniteT0ReductionAsphericalGluing
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionMain
public import TopologyByExample.Slices.FiniteT0.Euler
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Wedges of finite aspherical spaces with infinite nonabelian fundamental groups

Positive-degree homology splits across an open wedge. The degree-zero
contribution occurs only once. An infinite nonabelian subgroup in one
summand persists by retraction, and both groups stay perfect when both
summands have trivial first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PerfectWedge

open Wedge CWComplexes FiniteT0 Module

variable {T X Y : Type} [TopologicalSpace T] [TopologicalSpace X] [TopologicalSpace Y]
    {U V : Set T} {p : T}

/-- An aspherical space with infinite nonabelian group and nontrivial rational
homology in positive degree. Record torsion-freeness of homology and
perfectness of π₁. -/
@[expose] def values (tf : Bool) (perfect : Bool := true) : HomotopyValues :=
  ⟨false, true, false, false, true, false, false, tf, perfect⟩

/-- Positive homology of a wedge, expressed in terms of the original summands. -/
noncomputable def split (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R T (n + 1) ≃ₗ[R]
      SingularHomology R X (n + 1) × SingularHomology R Y (n + 1) :=
  (h.singularHomologyEquiv R n).symm.trans
    ((homotopyEquivSingularHomologyEquiv R a.toHomotopyEquiv _).prodCongr
      (homotopyEquivSingularHomologyEquiv R b.toHomotopyEquiv _))

variable [PathConnectedSpace T] [PathConnectedSpace X] [PathConnectedSpace Y]

theorem torsion (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y) :
    TorsionFreeHomologySpace T ↔ TorsionFreeHomologySpace X ∧ TorsionFreeHomologySpace Y := by
  let e := split h a b ℤ
  have zero (Z : Type) [TopologicalSpace Z] [PathConnectedSpace Z]
      (x : SingularHomology ℤ Z 0) (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) : x = 0 := by
    let f := pathConnectedSingularHomologyZeroEquiv ℤ (X := Z)
    have hz := congrArg f hx
    rw [map_nsmul, map_zero, nsmul_eq_mul] at hz
    exact f.injective (((mul_eq_zero.mp hz).resolve_left (by exact_mod_cast hk)).trans
      (map_zero f).symm)
  constructor
  · intro ht
    have cancel (n : ℕ) (z : SingularHomology ℤ X (n + 1) × SingularHomology ℤ Y (n + 1))
        (k : ℕ) (hk : k ≠ 0) (hz : k • z = 0) : z = 0 := by
      apply (e n).symm.injective
      rw [map_zero]
      exact ht.out _ _ k hk (by rw [← map_nsmul, hz, map_zero])
    constructor
    · constructor
      rintro (_ | n) x k hk hx
      · exact zero X x k hk hx
      exact congrArg Prod.fst (cancel n (x, 0) k hk (by rw [Prod.smul_mk, hx, smul_zero]; rfl))
    · constructor
      rintro (_ | n) x k hk hx
      · exact zero Y x k hk hx
      exact congrArg Prod.snd (cancel n (0, x) k hk (by rw [Prod.smul_mk, hx, smul_zero]; rfl))
  · rintro ⟨hx, hy⟩
    constructor
    rintro (_ | n) z k hk hz
    · exact zero T z k hk hz
    have he := congrArg (e n) hz
    rw [map_nsmul, map_zero] at he
    apply (e n).injective
    rw [map_zero]
    exact Prod.ext (hx.out _ _ k hk (congrArg Prod.fst he))
      (hy.out _ _ k hk (congrArg Prod.snd he))

variable [Finite T] [T0Space T]

theorem agreesRight (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    {l r perfect q : Bool} (hx : (values l perfect).Agrees X) (hy : AsphericalSpace Y)
    (h1y : TrivialFirstHomologySpace Y ↔ q = true)
    (ty : TorsionFreeHomologySpace Y ↔ r = true) :
    (values (l && r) (perfect && q)).Agrees T := by
  have hu := hx.of_homotopyEquiv a.toHomotopyEquiv
  have hv := (asphericalSpace_iff_of_homotopyEquiv b.toHomotopyEquiv).mpr hy
  have ha := h.asphericalSpace_iff_finite.mpr
    ⟨hu.aspherical.mpr rfl, hv⟩
  have nab : ¬ AbelianFundamentalGroupSpace T :=
    fun hp ↦ Bool.false_ne_true (hu.abelianFundamentalGroup.mp (h.abelian_left hp))
  have nf : ¬ FiniteFundamentalGroupSpace T :=
    fun hp ↦ Bool.false_ne_true (hu.finiteFundamentalGroup.mp (h.finite_left hp))
  have nq : ¬ RationallyAcyclicSpace T := by
    intro hp
    apply Bool.false_ne_true
    apply hx.rationallyAcyclic.mp
    refine ⟨inferInstance, fun n hn ↦ ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    have := hp.vanish (m + 1) hn
    have := (split h a b ℚ m).symm.toEquiv.subsingleton
    exact ⟨fun x y ↦ congrArg Prod.fst (Subsingleton.elim
      ((x, 0) : SingularHomology ℚ X (m + 1) × SingularHomology ℚ Y (m + 1)) (y, 0))⟩
  have h1 : TrivialFirstHomologySpace T ↔ (perfect && q) = true := by
    rw [Bool.and_eq_true]
    constructor
    · intro ht
      have := ht.out
      have := (split h a b ℤ 0).symm.toEquiv.subsingleton
      refine ⟨hx.trivialFirstHomology.mp ?_, h1y.mp ?_⟩
      · exact ⟨⟨fun x y ↦ congrArg Prod.fst (Subsingleton.elim
          ((x, 0) : SingularHomology ℤ X 1 × SingularHomology ℤ Y 1) (y, 0))⟩⟩
      · exact ⟨⟨fun x y ↦ congrArg Prod.snd (Subsingleton.elim
          ((0, x) : SingularHomology ℤ X 1 × SingularHomology ℤ Y 1) (0, y))⟩⟩
    rintro ⟨hp, hq⟩
    have := (hx.trivialFirstHomology.mpr hp).out
    have := (h1y.mpr hq).out
    exact ⟨(split h a b ℤ 0).toEquiv.subsingleton⟩
  exact ⟨iff_of_false (fun _ ↦ nab ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩) Bool.false_ne_true,
    iff_of_true ha rfl, iff_of_false nab Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    iff_of_false (fun _ ↦ nq acyclic_rationallyAcyclic) Bool.false_ne_true,
    iff_of_false nq Bool.false_ne_true,
    (torsion h a b).trans ((and_congr hx.torsionFreeHomology ty).trans
      (by simp [values])), h1⟩

theorem agrees (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y)
    {l r perfect : Bool} (hx : (values l perfect).Agrees X) (hy : (values r perfect).Agrees Y) :
    (values (l && r) perfect).Agrees T := by
  simpa only [Bool.and_self] using agreesRight (q := perfect) (r := r) h a b hx
    (hy.aspherical.mpr rfl) hy.trivialFirstHomology hy.torsionFreeHomology

theorem euler [Finite X] [Finite Y] [T0Space X] [T0Space Y]
    (h : IsOpenWedge U V p) (a : U ≃ₜ X) (b : V ≃ₜ Y) :
    eulerNumber T = eulerNumber X + eulerNumber Y - 1 := by
  let n := Nat.card T + Nat.card X + Nat.card Y
  have zero (Z : Type) [TopologicalSpace Z] [PathConnectedSpace Z] :
      finrank ℚ (SingularHomology ℚ Z 0) = 1 :=
    (pathConnectedSingularHomologyZeroEquiv ℚ).finrank_eq.trans (finrank_self ℚ)
  rw [← ratEulerSum_eq_eulerNumber (show Nat.card T ≤ 1 + n by unfold n; omega),
    ← ratEulerSum_eq_eulerNumber (show Nat.card X ≤ 1 + n by unfold n; omega),
    ← ratEulerSum_eq_eulerNumber (show Nat.card Y ≤ 1 + n by unfold n; omega)]
  unfold ratEulerSum
  simp only [Finset.sum_range_add _ 1 n, Finset.sum_range_one, zero, pow_zero,
    Nat.cast_one, one_mul]
  have eq (m : ℕ) : finrank ℚ (SingularHomology ℚ T (1 + m)) =
      finrank ℚ (SingularHomology ℚ X (1 + m)) + finrank ℚ (SingularHomology ℚ Y (1 + m)) := by
    have := moduleFinite_ratHomology (X := X) (m + 1)
    have := moduleFinite_ratHomology (X := Y) (m + 1)
    rw [add_comm 1 m, (split h a b ℚ m).finrank_eq, finrank_prod]
  simp only [eq, Nat.cast_add, mul_add, Finset.sum_add_distrib]
  ring

assert_standard_axioms agrees
assert_standard_axioms euler

end TopologyByExample.FinitePoset.PerfectWedge
