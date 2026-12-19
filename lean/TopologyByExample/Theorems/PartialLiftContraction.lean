/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PartialLiftCocycle
import Mathlib.Tactic.Abel
import Mathlib.Tactic.TypeStar

/-!
# Finite chain contractions with partial lifts

Construct equivariant operators on free chains in positive degrees.
The identity for a contracting homotopy holds eventually on every
fixed chain. In degrees at least two both operators in the identity
are equivariant, so the identity can be used on orbit chains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Filter

namespace TopologyByExample.PartialLifts

open CWComplexes.CyclicChains

variable {G S T : Type*} [Group G] [MulAction G S] [MulAction G T]

private theorem coordinates [IsCancelSMul G S] :
    ∃ (r : S → S) (c : S → G), (∀ a, c a • r a = a) ∧
      (∀ g : G, ∀ a, r (g • a) = r a) ∧ ∀ g a, c (g • a) = g * c a := by
  let q : S → MulAction.orbitRel.Quotient G S := Quotient.mk _
  let r (a : S) := (q a).out
  have hs (a : S) : ∃ g : G, g • r a = a := Quotient.eq.mp (Quotient.out_eq (q a)).symm
  choose c hc using hs
  have hr (g : G) (a : S) : r (g • a) = r a :=
    congrArg Quotient.out (show q (g • a) = q a from Quotient.eq.mpr ⟨g, rfl⟩)
  refine ⟨r, c, hc, hr, fun g a ↦ ?_⟩
  apply IsCancelSMul.right_cancel _ _ (r a)
  rw [mul_smul, hc, ← hr g a, hc]

private def lin (v : S → T →₀ ℤ) : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ) :=
  Finsupp.lsum ℤ (fun a ↦ LinearMap.smulRight (LinearMap.id (R := ℤ) (M := ℤ)) (v a))

private theorem lin_single (v : S → T →₀ ℤ) (a : S) (m : ℤ) :
    lin v (Finsupp.single a m) = m • v a := by
  simp only [lin, Finsupp.lsum_single, LinearMap.smulRight_apply, LinearMap.id_apply]

private theorem tr_single (g : G) (a : S) (m : ℤ) :
    translate g (Finsupp.single a m) = Finsupp.single (g • a) m := by
  simp only [translate, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]

/-- Lift a family that is eventually equivariant and eventually in the
range of a boundary operator to an equivariant family of fillings. -/
theorem lift [IsCancelSMul G S] (d : (T →₀ ℤ) →ₗ[ℤ] (S →₀ ℤ))
    (de : ∀ g : G, ∀ z, d (translate g z) = translate g (d z))
    (f : Finset G → (S →₀ ℤ) →ₗ[ℤ] (S →₀ ℤ))
    (hf : ∀ z, ∀ᶠ s in atTop, f s z ∈ LinearMap.range d)
    (he : ∀ g : G, ∀ z, ∀ᶠ s in atTop, f s (translate g z) = translate g (f s z)) :
    ∃ F : Finset G → (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ),
      (∀ s (g : G) z, F s (translate g z) = translate g (F s z)) ∧
      ∀ z, ∀ᶠ s in atTop, d (F s z) = f s z := by
  classical
  obtain ⟨r, c, hc, hr, hmul⟩ := coordinates (G := G) (S := S)
  have hex (s : Finset G) (a : S) : ∃ y, f s (Finsupp.single a 1) ∈ LinearMap.range d →
      d y = f s (Finsupp.single a 1) := by
    by_cases h : f s (Finsupp.single a 1) ∈ LinearMap.range d
    · obtain ⟨y, hy⟩ := h
      exact ⟨y, fun _ ↦ hy⟩
    exact ⟨0, fun h' ↦ (h h').elim⟩
  choose v hv using hex
  let F (s : Finset G) := lin (fun a ↦ translate (c a) (v s (r a)))
  refine ⟨F, fun s g z ↦ ?_, fun z ↦ ?_⟩
  · induction z using Finsupp.induction_linear with
    | zero => simp
    | add _ _ ha hb => rw [map_add, map_add, map_add, map_add, ha, hb]
    | single a m =>
      simp only [F, tr_single, lin_single, hr, hmul, translate_mul, map_smul]
  induction z using Finsupp.induction_linear with
  | zero => exact Eventually.of_forall fun s ↦ by simp
  | add _ _ ha hb =>
    filter_upwards [ha, hb] with s hsa hsb
    rw [map_add, map_add, map_add, hsa, hsb]
  | single a m =>
    filter_upwards [hf (Finsupp.single (r a) 1), he (c a) (Finsupp.single (r a) 1)] with s hs hs'
    simp only [F, lin_single]
    rw [map_smul, de, hv s _ hs, ← hs', tr_single, hc, ← map_smul,
      Finsupp.smul_single, smul_eq_mul, mul_one]

