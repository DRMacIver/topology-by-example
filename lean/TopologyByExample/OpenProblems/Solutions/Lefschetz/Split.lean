/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Lefschetz.Retract

/-!
# Splitting the singular chain complex over the rationals

A section of the boundary map on its range gives a projection onto cycles by
subtracting a chosen lift of the boundary. Choosing representatives of homology
then splits each cycle into a representative and a boundary. Lifting this last
boundary gives a chain homotopy from the identity to the projection onto the
chosen representatives. The projection to homology is natural on cycles.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.Lefschetz

variable {X : Type*} [TopologicalSpace X]

private abbrev K (X : Type*) [TopologicalSpace X] := concreteSingularChainComplex ℚ X
private abbrev Z (X : Type*) [TopologicalSpace X] (n : ℕ) := (K X).cycles n

private def cls (n : ℕ) : Z X n →ₗ[ℚ] SingularHomology ℚ X n :=
  ((K X).homologyπ n ≫ (singularHomologyIsoConcrete ℚ X n).inv).hom

private theorem cls_surjective (n : ℕ) : Function.Surjective (cls (X := X) n) :=
  (ModuleCat.epi_iff_surjective ((K X).homologyπ n ≫
    (singularHomologyIsoConcrete ℚ X n).inv)).mp inferInstance

private theorem cls_zero (n : ℕ) (z : Z X n) :
    cls n z = 0 ↔ ∃ w : Ch X (n + 1), (K X).toCycles (n + 1) n w = z := by
  let S := ShortComplex.mk ((K X).toCycles (n + 1) n) ((K X).homologyπ n)
    ((K X).toCycles_comp_homologyπ (n + 1) n)
  have hS := S.exact_of_g_is_cokernel ((K X).homologyIsCokernel (n + 1) n (ChainComplex.prev ℕ n))
  change (singularHomologyIsoConcrete ℚ X n).symm.toLinearEquiv ((K X).homologyπ n z) = 0 ↔ _
  rw [LinearEquiv.map_eq_zero_iff]
  change z ∈ LinearMap.ker S.g.hom ↔ z ∈ LinearMap.range S.f.hom
  rw [(ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hS]

private theorem cls_naturality (f : C(X, X)) (n : ℕ) (z : Z X n) :
    cls n (HomologicalComplex.cyclesMap (concreteSingularChainMap ℚ f) n z) =
      singularHomologyMap ℚ f n (cls n z) := by
  let e := singularHomologyIsoConcrete ℚ X n
  let g := concreteSingularChainMap ℚ f
  have he := congrArg (fun φ ↦ HomologicalComplex.homologyMap φ n)
    (singularChainComplexIsoConcrete_naturality ℚ f)
  rw [HomologicalComplex.homologyMap_comp, HomologicalComplex.homologyMap_comp] at he
  have hh : singularHomologyMap ℚ f n ≫ e.hom =
      e.hom ≫ HomologicalComplex.homologyMap g n := he
  have hi : e.inv ≫ singularHomologyMap ℚ f n =
      HomologicalComplex.homologyMap g n ≫ e.inv := by
    apply (cancel_epi e.hom).mp
    rw [Iso.hom_inv_id_assoc, ← Category.assoc, ← hh, Category.assoc, Iso.hom_inv_id,
      Category.comp_id]
  have h :
      (K X).homologyπ n ≫ e.inv ≫ singularHomologyMap ℚ f n =
        HomologicalComplex.cyclesMap g n ≫ (K X).homologyπ n ≫ e.inv := by
    rw [hi, HomologicalComplex.homologyπ_naturality_assoc]
  exact congrArg (fun m : Z X n ⟶ SingularHomology ℚ X n ↦ m z) h.symm

private theorem d_succ (n : ℕ) (c : Ch X (n + 1)) :
    (K X).d (n + 1) n c = bd X n c :=
  congrArg (fun g : (K X).X (n + 1) ⟶ (K X).X n ↦ g c)
    (concreteSingularChainComplex_d_succ ℚ X n)

private theorem cycles_bd (n : ℕ) (c : Ch X (n + 1)) :
    (K X).iCycles n ((K X).toCycles (n + 1) n c) = bd X n c := by
  have he := congrArg (fun g : (K X).X (n + 1) ⟶ (K X).X n ↦ g c)
    ((K X).toCycles_i (n + 1) n)
  exact he.trans (d_succ n c)

private theorem closed_cycle (n : ℕ) (z : Z X n) : ClosedChain ((K X).iCycles n z) := by
  cases n with
  | zero => trivial
  | succ n =>
    change bd X n ((K X).iCycles (n + 1) z) = 0
    rw [← d_succ]
    exact congrArg (fun g : Z X (n + 1) ⟶ (K X).X n ↦ g z)
      ((K X).iCycles_d (n + 1) n)

private theorem lift_closed {n : ℕ} (c : Ch X n) (hc : ClosedChain c) :
    ∃ z : Z X n, (K X).iCycles n z = c := by
  let j := (ComplexShape.down ℕ).next n
  let S := ShortComplex.mk ((K X).iCycles n) ((K X).d n j) ((K X).iCycles_d n j)
  have hS := S.exact_of_f_is_kernel ((K X).cyclesIsKernel n j rfl)
  change c ∈ LinearMap.range S.f.hom
  rw [(ShortComplex.moduleCat_exact_iff_range_eq_ker S).mp hS]
  change (K X).d n ((ComplexShape.down ℕ).next n) c = 0
  cases n with
  | zero => simp
  | succ n =>
    rw [ChainComplex.next_nat_succ, d_succ]
    exact hc

/-- Choose preimages linearly on the subspace of boundaries and extend to all chains. -/
private theorem boundary_section (X : Type*) [TopologicalSpace X] (n : ℕ) :
    ∃ s : Ch X n →ₗ[ℚ] Ch X (n + 1), ∀ c, bd X n (s (bd X n c)) = bd X n c := by
  let d := bd X n
  obtain ⟨S, hS⟩ := d.rangeRestrict.exists_rightInverse_of_surjective d.range_rangeRestrict
  refine ⟨S.comp d.range.subtype.leftInverse, fun c ↦ ?_⟩
  let v := d.rangeRestrict c
  change d (S (d.range.subtype.leftInverse (d.range.subtype v))) = v.val
  rw [LinearMap.leftInverse_apply_of_inj (LinearMap.ker_eq_bot.mpr d.range.subtype_injective)]
  exact congrArg Subtype.val (LinearMap.congr_fun hS v)

private def part (s : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1)) : ∀ n, Ch X n →ₗ[ℚ] Ch X n
  | 0 => LinearMap.id
  | n + 1 => LinearMap.id - (s n).comp (bd X n)

