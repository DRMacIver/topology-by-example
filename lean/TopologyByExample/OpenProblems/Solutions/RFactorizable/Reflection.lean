/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.RFactorizable.Semiregularization
public import Mathlib.Topology.Algebra.SeparationQuotient.Basic
public import Mathlib.Topology.Algebra.Group.Quotient

/-!
# The regular reflection of a paratopological group

Let `G` be a *paratopological group*: a group with a topology for which multiplication is jointly
continuous (`ContinuousMul G`); inversion need not be continuous, and no separation axiom is
assumed. This file builds a continuous surjective homomorphism from `G` onto a `T₃`
paratopological group through which every continuous map from `G` to a `T₃` space factors.

The construction has two steps.

* The semiregularization `Semireg G` is a regular paratopological group (Ravsky's theorem,
  `TopologyByExample.Semireg.instRegularSpace`), and a continuous map from `G` to a regular
  space stays continuous on it.
* The `T₀` quotient `SeparationQuotient` of a paratopological group is again a group: points
  with the same neighbourhoods have inverses with the same neighbourhoods, because translations
  are continuous (`TopologyByExample.Inseparable.inv_of_continuousMul`). The `T₀` quotient of
  a regular space is `T₃`.

The composite `G → SeparationQuotient (Semireg G)` is `TopologyByExample.RegularReflection.mk`.
It is open onto its image when `G` is second countable, so the reflection is second countable.

We also record that the quotient of a paratopological group by a normal subgroup is a
paratopological group (`TopologyByExample.QuotientGroup.continuousMul`).

## Main definitions

* `TopologyByExample.SeparationQuotient.groupOfContinuousMul`: the group structure on the `T₀`
  quotient of a paratopological group.
* `TopologyByExample.RegularReflection G`: the `T₀` quotient of the semiregularization of `G`.
* `TopologyByExample.RegularReflection.mk`: the canonical homomorphism onto it.
* `TopologyByExample.RegularReflection.lift`: the factorization of a continuous map to a `T₃`
  space.

## References

* O. V. Ravsky, *Paratopological groups II*, Mat. Stud. 17 (2002), 93–101.

The statement is quoted from Xie and Yan (arXiv:1905.09577, Theorem 1.5); Ravsky's paper was not
consulted, and the proof here was written directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

section Inseparable

variable {G : Type*} [TopologicalSpace G] [Group G] [ContinuousMul G] {x y : G}

/-- In a paratopological group, specialization reverses under inversion. -/
theorem Specializes.inv_of_continuousMul (h : x ⤳ y) : y⁻¹ ⤳ x⁻¹ := by
  have := (h.map (continuous_const_mul x⁻¹)).map (continuous_mul_const y⁻¹)
  simpa [mul_assoc] using this

/-- In a paratopological group, inversion preserves inseparability. -/
theorem Inseparable.inv_of_continuousMul (h : Inseparable x y) : Inseparable x⁻¹ y⁻¹ :=
  inseparable_iff_specializes_and.2
    ⟨Specializes.inv_of_continuousMul h.specializes',
      Specializes.inv_of_continuousMul h.specializes⟩

end Inseparable

namespace SeparationQuotient

variable (G : Type*) [TopologicalSpace G] [Group G] [ContinuousMul G]

/-- The `T₀` quotient of a paratopological group is a group. This is not an instance, since for
topological groups Mathlib already provides one (`SeparationQuotient.instGroup`). -/
@[reducible] def groupOfContinuousMul : Group (SeparationQuotient G) :=
  { SeparationQuotient.instMonoid with
    inv := Quotient.map' (·⁻¹) fun _ _ h => Inseparable.inv_of_continuousMul h
    inv_mul_cancel := by
      refine SeparationQuotient.surjective_mk.forall.2 fun x => ?_
      change SeparationQuotient.mk x⁻¹ * SeparationQuotient.mk x = 1
      rw [← SeparationQuotient.mk_mul, inv_mul_cancel, SeparationQuotient.mk_one] }

end SeparationQuotient

namespace QuotientGroup

variable {G : Type*} [TopologicalSpace G] [Group G] [ContinuousMul G]

