/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AcyclicFactor

/-!
# Homological properties of products with an acyclic factor

The projection isomorphism preserves integral homology properties for an
acyclic factor and rational homology properties for a rationally acyclic factor.
In particular, the same finite bound and the same Betti numbers witness
vanishing Euler characteristic on the product and on the other factor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.AcyclicFactor

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private theorem path_iff [PathConnectedSpace Y] :
    PathConnectedSpace (X × Y) ↔ PathConnectedSpace X := by
  have hf : Function.Surjective (Prod.fst : X × Y → X) :=
    fun x ↦ ⟨(x, Classical.arbitrary Y), rfl⟩
  exact ⟨fun _ ↦ hf.pathConnectedSpace continuous_fst, fun _ ↦ inferInstance⟩

private theorem torsionFree_of_equiv
    (e : ∀ n, SingularHomology ℤ X n ≃ₗ[ℤ] SingularHomology ℤ Y n)
    (h : TorsionFreeHomologySpace Y) : TorsionFreeHomologySpace X := by
  refine ⟨fun n x k hk hx ↦ (e n).injective ?_⟩
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

private theorem finite_of_equiv
    (e : ∀ n, SingularHomology ℤ X n ≃ₗ[ℤ] SingularHomology ℤ Y n)
    (h : FinitelyGeneratedHomologySpace X) : FinitelyGeneratedHomologySpace Y := by
  obtain ⟨N, hN⟩ := h.bounded
  refine ⟨⟨N, fun n hn ↦ (e n).toEquiv.subsingleton_congr.mp (hN n hn)⟩, fun n ↦ ?_⟩
  have := h.fg n
  exact Module.Finite.equiv (e n)

private theorem euler_of_equiv
    (e : ∀ n, SingularHomology ℚ X n ≃ₗ[ℚ] SingularHomology ℚ Y n)
    (h : EulerCharacteristicZeroSpace X) : EulerCharacteristicZeroSpace Y := by
  obtain ⟨N, hN, hfin, hsum⟩ := h.out
  refine ⟨N, fun n hn ↦ (e n).toEquiv.subsingleton_congr.mp (hN n hn), fun n ↦ ?_, ?_⟩
  · have := hfin n
    exact Module.Finite.equiv (e n)
  · convert hsum using 2 with n _
    rw [(e n).finrank_eq]

/-- Multiplying by an acyclic right factor preserves and reflects acyclicity. -/
theorem prod_acyclic_iff_of_acyclic_right [h : AcyclicSpace Y] :
    AcyclicSpace (X × Y) ↔ AcyclicSpace X := by
  have := h.pathConnected
  let e := equiv ℤ X h.vanish
  exact ⟨fun t ↦ ⟨path_iff.mp t.pathConnected,
      fun n hn ↦ (e n).toEquiv.subsingleton_congr.mp (t.vanish n hn)⟩,
    fun t ↦ ⟨path_iff.mpr t.pathConnected,
      fun n hn ↦ (e n).toEquiv.subsingleton_congr.mpr (t.vanish n hn)⟩⟩

/-- An acyclic right factor preserves and reflects vanishing first integral homology. -/
theorem prod_trivialFirstHomology_iff_of_acyclic_right [h : AcyclicSpace Y] :
    TrivialFirstHomologySpace (X × Y) ↔ TrivialFirstHomologySpace X := by
  have := h.pathConnected
  have he := (equiv ℤ X h.vanish 1).toEquiv.subsingleton_congr
  exact ⟨fun t ↦ ⟨he.mp t.out⟩, fun t ↦ ⟨he.mpr t.out⟩⟩

/-- An acyclic right factor preserves and reflects torsion-free integral homology. -/
theorem prod_torsionFreeHomology_iff_of_acyclic_right [h : AcyclicSpace Y] :
    TorsionFreeHomologySpace (X × Y) ↔ TorsionFreeHomologySpace X := by
  have := h.pathConnected
  let e := equiv ℤ X h.vanish
  exact ⟨torsionFree_of_equiv (fun n ↦ (e n).symm), torsionFree_of_equiv e⟩

/-- An acyclic right factor preserves and reflects finite generation of total homology. -/
theorem prod_finitelyGeneratedHomology_iff_of_acyclic_right [h : AcyclicSpace Y] :
    FinitelyGeneratedHomologySpace (X × Y) ↔ FinitelyGeneratedHomologySpace X := by
  have := h.pathConnected
  let e := equiv ℤ X h.vanish
  exact ⟨finite_of_equiv e, finite_of_equiv fun n ↦ (e n).symm⟩

