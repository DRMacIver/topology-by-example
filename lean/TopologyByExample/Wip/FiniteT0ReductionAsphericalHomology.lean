/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity
public import TopologyByExample.Slices.FiniteT0.Aspherical.BouquetRank
public import TopologyByExample.Slices.FiniteT0.Euler
public import TopologyByExample.Slices.FiniteT0.Homology

/-!
# Homology obstruction from another aspherical model

Path-connected aspherical spaces with regular simply connected covers and isomorphic
fundamental groups have isomorphic homology. In particular, a nonzero homology group of
one space that vanishes for a known aspherical model obstructs asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.Limits Topology

namespace TopologyByExample

/-- Torsion in first homology of a path-connected space with torsion-free
fundamental group witnesses that the group is nonabelian. -/
theorem not_abelianFundamentalGroupSpace_of_homologyOne_torsion
    {X : Type*} [TopologicalSpace X] [PathConnectedSpace X]
    [hTF : TorsionFreeFundamentalGroupSpace X] (x : X)
    (a : SingularHomology ℤ X 1) (ha : a ≠ 0) {n : ℕ} (hn : n ≠ 0)
    (hz : n • a = 0) : ¬ AbelianFundamentalGroupSpace X := by
  intro hAb
  let : CommGroup (FundamentalGroup X x) := { mul_comm := hAb.out x }
  let lift : Group.Abelianization (FundamentalGroup X x) →* FundamentalGroup X x :=
    Group.Abelianization.lift (MonoidHom.id _)
  have hinj : Function.Injective (Group.Abelianization.of :
      FundamentalGroup X x →* Group.Abelianization (FundamentalGroup X x)) :=
    Function.LeftInverse.injective (g := lift) (by intro; simp [lift])
  let e := (MulEquiv.ofBijective Group.Abelianization.of
    ⟨hinj, Group.Abelianization.surjective_of _⟩).trans (hurewiczH1 x)
  let g := e.symm (Multiplicative.ofAdd a)
  have hg : g ^ n = 1 := by
    rw [← map_pow]
    exact (show (Multiplicative.ofAdd a) ^ n = 1 from hz) ▸ map_one e.symm
  have hg₁ := hTF.out x g n hn hg
  have hh : Multiplicative.ofAdd a = 1 := e.symm.injective (hg₁.trans (map_one e.symm).symm)
  exact ha (congrArg Multiplicative.toAdd hh)

assert_standard_axioms not_abelianFundamentalGroupSpace_of_homologyOne_torsion

/-- Reindexing the deck action by a group isomorphism keeps a quotient covering map. -/
theorem isQuotientCoveringMap_comp_mulEquiv {E X G H : Type*}
    [TopologicalSpace E] [TopologicalSpace X] [Group G] [Group H] [MulAction H E]
    {p : E → X} (hp : IsQuotientCoveringMap p H) (e : G ≃* H) :
    letI := MulAction.compHom E e.toMonoidHom
    IsQuotientCoveringMap p G := by
  let _ := MulAction.compHom E e.toMonoidHom
  refine
    { toIsQuotientMap := hp.toIsQuotientMap
      continuous_const_smul := fun g ↦ hp.continuous_const_smul (e g)
      apply_eq_iff_mem_orbit := ?_
      disjoint := ?_ }
  · intro e₁ e₂
    rw [hp.apply_eq_iff_mem_orbit]
    constructor
    · rintro ⟨h, hh⟩
      exact ⟨e.symm h, by simpa [MulAction.compHom_smul_def] using hh⟩
    · rintro ⟨g, hg⟩
      exact ⟨e g, hg⟩
  · intro z
    obtain ⟨U, hU, hd⟩ := hp.disjoint z
    refine ⟨U, hU, fun g hg ↦ e.injective ?_⟩
    simpa using hd (e g) hg

