/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Symbol

/-!
# The Bott map for a character line

The Bott homomorphism is clutching by the coordinate z on each fibre.
It is natural and additive. Its outer restriction vanishes and its inner
restriction is the difference of a class and its character twist.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y : Base G} {E F : Bundle X}
  (χ ψ : G →* Circle)

theorem twist_one (a : K₀ X) : twist (1 : G →* Circle) a = a := by
  have h (P : Bundle X) : k (P.twist 1) = k P := by
    apply Bundle.Iso.eq
    refine Bundle.iso_conj (ContinuousLinearEquiv.refl ℂ P.V) (fun _ _ ↦ rfl) (fun g v ↦ ?_)
    change ((1 : G →* Circle) g : ℂ) • P.V.act g v = P.V.act g v
    simp
  obtain ⟨P, Q, rfl⟩ := represent a
  rw [map_sub, twist_k, twist_k, h, h]

theorem twist_mul (a : K₀ X) : twist (χ * ψ) a = twist χ (twist ψ a) := by
  have h (P : Bundle X) : k (P.twist (χ * ψ)) = k ((P.twist ψ).twist χ) := by
    apply Bundle.Iso.eq
    refine Bundle.iso_conj (ContinuousLinearEquiv.refl ℂ P.V) (fun _ _ ↦ rfl) (fun g v ↦ ?_)
    change ((χ * ψ) g : ℂ) • P.V.act g v = (χ g : ℂ) • (ψ g : ℂ) • P.V.act g v
    rw [MonoidHom.mul_apply, Circle.coe_mul, mul_smul]
  obtain ⟨P, Q, rfl⟩ := represent a
  simp only [map_sub, twist_k, h]

/-- The character action regarded as an endomorphism. -/
def twistEnd (X : Base G) : AddMonoid.End (K₀ X) := twist χ

theorem twist_pow (X : Base G) (n : ℕ) :
    twistEnd χ X ^ n = twistEnd (χ ^ n) X := by
  induction n with
  | zero =>
    rw [pow_zero, pow_zero]
    exact AddMonoidHom.ext fun _ ↦ (twist_one _).symm
  | succ n ih =>
    rw [pow_succ', pow_succ', ih]
    exact AddMonoidHom.ext fun _ ↦ (twist_mul _ _ _).symm

/-- Clutch by multiplication by the coordinate on the unit circle. -/
def coordinate (E : Bundle X) : Clutch χ E (E.twist χ) := by
  let Y := X.prod (equator χ)
  let f := fun p : Y ↦ (p.2 : ℂ) • (1 : E.V →L[ℂ] E.V)
  let r := fun p : Y ↦ ((p.2 : ℂ)⁻¹) • (1 : E.V →L[ℂ] E.V)
  have cf : Continuous f := continuous_snd.subtypeVal.smul continuous_const
  have cr : Continuous r :=
    (continuous_snd.subtypeVal.inv₀ fun p : X × Circle ↦ p.2.coe_ne_zero).smul continuous_const
  refine ⟨⟨f, cf, ?_, ?_⟩, ⟨r, cr, ?_, ?_⟩, fun p v _ ↦ ?_, fun p v _ ↦ ?_⟩
  · intro p v h
    change E.p p.1 ((p.2 : ℂ) • v) = (p.2 : ℂ) • v
    rw [map_smul, show E.p p.1 v = v from h]
  · intro g p v _
    change ((χ g * p.2 : Circle) : ℂ) • E.V.act g v =
      (χ g : ℂ) • E.V.act g ((p.2 : ℂ) • v)
    rw [Circle.coe_mul, mul_smul, map_smul]
  · intro p v h
    change E.p p.1 (((p.2 : ℂ)⁻¹) • v) = ((p.2 : ℂ)⁻¹) • v
    rw [map_smul, show E.p p.1 v = v from h]
  · intro g p v _
    change (((χ g * p.2 : Circle) : ℂ)⁻¹) • ((χ g : ℂ) • E.V.act g v) =
      E.V.act g (((p.2 : ℂ)⁻¹) • v)
    rw [Circle.coe_mul, mul_inv_rev, mul_smul, inv_smul_smul₀ (χ g).coe_ne_zero, map_smul]
  · exact inv_smul_smul₀ p.2.coe_ne_zero v
  · exact smul_inv_smul₀ p.2.coe_ne_zero v

theorem coordinate_apply (E : Bundle X) (x : X) (z : Circle) (v : E.V) :
    (coordinate χ E).f.a (x, z) v = (z : ℂ) • v := rfl

theorem coordinate_iso (h : E.Iso F) :
    symbol (coordinate χ E) = symbol (coordinate χ F) := by
  obtain ⟨l⟩ := Bridge.nonempty h
  apply symbol_congr l (l.twist χ)
  intro x z v _
  exact (map_smul (l.f.a x) (z : ℂ) v).symm

theorem coordinate_add (E F : Bundle X) :
    symbol (coordinate χ (E.add F)) = symbol (coordinate χ E) + symbol (coordinate χ F) := by
  rw [← symbol_add]
  exact symbol_eq fun _ _ _ _ ↦ rfl

/-- Bott homomorphism for a complex representation line. -/
def bott : K₀ X →+ K₀ (X.prod (sphere χ)) :=
  lift (fun E ↦ symbol (coordinate χ E)) (fun _ _ h ↦ coordinate_iso χ h) (coordinate_add χ)

theorem bott_k (E : Bundle X) : bott χ (k E) = symbol (coordinate χ E) := lift_k _ _ _ _

theorem pull_bott (f : Base.Map Y X) (a : K₀ X) :
    pull (f.across (sphere χ)) (bott χ a) = bott χ (pull f a) := by
  obtain ⟨P, Q, rfl⟩ := represent a
  simp only [map_sub, pull_k, bott_k, symbol_pull]
  rfl

theorem south_bott (a : K₀ X) : pull (south X χ) (bott χ a) = a - twist χ a := by
  obtain ⟨P, Q, rfl⟩ := represent a
  simp only [map_sub, bott_k, symbol_south, twist_k]
  abel

theorem north_bott (a : K₀ X) : pull (north X χ) (bott χ a) = 0 := by
  obtain ⟨P, Q, rfl⟩ := represent a
  rw [map_sub, bott_k, bott_k, map_sub, symbol_north, symbol_north, sub_zero]

end TopologyByExample.MaltsevCompact.K
