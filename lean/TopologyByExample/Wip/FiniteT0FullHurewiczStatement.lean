/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Aspherical.Acyclicity
public import TopologyByExample.Slices.FiniteT0.Exclusion
public import TopologyByExample.Slices.FiniteT0.McCordLift
public import TopologyByExample.Theorems.FiniteT0

/-!
# The Hurewicz input for finite T₀ spaces

By the Hurewicz theorem, if a space is `(n - 1)`-connected with `n ≥ 2`, then its `n`-th homotopy
group is isomorphic to its `n`-th integral homology group. By induction on `n`, a simply connected
space whose reduced integral homology vanishes has trivial homotopy groups in every degree: it
is aspherical, indeed weakly contractible.

The Hurewicz theorem is not yet available here, so this file states the consequence we need as
propositions, to be used as explicit hypotheses, and proves how they relate.

* `TopologyByExample.HurewiczAcyclic`: every acyclic simply connected space is aspherical.
* `TopologyByExample.FiniteHurewiczAcyclic`: the same for finite T₀ spaces.
* `TopologyByExample.PosetHurewiczAcyclic`: the same for finite partial orders on `Type`, with
  the upper-set topology.
* `TopologyByExample.OrderComplexHurewiczAcyclic`: the same for geometric realizations of order
  complexes of finite partial orders on `Type`, that is, for finite simplicial complexes.

## Main results

* `TopologyByExample.HurewiczAcyclic.finite`: the general statement implies the finite one.
* `TopologyByExample.OrderComplexHurewiczAcyclic.poset` and
  `TopologyByExample.PosetHurewiczAcyclic.finite`: through McCord's comparison and the
  specialization order, the statement for order complexes implies the statement for finite T₀
  spaces in every universe.
* `TopologyByExample.FiniteHurewiczAcyclic.subsingleton_homotopyGroup`: under the hypothesis, an
  acyclic simply connected finite T₀ space has trivial homotopy groups in all positive degrees.
* `TopologyByExample.FiniteHurewiczAcyclic.asphericalSpace_iff_acyclicSpace`: under the
  hypothesis, a simply connected finite T₀ space is aspherical exactly when it is acyclic.
* `TopologyByExample.FinitePoset.hurewiczRule`: the exclusion rule "acyclic and simply connected
  imply aspherical", with the hypothesis as its input.

## References

* A. Hatcher, *Algebraic Topology*, Theorem 4.32.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

universe u

namespace TopologyByExample

/-- Every acyclic simply connected space is aspherical: a consequence of the Hurewicz theorem,
stated for spaces in a universe `u`. -/
def HurewiczAcyclic : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], AcyclicSpace X → SimplyConnectedSpace X →
    AsphericalSpace X

/-- Every acyclic simply connected finite T₀ space in a universe `u` is aspherical. -/
def FiniteHurewiczAcyclic : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X], AcyclicSpace X →
    SimplyConnectedSpace X → AsphericalSpace X

/-- Every finite partial order on `Type` whose upper-set topology is acyclic and simply
connected is aspherical. -/
def PosetHurewiczAcyclic : Prop :=
  ∀ (α : Type) [PartialOrder α] [Fintype α], AcyclicSpace (WithUpperSet α) →
    SimplyConnectedSpace (WithUpperSet α) → AsphericalSpace (WithUpperSet α)

/-- Every geometric realization of the order complex of a finite partial order on `Type` that is
acyclic and simply connected is aspherical. -/
def OrderComplexHurewiczAcyclic : Prop :=
  ∀ (α : Type) [PartialOrder α] [Fintype α], AcyclicSpace (McCord.Realization α) →
    SimplyConnectedSpace (McCord.Realization α) → AsphericalSpace (McCord.Realization α)

/-- The general statement implies the statement for finite T₀ spaces. -/
theorem HurewiczAcyclic.finite (h : HurewiczAcyclic.{u}) : FiniteHurewiczAcyclic.{u} :=
  fun X _ _ _ hX hs ↦ h X hX hs

/-- A path-connected space with trivial fundamental groups is simply connected. -/
theorem simplyConnectedSpace_of_subsingleton_fundamentalGroup {X : Type*} [TopologicalSpace X]
    [PathConnectedSpace X] (h : ∀ x : X, Subsingleton (FundamentalGroup X x)) :
    SimplyConnectedSpace X := by
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun x γ ↦ ?_⟩
  have h1 : FundamentalGroup.fromPath ⟦γ⟧ = (1 : FundamentalGroup X x) := (h x).elim _ _
  exact Quotient.exact (congrArg FundamentalGroup.toPath h1)

