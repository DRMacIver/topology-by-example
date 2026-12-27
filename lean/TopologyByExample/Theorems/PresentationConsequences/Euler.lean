/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationConsequences.Coefficient
public import TopologyByExample.Theorems.PresentationConsequences.Vanishing
public import TopologyByExample.Theorems.PresentationHomology.Space
public import TopologyByExample.Theorems.PresentationAsphericity.Aspherical

/-!
# Euler characteristic and higher homology from a presentation

Independent lifted relators determine the Euler characteristic of every
aspherical finite model and force vanishing above degree two. For posets
of height at most two, the Euler test is also sufficient.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.Limits Function Module

namespace TopologyByExample.PresentationHomology

open FinitePoset FiniteT0 EdgePath

variable {I J G : Type} [Group G] {a : I → G} {r : J → FreeGroup I}
    {X : Type} [TopologicalSpace X] {x : X}

section Cover

variable (k : Type) [CommRing k] [IsNoetherianRing k]
    (D : RegularUniversalCover x) (e : FundamentalGroup X x ≃* G)
    (p : Presents a r) [AsphericalSpace X]

/-- In an aspherical space the kernel of the exponent matrix computes second
homology when the lifted relators are independent. -/
def secondSpaceIso (hinj : Injective (boundary k a r)) :
    SingularHomology k X 2 ≅ ModuleCat.of k (exponentMap k r).ker :=
  coverIso k D e 2 ≪≫ (secondIso k p hinj).symm

include D e p

/-- Second homology of such a model has no torsion over a PID. -/
theorem second_free [IsDomain k] [IsPrincipalIdealRing k] [Finite J]
    (hinj : Injective (boundary k a r)) : Module.Free k (SingularHomology k X 2) :=
  Module.Free.of_equiv (secondSpaceIso k D e p hinj).toLinearEquiv.symm

theorem higher_vanishes (hinj : Injective (boundary k a r)) (n : ℕ) :
    IsZero (SingularHomology k X (n + 3)) :=
  (groupHomology_vanishes k p hinj _ n).of_iso (coverIso k D e _)

theorem betti_eq [IsDomain k] [Finite I] [Finite J] (hinj : Injective (boundary k a r)) :
    finrank k (SingularHomology k X 2) + Nat.card I =
      Nat.card J + finrank k (SingularHomology k X 1) := by
  rw [(coverIso k D e 2).toLinearEquiv.finrank_eq,
    (coverIso k D e 1).toLinearEquiv.finrank_eq]
  exact finrank_second_eq k p hinj

end Cover

variable [Finite X] [T0Space X] [PathConnectedSpace X]
    (e : FundamentalGroup X x ≃* G) (p : Presents a r)

include e p in
/-- Any nontrivial higher homology group contradicts asphericity. -/
theorem not_aspherical_of_higher (k : Type) [CommRing k] [IsNoetherianRing k]
    (hinj : Injective (boundary k a r)) (n : ℕ)
    (hn : ¬ IsZero (SingularHomology k X (n + 3))) : ¬ AsphericalSpace X :=
  fun _ ↦ hn (higher_vanishes k (regularUniversalCoverOfFiniteT0 x) e p hinj n)

include e p in
/-- Torsion in degree two contradicts asphericity even without changing the
coefficient ring. -/
theorem not_aspherical_of_second_not_free [Finite J] (hinj : Injective (boundary ℤ a r))
    (hn : ¬ Module.Free ℤ (SingularHomology ℤ X 2)) : ¬ AsphericalSpace X :=
  fun _ ↦ hn (second_free ℤ (regularUniversalCoverOfFiniteT0 x) e p hinj)

theorem euler_of_higher_zero {Y : Type*} [TopologicalSpace Y] [Finite Y]
    [T0Space Y] [PathConnectedSpace Y] (hn : ∀ n, IsZero (SingularHomology ℚ Y (n + 3))) :
    eulerNumber Y = 1 - finrank ℚ (SingularHomology ℚ Y 1) +
      (finrank ℚ (SingularHomology ℚ Y 2) : ℤ) := by
  have he : ratEulerSum Y (max 3 (Nat.card Y)) = ratEulerSum Y 3 := by
    unfold ratEulerSum
    symm
    refine Finset.sum_subset (Finset.range_subset_range.mpr (le_max_left ..)) ?_
    intro n _ h
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le' (show 3 ≤ n by
      simpa only [Finset.mem_range, not_lt] using h)
    have := ModuleCat.isZero_iff_subsingleton.mp (hn i)
    rw [finrank_zero_of_subsingleton, Nat.cast_zero, mul_zero]
  have h0 : finrank ℚ (SingularHomology ℚ Y 0) = 1 := by
    rw [(pathConnectedSingularHomologyZeroEquiv ℚ (X := Y)).finrank_eq, finrank_self]
  rw [← ratEulerSum_eq_eulerNumber (le_max_right 3 (Nat.card Y)), he]
  simp only [ratEulerSum, Finset.sum_range_succ, Finset.sum_range_zero, h0, Nat.cast_one,
    pow_zero, pow_one, one_mul, zero_add, neg_one_mul, sq, neg_mul_neg]
  ring

