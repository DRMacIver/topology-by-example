/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationHomology.Homology
public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import TopologyByExample.Slices.FiniteT0.BundlePart01

/-!
# Second homology obstructions from any presentation

The universal cover gives an aspherical space the homology of its fundamental
group. The presentation bound therefore obstructs asphericity even if nothing
is known about the homotopy type of the chosen presentation complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.Limits Function Module TopologyByExample.FinitePoset

namespace TopologyByExample.PresentationHomology

variable {X : Type} [TopologicalSpace X] {x : X} {I J G : Type} [Group G]
  (k : Type) [CommRing k] [IsNoetherianRing k] {a : I → G} {r : J → FreeGroup I}

section Cover

variable [AsphericalSpace X] (D : RegularUniversalCover x) (e : FundamentalGroup X x ≃* G)

/-- The deck-action comparison with untwisted group homology, with coefficients
written as the coefficient ring itself. -/
def coverIso (n : ℕ) : SingularHomology k X n ≅ groupHomology (Rep.trivial k G k) n := by
  let _ := D.simplyConnectedSpace
  let _ := MulAction.compHom D.TotalSpace e.symm.toMonoidHom
  have h := isQuotientCoveringMap_compMulEquiv D.isQuotientCoveringMap e.symm
  have hacyc i := singularHomology_isZero_succ_of_simplyConnected_aspherical D.asphericalSpace k i
  let c : Rep.trivial k G (ULift.{0} k) ≅ Rep.trivial k G k :=
    (Rep.trivialFunctor k G).mapIso (ULift.moduleEquiv : ULift.{0} k ≃ₗ[k] k).toModuleIso
  let A := Rep.trivial k G k
  exact singularHomologyIsoGroupHomologyOfAcyclicRegularCover h k hacyc n ≪≫
    groupHomologyIsoTor _ _ ≪≫ (((Rep.Tor k G n).mapIso c).app A) ≪≫
    (groupHomologyIsoTor _ _).symm

/-- For an aspherical space the exponent matrix presents the first homology. -/
def firstSpaceIso (h : Presents a r) :
    SingularHomology k X 1 ≅ ModuleCat.of k ((I →₀ k) ⧸ (exponentMap k r).range) :=
  coverIso k D e 1 ≪≫ firstIso k h

include D e

/-- The kernel of any presentation matrix surjects onto the second homology of
an aspherical space with this fundamental group. -/
theorem space_surjection (h : Presents a r) :
    ∃ f : (exponentMap k r).ker →ₗ[k] SingularHomology k X 2, Surjective f := by
  let j := (coverIso k D e 2).symm.toLinearEquiv
  exact ⟨j.toLinearMap.comp (second k h), j.surjective.comp (second_surjective k h)⟩

variable [Finite I] [Finite J] [IsDomain k]

/-- For an aspherical space, the second Betti number cannot exceed the first
plus the excess of relators over generators. -/
theorem betti_bound (h : Presents a r) :
    finrank k (SingularHomology k X 2) + Nat.card I ≤
      Nat.card J + finrank k (SingularHomology k X 1) := by
  rw [(coverIso k D e 2).toLinearEquiv.finrank_eq,
    (coverIso k D e 1).toLinearEquiv.finrank_eq]
  exact finrank_second_le k h

/-- The bound also counts generators of the torsion part over the integers. -/
theorem generators_bound [IsPrincipalIdealRing k] (h : Presents a r) :
    ∃ n, n + Nat.card I = Nat.card J + finrank k (SingularHomology k X 1) ∧
      ∃ f : (Fin n →₀ k) →ₗ[k] SingularHomology k X 2, Surjective f := by
  rw [(coverIso k D e 1).toLinearEquiv.finrank_eq]
  obtain ⟨n, hn, f, hf⟩ := exists_free_surjection k h
  let j := (coverIso k D e 2).symm.toLinearEquiv
  exact ⟨n, hn, j.toLinearMap.comp f, j.surjective.comp hf⟩

end Cover

section Finite

variable [Finite X] [T0Space X] [PathConnectedSpace X] [Finite I] [Finite J]
  (e : FundamentalGroup X x ≃* G) (h : Presents a r)

include e h

/-- A Betti number larger than the presentation bound rules out asphericity. -/
theorem not_aspherical_of_betti [IsDomain k]
    (hb : Nat.card J + finrank k (SingularHomology k X 1) <
      finrank k (SingularHomology k X 2) + Nat.card I) : ¬ AsphericalSpace X :=
  fun _ ↦ hb.not_ge (betti_bound k (regularUniversalCoverOfFiniteT0 x) e h)

/-- The integral generator obstruction, detecting torsion as well as free rank. -/
theorem not_aspherical_of_generators {n : ℕ}
    (hn : Nat.card J + finrank ℤ (SingularHomology ℤ X 1) ≤ n + Nat.card I)
    (hb : ∀ m ≤ n, ∀ f : (Fin m →₀ ℤ) →ₗ[ℤ] SingularHomology ℤ X 2, ¬ Surjective f) :
    ¬ AsphericalSpace X := by
  intro ha
  obtain ⟨m, hm, f, hf⟩ := generators_bound ℤ (regularUniversalCoverOfFiniteT0 x) e h
  exact hb m (by omega) f hf

/-- In the zero-bound case, any nonzero class in integral degree two suffices. -/
theorem not_aspherical_of_zero_bound
    (hn : Nat.card J + finrank ℤ (SingularHomology ℤ X 1) ≤ Nat.card I)
    (hb : ¬ IsZero (SingularHomology ℤ X 2)) : ¬ AsphericalSpace X := by
  refine not_aspherical_of_generators e h (n := 0) (by simpa using hn) ?_
  intro m hm f hf
  have : m = 0 := Nat.eq_zero_of_le_zero hm
  subst m
  apply hb
  exact ModuleCat.isZero_iff_subsingleton.2 hf.subsingleton

end Finite

end TopologyByExample.PresentationHomology