/-- The quotient of a paratopological group by a normal subgroup is a paratopological group. -/
instance continuousMul (N : Subgroup G) [N.Normal] : ContinuousMul (G ⧸ N) where
  continuous_mul := by
    rw [← (QuotientGroup.isOpenQuotientMap_mk.prodMap
      QuotientGroup.isOpenQuotientMap_mk).continuous_comp_iff]
    exact QuotientGroup.continuous_mk.comp continuous_mul

end QuotientGroup

/-- The regular reflection of a topological space `G`: the `T₀` quotient of its
semiregularization. For a paratopological group it is a `T₃` paratopological group. -/
def RegularReflection (G : Type*) [TopologicalSpace G] : Type _ :=
  SeparationQuotient (Semireg G)

namespace RegularReflection

variable {G : Type*} [TopologicalSpace G]

/-- The topology of the regular reflection: that of the `T₀` quotient of the semiregularization. -/
instance instTopologicalSpace : TopologicalSpace (RegularReflection G) :=
  inferInstanceAs (TopologicalSpace (SeparationQuotient (Semireg G)))

/-- The quotient map from `G` to its regular reflection. -/
def proj (x : G) : RegularReflection G :=
  SeparationQuotient.mk (X := Semireg G) (Semireg.toSemireg x)

/-- The quotient map onto the regular reflection is continuous. -/
theorem continuous_proj : Continuous (proj : G → RegularReflection G) :=
  SeparationQuotient.continuous_mk.comp Semireg.continuous_toSemireg

/-- The quotient map onto the regular reflection is surjective. -/
theorem surjective_proj : Function.Surjective (proj : G → RegularReflection G) :=
  SeparationQuotient.surjective_mk (X := Semireg G)

/-- The regular reflection of a paratopological group is `T₃`. -/
instance instT3Space [Group G] [ContinuousMul G] : T3Space (RegularReflection G) :=
  inferInstanceAs (T3Space (SeparationQuotient (Semireg G)))

/-- The regular reflection of a second-countable space is second countable. -/
instance instSecondCountableTopology [SecondCountableTopology G] :
    SecondCountableTopology (RegularReflection G) :=
  SeparationQuotient.isOpenQuotientMap_mk.secondCountableTopology

/-- The lift to the regular reflection of a continuous map from `G` to a `T₃` space. -/
noncomputable def lift {Y : Type*} [TopologicalSpace Y] [T3Space Y] (f : G → Y)
    (hf : Continuous f) : RegularReflection G → Y :=
  SeparationQuotient.lift (fun x : Semireg G => f (Semireg.ofSemireg x))
    fun _ _ h => (h.map (Semireg.continuous_comp_ofSemireg hf)).eq

/-- The lift of `f` to the regular reflection extends `f`. -/
theorem lift_proj {Y : Type*} [TopologicalSpace Y] [T3Space Y] {f : G → Y} (hf : Continuous f)
    (x : G) : lift f hf (proj x) = f x :=
  rfl

/-- The lift of a continuous map to the regular reflection is continuous. -/
theorem continuous_lift {Y : Type*} [TopologicalSpace Y] [T3Space Y] {f : G → Y}
    (hf : Continuous f) : Continuous (lift f hf) :=
  SeparationQuotient.continuous_lift (Semireg.continuous_comp_ofSemireg hf)

section Group

variable [Group G] [ContinuousMul G]

/-- The group structure of the regular reflection of a paratopological group. -/
instance instGroup : Group (RegularReflection G) :=
  SeparationQuotient.groupOfContinuousMul (Semireg G)

/-- The regular reflection of a paratopological group is a paratopological group. -/
instance instContinuousMul : ContinuousMul (RegularReflection G) :=
  inferInstanceAs (ContinuousMul (SeparationQuotient (Semireg G)))

/-- The canonical homomorphism from a paratopological group onto its regular reflection. -/
def mk : G →* RegularReflection G where
  toFun := proj
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The canonical homomorphism is the quotient map. -/
@[simp] theorem mk_apply (x : G) : mk x = proj x := rfl

/-- The canonical homomorphism onto the regular reflection is continuous. -/
theorem continuous_mk : Continuous (mk : G → RegularReflection G) := continuous_proj

/-- The canonical homomorphism onto the regular reflection is surjective. -/
theorem surjective_mk : Function.Surjective (mk : G → RegularReflection G) := surjective_proj

end Group

end RegularReflection

end TopologyByExample