/-- On zero-chains of augmentation zero, partial lifts give linear
fillings that are eventually equivariant on each fixed chain. -/
theorem base [IsCancelSMul G S] (hl : PartialLifts G)
    (d : (T →₀ ℤ) →ₗ[ℤ] (S →₀ ℤ))
    (de : ∀ g : G, ∀ z, d (translate g z) = translate g (d z))
    (zero : ∀ z, z ∈ LinearMap.range d ↔ augmentation S z = 0) (a₀ : S) :
    ∃ F : Finset G → (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ), ∀ z, augmentation S z = 0 →
      (∀ᶠ s in atTop, d (F s z) = z) ∧
      ∀ g : G, ∀ᶠ s in atTop, F s (translate g z) = translate g (F s z) := by
  obtain ⟨r, c, hc, hr, hmul⟩ := coordinates (G := G) (S := S)
  obtain ⟨b, hb, hpair⟩ := hl.cocycle d de zero a₀
  let e := Finsupp.single a₀ (1 : ℤ)
  have hex (a : S) : Finsupp.single a 1 - e ∈ LinearMap.range d := by
    rw [zero, map_sub]
    simp only [e, augmentation, Finsupp.lsum_single, LinearMap.id_apply, sub_self]
  choose v hv using hex
  let F (s : Finset G) := lin (fun a ↦ b s (c a) + translate (c a) (v (r a)))
  have boundary (z) : ∀ᶠ s in atTop, d (F s z) = z - augmentation S z • e := by
    induction z using Finsupp.induction_linear with
    | zero => exact Eventually.of_forall fun s ↦ by simp
    | add _ _ ha hb =>
      filter_upwards [ha, hb] with s hsa hsb
      rw [map_add, map_add, map_add, hsa, hsb, add_smul]
      abel
    | single a m =>
      filter_upwards [hb (c a)] with s hs
      have eq : translate (c a) (Finsupp.single (r a) 1) = Finsupp.single a 1 := by
        rw [tr_single, hc]
      simp only [F, lin_single, map_smul, map_add, de, hv, map_sub, hs, e, eq, augmentation,
        Finsupp.lsum_single, LinearMap.id_apply, smul_add, smul_sub, Finsupp.smul_single,
        smul_eq_mul, mul_one]
      abel
  have affine (g : G) (z) : ∀ᶠ s in atTop, F s (translate g z) =
      augmentation S z • b s g + translate g (F s z) := by
    induction z using Finsupp.induction_linear with
    | zero => exact Eventually.of_forall fun s ↦ by simp
    | add _ _ ha hb =>
      filter_upwards [ha, hb] with s hsa hsb
      rw [map_add, map_add, map_add, map_add, map_add, hsa, hsb, add_smul]
      abel
    | single a m =>
      filter_upwards [hpair g (c a)] with s hs
      simp only [F, tr_single, lin_single, hr, hmul, hs, translate_mul, augmentation,
        Finsupp.lsum_single, LinearMap.id_apply, map_smul, map_add, smul_add, add_assoc]
  refine ⟨F, fun z hz ↦ ?_⟩
  constructor
  · simpa only [hz, zero_smul, sub_zero] using boundary z
  · intro g
    simpa only [hz, zero_smul, zero_add] using affine g z

end TopologyByExample.PartialLifts
