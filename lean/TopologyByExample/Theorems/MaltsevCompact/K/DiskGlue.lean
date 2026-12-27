/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Line

/-!
# Pasting maps over disks and representation spheres

Polar coordinates and the two-disk presentation are compact quotient
maps. They permit gluing continuous families of matrices, including the
radial extension of an equivariant family on the equator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval OnePoint
open NormedSpace

variable {G : Type} [Group G] {X Y Z : Base G}

/-- Apply a base map in the second component. -/
abbrev Base.Map.along (X : Base G) (f : Base.Map Y Z) : Base.Map (X.prod Y) (X.prod Z) :=
  ⟨fun p ↦ (p.1, f p.2), continuous_fst.prodMk (f.cont.comp continuous_snd),
    fun a p ↦ Prod.ext rfl (f.equiv a p.2)⟩

/-- Apply a base map in the first component. -/
abbrev Base.Map.across (f : Base.Map X Y) (Z : Base G) : Base.Map (X.prod Z) (Y.prod Z) :=
  ⟨fun p ↦ (f p.1, p.2), (f.cont.comp continuous_fst).prodMk continuous_snd,
    fun a p ↦ Prod.ext (f.equiv a p.1) rfl⟩

/-- Insert a fixed point in the second component. -/
def Base.sectionAt (X : Base G) {y : Y} (hy : ∀ g, Y.act g y = y) : Base.Map X (X.prod Y) :=
  ⟨fun x ↦ (x, y), continuous_id.prodMk continuous_const, fun g _ ↦ Prod.ext rfl (hy g).symm⟩

/-- Descent of a continuous function, allowing an untopologized choice of section. -/
theorem of_quotient {A B C : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace C] {p : A → B} (hp : IsQuotientMap p) {f : A → C}
    (hf : Continuous f) (he : ∀ x y, p x = p y → f x = f y) :
    ∃ h : B → C, Continuous h ∧ ∀ x, h (p x) = f x := by
  choose s hs using hp.surjective
  have e (x : A) := he (s (p x)) x (hs _)
  exact ⟨f ∘ s, hp.continuous_iff.mpr (hf.congr fun x ↦ (e x).symm), e⟩

variable {A C : Type} [TopologicalSpace A] [TopologicalSpace C] [CompactSpace A] [T2Space A]

theorem paste {f g : A × Disk → C} (hf : Continuous f) (hg : Continuous g)
    (he : ∀ x u, f (x, rim u) = g (x, rim u)) :
    ∃ h : A × OnePoint ℂ → C, Continuous h ∧
      (∀ x z, h (x, inside z) = f (x, z)) ∧ ∀ x z, h (x, outside z) = g (x, z) := by
  let q : (A × Disk) ⊕ (A × Disk) → A × OnePoint ℂ :=
    Sum.elim (fun p ↦ (p.1, inside p.2)) (fun p ↦ (p.1, outside p.2))
  have hq : IsQuotientMap q := by
    refine .of_surjective_continuous ?_ (continuous_sum_dom.mpr
      ⟨continuous_fst.prodMk (continuous_inside.comp continuous_snd),
        continuous_fst.prodMk (continuous_outside.comp continuous_snd)⟩)
    rintro ⟨x, z⟩
    rcases charts_cover z with ⟨z, rfl⟩ | ⟨z, rfl⟩
    · exact ⟨.inl (x, z), rfl⟩
    · exact ⟨.inr (x, z), rfl⟩
  have hm (x y : A × Disk) (e : q (.inl x) = q (.inr y)) : f x = g y := by
    obtain ⟨a, ha, hb⟩ := eq_chart (congrArg Prod.snd e)
    have h : x.1 = y.1 := congrArg (Prod.fst : A × OnePoint ℂ → A) e
    have h₁ : x = (x.1, rim a) := Prod.ext rfl ha
    have h₂ : y = (x.1, rim a) := Prod.ext h.symm hb
    exact (congrArg f h₁).trans ((he x.1 a).trans (congrArg g h₂.symm))
  have hk : Continuous (Sum.elim f g) := continuous_sum_dom.mpr ⟨hf, hg⟩
  have hj (x y) (e : q x = q y) : Sum.elim f g x = Sum.elim f g y := by
    rcases x with x | x <;> rcases y with y | y
    · have h : x.1 = y.1 := congrArg (Prod.fst : A × OnePoint ℂ → A) e
      exact congrArg f (Prod.ext h (inside_inj (congrArg Prod.snd e)))
    · exact hm _ _ e
    · exact (hm _ _ e.symm).symm
    · have h : x.1 = y.1 := congrArg (Prod.fst : A × OnePoint ℂ → A) e
      exact congrArg g (Prod.ext h (outside_inj (congrArg Prod.snd e)))
  obtain ⟨h, hc, eq⟩ := of_quotient hq hk hj
  exact ⟨h, hc, fun x z ↦ eq (.inl (x, z)), fun x z ↦ eq (.inr (x, z))⟩