private theorem part_closed (s : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1))
    (hs : ∀ n c, bd X n (s n (bd X n c)) = bd X n c) (n : ℕ) (c : Ch X n) :
    ClosedChain (part s n c) := by
  cases n with
  | zero => trivial
  | succ n =>
    change bd X n (c - s n (bd X n c)) = 0
    rw [map_sub, hs, sub_self]

private theorem part_eq (s : ∀ n, Ch X n →ₗ[ℚ] Ch X (n + 1))
    (n : ℕ) (c : Ch X n) (hc : ClosedChain c) : part s n c = c := by
  cases n with
  | zero => rfl
  | succ n =>
    change c - s n (bd X n c) = c
    change bd X n c = 0 at hc
    rw [hc, map_zero, sub_zero]

/-- Retract the rational singular complex of an arbitrary space onto its homology,
with the induced map on cycles given by singular homology functoriality. -/
theorem exists_retraction (X : Type*) [TopologicalSpace X] : Nonempty (Retraction X) := by
  choose s hs using boundary_section X
  choose r hr using fun n ↦ (cls (X := X) n).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr (cls_surjective n))
  let R (n : ℕ) : SingularHomology ℚ X n →ₗ[ℚ] Ch X n :=
    ((K X).iCycles n).hom.comp (r n)
  let P (n : ℕ) : Ch X n →ₗ[ℚ] SingularHomology ℚ X n :=
    (cls n).comp (((K X).iCycles n).hom.leftInverse.comp (part s n))
  let H (n : ℕ) : Ch X n →ₗ[ℚ] Ch X (n + 1) :=
    (s n).comp (part s n - (R n).comp (P n))
  have hp (n : ℕ) (c : Ch X n) (z : Z X n) (hz : (K X).iCycles n z = part s n c) :
      P n c = cls n z := by
    change cls n (((K X).iCycles n).hom.leftInverse (part s n c)) = cls n z
    rw [← hz]
    exact congrArg (cls n) (LinearMap.leftInverse_apply_of_inj
      (LinearMap.ker_eq_bot.mpr ((ModuleCat.mono_iff_injective _).mp inferInstance)) z)
  have hpz (n : ℕ) (z : Z X n) : P n ((K X).iCycles n z) = cls n z :=
    hp n _ z (part_eq s n _ (closed_cycle n z)).symm
  have hpb (n : ℕ) (c : Ch X (n + 1)) : P n (bd X n c) = 0 := by
    rw [← cycles_bd, hpz]
    exact (cls_zero n _).mpr ⟨c, rfl⟩
  have hhom (n : ℕ) (c : Ch X n) : bd X n (H n c) = part s n c - R n (P n c) := by
    obtain ⟨z, hz⟩ := lift_closed _ (part_closed s hs n c)
    have hcls : cls n (z - r n (P n c)) = 0 := by
      rw [map_sub, ← hp n c z hz, sub_eq_zero]
      exact (LinearMap.congr_fun (hr n) (P n c)).symm
    obtain ⟨w, hw⟩ := (cls_zero n _).mp hcls
    have hw' : bd X n w = part s n c - R n (P n c) := by
      rw [← cycles_bd, hw, map_sub, hz]
      rfl
    change bd X n (s n (part s n c - R n (P n c))) = _
    rw [← hw', hs]
  refine ⟨⟨P, R, H, ?_, ?_, hpb, ?_, ?_, ?_⟩⟩
  · intro n z
    exact (hpz n (r n z)).trans (LinearMap.congr_fun (hr n) z)
  · intro n z
    exact closed_cycle n (r n z)
  · intro c
    rw [hhom, sub_add_cancel]
    rfl
  · intro n c
    have h : H n (bd X n c) = s n (bd X n c) := by
      have hcl : ClosedChain (bd X n c) := by
        rw [← cycles_bd]
        exact closed_cycle n _
      change s n (part s n (bd X n c) - R n (P n (bd X n c))) = _
      rw [hpb, map_zero, sub_zero, part_eq s n _ hcl]
    rw [hhom, h]
    change c - s n (bd X n c) - _ + _ + _ = _
    abel
  · intro f n c hc
    obtain ⟨z, rfl⟩ := lift_closed c hc
    let g := concreteSingularChainMap ℚ f
    have he : (K X).iCycles n (HomologicalComplex.cyclesMap g n z) =
        concreteMapChain ℚ f n ((K X).iCycles n z) :=
      congrArg (fun m : Z X n ⟶ (K X).X n ↦ m z) (HomologicalComplex.cyclesMap_i g n)
    rw [← he, hpz, hpz]
    exact cls_naturality f n z

end TopologyByExample.Lefschetz