/-- A rationally acyclic right factor preserves and reflects rational acyclicity. -/
theorem prod_rationallyAcyclic_iff_of_rationallyAcyclic_right [h : RationallyAcyclicSpace Y] :
    RationallyAcyclicSpace (X × Y) ↔ RationallyAcyclicSpace X := by
  have := h.pathConnected
  let e := equiv ℚ X h.vanish
  exact ⟨fun t ↦ ⟨path_iff.mp t.pathConnected,
      fun n hn ↦ (e n).toEquiv.subsingleton_congr.mp (t.vanish n hn)⟩,
    fun t ↦ ⟨path_iff.mpr t.pathConnected,
      fun n hn ↦ (e n).toEquiv.subsingleton_congr.mpr (t.vanish n hn)⟩⟩

/-- A rationally acyclic right factor preserves and reflects vanishing Euler characteristic. -/
theorem prod_eulerCharacteristicZero_iff_of_rationallyAcyclic_right
    [h : RationallyAcyclicSpace Y] :
    EulerCharacteristicZeroSpace (X × Y) ↔ EulerCharacteristicZeroSpace X := by
  have := h.pathConnected
  let e := equiv ℚ X h.vanish
  exact ⟨euler_of_equiv e, euler_of_equiv fun n ↦ (e n).symm⟩

/-- Multiplying by an acyclic left factor preserves and reflects acyclicity. -/
theorem prod_acyclic_iff_of_acyclic_left [AcyclicSpace X] :
    AcyclicSpace (X × Y) ↔ AcyclicSpace Y :=
  (Homeomorph.acyclicSpace_iff (Homeomorph.prodComm X Y)).trans
    prod_acyclic_iff_of_acyclic_right

/-- An acyclic left factor preserves and reflects vanishing first integral homology. -/
theorem prod_trivialFirstHomology_iff_of_acyclic_left [AcyclicSpace X] :
    TrivialFirstHomologySpace (X × Y) ↔ TrivialFirstHomologySpace Y :=
  (Homeomorph.trivialFirstHomologySpace_iff (Homeomorph.prodComm X Y)).trans
    prod_trivialFirstHomology_iff_of_acyclic_right

/-- An acyclic left factor preserves and reflects torsion-free integral homology. -/
theorem prod_torsionFreeHomology_iff_of_acyclic_left [AcyclicSpace X] :
    TorsionFreeHomologySpace (X × Y) ↔ TorsionFreeHomologySpace Y :=
  (Homeomorph.torsionFreeHomologySpace_iff (Homeomorph.prodComm X Y)).trans
    prod_torsionFreeHomology_iff_of_acyclic_right

/-- An acyclic left factor preserves and reflects finite generation of total homology. -/
theorem prod_finitelyGeneratedHomology_iff_of_acyclic_left [AcyclicSpace X] :
    FinitelyGeneratedHomologySpace (X × Y) ↔ FinitelyGeneratedHomologySpace Y :=
  (Homeomorph.finitelyGeneratedHomologySpace_iff (Homeomorph.prodComm X Y)).trans
    prod_finitelyGeneratedHomology_iff_of_acyclic_right

/-- A rationally acyclic left factor preserves and reflects rational acyclicity. -/
theorem prod_rationallyAcyclic_iff_of_rationallyAcyclic_left [RationallyAcyclicSpace X] :
    RationallyAcyclicSpace (X × Y) ↔ RationallyAcyclicSpace Y :=
  (Homeomorph.rationallyAcyclicSpace_iff (Homeomorph.prodComm X Y)).trans
    prod_rationallyAcyclic_iff_of_rationallyAcyclic_right

/-- A rationally acyclic left factor preserves and reflects vanishing Euler characteristic. -/
theorem prod_eulerCharacteristicZero_iff_of_rationallyAcyclic_left [RationallyAcyclicSpace X] :
    EulerCharacteristicZeroSpace (X × Y) ↔ EulerCharacteristicZeroSpace Y :=
  (Homeomorph.eulerCharacteristicZeroSpace_iff (Homeomorph.prodComm X Y)).trans
    prod_eulerCharacteristicZero_iff_of_rationallyAcyclic_right

end TopologyByExample.AcyclicFactor