/-- Polar coordinates. -/
def polar (t : I) (z : Circle) : Disk :=
  ⟨(t : ℝ) • (z : ℂ), mem_closedBall_zero_iff.mpr (by
    rw [norm_smul, Real.norm_of_nonneg t.property.1, Circle.norm_coe, mul_one]
    exact t.property.2)⟩

theorem norm_polar (t : I) (z : Circle) : ‖(polar t z : ℂ)‖ = (t : ℝ) := by
  change ‖(t : ℝ) • (z : ℂ)‖ = _
  rw [norm_smul, Real.norm_of_nonneg t.property.1, Circle.norm_coe, mul_one]

theorem continuous_polar : Continuous (uncurry polar) :=
  (continuous_fst.subtypeVal.smul continuous_snd.subtypeVal).subtype_mk _

theorem polar_one (z : Circle) : polar 1 z = rim z :=
  Subtype.ext (one_smul ℝ (z : ℂ))

theorem polar_zero (z w : Circle) : polar 0 z = polar 0 w :=
  Subtype.ext ((zero_smul ℝ (z : ℂ)).trans (zero_smul ℝ (w : ℂ)).symm)

theorem polar_eq {t s : I} {z w : Circle} (he : polar t z = polar s w) :
    t = s ∧ (t = 0 ∨ z = w) := by
  have h : t = s := Subtype.ext ((norm_polar t z).symm.trans
    ((congrArg (fun u : Disk ↦ ‖(u : ℂ)‖) he).trans (norm_polar s w)))
  subst s
  refine ⟨rfl, or_iff_not_imp_left.mpr fun ht ↦ Circle.ext ?_⟩
  exact smul_right_injective ℂ (show (t : ℝ) ≠ 0 from fun h ↦ ht (Subtype.ext h))
    (congrArg Subtype.val he)

theorem polar_surj (w : Disk) : ∃ t z, polar t z = w := by
  by_cases h : (w : ℂ) = 0
  · exact ⟨0, 1, Subtype.ext ((zero_smul ℝ (1 : ℂ)).trans h.symm)⟩
  exact ⟨⟨‖(w : ℂ)‖, norm_nonneg _, mem_closedBall_zero_iff.mp w.property⟩,
    ⟨NormedSpace.normalize (w : ℂ), mem_sphere_zero_iff_norm.mpr (norm_normalize h)⟩,
    Subtype.ext (norm_smul_normalize (w : ℂ))⟩

theorem polar_rotate (t : I) (a z : Circle) : polar t (a * z) = rim a * polar t z :=
  Subtype.ext (mul_smul_comm (t : ℝ) (a : ℂ) (z : ℂ)).symm

theorem polar_paste {f : A × I × Circle → C} (hf : Continuous f)
    (he : ∀ x z w, f (x, 0, z) = f (x, 0, w)) :
    ∃ h : A × Disk → C, Continuous h ∧ ∀ x t z, h (x, polar t z) = f (x, t, z) := by
  let q := fun p : A × I × Circle ↦ (p.1, polar p.2.1 p.2.2)
  have hq : IsQuotientMap q := by
    refine .of_surjective_continuous ?_ (continuous_fst.prodMk
      (continuous_polar.comp continuous_snd))
    rintro ⟨x, w⟩
    obtain ⟨t, z, rfl⟩ := polar_surj w
    exact ⟨(x, t, z), rfl⟩
  have hh (p r) (e : q p = q r) : f p = f r := by
    rcases p with ⟨x, t, z⟩
    rcases r with ⟨y, s, w⟩
    obtain rfl : x = y := congrArg Prod.fst e
    obtain ⟨rfl, h⟩ := polar_eq (show polar t z = polar s w from congrArg Prod.snd e)
    rcases h with rfl | rfl
    · exact he _ _ _
    · rfl
  obtain ⟨h, hc, e⟩ := of_quotient hq hf hh
  exact ⟨h, hc, fun x t z ↦ e (x, t, z)⟩

end TopologyByExample.MaltsevCompact.K
