/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.Periods
public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.LocalLoops
public import TopologyByExample.OpenProblems.Solutions.CWFirstHomology.RationalBridge
public import TopologyByExample.Slices.FiniteT0.Homology

/-!
# First homology of compact CW complexes with the fixed-point property

An integer character of the fundamental group defines an integer period by
closing paths up at the basepoint. The path intersection condition forces
all these characters to vanish. For a compact connected CW complex, finite
generation then makes the abelianization finite. The degree-one Hurewicz
theorem identifies this group with integral first homology.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.CWFirstHomology

universe u

variable {X : Type u} [TopologicalSpace X]

open CWComplexes Path.Homotopic

private theorem finite_of_characters {G : Type*} [CommGroup G] [Group.FG G]
    (h : ∀ f : G →* Multiplicative ℤ, ∀ a : G, f a = 1) : Finite G := by
  obtain ⟨ι, j, _, _, p, hp, e, ⟨E⟩⟩ := CommGroup.equiv_free_prod_prod_multiplicative_zmod G
  have hj : IsEmpty j := by
    refine ⟨fun i ↦ ?_⟩
    let f := (Pi.evalMonoidHom (fun _ : j ↦ Multiplicative ℤ) i).comp
      ((MonoidHom.fst _ _).comp E.toMonoidHom)
    obtain ⟨a, ha⟩ := E.surjective (fun _ ↦ Multiplicative.ofAdd 1, 1)
    have he : (E a).1 i = 1 := h f a
    rw [ha] at he
    exact one_ne_zero (congrArg Multiplicative.toAdd he : (1 : ℤ) = 0)
  have (i : ι) : NeZero (p i ^ e i) := ⟨pow_ne_zero _ (hp i).ne_zero⟩
  exact Finite.of_injective _ E.injective

private def closePath (x : X) (p : ∀ y : X, Path.Homotopic.Quotient x y)
    {a b : X} (q : Path.Homotopic.Quotient a b) : FundamentalGroup X x :=
  FundamentalGroup.fromPath (((p a).trans q).trans (p b).symm)

private theorem closePath_trans (x : X) (p : ∀ y : X, Path.Homotopic.Quotient x y)
    {a b d : X} (q : Path.Homotopic.Quotient a b) (r : Path.Homotopic.Quotient b d) :
    closePath x p (q.trans r) = closePath x p r * closePath x p q := by
  change FundamentalGroup.fromPath _ = FundamentalGroup.fromPath
    ((((p a).trans q).trans (p b).symm).trans (((p b).trans r).trans (p d).symm))
  have h : (p b).symm.trans ((p b).trans (r.trans (p d).symm)) = r.trans (p d).symm := by
    rw [← Quotient.trans_assoc, Quotient.symm_trans, Quotient.refl_trans]
  simp only [Quotient.trans_assoc, h]

/-- The path intersection condition kills every integer character of the
fundamental group of a compact connected CW complex. -/
theorem character_trivial [h : CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X]
    (hX : PathOverlap X) (x : X) (f : FundamentalGroup X x →* Multiplicative ℤ)
    (a : FundamentalGroup X x) : f a = 1 := by
  classical
  let : Nonempty X := ⟨x⟩
  let := h.t2
  let : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  let : LocallyPathConnectedSpace X := cw_locallyPathConnected
  let p : ∀ y : X, Path.Homotopic.Quotient x y :=
    fun y ↦ if he : y = x then he ▸ Path.Homotopic.Quotient.refl x
      else .mk (PathConnectedSpace.somePath x y)
  have hp : p x = .refl x := by simp [p]
  let c : Period X := {
    val := fun q ↦ (f (closePath x p q)).toAdd
    trans := by
      intro u v w q r
      rw [closePath_trans, map_mul, mul_comm]
      rfl }
  obtain ⟨k, hk⟩ := c.exact_of_small_loops hX small_loops
  suffices ht : ∀ q : Path.Homotopic.Quotient x x, c.val q = 0 by
    have he : closePath x p a.toPath = a := by
      unfold closePath
      rw [hp, Quotient.refl_trans]
      change FundamentalGroup.fromPath (a.toPath.trans (.refl x)) = a
      rw [Quotient.trans_refl]
    have hz : (f (closePath x p a.toPath)).toAdd = 0 := ht _
    rw [he] at hz
    exact congrArg Multiplicative.ofAdd hz
  intro q
  induction q using Path.Homotopic.Quotient.ind with
  | mk γ => exact (hk γ (fun _ ↦ trivial)).trans (sub_self _)

variable [CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X]

