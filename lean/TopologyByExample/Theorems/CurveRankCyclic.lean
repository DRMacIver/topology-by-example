/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveRankAbelian
public import TopologyByExample.Theorems.CurveRankLoops
public import TopologyByExample.Theorems.CurveRankEuler
import all TopologyByExample.Theorems.Consolidated.CWFirstHomology
import all TopologyByExample.Theorems.DendriteRecognition
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.CompactCircleDetection
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Recognising path components with one circle

Under the compact tests, a path component has nontrivial abelian fundamental
group precisely when it contains a unique injective circle image. In that case
the group is infinite cyclic. For a path connected space this is equivalent
to vanishing Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.CurveRank

universe u

variable {X : Type u} [TopologicalSpace X]

open CWComplexes

/-- The path component of the indicated point contains exactly one injective circle image. -/
@[expose] def OneCircle (x : X) : Prop :=
  ∃ e : C(Circle, X), Injective e ∧ Joined x (e 1) ∧ Alone e

/-- Infinite cyclicity of the fundamental group at the indicated point. -/
@[expose] def InfiniteCyclic (x : X) : Prop :=
  Nonempty (FundamentalGroup X x ≃* Multiplicative ℤ)

/-- In each path component, finiteness of the fundamental group is equivalent
to triviality, hence to absence of any injective circle image. -/
theorem trivial_iff (ht : Test X) (x : X) :
    (Finite (FundamentalGroup X x) ↔ Subsingleton (FundamentalGroup X x)) ∧
    (Subsingleton (FundamentalGroup X x) ↔
      ∀ e : C(Circle, X), Injective e → ¬Joined x (e 1)) := by
  have h (hf : Finite (FundamentalGroup X x)) (e : C(Circle, X)) (he : Injective e)
      (hj : Joined x (e 1)) : False := by
    let φ := FundamentalGroup.fundamentalGroupMulEquivOfPath hj.somePath
    have : Finite (FundamentalGroup X (e 1)) := Finite.of_equiv _ φ.toEquiv
    have : Finite (FundamentalGroup Circle 1) :=
      Finite.of_injective _ (injective_fundamental ht e he)
    obtain ⟨i⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
    have : Finite ℤ := Finite.of_equiv _ (i.toEquiv.trans Multiplicative.toAdd)
    exact not_finite ℤ
  have hs (h' : ∀ e : C(Circle, X), Injective e → ¬Joined x (e 1)) :
      Subsingleton (FundamentalGroup X x) := by
    by_contra hn
    obtain ⟨e, he, hj⟩ := exists_circle ht x hn
    exact h' e he hj
  exact ⟨⟨fun hf ↦ hs (h hf), fun _ ↦ inferInstance⟩, ⟨fun _ ↦ h inferInstance, hs⟩⟩

/-- A unique injective circle image makes the fundamental group infinite cyclic. -/
theorem OneCircle.cyclic (ht : Test X) {x : X} (h : OneCircle x) : InfiniteCyclic x := by
  obtain ⟨e, he, hj, hu⟩ := h
  obtain ⟨i⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
  let φ := MulEquiv.ofBijective (FundamentalGroup.map e 1) (hu.bijective ht he)
  exact ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPath hj.somePath).trans (φ.symm.trans i)⟩

/-- An infinite cyclic fundamental group is nontrivial and abelian. -/
theorem InfiniteCyclic.abelian {x : X} (h : InfiniteCyclic x) :
    ¬Subsingleton (FundamentalGroup X x) ∧ ∀ a b : FundamentalGroup X x, a * b = b * a := by
  obtain ⟨i⟩ := h
  have := i.toEquiv.nontrivial
  exact ⟨not_subsingleton _, fun a b ↦ i.injective (by rw [map_mul, map_mul, mul_comm])⟩

/-- Nontriviality and commutativity force exactly one injective circle image
in the corresponding path component. -/
theorem oneCircle_of_abelian (ht : Test X) (x : X)
    (hn : ¬Subsingleton (FundamentalGroup X x))
    (hc : ∀ a b : FundamentalGroup X x, a * b = b * a) : OneCircle x := by
  obtain ⟨e, he, hj⟩ := exists_circle ht x hn
  refine ⟨e, he, hj, fun f hf h ↦ ?_⟩
  obtain ⟨i⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
  have := i.toEquiv.nontrivial
  obtain ⟨a, ha⟩ := exists_ne (1 : FundamentalGroup Circle 1)
  apply equal_of_commuting ht e f he hf h.somePath a ha
  let φ := (FundamentalGroup.fundamentalGroupMulEquivOfPath (hj.trans h).somePath).symm
  exact φ.injective (by rw [map_mul, map_mul, hc])

