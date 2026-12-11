/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity
public import TopologyByExample.Slices.FiniteT0.Aspherical.BouquetRank
public import TopologyByExample.Slices.FiniteT0.Euler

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
  letI := MulAction.compHom DY.TotalSpace e.toMonoidHom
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