/-- Aspherical spaces with regular universal covers and isomorphic fundamental groups have
isomorphic singular homology. -/
def singularHomologyIsoOfAsphericalOfFundamentalGroupMulEquiv
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [AsphericalSpace X] [AsphericalSpace Y]
    {x : X} {y : Y} (DX : FinitePoset.RegularUniversalCover x)
    (DY : FinitePoset.RegularUniversalCover y)
    (e : FundamentalGroup X x ≃* FundamentalGroup Y y)
    (R : Type) [CommRing R] [IsNoetherianRing R] (n : ℕ) :
    SingularHomology R X n ≅ SingularHomology R Y n := by
  let _ := DX.simplyConnectedSpace
  let _ := DY.simplyConnectedSpace
  have hx k := singularHomology_isZero_succ_of_simplyConnected_aspherical DX.asphericalSpace R k
  have hy k := singularHomology_isZero_succ_of_simplyConnected_aspherical DY.asphericalSpace R k
  letI : MulAction (FundamentalGroup X x) DY.TotalSpace :=
    MulAction.compHom DY.TotalSpace e.toMonoidHom
  exact singularHomologyIsoGroupHomologyOfAcyclicRegularCover DX.isQuotientCoveringMap R hx n ≪≫
    (singularHomologyIsoGroupHomologyOfAcyclicRegularCover
      (isQuotientCoveringMap_comp_mulEquiv DY.isQuotientCoveringMap e) R hy n).symm

/-- Nonzero homology in a degree where an aspherical model's homology vanishes obstructs
asphericity. -/
theorem not_asphericalSpace_of_homology_disagrees
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [AsphericalSpace Y]
    {x : X} {y : Y} (DX : FinitePoset.RegularUniversalCover x)
    (DY : FinitePoset.RegularUniversalCover y)
    (e : FundamentalGroup X x ≃* FundamentalGroup Y y)
    {R : Type} [CommRing R] [IsNoetherianRing R]
    {n : ℕ} (hX : ¬ IsZero (SingularHomology R X n))
    (hY : IsZero (SingularHomology R Y n)) : ¬ AsphericalSpace X := by
  intro h
  let _ := h
  exact hX (hY.of_iso (singularHomologyIsoOfAsphericalOfFundamentalGroupMulEquiv DX DY e R n))

/-- Second integral homology of an aspherical finite space is a quotient of the second
homology of any space with a regular universal cover and the same fundamental group. -/
theorem exists_epi_secondHomology_of_aspherical_of_fundamentalGroupMulEquiv
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [AsphericalSpace X]
    {x : X} {y : Y} (DX : FinitePoset.RegularUniversalCover x)
    (DY : FinitePoset.RegularUniversalCover y)
    (e : FundamentalGroup X x ≃* FundamentalGroup Y y) :
    ∃ f : SingularHomology ℤ Y 2 ⟶ SingularHomology ℤ X 2, Epi f := by
  let _ := DX.simplyConnectedSpace
  let _ := DY.simplyConnectedSpace
  let _ : MulAction (FundamentalGroup X x) DY.TotalSpace :=
    MulAction.compHom DY.TotalSpace e.toMonoidHom
  let hq := isQuotientCoveringMap_comp_mulEquiv DY.isQuotientCoveringMap e
  let _ := DX.isQuotientCoveringMap.toContinuousConstSMul
  let _ := hq.toContinuousConstSMul
  have hx n := singularHomology_isZero_succ_of_simplyConnected_aspherical DX.asphericalSpace ℤ n
  have hy : IsZero (SingularHomology ℤ DY.TotalSpace 1) :=
    ModuleCat.isZero_iff_subsingleton.2
      (simplyConnected_trivialFirstHomology (X := DY.TotalSpace)).out
  let P := deckResolution DX.isQuotientCoveringMap ℤ hx
  let iso := singularHomologyIsoCoinvariantsOfCover DX.isQuotientCoveringMap ℤ hx P 2
  obtain ⟨f, hf⟩ := exists_epi_secondHomologyCoinvariantsOfCover hq ℤ hy P
  exact ⟨f ≫ iso.inv, inferInstance⟩

assert_standard_axioms exists_epi_secondHomology_of_aspherical_of_fundamentalGroupMulEquiv

