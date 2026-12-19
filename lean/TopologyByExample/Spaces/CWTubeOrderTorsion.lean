/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeDualSaturated
import all TopologyByExample.Spaces.CWTubeOrderChains

/-!
# Saturation of the flag boundary and torsion-free integral homology

In an integral chain complex of free modules any chain a positive multiple of
which bounds is automatically a cycle. Saturation of the incoming boundary
in all chains is therefore equivalent to torsion-freeness of the homology.
Apply this criterion to the order chain complex, including degree zero, then
adjoin the augmentation and collect all degrees into one group of flag chains.

The comparison with the quotient of cycles by boundaries adapts the proof
for poset codes in the finite space homology certificates, written by Claude
under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWTube.Dual

open Topology OrderHomologyR CategoryTheory

private def sat {A B : Type} [AddCommGroup A] [AddCommGroup B]
    [Module ℤ A] [Module ℤ B] (f : A →ₗ[ℤ] B) : Prop :=
  ∀ x : B, ∀ n : ℕ, n ≠ 0 → ∀ y : A, f y = n • x → ∃ z, f z = x

attribute [-instance] AddCommGroup.toIntModule in
/-- The kernel of the outgoing differential contains every chain with a multiple
in the image of the incoming differential. -/
private theorem short_iff {A : Type} [AddCommGroup A] [Module ℤ A]
    (S : ShortComplex (ModuleCat.{0} ℤ)) [HasUniqueDiv S.X₃]
    (E : A ≃ₗ[ℤ] S.moduleCatLeftHomologyData.H) :
    sat S.f.hom ↔ ∀ x : A, ∀ n : ℕ, n ≠ 0 → n • x = 0 → x = 0 := by
  constructor
  · intro h x n hn hx
    apply E.injective
    rw [map_zero]
    have hx' : n • E x = 0 := by rw [← map_nsmul, hx, map_zero]
    generalize E x = u at hx' ⊢
    obtain ⟨w, rfl⟩ := Submodule.Quotient.mk_surjective _ u
    rw [← Submodule.mkQ_apply, ← map_nsmul, Submodule.mkQ_apply,
      Submodule.Quotient.mk_eq_zero] at hx'
    rw [Submodule.Quotient.mk_eq_zero]
    obtain ⟨a, ha⟩ := hx'
    obtain ⟨b, hb⟩ := h w.val n hn a (congrArg Subtype.val ha)
    exact ⟨b, Subtype.ext hb⟩
  · intro h x n hn y hy
    have hx : S.g.hom x = 0 := by
      apply nsmul_right_injective hn
      change n • S.g.hom x = n • (0 : S.X₃)
      rw [← map_nsmul, ← hy, smul_zero]
      exact S.moduleCat_zero_apply y
    let w : S.g.hom.ker := ⟨x, hx⟩
    let B := S.moduleCatToCycles.range
    have hmem : n • w ∈ B := ⟨y, Subtype.ext hy⟩
    have hz : E.symm (B.mkQ w) = 0 := by
      refine h _ n hn ?_
      rw [← map_nsmul, ← map_nsmul, Submodule.mkQ_apply,
        (Submodule.Quotient.mk_eq_zero _).mpr hmem, map_zero]
    have hw : w ∈ B := by
      apply (Submodule.Quotient.mk_eq_zero _).mp
      exact E.symm.injective (hz.trans (map_zero E.symm).symm)
    obtain ⟨z, hz'⟩ := hw
    exact ⟨z, congrArg Subtype.val hz'⟩

variable (P : Type) [PartialOrder P]

private theorem sat_augmentation : sat (boundary ℤ P 0) := by
  intro x n hn y hy
  rcases isEmpty_or_nonempty P with h | ⟨⟨p⟩⟩
  · have hy0 : y = 0 := Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0)
    rw [hy0, map_zero] at hy
    refine ⟨0, ?_⟩
    rw [map_zero]
    apply nsmul_right_injective hn
    exact (smul_zero n).trans hy
  · refine ⟨x default • Finsupp.single (OrderHomology.pointChain p) 1, ?_⟩
    rw [map_smul, boundary_zero_single]
    refine Finsupp.ext fun s ↦ ?_
    rw [Subsingleton.elim s default]
    simp only [Finsupp.smul_single, smul_eq_mul, mul_one, Finsupp.single_eq_same]