/-- Exactly one injective circle image, infinite cyclicity and nontrivial
abelianness are equivalent within a path component. -/
theorem component (ht : Test X) (x : X) :
    (OneCircle x ↔ InfiniteCyclic x) ∧
    (InfiniteCyclic x ↔ ¬Subsingleton (FundamentalGroup X x) ∧
      ∀ a b : FundamentalGroup X x, a * b = b * a) := by
  have h (h' : ¬Subsingleton (FundamentalGroup X x) ∧
      ∀ a b : FundamentalGroup X x, a * b = b * a) : OneCircle x :=
    oneCircle_of_abelian ht x h'.1 h'.2
  exact ⟨⟨OneCircle.cyclic ht, fun a ↦ h a.abelian⟩,
    ⟨InfiniteCyclic.abelian, fun a ↦ (h a).cyclic ht⟩⟩

/-- Clearing denominators shows that the image of a single integral generator
spans rational homology. -/
private theorem rank_one (h : IsAddCyclic (SingularHomology ℤ X 1))
    (hn : ¬Subsingleton (SingularHomology ℚ X 1)) :
    Module.finrank ℚ (SingularHomology ℚ X 1) = 1 := by
  let i := singularHomologySuccEquivConcrete ℤ X 0
  let j := singularHomologySuccEquivConcrete ℚ X 0
  have hcy : IsAddCyclic (ConcreteHSucc ℤ X 0) := isAddCyclic_of_surjective i i.surjective
  obtain ⟨a, ha⟩ := hcy.exists_zsmul_surjective
  obtain ⟨v, rfl⟩ := Submodule.Quotient.mk_surjective _ a
  let u : concreteZSucc ℚ X 0 := ⟨castChainIntToRat 1 v.val, by
    rw [LinearMap.mem_ker, concreteBoundary_castChainIntToRat, LinearMap.mem_ker.mp v.property,
      map_zero]⟩
  let b : ConcreteHSucc ℚ X 0 := Submodule.Quotient.mk u
  have hb (y : ConcreteHSucc ℚ X 0) : ∃ c : ℚ, c • b = y := by
    obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ y
    obtain ⟨k, hk, w, hw⟩ := CWFirstHomology.integral_multiple 1 z.val
    have hw' : w ∈ concreteZSucc ℤ X 0 := by
      apply LinearMap.mem_ker.mpr
      apply castChainIntToRat_injective 0
      rw [← concreteBoundary_castChainIntToRat, hw, map_nsmul, LinearMap.mem_ker.mp z.property,
        smul_zero, map_zero]
    obtain ⟨m, hm⟩ := ha (Submodule.Quotient.mk ⟨w, hw'⟩)
    change m • (Submodule.Quotient.mk v : ConcreteHSucc ℤ X 0) = _ at hm
    rw [← Submodule.Quotient.mk_smul, concreteHSucc_mk_eq_iff] at hm
    change m • v.val - w ∈ LinearMap.range (concreteBoundary ℤ X 1) at hm
    obtain ⟨d, hd⟩ := hm
    refine ⟨(m : ℚ) / k, ?_⟩
    apply (smul_right_injective (ConcreteHSucc ℚ X 0) (Nat.cast_ne_zero (R := ℚ) |>.mpr hk))
    dsimp only
    rw [smul_smul, mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hk), Int.cast_smul_eq_zsmul,
      Nat.cast_smul_eq_nsmul]
    unfold b
    rw [← Submodule.Quotient.mk_smul, ← Submodule.Quotient.mk_smul, concreteHSucc_mk_eq_iff]
    change m • castChainIntToRat 1 v.val - k • z.val ∈ LinearMap.range (concreteBoundary ℚ X 1)
    refine ⟨castChainIntToRat 2 d, ?_⟩
    rw [concreteBoundary_castChainIntToRat, hd, map_sub, map_zsmul, hw]
  rw [j.finrank_eq]
  apply finrank_eq_one b _ hb
  intro hzero
  have hz (y : ConcreteHSucc ℚ X 0) : y = 0 := by
    obtain ⟨c, rfl⟩ := hb y
    rw [hzero, smul_zero]
  exact hn ⟨fun a b ↦ j.injective ((hz _).trans (hz _).symm)⟩

