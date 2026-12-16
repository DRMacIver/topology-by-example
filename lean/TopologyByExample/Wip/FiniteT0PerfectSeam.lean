/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Wip.FiniteT0FastLoopDetection
public import TopologyByExample.Wip.FiniteT0FastCylinderGlue
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionTorus
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Gluing perfect aspherical spaces along a circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.FinitePoset.PerfectWedge

open CWComplexes AsphericalUnion Wedge.IsOpenWedge Pi1Cert.Examples

variable {X : Type} [TopologicalSpace X] [PathConnectedSpace X]

theorem higher (h : (values false).Agrees X) : HigherHomology X 2 := by
  have ht := (h.trivialFirstHomology.mpr rfl).out
  constructor
  · intro hv
    apply Bool.false_ne_true
    apply h.rationallyAcyclic.mp
    refine ⟨inferInstance, fun n hn ↦ ?_⟩
    by_cases he : n = 1
    · subst n
      exact singularHomology_rat_subsingleton_of_int 1 ht
    exact hv n (by omega)
  · intro hv
    apply Bool.false_ne_true
    apply h.torsionFreeHomology.mp
    constructor
    rintro (_ | _ | n) x k hk hx
    · let e := pathConnectedSingularHomologyZeroEquiv ℤ (X := X)
      have hz := congrArg e hx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hz
      exact e.injective (((mul_eq_zero.mp hz).resolve_left (by exact_mod_cast hk)).trans
        (map_zero e).symm)
    · exact ht.elim x 0
    · exact hv _ (by omega) x k hk hx

theorem seam [PartialOrder X] [Topology.IsUpperSet X] [Finite X] [T0Space X] {U V : Set X}
    [PathConnectedSpace U] [PathConnectedSpace V]
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    (a : (values false).Agrees U) (b : (values false).Agrees V)
    (e : circle4Code.Space ≃ₜ ↥(U ∩ V)) (r : ↥(U ∩ V))
    (ha : Injective (FundamentalGroup.map (submap inter_subset_left) r))
    (hb : Injective (FundamentalGroup.map (submap inter_subset_right) r)) :
    (values false).Agrees X := by
  have := circle4_pathConnectedSpace
  have := pathConnectedSpace_of_homotopyEquiv e.symm.toHomotopyEquiv
  have := a.aspherical.mpr rfl
  have := b.aspherical.mpr rfl
  have : AsphericalSpace ↥(U ∩ V) :=
    (asphericalSpace_iff_of_homotopyEquiv e.toHomotopyEquiv).mp
      (asphericalSpace_of_heightAtMostOne (by decide +kernel))
  have asp := aspherical_of_overlap hu hv hc r ha hb
  have h1 : TrivialFirstHomologySpace X := by
    apply trivialFirstHomology_iff_loops.mpr
    intro M _ F
    exact TrivialOnLoops.union hu hv hc
      (trivialFirstHomology_iff_loops.mp (a.trivialFirstHomology.mpr rfl) M _)
      (trivialFirstHomology_iff_loops.mp (b.trivialFirstHomology.mpr rfl) M _)
  have h2 : HigherHomology X 2 := by
    apply (higher a).union hu hv hc
    intro R _ n hn
    obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
    have := CircleProduct.higher R m (by omega)
    exact (homotopyEquivSingularHomologyEquiv R e.symm.toHomotopyEquiv _).toEquiv.subsingleton
  have na : ¬ AbelianFundamentalGroupSpace X :=
    fun _ ↦ h2.not_torsionFree FiniteT0.torsionFreeHomologySpace_of_aspherical_abelian
  have ns : ¬ SimplyConnectedSpace X := fun _ ↦ na ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩
  have nf : ¬ FiniteFundamentalGroupSpace X := fun _ ↦
    ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true asp rfl,
    iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    iff_of_false (fun _ ↦ h2.not_rationallyAcyclic acyclic_rationallyAcyclic) Bool.false_ne_true,
    iff_of_false h2.not_rationallyAcyclic Bool.false_ne_true,
    iff_of_false h2.not_torsionFree Bool.false_ne_true, iff_of_true h1 rfl⟩

assert_standard_axioms seam

end TopologyByExample.FinitePoset.PerfectWedge