namespace McCord.Realization

variable {α : Type u} [PartialOrder α] [Fintype α]

/-- The order complex is path-connected exactly when its finite space is. -/
theorem pathConnectedSpace_iff :
    PathConnectedSpace (Realization α) ↔ PathConnectedSpace (WithUpperSet α) := by
  rw [pathConnectedSpace_iff_zerothHomotopy, pathConnectedSpace_iff_zerothHomotopy]
  exact ⟨fun ⟨hn, hs⟩ ↦ ⟨zerothHomotopyEquiv.nonempty_congr.mp hn,
      zerothHomotopyEquiv.symm.injective.subsingleton⟩,
    fun ⟨hn, hs⟩ ↦ ⟨zerothHomotopyEquiv.nonempty_congr.mpr hn,
      zerothHomotopyEquiv.injective.subsingleton⟩⟩

/-- McCord's comparison induces isomorphisms of singular homology with any coefficients. -/
noncomputable def singularHomologyEquiv (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R (Realization α) n ≃ₗ[R] SingularHomology R (WithUpperSet α) n :=
  letI : CategoryTheory.IsIso (singularHomologyMap R (comparison (α := α)) n) :=
    isIso_singularHomologyMap_comparison R n
  (CategoryTheory.asIso (singularHomologyMap R (comparison (α := α)) n)).toLinearEquiv

/-- The order complex is acyclic exactly when its finite space is. -/
theorem acyclicSpace_iff : AcyclicSpace (Realization α) ↔ AcyclicSpace (WithUpperSet α) := by
  constructor
  · intro h
    refine ⟨pathConnectedSpace_iff.mp h.pathConnected, fun n hn ↦ ?_⟩
    let := h.vanish n hn
    exact (singularHomologyEquiv ℤ n).symm.injective.subsingleton
  · intro h
    refine ⟨pathConnectedSpace_iff.mpr h.pathConnected, fun n hn ↦ ?_⟩
    let := h.vanish n hn
    exact (singularHomologyEquiv ℤ n).injective.subsingleton

/-- The order complex is simply connected exactly when its finite space is. -/
theorem simplyConnectedSpace_iff :
    SimplyConnectedSpace (Realization α) ↔ SimplyConnectedSpace (WithUpperSet α) := by
  constructor
  · intro h
    let : PathConnectedSpace (WithUpperSet α) := pathConnectedSpace_iff.mp inferInstance
    refine simplyConnectedSpace_of_subsingleton_fundamentalGroup fun a ↦ ?_
    obtain ⟨w, rfl⟩ := comparison_surjective a
    exact (fundamentalGroupMulEquiv w).symm.injective.subsingleton
  · intro h
    let : PathConnectedSpace (Realization α) := pathConnectedSpace_iff.mpr inferInstance
    exact simplyConnectedSpace_of_subsingleton_fundamentalGroup fun w ↦
      (fundamentalGroupMulEquiv w).injective.subsingleton

end McCord.Realization

/-- Through McCord's comparison, the statement for order complexes implies the statement for
finite partial orders. -/
theorem OrderComplexHurewiczAcyclic.poset (h : OrderComplexHurewiczAcyclic) :
    PosetHurewiczAcyclic := fun α _ _ ha hs ↦
  McCord.Realization.asphericalSpace_iff.mp
    (h α (McCord.Realization.acyclicSpace_iff.mpr ha)
      (McCord.Realization.simplyConnectedSpace_iff.mpr hs))

/-- A type synonym of `Fin n` without an order, used to carry a transported order. -/
def FinCarrier (n : ℕ) : Type := Fin n

instance (n : ℕ) : Fintype (FinCarrier n) := inferInstanceAs (Fintype (Fin n))

/-- A finite T₀ space is homeomorphic to a finite partial order on `Type` with the upper-set
topology. -/
theorem exists_homeomorph_withUpperSet (X : Type u) [TopologicalSpace X] [Finite X]
    [T0Space X] : ∃ (n : ℕ) (_ : PartialOrder (FinCarrier n)),
      Nonempty (X ≃ₜ WithUpperSet (FinCarrier n)) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let e : X ≃ FinCarrier (Nat.card X) := Finite.equivFin X
  let o : PartialOrder (FinCarrier (Nat.card X)) := PartialOrder.lift e.symm e.symm.injective
  have he : ∀ x y : X, e x ≤ e y ↔ x ≤ y := fun x y ↦ by
    change e.symm (e x) ≤ e.symm (e y) ↔ x ≤ y
    simp
  refine ⟨Nat.card X, o, ⟨{
    toFun := fun x ↦ WithUpperSet.toUpperSet (e x)
    invFun := fun a ↦ e.symm (WithUpperSet.ofUpperSet a)
    left_inv := fun x ↦ e.symm_apply_apply x
    right_inv := fun a ↦ e.apply_symm_apply a
    continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp
      fun x y hxy ↦ (he x y).mpr hxy
    continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun _ _ hab ↦ hab }⟩⟩

/-- The statement for finite partial orders on `Type` implies the statement for finite T₀ spaces
in every universe. -/
theorem PosetHurewiczAcyclic.finite (h : PosetHurewiczAcyclic) : FiniteHurewiczAcyclic.{u} := by
  intro X _ _ _ ha hs
  obtain ⟨n, o, ⟨e⟩⟩ := exists_homeomorph_withUpperSet X
  exact (Homeomorph.asphericalSpace_iff e).mpr
    (@h (FinCarrier n) o _ ((Homeomorph.acyclicSpace_iff e).mp ha)
      ((Homeomorph.simplyConnectedSpace_iff e).mp hs))

/-- The statement for order complexes implies the statement for finite T₀ spaces in every
universe. -/
theorem OrderComplexHurewiczAcyclic.finite (h : OrderComplexHurewiczAcyclic) :
    FiniteHurewiczAcyclic.{u} :=
  h.poset.finite

namespace FiniteHurewiczAcyclic

variable (h : FiniteHurewiczAcyclic.{u}) {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]

include h

/-- Under the Hurewicz hypothesis, an acyclic simply connected finite T₀ space is aspherical. -/
theorem asphericalSpace [AcyclicSpace X] [SimplyConnectedSpace X] : AsphericalSpace X :=
  h X inferInstance inferInstance

/-- Under the Hurewicz hypothesis, an acyclic simply connected finite T₀ space has trivial
homotopy groups in every positive degree. -/
theorem subsingleton_homotopyGroup [AcyclicSpace X] [SimplyConnectedSpace X] (x : X) (n : ℕ) :
    Subsingleton (HomotopyGroup.Pi (n + 1) X x) := by
  cases n with
  | zero => exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).injective.subsingleton
  | succ n => exact (h.asphericalSpace (X := X)).out x (n + 2) (by omega)

