/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSeam
public import TopologyByExample.Spaces.CWFreeCrossMV
public import TopologyByExample.Spaces.CWHigmanDoubleSymmetry
public import TopologyByExample.Spaces.HigmanAsphericalRealization
public import TopologyByExample.Theorems.CWTorsion
public import TopologyByExample.Theorems.SingularHomologyHurewicz

/-!
# A compact aspherical homology two-sphere with a free involution

Join two acyclic Higman orders by the double mapping cylinder of an injective circle
attachment and its composite with a half-turn. Both inclusions of the overlap induce
injections on fundamental groups, so the double is aspherical. Mayer–Vietoris shifts
the positive homology of the circle up one degree. McCord's comparison gives the same
homology and asphericity for the order complex.

Exchanging the two copies and turning the central circle through half a turn gives
an involution. Every point of the realisation has nonempty support in a chain, so
the induced homeomorphism has no fixed point.

The construction adapts the arguments in FiniteT0FastDoubleRows and FiniteT0FastRationalEuler.
The realisation uses McCord's comparison and the coordinate relabelling in PromotedCorePart01.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.CWHigmanDouble

open FinitePoset FiniteT0 CWComplexes CWManifolds
open FinitePoset.Pi1Cert.Examples FinitePoset.HigmanAspherical
open FinitePoset.HigmanAspherical.FreeSeam
open FinitePoset.SphereProduct (circleFrame)
open FinitePoset.DoubleCylinder

/-- Half-turn of the attaching circle. -/
def halfTurn : circle4Code.Space →o circle4Code.Space :=
  ⟨circleFrame.swap, fun _ _ h ↦ (circleFrame.order _ _).mpr h⟩

/-- The second copy receives the reversed pair of points at each level. -/
def other := attachment.comp halfTurn

/-- The central circle and the two ends. -/
abbrev Model := DoubleCylinder attachment other

local instance : PathConnectedSpace circle4Code.Space := circle4_pathConnectedSpace
local instance : PathConnectedSpace Model := connected _ _

local instance : T0Space Model := t0Space_of_isUpperSet
/-- Index the vertices of the order complex by a finite type. -/
local instance : Fintype Model := Fintype.ofFinite _

/-- Both circle maps induce injections, the second by precomposing with an isomorphism. -/
theorem modelAspherical : AsphericalSpace Model := by
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  let a := Classical.arbitrary circle4Code.Space
  let e : circle4Code.Space ≃o circle4Code.Space :=
    ⟨⟨circleFrame.swap, circleFrame.swap, circleFrame.twice, circleFrame.twice⟩,
      circleFrame.order _ _⟩
  let h := homeomorphOfOrderIso e
  let m := Homeomorph.fundamentalGroupMulEquiv h a
  refine aspherical _ _ a (attachment_injective a) ?_
  have eq (x : FundamentalGroup circle4Code.Space a) :
      FundamentalGroup.map (continuousMap other) a x =
        FundamentalGroup.map (continuousMap attachment) (h a) (m x) := by
    change _ = FundamentalGroup.map (continuousMap attachment) (h a)
      (FundamentalGroup.mapOfEq h.toContinuousMap
      (rfl : h.toContinuousMap a = h a) x)
    rw [FundamentalGroup.mapOfEq_apply]
    obtain ⟨q⟩ := x
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  intro x y he
  rw [eq, eq] at he
  exact m.injective (attachment_injective _ he)

