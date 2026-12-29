/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FlatBundle.Insertion
public import TopologyByExample.Theorems.SingularDescent.Transfer
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Homology carried by a marked coordinate

Summing the coordinate readings on lifts gives a transfer. After
insertion of a single variable coordinate, every other term is
fixed by resetting to the default value. Subtracting the reset
therefore gives a left inverse on the kernel of projection.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.FlatBundle

universe u

variable {Γ U X B M ι : Type u} [Group Γ] [TopologicalSpace U] [TopologicalSpace X]
  [TopologicalSpace B] [TopologicalSpace M] [MulAction Γ U] [MulAction Γ (ι → M)]
  [ContinuousConstSMul Γ (ι → M)] {p : U → X} {q : U → B} {K : Subgroup Γ}
  (R : Type) [CommRing R]
  (hp : IsQuotientCoveringMap p Γ) (hq : IsQuotientCoveringMap q K)
  (ρ : Γ →* Equiv.Perm ι) (o : ι) (hK : ∀ g, g ∈ K ↔ ρ g o = o)
  (ht : ∀ i, ∃ g, ρ g i = o)
  (hρ : ∀ (g : Γ) (x : ι → M) i, (g • x) i = x ((ρ g)⁻¹ i)) (m : M)

/-- Reset the last coordinate in a product. -/
@[expose] def erase (m : M) : C(B × M, B × M) :=
  (⟨fun x ↦ (x, m), continuous_id.prodMk continuous_const⟩ : C(B, B × M)).comp ContinuousMap.fst

include hp hq hK ht hρ m

/-- Insertion of one marked coordinate has a left inverse on homology
up to the term factoring through projection to the intermediate cover. -/
theorem insertion_split [Finite ι] : ∃ j : C(B × M, Total Γ U (ι → M)), ∀ n : ℕ,
    ∃ t : SingularHomology R (Total Γ U (ι → M)) n ⟶ SingularHomology R (B × M) n,
      singularHomologyMap R j n ≫ t = 𝟙 _ - singularHomologyMap R (erase m) n := by
  classical
  have := hp.toContinuousConstSMul
  let := firstAction M K U
  choose s hs using ht
  have hs' (i) : (ρ (s i))⁻¹ o = i := Equiv.Perm.inv_eq_iff_eq.mpr (hs i).symm
  obtain ⟨j, hj⟩ := exists_insertion hp hq ρ o hK hρ m
  have hc : IsQuotientCoveringMap (markedProduct (M := M) hq) K := productCover M hq
  have hd : IsQuotientCoveringMap (totalMap (ι := ι) (M := M) hp) Γ := cover hp
  refine ⟨j, fun n ↦ SingularDescent.split R hd (read hq s)
    (read_permuted hp hq ρ o hK hρ s hs') hc (insertSlot o m) j hj o ?_ (erase m) ?_ n⟩
  · refine ContinuousMap.ext fun z ↦ Prod.ext ?_ ?_
    · exact hq.map_smul ⟨s o, (hK _).mpr (hs o)⟩
    change (if o = o then z.2 else m) = z.2
    exact ite_eq_left rfl
  intro i hi
  refine ContinuousMap.ext fun z ↦ Prod.ext rfl ?_
  change m = if i = o then z.2 else m
  exact (ite_eq_right hi).symm

/-- The part of product homology killed by projection survives in
the total space of a flat bundle with transitive permutation action. -/
theorem insertion_survives [Finite ι] : ∃ j : C(B × M, Total Γ U (ι → M)),
    ∀ n (z : SingularHomology R (B × M) n), z ≠ 0 →
      singularHomologyMap R ContinuousMap.fst n z = 0 → singularHomologyMap R j n z ≠ 0 := by
  obtain ⟨j, h⟩ := insertion_split R hp hq ρ o hK ht hρ m
  refine ⟨j, fun n z hz hk hj ↦ ?_⟩
  obtain ⟨t, ht⟩ := h n
  have he : singularHomologyMap R (erase m) n z = 0 := by
    rw [erase, singularHomologyMap_comp, ConcreteCategory.comp_apply, hk, map_zero]
  have heq := congrArg (fun f ↦ f z) ht
  change t (singularHomologyMap R j n z) = z - singularHomologyMap R (erase m) n z at heq
  rw [hj, map_zero, he, sub_zero] at heq
  exact hz heq.symm

assert_standard_axioms insertion_split
assert_standard_axioms insertion_survives

end TopologyByExample.FlatBundle