/-- Under the Hurewicz hypothesis, a simply connected finite T₀ space is aspherical exactly when
it is acyclic. -/
theorem asphericalSpace_iff_acyclicSpace [SimplyConnectedSpace X] :
    AsphericalSpace X ↔ AcyclicSpace X :=
  ⟨acyclic_of_simplyConnected_aspherical, fun ha ↦ h X ha inferInstance⟩

end FiniteHurewiczAcyclic

namespace FinitePoset

/-- The exclusion rule "acyclic and simply connected imply aspherical", whose input is the
Hurewicz hypothesis for finite T₀ spaces. -/
def hurewiczRule : ExclusionRule.{u} FiniteHurewiczAcyclic.{u} where
  name := "hurewicz: acyclic and simply connected imply aspherical"
  premises := [(.acyclic, true), (.simplyConnected, true)]
  conclusion := (.aspherical, true)
  sound X _ _ _ h hp := by
    have ha : AcyclicSpace X := by
      simpa [Literal.holds, Property.holds] using hp (.acyclic, true) (by simp)
    have hs : SimplyConnectedSpace X := by
      simpa [Literal.holds, Property.holds] using hp (.simplyConnected, true) (by simp)
    simpa [Literal.holds, Property.holds] using h X ha hs

end FinitePoset

assert_standard_axioms OrderComplexHurewiczAcyclic.finite
assert_standard_axioms FiniteHurewiczAcyclic.subsingleton_homotopyGroup
assert_standard_axioms FiniteHurewiczAcyclic.asphericalSpace_iff_acyclicSpace

end TopologyByExample