/-- A compact connected CW complex satisfying the path intersection condition
has finite first integral homology. -/
theorem finite_firstHomology [Nonempty X] (hX : PathOverlap X) :
    Finite (SingularHomology ℤ X 1) := by
  let : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  let x := Classical.arbitrary X
  have := cw_compact_finitelyGeneratedFundamentalGroup.out x
  have : Group.FG (Group.Abelianization (FundamentalGroup X x)) :=
    Group.fg_of_surjective (Group.Abelianization.surjective_of _)
  have : Finite (Group.Abelianization (FundamentalGroup X x)) := by
    apply finite_of_characters
    intro f a
    obtain ⟨b, rfl⟩ := Group.Abelianization.surjective_of _ a
    exact character_trivial hX x (f.comp Group.Abelianization.of) b
  exact Finite.of_surjective _ (Multiplicative.toAdd.surjective.comp (hurewiczH1 x).surjective)

omit [PreconnectedSpace X] in
/-- A compact CW complex with the fixed-point property satisfies the path
intersection condition. -/
theorem pathOverlap_of_fixedPointProperty [FixedPointProperty X] : PathOverlap X := by
  let : T2Space X := CWComplexSpace.t2
  let : LocallyPathConnectedSpace X := cw_locallyPathConnected
  intro U V hU hV hc x y p q
  exact joinedIn_inter_of_cover hU hV hc p q

/-- A compact connected CW complex with the fixed-point property has finite
first integral homology. -/
theorem finite_firstHomology_of_fixedPointProperty [FixedPointProperty X] :
    Finite (SingularHomology ℤ X 1) := by
  obtain ⟨x, _⟩ := FixedPointProperty.out (id : X → X) continuous_id
  have : Nonempty X := ⟨x⟩
  exact finite_firstHomology pathOverlap_of_fixedPointProperty

/-- An infinite first integral homology group forces a circle retract. -/
theorem circle_retract_of_infinite_firstHomology [Infinite (SingularHomology ℤ X 1)] :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  have : Nonempty X := by
    by_contra! h
    have : Subsingleton (SingularHomology ℤ X 1) := isEmpty_singularHomology_subsingleton ℤ 1
    exact _root_.not_finite (SingularHomology ℤ X 1)
  let : T2Space X := CWComplexSpace.t2
  let : LocallyPathConnectedSpace X := cw_locallyPathConnected
  by_contra h
  apply Infinite.not_finite (α := (SingularHomology ℤ X 1))
  apply finite_firstHomology
  intro U V hU hV hUV x y p q
  exact by_contra fun hn ↦ h (circle_retract_of_not_joinedIn_inter hU hV hUV p q hn)

/-- Borsuk's circle-retraction obstruction for compact connected CW complexes.
Nonzero first rational homology gives a circle retract. -/
theorem circle_retract_of_nontrivial_rationalH1 [Nontrivial (SingularHomology ℚ X 1)] :
    ∃ (i : C(Circle, X)) (r : C(X, Circle)), ∀ z, r (i z) = z := by
  have : Infinite (SingularHomology ℤ X 1) :=
    ⟨fun h ↦ not_subsingleton (SingularHomology ℚ X 1) (rational_subsingleton_of_finite 1)⟩
  exact circle_retract_of_infinite_firstHomology

/-- Positive first Betti number obstructs the fixed-point property. -/
theorem not_fixedPointProperty_of_nontrivial_rationalH1
    [Nontrivial (SingularHomology ℚ X 1)] : ¬FixedPointProperty X := by
  intro h
  have := finite_firstHomology_of_fixedPointProperty (X := X)
  exact not_subsingleton (SingularHomology ℚ X 1) (rational_subsingleton_of_finite (X := X) 1)

/-- Under the fixed-point property, torsion-free homology forces trivial first homology. -/
theorem trivial_firstHomology [h : TorsionFreeHomologySpace X] [FixedPointProperty X] :
    TrivialFirstHomologySpace X := by
  have := finite_firstHomology_of_fixedPointProperty (X := X)
  have hz (c : SingularHomology ℤ X 1) : c = 0 :=
    h.out 1 c _ (addOrderOf_pos c).ne' (addOrderOf_nsmul_eq_zero c)
  exact ⟨⟨fun a b ↦ (hz a).trans (hz b).symm⟩⟩

/-- Under the fixed-point property, an abelian fundamental group must be finite. -/
theorem finite_fundamentalGroup [AbelianFundamentalGroupSpace X] [FixedPointProperty X] :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have : Nonempty X := ⟨x⟩
  let : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  have := finite_firstHomology_of_fixedPointProperty (X := X)
  exact Finite.of_injective _ (Multiplicative.toAdd.injective.comp
    (abelianFundamentalGroupMulEquivH1 x).injective)

omit [PreconnectedSpace X] in
/-- Rational acyclicity likewise forces an abelian fundamental group to be finite. -/
theorem finite_fundamentalGroup_of_rationallyAcyclic
    [AbelianFundamentalGroupSpace X] [RationallyAcyclicSpace X] :
    FiniteFundamentalGroupSpace X := by
  have := cw_compact_finitelyGeneratedFundamentalGroup (X := X)
  exact FiniteT0.finiteFundamentalGroup_of_rationallyAcyclic_of_abelian_of_fg

end TopologyByExample.CWFirstHomology