/-- In a two-dimensional cellular chain complex with one vertex, the first and second
homology are the quotient by the range and the kernel of the second boundary map. This
identity computes the kernel dimension from the cell counts and the quotient dimension. -/
theorem finrank_ker_add_finrank_eq_of_presentationDifferential
    {k U V : Type*} [Field k] [AddCommGroup U] [AddCommGroup V]
    [Module k U] [Module k V] [Module.Finite k U] [Module.Finite k V]
    (d : U →ₗ[k] V) :
    Module.finrank k d.ker + Module.finrank k V =
      Module.finrank k U + Module.finrank k (V ⧸ d.range) := by
  have hU := d.finrank_range_add_finrank_ker
  have hV := d.range.finrank_quotient_add_finrank
  omega

/-- A quotient of the second cycles has dimension at most the bound from a presentation
differential. The inequality uses addition to keep the cell-count formula in natural numbers. -/
theorem finrank_add_finrank_le_of_presentationDifferential
    {k U V H : Type*} [Field k] [AddCommGroup U] [AddCommGroup V] [AddCommGroup H]
    [Module k U] [Module k V] [Module k H] [Module.Finite k U] [Module.Finite k V]
    (d : U →ₗ[k] V) (f : d.ker →ₗ[k] H) (hf : Function.Surjective f) :
    Module.finrank k H + Module.finrank k V ≤
      Module.finrank k U + Module.finrank k (V ⧸ d.range) := by
  rw [← finrank_ker_add_finrank_eq_of_presentationDifferential d]
  exact Nat.add_le_add_right (LinearMap.finrank_le_finrank_of_surjective hf) _

assert_standard_axioms finrank_add_finrank_le_of_presentationDifferential

/-- Nonzero second homology obstructs asphericity when another space with the same fundamental
group has zero second homology. The comparison space need not be aspherical. -/
theorem not_asphericalSpace_of_secondHomology_ne_zero
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {x : X} {y : Y} (DX : FinitePoset.RegularUniversalCover x)
    (DY : FinitePoset.RegularUniversalCover y)
    (e : FundamentalGroup X x ≃* FundamentalGroup Y y)
    (hX : ¬ IsZero (SingularHomology ℤ X 2))
    (hY : IsZero (SingularHomology ℤ Y 2)) : ¬ AsphericalSpace X := by
  intro h
  have := h
  obtain ⟨f, hf⟩ := exists_epi_secondHomology_of_aspherical_of_fundamentalGroupMulEquiv DX DY e
  exact hX (hY.of_epi f)

assert_standard_axioms not_asphericalSpace_of_secondHomology_ne_zero

/-- Aspherical finite spaces with isomorphic fundamental groups have the same Euler number. -/
theorem eulerNumber_eq_of_aspherical_of_fundamentalGroupMulEquiv
    {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [Finite X] [Finite Y] [T0Space X] [T0Space Y] [AsphericalSpace X] [AsphericalSpace Y]
    {x : X} {y : Y} (DX : FinitePoset.RegularUniversalCover x)
    (DY : FinitePoset.RegularUniversalCover y)
    (e : FundamentalGroup X x ≃* FundamentalGroup Y y) :
    FiniteT0.eulerNumber X = FiniteT0.eulerNumber Y := by
  rw [← FiniteT0.ratEulerSum_eq_eulerNumber (le_max_left (Nat.card X) (Nat.card Y)),
    ← FiniteT0.ratEulerSum_eq_eulerNumber (le_max_right (Nat.card X) (Nat.card Y))]
  unfold FiniteT0.ratEulerSum
  apply Finset.sum_congr rfl
  intro n _
  let eH := singularHomologyIsoOfAsphericalOfFundamentalGroupMulEquiv DX DY e ℚ n
  rw [eH.toLinearEquiv.finrank_eq]

assert_standard_axioms singularHomologyIsoOfAsphericalOfFundamentalGroupMulEquiv
assert_standard_axioms eulerNumber_eq_of_aspherical_of_fundamentalGroupMulEquiv

end TopologyByExample
