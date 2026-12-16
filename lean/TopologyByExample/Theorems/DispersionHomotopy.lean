/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.PathDispersion
public import TopologyByExample.Theorems.BinaryHomology
import TopologyByExample.Theorems.CompactBiconnectedObstructions
import TopologyByExample.Theorems.BiconnectedFiniteRemoval
import all TopologyByExample.Theorems.NotT1BiconnectedNoDispersion
public import TopologyByExample.Theorems.CutPoints
import TopologyByExample.Theorems.T1BiconnectedTPD

/-!
# Homotopy groups of biconnected spaces

A nonempty path-connected biconnected space contracts. Apply this in
each path component to obtain the vanishing of all positive homotopy
groups. Splitting off a nontrivial path component leaves a totally
disconnected complement, giving vanishing of positive singular homology
as well. In particular this applies to spaces with a dispersion point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

open Cardinal

/-- A dispersion point is a cut point as soon as there are two other points. -/
theorem HasDispersionPoint.hasCutPoint_homotopy {X : Type*} [TopologicalSpace X]
    [HasDispersionPoint X]
    (h : 3 ≤ #X) : HasCutPoint X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  refine ⟨⟨p, fun hc ↦ ?_⟩⟩
  have hle := mk_le_one_iff_set_subsingleton.mpr (hp _ Subset.rfl hc)
  have he : insert p ({p}ᶜ : Set X) = Set.univ := by simp [← Set.singleton_union]
  rw [← mk_univ, ← he, mk_insert (by simp)] at h
  exact (by norm_num : ¬(3 : Cardinal) ≤ 1 + 1) (h.trans (add_le_add_left hle _))

/-- Not every point of a nonempty biconnected space can be a cut point. -/
theorem BiconnectedSpace.not_cutPointSpace {X : Type*} [TopologicalSpace X]
    [BiconnectedSpace X] : ¬CutPointSpace X := by
  intro h
  have : HasCutPoint X := CutPointSpace.hasCutPoint
  have : HasDispersionPoint X := BiconnectedSpace.hasDispersionPoint_of_hasCutPoint
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  obtain ⟨q, hq⟩ : ({p}ᶜ : Set X).Nonempty := by
    by_contra hn
    exact h.cut p (Set.not_nonempty_iff_eq_empty.mp hn ▸ isPreconnected_empty)
  have hqc : ¬IsPreconnected (univ \ {q} : Set X) := by
    rw [show (univ \ {q} : Set X) = {q}ᶜ by ext; simp]
    exact h.cut q
  obtain ⟨u, v, hu, hv, hd, he, hc, hd'⟩ :=
    exists_preconnected_split_of_not_isPreconnected_diff isPreconnected_univ (mem_univ q) hqc
  have aux (s : Set X) (hs : s.Nonempty) (hn : s ⊆ univ \ {q})
      (hpre : IsPreconnected (insert q s)) : p ∈ s := by
    by_contra hmiss
    obtain ⟨r, hr⟩ := hs
    have hsub : insert q s ⊆ ({p}ᶜ : Set X) :=
      insert_subset hq (fun _ hm heq ↦ hmiss ((show _ = p from heq) ▸ hm))
    exact (hn hr).2 (hp _ hsub hpre (Or.inr hr) (mem_insert q s))
  exact disjoint_left.mp hd (aux u hu (he ▸ subset_union_left) hc)
    (aux v hv (he ▸ subset_union_right) hd')

namespace BiconnectedSpace

variable {X : Type*} [TopologicalSpace X] [BiconnectedSpace X]

/-- Without T₁ or a dispersion point, the space consists of three points
and every pair is connected. Consequently there is a generic point. -/
theorem generic_of_not_t1_of_not_dispersion (h : ¬T1Space X) (hd : ¬HasDispersionPoint X) :
    HasGenericPoint X := by
  have hc := card_eq_three_of_not_t1_biconnected_not_dispersion h hd
  have : Finite X := finite_of_not_t1_biconnected_not_dispersion h hd
  have : Nonempty X := (Nat.card_pos_iff.mp (by omega : 0 < Nat.card X)).1
  have : LocallyFiniteSpace X := LocallyFiniteSpace.of_finite
  have : QuasiSober X := LocallyFiniteSpace.quasiSober
  have : PreirreducibleSpace X := by
    apply PreirreducibleSpace.of_forall_nonempty_inter
    rintro u v hu hv ⟨x, hx⟩ ⟨y, hy⟩
    by_cases he : x = y
    · exact ⟨x, hx, he.symm ▸ hy⟩
    have hcard : ({x, y} : Set X)ᶜ.ncard = 1 := by
      rw [ncard_compl, ncard_pair he, hc]
    obtain ⟨z, hz⟩ := ncard_eq_one.mp hcard
    have hpair : IsPreconnected ({x, y} : Set X) := by
      simpa only [← hz, compl_compl] using
        isPreconnected_compl_singleton_of_biconnected_not_dispersion hd z
    obtain ⟨a, _, ha⟩ := hpair u v hu hv
      (insert_subset (Or.inl hx) (singleton_subset_iff.mpr (Or.inr hy)))
      ⟨x, by simp, hx⟩ ⟨y, by simp, hy⟩
    exact ⟨a, ha⟩
  exact HasGenericPoint.of_quasi_sober

/-- Nonempty path-connected biconnected spaces are contractible. -/
theorem contractible [PathPreconnectedSpace X] [Nonempty X] : ContractibleSpace X := by
  by_cases ht : T1Space X
  · have : Subsingleton X := subsingleton_of_t1Space_of_pathPreconnectedSpace
    infer_instance
  by_cases hd : HasDispersionPoint X
  · obtain ⟨p, hp⟩ := hd.exists_point
    rcases dispersion_specialization_dichotomy hp with h | h
    · have : HasGenericPoint X := ⟨p, h⟩
      exact HasGenericPoint.contractible
    · have : HasFocalPoint X := ⟨p, h⟩
      exact HasFocalPoint.contractible
  · have := generic_of_not_t1_of_not_dispersion ht hd
    exact HasGenericPoint.contractible

/-- Every nonempty path-connected subspace of a biconnected space contracts. -/
theorem contractible_subspace {s : Set X} (hs : IsPathConnected s) : ContractibleSpace s := by
  have : PathConnectedSpace s := isPathConnected_iff_pathConnectedSpace.mp hs
  have : BiconnectedSpace s := biconnectedSpace_of_isPreconnected hs.isConnected.isPreconnected
  exact contractible

private theorem component_pi (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n (pathComponent x) ⟨x, mem_pathComponent_self x⟩) := by
  have : ContractibleSpace (pathComponent x) := contractible_subspace isPathConnected_pathComponent
  by_cases he : n = 1
  · subst n
    have : SimplyConnectedSpace (pathComponent x) := CWComplexes.contractible_simplyConnected
    let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
    have : Subsingleton (FundamentalGroup (pathComponent x) y) := by
      refine ⟨?_⟩
      rintro ⟨p⟩ ⟨q⟩
      congr 1
      exact Quotient.inductionOn₂ p q fun f g ↦ Quotient.sound
        (SimplyConnectedSpace.paths_homotopic f g)
    exact (HomotopyGroup.pi1EquivFundamentalGroup (x := y)).injective.subsingleton
  · exact CWComplexes.contractible_aspherical.out _ n (by omega)

/-- Every positive homotopy group of a biconnected space is trivial. -/
theorem subsingleton_homotopyGroup (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  let y : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have hv (p : GenLoop (Fin n) X x) (t : Fin n → I) : p.val t ∈ pathComponent x := by
    let : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
    exact (isPathConnected_range p.val.continuous).subset_pathComponent
      ⟨0, p.property _ ⟨⟨0, hn⟩, Or.inl rfl⟩⟩ (mem_range_self t)
  let lift (p : GenLoop (Fin n) X x) : GenLoop (Fin n) (pathComponent x) y :=
    ⟨⟨fun t ↦ ⟨p.val t, hv p t⟩, p.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (lift p) (lift q) :=
    Quotient.exact ((component_pi x n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  obtain ⟨H⟩ := hh
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  exact ⟨{
    toFun := fun u ↦ (H u).val
    continuous_toFun := continuous_subtypeVal.comp H.continuous
    map_zero_left := fun t ↦ congrArg Subtype.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Subtype.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Subtype.val (H.prop' s t ht)
  }⟩

private theorem trivial_piOne (x : X) : Subsingleton (FundamentalGroup X x) := by
  have := subsingleton_homotopyGroup x 1 Nat.one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).symm.injective.subsingleton

/-- Every biconnected space has finite fundamental groups. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := trivial_piOne x; infer_instance⟩

/-- Every biconnected space has abelian fundamental groups. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (trivial_piOne x).elim _ _⟩

/-- Every biconnected space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroup : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (trivial_piOne x).elim _ _⟩

/-- Every biconnected space is aspherical. -/
theorem aspherical : AsphericalSpace X :=
  ⟨fun x n hn ↦ subsingleton_homotopyGroup x n (by omega)⟩

/-- The entire biconnected space may be used as a neighbourhood for contracting loops. -/
theorem semiSimple : LocalHomotopy.SemiSimple X := by
  have : FiniteFundamentalGroupSpace X := finiteFundamentalGroup
  have : TorsionFreeFundamentalGroupSpace X := torsionFreeFundamentalGroup
  exact LocalHomotopy.semiSimple_of_finite_torsionFree

section Homology

open CategoryTheory AlgebraicTopology Convexity

universe u

variable {Y : Type u} [TopologicalSpace Y]

private noncomputable def simplexEquiv (y : Y) (D : Type*) [TopologicalSpace D]
    [PathConnectedSpace D] :
    C(D, pathComponent y ⊕ ((pathComponent y)ᶜ : Set Y)) ≃ C(D, Y) := by
  classical
  let e := Equiv.Set.sumCompl (pathComponent y)
  have he : Continuous e := continuous_subtypeVal.sumElim continuous_subtypeVal
  refine Equiv.ofBijective (fun f ↦ (⟨e, he⟩ : C(_, Y)).comp f) ⟨?_, ?_⟩
  · intro f g h
    exact ContinuousMap.ext fun t ↦ e.injective (DFunLike.congr_fun h t)
  · intro f
    by_cases h : ∃ t, f t ∈ pathComponent y
    · obtain ⟨s, hs⟩ := h
      have hm (t : D) : f t ∈ pathComponent y :=
        ((PathConnectedSpace.joined s t).map f.continuous).mem_pathComponent hs
      exact ⟨⟨fun t ↦ Sum.inl ⟨f t, hm t⟩,
        continuous_inl.comp (f.continuous.subtype_mk hm)⟩, rfl⟩
    · push Not at h
      have hm (t : D) : f t ∈ (pathComponent y)ᶜ := h t
      exact ⟨⟨fun t ↦ Sum.inr ⟨f t, hm t⟩,
        continuous_inr.comp (f.continuous.subtype_mk hm)⟩, rfl⟩

private noncomputable def singularIso (y : Y) :
    TopCat.toSSet.obj (TopCat.of (pathComponent y ⊕ ((pathComponent y)ᶜ : Set Y))) ≅
      TopCat.toSSet.obj (TopCat.of Y) :=
  NatIso.ofComponents (fun n ↦ Equiv.toIso
    (((TopCat.of _).toSSetObjEquiv n).trans
      ((simplexEquiv y (StdSimplex ℝ (Fin (n.unop.len + 1)))).trans
        ((TopCat.of Y).toSSetObjEquiv n).symm))) (by intros; rfl)

private noncomputable def sumIso (y : Y) (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R (pathComponent y ⊕ ((pathComponent y)ᶜ : Set Y)) n ≅
      SingularHomology R Y n :=
  HomologicalComplex.homologyMapIso
    (((SSet.chainComplexFunctor (ModuleCat.{u} R)).obj
      (ModuleCat.of R (ULift.{u} R))).mapIso (singularIso y)) n

/-- Positive singular homology of biconnected spaces vanishes over any commutative ring. -/
theorem subsingleton_singularHomology (R : Type) [CommRing R] {n : ℕ} (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  by_cases ht : TotallyPathDisconnectedSpace X
  · exact TotallyPathDisconnectedSpace.singularHomology_subsingleton R (by omega)
  rw [totallyPathDisconnectedSpace_iff] at ht
  push Not at ht
  obtain ⟨x, y, hxy, he⟩ := ht
  have : ContractibleSpace (pathComponent x) := contractible_subspace isPathConnected_pathComponent
  have : TotallyDisconnectedSpace ((pathComponent x)ᶜ : Set X) := by
    apply totallyDisconnectedSpace_subtype_iff.mpr
    intro s hs hc
    have hd : Disjoint (pathComponent x) s := disjoint_left.mpr fun _ ha hb ↦ hs hb ha
    exact (subsingleton_or_subsingleton isPathConnected_pathComponent.isConnected.isPreconnected
      hc hd).resolve_left fun h ↦ he (h (mem_pathComponent_self x) hxy)
  have : Subsingleton (SingularHomology R (pathComponent x) n) :=
    contractible_singularHomology_subsingleton R hn
  have : Subsingleton (SingularHomology R ((pathComponent x)ᶜ : Set X) n) :=
    totallyDisconnected_singularHomology_subsingleton R hn
  let e := (CWComplexes.sumHomologyEquiv R _ _ n).trans (sumIso x R n).toLinearEquiv
  exact e.symm.injective.subsingleton

/-- Every biconnected space has trivial first homology. -/
theorem trivialFirstHomology : TrivialFirstHomologySpace X :=
  ⟨subsingleton_singularHomology ℤ le_rfl⟩

/-- All integral homology groups of a biconnected space are torsion-free. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  cases n with
  | zero =>
    let e := singularHomologyZeroEquivFinsupp ℤ X
    apply e.injective
    have h : k • e x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [map_zero]
    ext i
    simpa [hk] using congrArg (fun v : ZerothHomotopy X →₀ ℤ ↦ v i) h
  | succ n =>
    have := subsingleton_singularHomology (X := X) ℤ (n := n + 1) (by omega)
    exact Subsingleton.elim _ _

/-- A nonempty biconnected space cannot have vanishing Euler characteristic. -/
theorem not_eulerCharacteristicZero [Nonempty X] : ¬EulerCharacteristicZeroSpace X := by
  rintro ⟨N, hv, hf, he⟩
  have : Finite (ZerothHomotopy X) := by
    have := hf 0
    exact (Module.finite_finsupp_self_iff.mp
      (Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X))).resolve_left
        (not_subsingleton ℚ)
  have hpos : 0 < Module.finrank ℚ (SingularHomology ℚ X 0) := by
    let := Fintype.ofFinite (ZerothHomotopy X)
    rw [(singularHomologyZeroEquivFinsupp ℚ X).finrank_eq, Module.finrank_finsupp_self]
    exact Fintype.card_pos
  rw [Finset.sum_eq_single 0] at he
  · simp only [pow_zero, one_mul, Int.natCast_eq_zero] at he
    exact hpos.ne' he
  · intro n _ hn
    have := subsingleton_singularHomology (X := X) ℚ (n := n) (by omega)
    simp [Module.finrank_zero_of_subsingleton]
  · intro hn
    have := hv 0 (le_of_not_gt (mt Finset.mem_range.mpr hn))
    simp [Module.finrank_zero_of_subsingleton]

end Homology

end BiconnectedSpace

end TopologyByExample
