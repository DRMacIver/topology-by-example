/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import all TopologyByExample.OpenProblems.Resolved.ProjectiveRefinements
import TopologyByExample.Theorems.PolishSpacesPseudoArcValues
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.CocountableRefinement

/-!
# Projective fibres and large powers of the pseudo-arc

The fixed-point equations in any finite set of coordinates can be solved
using the fixed-point property of the countable power. Compactness gives a
simultaneous solution. Taking the product with the projective plane adds
a homeomorphism of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PowerFixedPoints

open ProjectiveRefinements PolishSpaces HomeoGroups

attribute [local instance] RealProjectivePlane.t2Space RealProjectivePlane.metrizableSpace
  RealProjectivePlane.pathPreconnectedSpace RealProjectivePlane.compactSpace
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous

/-- Each factor admits interchanges, but the projective fibres are invariant as a family. -/
public theorem op11537 : FrontierMined.HomeomorphismObstructionRowMUA11537 := by
  have : StronglyTwoHomogeneousSpace (X false) := two
  have : BihomogeneousSpace (X false) := stronglyTwoHomogeneous_bihomogeneous
  have := realProjectivePlane_bihomogeneous
  have : HomeomorphismFixedPointProperty (X false) := fixedPointProperty_hfpp
  refine ⟨X false × P, inferInstance, inferInstance, prod_bihomogeneous, ?_, hfpp,
    inferInstance, fun h ↦ noncompact (compactSpace_prod_iff.mp h).1, inferInstance⟩
  intro h
  obtain ⟨a, b, hab⟩ := exists_pair_ne (X false)
  obtain ⟨p, q, hpq⟩ := exists_pair_ne P
  obtain ⟨e, he, he'⟩ := h.out (a, p) (a, q) (a, p) (b, p) (by simp [hpq]) (by simp [hab])
  exact hab (by simpa only [he, he'] using fiber e a p q)

private noncomputable def identify : X true ≃ₜ CocountableRefinement P where
  toFun x := ⟨x.val⟩
  invFun x := ⟨x.val⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by
    rw [continuous_def]
    intro U hu x hx
    obtain ⟨V, hv, S, hs, hx', ht⟩ := hu _ hx
    exact ⟨V, S, hv, ⟨hs, by simp⟩, hx', fun _ hy ↦ ht _ hy⟩
  continuous_invFun := by
    rw [continuous_def]
    intro U hu x hx
    obtain ⟨V, S, hv, hs, hx', ht⟩ := hu _ hx
    exact ⟨V, hv, S, hs.1, hx', fun _ hy ↦ ht _ hy⟩

/-- The cocountable refinement retains homogeneity and the fixed-point property. -/
public theorem op11051 : FrontierMined.Curated100Frontier11051 :=
  ⟨X true, inferInstance, inferInstance, inferInstance, fun h ↦
    CocountableRefinement.not_countablyMetacompactSpace
      ((Homeomorph.countablyMetacompactSpace_iff identify).mp h)⟩

private noncomputable abbrev A := PseudoArcConstruction.Space

/-- Every power of the pseudo-arc has the fixed-point property. -/
public theorem power_fixed (J : Type) : FixedPointProperty (J → PseudoArcConstruction.Space) := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  let C (S : Finset J) := {x | ∀ i ∈ S, f x i = x i}
  have hc (S : Finset J) : IsClosed (C S) := by
    simp only [C, ofPred_forall]
    exact isClosed_biInter fun i _ ↦ isClosed_eq ((continuous_apply i).comp hf) (continuous_apply i)
  have hn (S : Finset J) : (C S).Nonempty := by
    let d := Classical.choice (inferInstance : Nonempty A)
    let e : S ↪ ℕ := (S.equivFin.toEmbedding).trans Fin.valEmbedding
    let r (x : ℕ → A) (j : J) := if h : j ∈ S then x (e ⟨j, h⟩) else d
    let s (x : J → A) (n : ℕ) :=
      if h : ∃ i : S, e i = n then x h.choose.val else d
    have hr : Continuous r := continuous_pi fun j ↦ by
      unfold r
      split <;> first | exact continuous_const | exact continuous_apply _
    have hs : Continuous s := continuous_pi fun j ↦ by
      unfold s
      split <;> first | exact continuous_const | exact continuous_apply _
    obtain ⟨x, hx⟩ := PseudoArcConstruction.countablePower_fixedPointProperty.out
      (s ∘ f ∘ r) (hs.comp (hf.comp hr))
    refine ⟨r x, fun j hj ↦ ?_⟩
    let i : S := ⟨j, hj⟩
    have h : ∃ k, e k = e i := ⟨i, rfl⟩
    have he : h.choose = i := e.injective h.choose_spec
    have ht := congrFun hx (e i)
    simp only [Function.comp_apply, s, dite_eq_left h, he] at ht
    simpa only [r, dite_eq_left hj] using ht
  have hd : Directed (· ⊇ ·) C := fun S T ↦
    ⟨S ∪ T, fun _ hx i hi ↦ hx i (Finset.mem_union_left T hi),
      fun _ hx i hi ↦ hx i (Finset.mem_union_right S hi)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed C hd hn
    (fun S ↦ (hc S).isCompact) hc
  exact ⟨x, funext fun i ↦ (mem_iInter.mp hx {i}) i (Finset.mem_singleton_self i)⟩

private noncomputable abbrev Big := Set ℝ → A

private instance : HomogeneousSpace Big where
  out x y := by
    choose e he using fun i ↦ pseudoArc_homogeneous.out (x i) (y i)
    exact ⟨Homeomorph.piCongrRight e, funext he⟩

private instance : TotallyPathDisconnectedSpace Big where
  eq_of_joined _ _ h := funext fun i ↦
    PseudoArcConstruction.totallyPathDisconnectedSpace.eq_of_joined
      _ _ (h.map (continuous_apply i))

private theorem big_card : ¬#Big ≤ 2 ^ 𝔠 := by
  have h : 2 ≤ #A := two_le_iff.mpr (exists_pair_ne A)
  unfold Big
  rw [mk_arrow, lift_id, lift_id, mk_set, mk_real]
  exact (lt_of_lt_of_le (Cardinal.cantor _) (power_le_power_right h)).not_ge

private theorem big_weight : ¬WeightAtMostContinuum Big :=
  fun _ ↦ big_card CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

/-- The homogeneous compact power exceeds weight continuum. -/
public theorem op10990 : FrontierMined.Curated100Frontier10990 :=
  ⟨Big, inferInstance, power_fixed _, inferInstance, big_weight⟩

/-- The same power has more than two to the continuum points. -/
public theorem op11027 : FrontierMined.Curated100Frontier11027 :=
  ⟨Big, inferInstance, power_fixed _, inferInstance, big_card⟩

/-- A nonmetrizable compact homogeneous space with fixed points and infinite order. -/
public theorem op11523 : FrontierMined.HomeomorphismObstructionRowMUA11523 := by
  have : FixedPointProperty Big := power_fixed _
  have : HomeomorphismFixedPointProperty Big := fixedPointProperty_hfpp
  refine ⟨Big × P, inferInstance, inferInstance, ?_, prod_homogeneous, hfpp, inferInstance, ?_⟩
  · intro h
    exact realProjectivePlane_not_torsion (prod_torsion_reflects (X := Big) (Y := P)).2
  · intro h
    have : MetrizableSpace Big := (metrizableSpace_prod_iff.mp h).1
    exact big_weight CompactHausdorff.secondCountable_weightAtMostContinuum

end TopologyByExample.OpenProblems.Resolved.PowerFixedPoints
