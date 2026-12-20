/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWDegree

/-!
# Products with a rationally acyclic complex with higher homology torsion

In a product of two path connected spaces with perfect fundamental groups, every
homomorphism of the fundamental group to an abelian group vanishes on both axes.
Thus the product also has vanishing first homology. The degree-two attachment
gives a factor with this property, Euler characteristic one and torsion in higher
homology. Taking a product with it introduces torsion and preserves asphericity
and Euler characteristic.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [PathConnectedSpace X] [PathConnectedSpace Y]

private theorem trivial_character (h : TrivialFirstHomologySpace X)
    {x : X} {A : Type*} [CommGroup A] (f : FundamentalGroup X x →* A)
    (g : FundamentalGroup X x) : f g = 1 := by
  have := h.out
  have : Subsingleton (Multiplicative (SingularHomology ℤ X 1)) :=
    Equiv.subsingleton Multiplicative.toAdd
  have := (hurewiczH1 x).toEquiv.subsingleton
  rw [← Group.Abelianization.lift_apply_of f g,
    Subsingleton.elim (Group.Abelianization.of g) 1, map_one]

/-- Vanishing of first integral homology is preserved by binary products
of path connected spaces. -/
theorem prod_trivialFirstHomology (hx : TrivialFirstHomologySpace X)
    (hy : TrivialFirstHomologySpace Y) : TrivialFirstHomologySpace (X × Y) := by
  let x := Classical.arbitrary X
  let y := Classical.arbitrary Y
  let e := prodFundamentalGroupMulEquiv x y
  let f := Group.Abelianization.of.comp e.symm.toMonoidHom
  have one (a : Group.Abelianization (FundamentalGroup (X × Y) (x, y))) : a = 1 := by
    obtain ⟨g, rfl⟩ := Group.Abelianization.surjective_of _ a
    obtain ⟨⟨u, v⟩, rfl⟩ := e.symm.surjective g
    have h₁ : f (u, 1) = 1 := trivial_character hx (f.comp (MonoidHom.inl _ _)) u
    have h₂ : f (1, v) = 1 := trivial_character hy (f.comp (MonoidHom.inr _ _)) v
    change f (u, v) = 1
    rw [show (u, v) = (u, 1) * (1, v) by simp, map_mul, h₁, h₂, one_mul]
  have : Subsingleton (Group.Abelianization (FundamentalGroup (X × Y) (x, y))) :=
    ⟨fun a b ↦ (one a).trans (one b).symm⟩
  have := (hurewiczH1 (x, y)).symm.toEquiv.subsingleton
  exact ⟨Equiv.subsingleton (α := SingularHomology ℤ (X × Y) 1)
    (β := Multiplicative (SingularHomology ℤ (X × Y) 1)) Multiplicative.ofAdd⟩

end TopologyByExample.CWComplexes

namespace TopologyByExample.CWPerfect

open CWComplexes

/-- Properties of the initial complex that persist under the prism and attachments. -/
structure Invariants (X : Type) [TopologicalSpace X] (odd torsion : Bool) : Prop where
  nonabelian : ¬AbelianFundamentalGroupSpace X
  asph : AsphericalSpace X
  trivialFirst : TrivialFirstHomologySpace X
  notRational : ¬RationallyAcyclicSpace X
  euler : EulerCharacteristicZeroSpace X ↔ odd
  homology : TorsionFreeHomologySpace X ↔ ¬torsion

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {odd torsion : Bool}

/-- Transfer all the algebraic conditions along a homotopy equivalence. -/
theorem Invariants.pullback (h : Invariants X odd torsion) (e : ContinuousMap.HomotopyEquiv Y X) :
    Invariants Y odd torsion where
  nonabelian := mt (abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).mp h.nonabelian
  asph := (asphericalSpace_iff_of_homotopyEquiv e).mpr h.asph
  trivialFirst := (trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr h.trivialFirst
  notRational := mt (rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h.notRational
  euler := (eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).trans h.euler
  homology := (torsionFreeHomologySpace_iff_of_homotopyEquiv e).trans h.homology

attribute [local instance] CWDegree.cw CWDegree.compact CWDegree.pathConnected

/-- Each factor is a retract. The first detects nonvanishing rational homology
and the second detects torsion. Only the first can have Euler characteristic zero. -/
theorem Invariants.withDegree [CWComplexSpace X] [CompactSpace X] [PathConnectedSpace X]
    (h : Invariants X odd false) : Invariants (X × CWDegree.Space) odd true where
  nonabelian := fun a ↦ h.nonabelian (prod_abelianFundamentalGroup_iff.mp a).1
  asph := prod_aspherical_iff.mpr ⟨h.asph, CWDegree.asph⟩
  trivialFirst := prod_trivialFirstHomology h.trivialFirst CWDegree.trivialFirst
  notRational := fun a ↦ h.notRational (prod_rationallyAcyclic_reflect.1 a)
  euler := by
    rw [prod_euler_iff, or_iff_left CWDegree.euler]
    exact h.euler
  homology := ⟨fun a _ ↦ CWDegree.homology (prod_torsionFreeHomology_reflect.2 a),
    fun a ↦ False.elim (a rfl)⟩

end TopologyByExample.CWPerfect