private theorem sat_degree_iff [Finite P] [TopologicalSpace P] [Topology.IsUpperSet P]
    (m : ℕ) : sat (boundary ℤ P (m + 1)) ↔
    ∀ x : SingularHomology ℤ P m, ∀ n : ℕ, n ≠ 0 → n • x = 0 → x = 0 := by
  let K := orderChainComplex ℤ P
  let j := (ComplexShape.down ℕ).next m
  let S := K.sc' (m + 1) m j
  let E : SingularHomology ℤ P m ≃ₗ[ℤ] S.moduleCatLeftHomologyData.H :=
    ((homologyIsoSingularHomology ℤ P m).symm ≪≫
      ShortComplex.homologyMapIso (K.isoSc' (m + 1) m j (by simp) rfl) ≪≫
      S.moduleCatHomologyIso).toLinearEquiv
  have : HasUniqueDiv S.X₃ :=
    inferInstanceAs (HasUniqueDiv (ChainSpace ℤ P (j + 1)))
  have hf : S.f.hom = boundary ℤ P (m + 1) := by
    change ((orderChainComplex ℤ P).d (m + 1) m).hom = _
    rw [orderChainComplex_d]
    rfl
  rw [← hf]
  exact short_iff S E

/-- Include one degree, apply saturation, and project the resulting filling. -/
private theorem sat_of_flags (h : Saturated (flags P)) (k : ℕ) : sat (boundary ℤ P k) := by
  change ∀ x : C P, x ∈ supported (allowed P) → delta P x = 0 → ∀ n : ℕ, n ≠ 0 →
    ∀ y : C P, y ∈ supported (allowed P) → delta P y = n • x →
      ∃ z, z ∈ supported (allowed P) ∧ delta P z = x at h
  intro x n hn y hy
  have hy' : delta P (put P (k + 1) y) = n • put P k x := by
    rw [d_put, hy, map_nsmul]
  have hz : delta P (put P k x) = 0 := by
    apply nsmul_right_injective hn
    change n • delta P (put P k x) = n • (0 : C P)
    rw [← map_nsmul, ← hy', smul_zero]
    exact d_d (V := LinearExtension P) _
  obtain ⟨z, hmem, he⟩ := h _ (put_mem P x) hz n hn _ (put_mem P y) hy'
  exact ⟨pick P (k + 1) z, by rw [← pick_d P k hmem, he, pick_put]⟩

/-- The finite sum of the fillings for each cardinality gives a filling on flags. -/
private theorem flags_of_sat [Finite P] (h : ∀ k, sat (boundary ℤ P k)) :
    Saturated (flags P) := by
  let := Fintype.ofFinite P
  change ∀ x : C P, x ∈ supported (allowed P) → delta P x = 0 → ∀ n : ℕ, n ≠ 0 →
    ∀ y : C P, y ∈ supported (allowed P) → delta P y = n • x →
      ∃ z, z ∈ supported (allowed P) ∧ delta P z = x
  intro x hx _ n hn y hy hd
  have fill (k : ℕ) : ∃ z, boundary ℤ P k z = pick P k x :=
    h k _ n hn (pick P (k + 1) y) (by rw [← pick_d P k hy, hd, map_nsmul])
  choose z hz using fill
  refine ⟨∑ k ∈ Finset.range (Fintype.card P + 1), put P (k + 1) (z k),
    (supported (allowed P)).sum_mem (fun i _ ↦ put_mem P (z i)), ?_⟩
  rw [map_sum]
  exact (Finset.sum_congr rfl (fun k _ ↦ by rw [d_put, hz])).trans (sum_degrees P hx)

/-- Saturation on augmented flag chains detects torsion-free integral homology. -/
public theorem saturated_flags_iff [Finite P] :
    Saturated (flags P) ↔ TorsionFreeHomologySpace (WithUpperSet P) := by
  let : PartialOrder (WithUpperSet P) := ‹PartialOrder P›
  let : Finite (WithUpperSet P) := Finite.of_equiv P WithUpperSet.toUpperSet
  constructor
  · intro h
    exact ⟨fun m ↦ (sat_degree_iff (WithUpperSet P) m).mp (sat_of_flags P h _)⟩
  · intro h
    refine flags_of_sat P ?_
    rintro (_ | m)
    · exact sat_augmentation P
    · exact (sat_degree_iff (WithUpperSet P) m).mpr (h.out m)

end TopologyByExample.CWTube.Dual
