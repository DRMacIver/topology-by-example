import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_18
import Engelking.Ch3.S3_7.I3_7_27
import Engelking.Ch1.S1_4.I1_4_17
import Engelking.Ch1.S1_4.I1_4_D_topological_classes_invariant
import Engelking.Ch2.S2_1.I2_1_D_hereditary_examples
import Engelking.Ch2.S2_3.I2_3_13
open Set Topology
namespace Engelking

universe u

/-- In a `T₁`-space whose network weight is finite, the space is finite and discrete, and its
weight is at most its network weight. A minimal network is found from the definition, then each
point is isolated and the singletons form a base contained in the network. -/
private theorem weight_le_networkWeight_of_lt_aleph0 {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : networkWeight X < Cardinal.aleph0) : weight X ≤ networkWeight X := by
  obtain ⟨𝒩, hN, hcard⟩ := exists_isNetwork_mk_eq_networkWeight (X := X)
  have h' : Cardinal.mk 𝒩 < Cardinal.aleph0 := by rw [hcard]; exact h
  have hfin : Finite ↥𝒩 := Cardinal.lt_aleph0_iff_finite.1 h'
  -- a point is determined by the members of the network that contain it
  have hinj : Function.Injective
      (fun x : X => ({M : ↥𝒩 | x ∈ (M : Set X)} : Set ↥𝒩)) := by
    intro x y hxy
    by_contra hne
    obtain ⟨N, hN', hxN, hNsub⟩ :=
      hN x {y}ᶜ ⟨isOpen_compl_singleton, mem_compl_singleton_iff.2 hne⟩
    have hyN : y ∈ N := (Set.ext_iff.1 hxy ⟨N, hN'⟩).1 hxN
    exact hNsub hyN (mem_singleton y)
  have : Finite X := Finite.of_injective _ hinj
  have : DiscreteTopology X := Finite.instDiscreteTopology
  -- every singleton is a member of the network
  have hsing : ∀ x : X, ({x} : Set X) ∈ 𝒩 := fun x => by
    obtain ⟨M, hM, hxM, hMx⟩ := hN x {x} ⟨isOpen_discrete _, mem_singleton x⟩
    have : M = {x} := Set.Subset.antisymm hMx (singleton_subset_iff.2 hxM)
    exact this ▸ hM
  let B : Set (Set X) := {S | ∃ x : X, S = {x}}
  have hB : IsBase B := by
    refine isBase_iff_forall_isNbhd.2 ⟨?_, fun x V hV => ⟨{x}, ⟨x, rfl⟩, mem_singleton x,
      singleton_subset_iff.2 hV.2⟩⟩
    rintro U ⟨x, rfl⟩
    exact isOpen_discrete _
  have hsub : B ⊆ 𝒩 := by
    rintro U ⟨x, rfl⟩
    exact hsing x
  calc weight X ≤ Cardinal.mk B := weight_le_mk hB
    _ ≤ Cardinal.mk 𝒩 := Cardinal.mk_le_mk_of_subset hsub
    _ = networkWeight X := hcard

/-- Engelking 3.7.28, weight part. If the network weight of `X` is at most `m`, and a perfect
mapping `f` from `X` to a space `Y` of weight at most `m` exists, then `X` has weight at most `m`.
The existential hypothesis of the book is carried by the variables `Y` and `f`. -/
theorem weight_le_of_networkWeight_le_of_isPerfectMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {m : Cardinal.{u}} (hX : networkWeight X ≤ m) {f : X → Y}
    (hf : IsPerfectMapping f) (hY : weight Y ≤ m) :
    weight X ≤ m := by
  have : T2Space X := hf.t2Space
  rcases lt_or_ge m Cardinal.aleph0 with hfin | hinf
  · -- finite `m`: the network weight is finite, so `X` is finite and discrete
    have hnw : networkWeight X < Cardinal.aleph0 := lt_of_le_of_lt hX hfin
    exact (weight_le_networkWeight_of_lt_aleph0 hnw).trans hX
  · -- infinite `m`: apply 3.7.27 to the Hausdorff space `Y'` of 3.1.18 and the perfect map `f`
    obtain ⟨Y', instY, hT2Y', g, hg_cont, hg_inj, _, hw'⟩ :=
      exists_continuous_injective_surjective_t2Space_weight_le_networkWeight (X := X)
    have hYP : weight Y' ≤ m := hw'.trans hX
    exact hasProperty_of_injective_into_t2_and_perfect_image
      (P := fun (Z : Type u) [TopologicalSpace Z] => weight Z ≤ m)
      (isTopologicalProperty_weight_le m) (isHereditary_weight_le m).wrtClosed
      (fun S Z inst hS hZ => weight_pi_le_of_forall_weight_le hinf hZ
        ((Cardinal.lt_aleph0_of_finite S).le.trans hinf))
      X Y' Y hg_cont hg_inj hT2Y' hYP hf hY

/-- Engelking 3.7.28, character part. If the network weight of `X` is at most `m`, and a perfect
mapping `f` from `X` to a space `Y` of character at most `m` exists, then `X` has character at most
`m`. The existential hypothesis of the book is carried by the variables `Y` and `f`. -/
theorem character_le_of_networkWeight_le_of_isPerfectMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {m : Cardinal.{u}} (hX : networkWeight X ≤ m) {f : X → Y}
    (hf : IsPerfectMapping f) (hY : character Y ≤ m) :
    character X ≤ m := by
  have : T2Space X := hf.t2Space
  rcases lt_or_ge m Cardinal.aleph0 with hfin | hinf
  · -- finite `m`: the weight of `X` is at most `m`, and the character is bounded by the weight
    have hnw : networkWeight X < Cardinal.aleph0 := lt_of_le_of_lt hX hfin
    have hw : weight X ≤ m := (weight_le_networkWeight_of_lt_aleph0 hnw).trans hX
    exact character_le_iff.2 fun x => (charAt_le_weight_aux x).trans hw
  · -- infinite `m`: apply 3.7.27 to the Hausdorff space `Y'` of 3.1.18 and the perfect map `f`
    obtain ⟨Y', instY, hT2Y', g, hg_cont, hg_inj, _, hw'⟩ :=
      exists_continuous_injective_surjective_t2Space_weight_le_networkWeight (X := X)
    have hYP : character Y' ≤ m :=
      character_le_iff.2 fun x => (charAt_le_weight_aux x).trans (hw'.trans hX)
    exact hasProperty_of_injective_into_t2_and_perfect_image
      (P := fun (Z : Type u) [TopologicalSpace Z] => character Z ≤ m)
      (isTopologicalProperty_character_le m) (isHereditary_character_le m).wrtClosed
      (fun S Z inst hS hZ => character_pi_le_of_forall_character_le hinf hZ
        ((Cardinal.lt_aleph0_of_finite S).le.trans hinf))
      X Y' Y hg_cont hg_inj hT2Y' hYP hf hY

end Engelking