/-- A nonempty path connected space satisfying either compact test has
Euler characteristic zero precisely when its fundamental group is infinite cyclic. -/
theorem euler_iff_cyclic (ht : Test X) [PathPreconnectedSpace X] (x : X) :
    EulerCharacteristicZeroSpace X ↔ InfiniteCyclic x := by
  have : Nonempty X := ⟨x⟩
  have := PathPreconnectedSpace.pathConnectedSpace (X := X)
  constructor
  · intro h
    have hn : ¬Subsingleton (FundamentalGroup X x) := by
      intro hs
      have : Subsingleton (Group.Abelianization (FundamentalGroup X x)) :=
        (Group.Abelianization.surjective_of _).subsingleton
      have : Subsingleton (Multiplicative (SingularHomology ℤ X 1)) :=
        (hurewiczH1 x).symm.toEquiv.subsingleton
      have hZ : Subsingleton (SingularHomology ℤ X 1) := Equiv.subsingleton Multiplicative.ofAdd
      have := singularHomology_rat_subsingleton_of_int 1 hZ
      have hb := (euler_iff_rank ht).mp h
      rw [Module.finrank_zero_of_subsingleton] at hb
      contradiction
    obtain ⟨e, he, hj⟩ := exists_circle ht x hn
    exact OneCircle.cyclic ht ⟨e, he, hj, fun f hf _ ↦ equal_of_euler ht e f he hf⟩
  · intro h
    have hQ : ¬Subsingleton (SingularHomology ℚ X 1) := by
      intro hs
      obtain ⟨e, he, _⟩ := exists_circle ht x h.abelian.1
      rcases ht with ⟨hw, hd⟩ | ⟨hu, hc⟩
      · exact PolishSpaces.weak_no_circle_of_vanishing ℚ hs e he
      · exact DispersionCompact.no_circle_of_vanishing ℚ hs e he
    obtain ⟨i⟩ := h
    have : IsCyclic (FundamentalGroup X x) := isCyclic_of_surjective i.symm i.symm.surjective
    have : IsCyclic (Group.Abelianization (FundamentalGroup X x)) :=
      isCyclic_of_surjective _ (Group.Abelianization.surjective_of _)
    have hZ : IsAddCyclic (SingularHomology ℤ X 1) :=
      isCyclic_multiplicative_iff.mp
        (isCyclic_of_surjective (hurewiczH1 x) (hurewiczH1 x).surjective)
    exact (euler_iff_rank ht).mpr (rank_one hZ hQ)

/-- For a path connected space the Euler condition forces commutativity, even
with the convention admitting the empty space. -/
theorem abelian_of_euler (ht : Test X) [PathPreconnectedSpace X]
    [h : EulerCharacteristicZeroSpace X] : AbelianFundamentalGroupSpace X :=
  ⟨fun x ↦ ((euler_iff_cyclic ht x).mp h).abelian.2⟩

/-- In the path connected case an infinite abelian fundamental group suffices
for Euler characteristic zero. -/
theorem euler_of_abelian (ht : Test X) [PathPreconnectedSpace X]
    [h : AbelianFundamentalGroupSpace X] (hn : ¬FiniteFundamentalGroupSpace X) :
    EulerCharacteristicZeroSpace X := by
  by_contra he
  apply hn
  refine ⟨fun x ↦ (trivial_iff ht x).1.mpr ?_⟩
  by_contra hs
  exact he ((euler_iff_cyclic ht x).mpr (oneCircle_of_abelian ht x hs (h.out x) |>.cyclic ht))

/-- Every abelian fundamental group in this class is finitely generated.
The assertion is pointwise in the basepoint. -/
theorem fg_of_abelian (ht : Test X) [h : AbelianFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  by_cases hs : Subsingleton (FundamentalGroup X x)
  · exact Group.fg_iff_monoid_fg.mpr Monoid.fg_of_finite
  obtain ⟨i⟩ := (oneCircle_of_abelian ht x hs (h.out x)).cyclic ht
  have hc : IsCyclic (FundamentalGroup X x) := isCyclic_of_surjective i.symm i.symm.surjective
  obtain ⟨g, hg⟩ := hc.exists_zpow_surjective
  refine Group.fg_iff.mpr ⟨{g}, ?_, finite_singleton _⟩
  rw [Subgroup.eq_top_iff']
  intro a
  obtain ⟨n, rfl⟩ := hg a
  exact Subgroup.zpow_mem _ (Subgroup.subset_closure (mem_singleton _)) _

/-- For a path connected space with vanishing higher integral homology,
finite generation of the fundamental group suffices for finite generation of homology. -/
theorem fg_homology_of_higher (zero : ∀ n, Subsingleton (SingularHomology ℤ X (n + 2)))
    [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : FinitelyGeneratedHomologySpace X := by
  have fg (n : ℕ) [Subsingleton (SingularHomology ℤ X n)] :
      Module.Finite ℤ (SingularHomology ℤ X n) :=
    ⟨⟨∅, by ext x; simp [Subsingleton.elim x 0]⟩⟩
  refine ⟨⟨2, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    rw [add_comm]
    exact zero k
  · cases isEmpty_or_nonempty X
    · have := isEmpty_singularHomology_subsingleton (X := X) ℤ n
      exact fg _
    · have := PathPreconnectedSpace.pathConnectedSpace (X := X)
      match n with
      | 0 => exact Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℤ).symm
      | 1 => exact PolishSpaces.fg_first_of_fg_pi
      | k + 2 =>
        have := zero k
        exact fg _

/-- In the path connected case, finite generation of the fundamental group
ensures finite generation of total integral homology under the compact tests. -/
theorem fg_homology (ht : Test X) [PathPreconnectedSpace X]
    [FinitelyGeneratedFundamentalGroupSpace X] : FinitelyGeneratedHomologySpace X := by
  apply fg_homology_of_higher
  rcases ht with ⟨hw, hd⟩ | ⟨hu, hc⟩
  · exact CurveHomology.higher
  · exact CurveHomology.dispersion_higher

end TopologyByExample.CurveRank