open Module in
private theorem rational_euler {Y : Type} [TopologicalSpace Y] [Finite Y] [T0Space Y]
    (hq : RationallyAcyclicSpace Y) : eulerNumber Y = 1 := by
  have := hq.pathConnected
  rw [← ratEulerSum_card_eq_eulerNumber]
  obtain ⟨n, hn⟩ := Nat.exists_eq_add_of_le'
    (show 1 ≤ Nat.card Y from Nat.card_pos)
  rw [hn]
  unfold ratEulerSum
  rw [Finset.sum_range_succ']
  have h0 : finrank ℚ (SingularHomology ℚ Y 0) = 1 := by
    rw [(pathConnectedSingularHomologyZeroEquiv ℚ (X := Y)).finrank_eq, finrank_self]
  have hpos (m : ℕ) : finrank ℚ (SingularHomology ℚ Y (m + 1)) = 0 := by
    have := hq.vanish (m + 1) (by omega)
    exact finrank_zero_of_subsingleton
  simp [h0, hpos]

/-- The two acyclic pieces have Euler characteristic one and the circle has zero. -/
theorem modelEuler : eulerNumber Model = 2 := by
  have he : eulerNumber hopCode.Space = 1 :=
    rational_euler (acyclic_rationallyAcyclic (h := hop_acyclic))
  rw [DoubleCylinder.euler, he, Code.eulerNumber_space]
  decide +kernel

/-- The left open cylinder retracts onto the first Higman order. -/
theorem left_acyclic : AcyclicSpace (U attachment other) :=
  (acyclicSpace_iff_of_homotopyEquiv (first attachment other).equiv).mpr hop_acyclic

/-- The right open cylinder retracts onto the second Higman order. -/
theorem right_acyclic : AcyclicSpace (V attachment other) :=
  (acyclicSpace_iff_of_homotopyEquiv (second attachment other).equiv).mpr hop_acyclic

/-- The first homology of the union is a quotient of that of the pieces. -/
theorem modelFirst : TrivialFirstHomologySpace Model := by
  let e := homeomorphOfOrderIso (overlap attachment other)
  have := pathConnectedSpace_of_homotopyEquiv e.symm.toHomotopyEquiv
  have := left_acyclic.vanish 1 le_rfl
  have := right_acyclic.vanish 1 le_rfl
  exact ⟨(mayerVietorisOut_one_surjective_of_pathConnected_inter ℤ (open_left attachment other)
    (open_right attachment other) (cover attachment other)).subsingleton⟩

/-- The Mayer–Vietoris boundary identifies higher homology with that of the overlap. -/
def modelShift (n : ℕ) :
    SingularHomology ℤ Model (n + 2) ≃ₗ[ℤ] SingularHomology ℤ circle4Code.Space (n + 1) := by
  let e := homeomorphOfOrderIso (overlap attachment other)
  have := left_acyclic.vanish (n + 1) (by omega)
  have := right_acyclic.vanish (n + 1) (by omega)
  have := left_acyclic.vanish (n + 2) (by omega)
  have := right_acyclic.vanish (n + 2) (by omega)
  exact (CrossMV.shift (R := ℤ) (open_left attachment other) (open_right attachment other)
    (cover attachment other) (n + 1)).trans
    (homotopyEquivSingularHomologyEquiv ℤ e.symm.toHomotopyEquiv _)

/-- The geometric realisation of the chains of the double. -/
abbrev Space := McCord.Realization Model

/-- The weak comparison from the order complex to the upper-set space. -/
def comparison : WeakComparison Space (WithUpperSet Model) :=
  McCord.Realization.weakComparison

/-- The given topology on the double is the upper-set topology. -/
def upper : WeakComparison (WithUpperSet Model) Model :=
  WeakComparison.ofHomeomorph Topology.IsUpperSet.WithUpperSetHomeomorph

/-- Open simplices give a CW structure. -/
theorem cw : CWComplexSpace Space := McCord.Realization.cwComplexSpace

/-- The order complex is finite. -/
theorem compact : CompactSpace Space := McCord.compactSpace_realization

/-- Both cylinders meet along the four-point circle. -/
theorem pathConnected : PathConnectedSpace Space :=
  (comparison.pathConnectedSpace_iff.trans upper.pathConnectedSpace_iff).mpr inferInstance

/-- Higher homotopy groups agree with those of the aspherical finite space. -/
theorem asph : AsphericalSpace Space :=
  (comparison.asphericalSpace_iff.trans upper.asphericalSpace_iff).mpr modelAspherical

/-- Each open simplex needs only one representative. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  SphereGadgets.realization_hasFiniteIsotopyReps

/-- Points in an isotopy class belong to the same homeomorphism orbit. -/
theorem finitelyManyOrbits : FinitelyManyOrbitsSpace Space := reps.finitelyManyOrbits

/-- The first homology vanishes by the computation on the finite order. -/
theorem trivialFirst : TrivialFirstHomologySpace Space :=
  (comparison.trivialFirstHomologySpace_iff.trans upper.trivialFirstHomologySpace_iff).mpr
    modelFirst

/-- The central circle accounts for all homology in degrees at least two. -/
def shift (n : ℕ) :
    SingularHomology ℤ Space (n + 2) ≃ₗ[ℤ] SingularHomology ℤ circle4Code.Space (n + 1) :=
  (comparison.homologyEquiv ℤ _).trans ((upper.homologyEquiv ℤ _).trans (modelShift n))

/-- The second integral homology group is infinite cyclic. -/
def secondHomology : SingularHomology ℤ Space 2 ≃ₗ[ℤ] ℤ :=
  (shift 0).trans (CircleProduct.first ℤ)

/-- All homology in degrees at least three vanishes. -/
theorem higherHomology (n : ℕ) : Subsingleton (SingularHomology ℤ Space (n + 3)) :=
  have := CircleProduct.higher ℤ (n + 1) (by omega)
  (shift (n + 1)).toEquiv.subsingleton

/-- The only nonzero homology groups, in degrees zero and two, are free. -/
theorem homology : TorsionFreeHomologySpace Space := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  match n with
  | 0 => exact singularHomology_zero_torsionFree x k hk hx
  | 1 => exact trivialFirst.out.elim _ _
  | 2 =>
    apply secondHomology.injective
    have h := congrArg secondHomology hx
    rw [map_nsmul, map_zero, nsmul_eq_mul] at h
    exact ((mul_eq_zero.mp h).resolve_left (by exact_mod_cast hk)).trans
      (map_zero secondHomology).symm
  | n + 3 => exact (higherHomology n).elim _ _

/-- Rational acyclicity would give Euler characteristic one. -/
theorem notRational : ¬RationallyAcyclicSpace Space := by
  intro h
  have he := rational_euler
    ((comparison.rationallyAcyclicSpace_iff.trans upper.rationallyAcyclicSpace_iff).mp h)
  rw [modelEuler] at he
  contradiction

/-- The realisation has Euler characteristic two. -/
theorem notEuler : ¬EulerCharacteristicZeroSpace Space := by
  intro h
  have he := (eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero Model).mp
    ((comparison.eulerCharacteristicZeroSpace_iff.trans
      upper.eulerCharacteristicZeroSpace_iff).mp h)
  rw [modelEuler] at he
  contradiction

attribute [local instance] cw compact pathConnected asph trivialFirst

/-- Compact aspherical CW-complexes have torsion-free fundamental group. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  cw_compact_connected_aspherical_torsionFree

private theorem not_simply : ¬SimplyConnectedSpace Space := fun _ ↦
  notRational (acyclic_rationallyAcyclic (h := cw_compact_simplyConnected_aspherical_acyclic))

/-- A finite torsion-free fundamental group would be trivial. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space := fun _ ↦
  have := torsionFree
  not_simply pathConnected_finite_torsionFree_simplyConnected

/-- An abelian fundamental group would equal its trivial abelianisation. -/
theorem nonabelian : ¬AbelianFundamentalGroupSpace Space := fun _ ↦
  not_simply pathConnected_abelianFundamentalGroup_trivialFirstHomology_simplyConnected

/-- Interchange the ends of the cylinder and turn the middle circle through half a turn. -/
def swap : Model → Model
  | .left x => .right x
  | .right x => .left x
  | .mid a => .mid (circleFrame.swap a)

/-- Applying the exchange twice restores each point. -/
theorem swap_twice : ∀ x, swap (swap x) = x
  | .left _ => rfl
  | .right _ => rfl
  | .mid a => congrArg DoubleCylinder.mid (circleFrame.twice a)

/-- The central half-turn has no fixed point, and the two ends are disjoint. -/
theorem swap_ne : ∀ x, swap x ≠ x
  | .left _ => by intro h; cases h
  | .right _ => by intro h; cases h
  | .mid a => fun h ↦ circleFrame.free a (DoubleCylinder.mid.inj h)

/-- The two order maps differ precisely by the half-turn, so the exchange preserves order. -/
theorem swap_order (x y : Model) : swap x ≤ swap y ↔ x ≤ y := by
  cases x <;> cases y <;> try exact Iff.rfl
  · rename_i a b
    change a ≤ attachment (circleFrame.swap (circleFrame.swap b)) ↔ a ≤ attachment b
    rw [circleFrame.twice]
  · exact circleFrame.order _ _

/-- The order involution induces a free involution on the order complex. -/
theorem free_exists :
    ∃ e : Space ≃ₜ Space, (∀ z, e (e z) = z) ∧ ∀ z, e z ≠ z :=
  free_realization swap swap_twice swap_order swap_ne

/-- The induced homeomorphism of the realisation. -/
def free : Space ≃ₜ Space := free_exists.choose

/-- The square of the homeomorphism is the identity. -/
theorem free_twice (z : Space) : free (free z) = z := free_exists.choose_spec.1 z

/-- No nonempty chain is invariant under the involution. -/
theorem free_ne (z : Space) : free z ≠ z := free_exists.choose_spec.2 z

/-- Each orbit of the involution has two distinct points. -/
theorem nontrivial : Nontrivial Space :=
  let z := Classical.arbitrary Space
  ⟨free z, z, free_ne z⟩

/-- The involution witnesses failure of the homeomorphism fixed-point property. -/
theorem noHfpp : ¬HomeomorphismFixedPointProperty Space := by
  intro h
  obtain ⟨z, hz⟩ := h.out free
  exact free_ne z hz

end TopologyByExample.CWHigmanDouble
