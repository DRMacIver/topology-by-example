/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FaceDiscLoops
public import TopologyByExample.Theorems.CWCompactTheorems
import all TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Top homology of finite T₀ spaces and the face space of an attached disc

Remove a minimal point and apply Mayer–Vietoris. The intersection has shorter
chains, so its homology vanishes in the top degree. The top homology of the
whole space is an extension of torsion-free groups.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.FiniteT0

universe u

private theorem torsionFree_of_cover {Y : Type u} [TopologicalSpace Y] {U V : Set Y}
    (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology ℤ (U ∩ V : Set Y) (n + 1))]
    (hp : AddTorsionFree' (SingularHomology ℤ U (n + 1) × SingularHomology ℤ V (n + 1)))
    (hw : AddTorsionFree' (SingularHomology ℤ (U ∩ V : Set Y) n)) :
    AddTorsionFree' (SingularHomology ℤ Y (n + 1)) := by
  intro x k hk h
  have hδ : mayerVietorisBoundary ℤ hu hv hc n x = 0 :=
    hw _ k hk (by rw [← map_nsmul, h, map_zero])
  obtain ⟨p, rfl⟩ := (mayerVietoris_exact_right ℤ hu hv hc n x).mp hδ
  rw [← map_nsmul] at h
  obtain ⟨z, hz⟩ := (mayerVietoris_exact_mid ℤ hu hv hc (n + 1) _).mp h
  rw [Subsingleton.elim z 0, map_zero] at hz
  rw [hp p k hk hz.symm, map_zero]

/-- If specialization chains have at most `n + 1` points, integral homology
in degree `n` is torsion-free. -/
private theorem topHomology_torsionFree {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    {n : ℕ} (h : NoSpecializationChain X (n + 1)) :
    AddTorsionFree' (SingularHomology ℤ X n) := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ n, NoSpecializationChain Y (n + 1) →
      AddTorsionFree' (SingularHomology ℤ Y n)
  suffices hp : ∀ m, P m from hp _ X rfl n h
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm d hd
    cases d with
    | zero => exact CWComplexes.singularHomology_zero_torsionFree
    | succ d =>
      cases isEmpty_or_nonempty Y with
      | inl hy =>
        have := isEmpty_singularHomology_subsingleton ℤ (X := Y) (d + 1)
        exact AddTorsionFree'.of_subsingleton
      | inr hy =>
        let _ := specializationOrder Y
        let _ := isUpperSet_specializationOrder Y
        obtain ⟨b, hu, hv, hc⟩ := exists_min_openCover (Y := Y)
        let U := Ici b
        let V : Set Y := {b}ᶜ
        have : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
        have : Subsingleton (SingularHomology ℤ U (d + 1)) :=
          contractible_singularHomology_subsingleton ℤ (Nat.succ_pos _)
        let _ := Fintype.ofFinite Y
        have smaller (S : Set Y) (hs : b ∉ S) : Nat.card S < m := by
          let _ := Fintype.ofFinite S
          rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
          exact Fintype.card_subtype_lt hs
        have hw := noSpecializationChain_star hd b
        have : Subsingleton (SingularHomology ℤ (U ∩ V : Set Y) (d + 1)) :=
          singularHomology_subsingleton_of_noSpecializationChain ℤ hw le_rfl
        refine torsionFree_of_cover hu hv hc d (AddTorsionFree'.of_subsingleton.prod ?_) ?_
        · exact ih _ (smaller V (by simp [V])) V rfl _ (hd.subtype V)
        · exact ih _ (smaller (U ∩ V) (by simp [V])) (U ∩ V : Set Y) rfl _ hw

/-- If the specialization chains of a finite T₀ space have at most `n + 1` points,
integral homology is torsion-free in degree `n` and vanishes above it. -/
theorem homology_of_height {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    {n : ℕ} (h : NoSpecializationChain X (n + 1)) :
    AddTorsionFree' (SingularHomology ℤ X n) ∧
      ∀ k, n < k → Subsingleton (SingularHomology ℤ X k) :=
  ⟨topHomology_torsionFree h,
    fun _ hk ↦ singularHomology_subsingleton_of_noSpecializationChain ℤ h hk⟩

end TopologyByExample.FiniteT0

namespace TopologyByExample.FaceDisc

open FiniteT0

/-- The fundamental group is abelian at every point. -/
theorem abelian : AbelianFundamentalGroupSpace Space := by
  refine ⟨fun p a b ↦ ?_⟩
  obtain ⟨e⟩ := fundamentalGroup p
  exact e.injective (by rw [map_mul, map_mul, mul_comm])

private theorem hOne : AddTorsionFree' (SingularHomology ℤ Space 1) := by
  let p := vertex 0
  let : CommGroup (FundamentalGroup Space p) := { mul_comm := abelian.out p }
  let e : FundamentalGroup Space p ≃* Multiplicative (SingularHomology ℤ Space 1) :=
    Group.Abelianization.equivOfComm.trans (hurewiczH1 p)
  intro x k hk hx
  apply show Function.Injective (fun y ↦ e.symm (Multiplicative.ofAdd y)) from
    e.symm.injective.comp Multiplicative.ofAdd.injective
  change e.symm (Multiplicative.ofAdd x) = e.symm 1
  rw [map_one]
  apply torsionFree.out p _ k hk
  rw [← map_pow, show (Multiplicative.ofAdd x) ^ k = 1 from hx, map_one]

private theorem height : NoSpecializationChain Space 3 := by
  intro c hc h
  have lt (i j : Fin 4) (hij : i < j) : (c i).val.card < (c j).val.card := by
    have hs := le_iff.mp (Topology.IsUpperSet.specializes_iff_le.mp (h i j hij.le))
    exact Finset.card_lt_card ⟨hs, fun h' ↦ hij.ne (hc (Space.ext (Finset.Subset.antisymm hs h')))⟩
  have ht : ∀ t, (triangle t).card ≤ 3 := by decide
  obtain ⟨t, ht'⟩ := (c 3).property.2
  have h3 := (Finset.card_le_card ht').trans (ht t)
  have h0 := Finset.card_pos.mpr (c 0).property.1
  have h01 := lt 0 1 (by decide)
  have h12 := lt 1 2 (by decide)
  have h23 := lt 2 3 (by decide)
  omega

/-- The face space of the attached disc has torsion-free integral homology. -/
theorem torsionFreeHomology : TorsionFreeHomologySpace Space := by
  apply torsionFreeHomologySpace_iff_addTorsionFree'.mpr
  rintro (_ | _ | _ | n)
  · exact CWComplexes.singularHomology_zero_torsionFree
  · exact hOne
  · exact (homology_of_height height).1
  · have : Subsingleton (SingularHomology ℤ Space (n + 3)) :=
      (homology_of_height height).2 _ (by omega)
    exact AddTorsionFree'.of_subsingleton

end TopologyByExample.FaceDisc