variable [Finite I] [Finite J]

include e p in
/-- The Euler number of any finite aspherical model is one minus the deficiency
of an independent presentation, regardless of the dimension of the model. -/
theorem Presents.euler [AsphericalSpace X] (hinj : Injective (boundary ℤ a r)) :
    eulerNumber X = 1 - (Nat.card I : ℤ) + Nat.card J := by
  have h := (boundary_injective_rat_iff a r).mpr hinj
  let D := regularUniversalCoverOfFiniteT0 x
  have hb := betti_eq ℚ D e p h
  rw [euler_of_higher_zero (higher_vanishes ℚ D e p h)]
  omega

include e p in
/-- A discrepancy between the Euler numbers disproves asphericity. -/
theorem not_aspherical_of_euler (hinj : Injective (boundary ℤ a r))
    (hne : eulerNumber X ≠ 1 - (Nat.card I : ℤ) + Nat.card J) : ¬ AsphericalSpace X :=
  fun _ ↦ hne (p.euler e hinj)

section Count

variable {Y : Type*} [PartialOrder Y]

/-- Group the edges by lower endpoint. -/
def edgePairs (Y : Type*) [PartialOrder Y] :
    Edge Y ≃ Σ x : Y, {y : Y // x < y} where
  toFun e := ⟨e.val.1, e.val.2, e.property⟩
  invFun t := ⟨(t.1, t.2.val), t.2.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- Group the triangles by lower vertex and then by middle vertex. -/
def triangleTriples (Y : Type*) [PartialOrder Y] :
    Triangle Y ≃ Σ x : Y, Σ y : {y : Y // x < y}, {z : Y // y.val < z} where
  toFun t := ⟨t.val.1, ⟨t.val.2.1, t.property.1⟩, ⟨t.val.2.2, t.property.2⟩⟩
  invFun t := ⟨(t.1, t.2.1.val, t.2.2.val), t.2.1.property, t.2.2.property⟩
  left_inv _ := rfl
  right_inv _ := rfl

private theorem above [Fintype Y] [DecidableLT Y] (x : Y) :
    upHeight x = 1 - ∑ y : {y : Y // x < y}, upHeight y.val := by
  rw [upHeight_eq]
  exact congrArg (fun z : ℤ ↦ 1 - z) (Finset.sum_subtype _ (fun y ↦ by simp) upHeight)

private theorem middle [Fintype Y] [DecidableLT Y] (h : HeightTwo Y)
    {x y : Y} (hxy : x < y) :
    upHeight y = 1 - (Nat.card {z : Y // y < z} : ℤ) := by
  have hz (z : {z : Y // y < z}) : upHeight z.val = 1 := by
    rw [upHeight_eq]
    have he : Finset.univ.filter (z.val < ·) = ∅ := by
      exact Finset.eq_empty_iff_forall_notMem.mpr fun t ht ↦
        h _ _ _ _ hxy z.property (Finset.mem_filter.mp ht).2
    rw [he, Finset.sum_empty, sub_zero]
  rw [above, Finset.sum_congr rfl (fun z _ ↦ hz z)]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, Nat.card_eq_fintype_card]

/-- Count points, edges and triangles in a poset of height at most two. -/
theorem HeightTwo.euler [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite Y]
    (h : HeightTwo Y) :
    eulerNumber Y = (Nat.card Y : ℤ) - Nat.card (Edge Y) + Nat.card (Triangle Y) := by
  classical
  let := Fintype.ofFinite Y
  have hx (x : Y) :
      upHeight x = 1 - (Nat.card {y : Y // x < y} : ℤ) +
        ∑ y : {y : Y // x < y}, (Nat.card {z : Y // y.val < z} : ℤ) := by
    rw [above, Finset.sum_congr rfl (fun y _ ↦ middle h y.property)]
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one,
      ← Nat.card_eq_fintype_card, sub_sub_eq_add_sub, add_sub_right_comm]
  rw [eulerNumber_eq_sum_upHeight, Finset.sum_congr rfl (fun x _ ↦ hx x)]
  rw [Nat.card_congr (edgePairs Y), Nat.card_congr (triangleTriples Y)]
  simp only [Nat.card_sigma, Nat.cast_sum, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, ← Nat.card_eq_fintype_card]

end Count

variable [PartialOrder X] [Topology.IsUpperSet X]

include e p in
/-- For height at most two, the Euler number alone decides asphericity
once the group has a finite presentation with independent lifted relators. -/
theorem Presents.aspherical_iff_euler (hinj : Injective (boundary ℤ a r)) (h : HeightTwo X) :
    AsphericalSpace X ↔ eulerNumber X = 1 - (Nat.card I : ℤ) + Nat.card J := by
  refine ⟨fun _ ↦ p.euler e hinj, fun he ↦ p.aspherical e hinj h ?_⟩
  rw [h.euler] at he
  have := Nat.card_pos (α := X)
  omega

include e p in
/-- The equivalent test expressed in terms of the original order data. -/
theorem Presents.aspherical_iff (hinj : Injective (boundary ℤ a r)) (h : HeightTwo X) :
    AsphericalSpace X ↔ Nat.card X + Nat.card (Triangle X) + Nat.card I =
      Nat.card (Edge X) + Nat.card J + 1 := by
  rw [p.aspherical_iff_euler e hinj h, h.euler]
  omega

/-! ### Dropped relations -/

open FiniteT0.Lefschetz (Chain)
open OrderHomologyR (ChainSpace)

/-- A height-two finite poset itself has no homology above degree two. -/
theorem HeightTwo.higher_zero {Y : Type*} [PartialOrder Y] [TopologicalSpace Y]
    [Topology.IsUpperSet Y] [Finite Y] (h : HeightTwo Y) (k : Type) [CommRing k] (m : ℕ) :
    IsZero (SingularHomology k Y (m + 3)) := by
  have : IsEmpty (Chain Y (m + 4)) := by
    refine ⟨fun s ↦ h _ _ _ _ (s.vertex_strictMono (a := ⟨0, by omega⟩) (b := ⟨1, by omega⟩) ?_)
      (s.vertex_strictMono (b := ⟨2, by omega⟩) ?_)
      (s.vertex_strictMono (b := ⟨3, by omega⟩) ?_)⟩ <;> exact Nat.lt_succ_self _
  exact (OrderHomologyR.homologyIsoSingularHomology k Y (m + 3)).isZero_iff.mp
    (OrderHomologyR.exactAt_of_subsingleton k (m + 3)
      (inferInstanceAs (Subsingleton (ChainSpace k Y (m + 4))))).isZero_homology

include e p in
/-- Every presentation, possibly with dependent relators, bounds the Euler number
of an aspherical height-two finite poset. -/
theorem Presents.euler_le [AsphericalSpace X] (h : HeightTwo X) :
    eulerNumber X ≤ 1 - (Nat.card I : ℤ) + Nat.card J := by
  rw [euler_of_higher_zero (h.higher_zero ℚ)]
  have := betti_bound ℚ (regularUniversalCoverOfFiniteT0 x) e p
  omega

include e p in
/-- Strictly increasing the deficiency through simplification certifies
non-asphericity for the original height-two space. -/
theorem not_aspherical_of_deficiency (h : HeightTwo X)
    (hlt : 1 - (Nat.card I : ℤ) + Nat.card J < eulerNumber X) : ¬ AsphericalSpace X :=
  fun _ ↦ hlt.not_ge (p.euler_le e h)

omit [Finite I] [Finite J] in
/-- A relation implied by the other relations can be dropped. -/
theorem Presents.drop (p : Presents a r) (j : J)
    (hj : r j ∈ Subgroup.normalClosure (Set.range fun l : {l : J // l ≠ j} ↦ r l)) :
    Presents a (fun l : {l : J // l ≠ j} ↦ r l) := by
  refine ⟨p.onto, fun x ↦ (p.exact x).trans ?_⟩
  constructor
  · apply Subgroup.normalClosure_le_normal
    rintro _ ⟨l, rfl⟩
    by_cases hl : l = j
    · exact hl.symm ▸ hj
    · exact Subgroup.subset_normalClosure ⟨⟨l, hl⟩, rfl⟩
  · intro hx
    refine Subgroup.normalClosure_mono ?_ hx
    rintro _ ⟨l, rfl⟩
    exact ⟨l.val, rfl⟩

include e p in
/-- An explicit redundant relation rules out asphericity, even when the
remaining presentation is not known to be aspherical. -/
theorem not_aspherical_of_redundant (h : HeightTwo X)
    (he : eulerNumber X = 1 - (Nat.card I : ℤ) + Nat.card J)
    (j : J) (hj : r j ∈ Subgroup.normalClosure (Set.range fun l : {l : J // l ≠ j} ↦ r l)) :
    ¬ AsphericalSpace X := by
  classical
  let := Fintype.ofFinite J
  refine not_aspherical_of_deficiency e (p.drop j hj) h ?_
  rw [he, Nat.card_eq_fintype_card (α := {l : J // l ≠ j}),
    Fintype.card_subtype_compl (fun l ↦ l = j), Fintype.card_subtype_eq,
    ← Nat.card_eq_fintype_card]
  have : Nonempty J := ⟨j⟩
  have := Nat.card_pos (α := J)
  omega

end TopologyByExample.PresentationHomology
