/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Base

/-!
# Descent through the pinched earring

The only identifications are those at the ends of the collar and torus,
and the common interval along the base of the torus.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval

namespace TopologyByExample.EarringTorus

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x) {Y : Type}

private theorem bend_eq {r t u : I} (hr : r ≠ 0) (he : bend r t = bend r u) :
    t = u ∨ t = 0 ∧ u = 1 ∨ t = 1 ∧ u = 0 := by
  have h₁ := congrArg Prod.fst he
  have h₂ := congrArg Prod.snd he
  dsimp [bend] at h₁ h₂
  by_cases hz : r.val * t.val * (1 - t.val) = 0
  · have hy := h₁.symm.trans hz
    have hr' : r.val ≠ 0 := fun h ↦ hr (Subtype.ext h)
    simp only [mul_eq_zero, sub_eq_zero, hr', false_or] at hz hy
    rcases hz with ht | ht <;> rcases hy with hu | hu
    · exact .inl (Subtype.ext (ht.trans hu.symm))
    · exact .inr (.inl ⟨Subtype.ext ht, Subtype.ext hu.symm⟩)
    · exact .inr (.inr ⟨Subtype.ext ht.symm, Subtype.ext hu⟩)
    · exact .inl (Subtype.ext (ht.symm.trans hu))
  rw [← h₁] at h₂
  exact .inl (Subtype.ext (mul_left_cancel₀ hz h₂))

/-- Compatible prescriptions on the three charts. -/
structure Data (Y : Type) where
  /-- On the original space. -/
  onBase : K → Y
  /-- On the collar. -/
  onCollar : I → I → Y
  /-- On the earring sheets. -/
  onSheet : I → HawaiianEarring → Y
  /-- The collar attaches at the given loop. -/
  bottom : ∀ t, onCollar 0 t = onBase (a t)
  /-- Angular periodicity. -/
  periodic : ∀ r, onCollar r 1 = onCollar r 0
  /-- The origins trace the free rim. -/
  along : ∀ t, onSheet t HawaiianEarring.origin = onCollar 1 t
  /-- The terminal earring is collapsed. -/
  last : ∀ z, onSheet 1 z = onCollar 1 0

variable {a} (d : Data a Y)

namespace Data

/-- The map from the parametrising sum. -/
def raw : Source K → Y :=
  Sum.elim d.onBase (Sum.elim (fun p ↦ d.onCollar p.1 p.2) (fun p ↦ d.onSheet p.1 p.2))

private theorem onBase_eq {y r t} (he : base a y = collar a r t) :
    d.onBase y = d.onCollar r t := by
  have h := congrArg Subtype.val he
  have h₁ : y = a t := congrArg Prod.fst h
  have h₂ : (0 : ℝ) = r.val := congrArg (fun p ↦ p.2.1) h
  rw [← show (0 : I) = r from Subtype.ext h₂, h₁, d.bottom]

private theorem onCollar_eq {r t s u} (he : collar a r t = collar a s u) :
    d.onCollar r t = d.onCollar s u := by
  have h := congrArg Subtype.val he
  have h₁ : a t = a u := congrArg Prod.fst h
  have h₂ : r = s := Subtype.ext (congrArg (fun p ↦ p.2.1) h)
  subst s
  by_cases hr : r = 0
  · rw [hr, d.bottom, d.bottom, h₁]
  rcases bend_eq hr (t := t) (u := u) (congrArg (fun p ↦ p.2.2.1) h) with
    rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · exact (d.periodic _).symm
  · exact d.periodic _

private theorem onSeam {r t u z} (he : collar a r t = sheet a u z) :
    d.onCollar r t = d.onSheet u z := by
  by_cases hu : u = 1
  · rw [hu, d.last]
    rw [hu, sheet_end] at he
    exact d.onCollar_eq he
  have hz : (1 - u.val) • z.val = (0 : ℝ × ℝ) :=
    congrArg (fun p ↦ p.2.2.2) (congrArg Subtype.val he.symm)
  have hz' : z = HawaiianEarring.origin :=
    Subtype.ext ((smul_eq_zero.mp hz).resolve_left fun h ↦ hu (Subtype.ext (sub_eq_zero.mp h).symm))
  rw [hz', d.along]
  rw [hz', sheet_origin] at he
  exact d.onCollar_eq he

private theorem onSheet_eq {t z u w} (he : sheet a t z = sheet a u w) :
    d.onSheet t z = d.onSheet u w := by
  by_cases ht : t = 1
  · rw [ht, d.last]
    rw [ht, sheet_end] at he
    exact d.onSeam he
  by_cases hu : u = 1
  · rw [hu, d.last]
    rw [hu, sheet_end] at he
    exact (d.onSeam he.symm).symm
  have h := congrArg Subtype.val he
  have hb : bend 1 t = bend 1 u := congrArg (fun p ↦ p.2.2.1) h
  have heq := (bend_eq one_ne_zero hb).resolve_right fun h ↦ h.elim
    (fun h ↦ hu h.2) (fun h ↦ ht h.1)
  subst u
  have hs : (1 - t.val) • z.val = (1 - t.val) • w.val := congrArg (fun p ↦ p.2.2.2) h
  have hn : 1 - t.val ≠ 0 := fun h ↦ ht (Subtype.ext (sub_eq_zero.mp h).symm)
  rw [show z = w from Subtype.ext (smul_right_injective _ hn hs)]

private theorem compatible (v w : Source K) (h : glue a v = glue a w) :
    d.raw v = d.raw w := by
  rcases v with y | ⟨r,t⟩ | ⟨t,z⟩ <;> rcases w with y' | ⟨s,u⟩ | ⟨u,w⟩
  · exact congrArg d.onBase (congrArg (fun p ↦ p.val.1) h)
  · exact d.onBase_eq h
  · exact (zero_ne_one (α := ℝ) (congrArg (fun p ↦ p.val.2.1) h)).elim
  · exact (d.onBase_eq h.symm).symm
  · exact d.onCollar_eq h
  · exact d.onSeam h
  · exact (zero_ne_one (α := ℝ) (congrArg (fun p ↦ p.val.2.1) h.symm)).elim
  · exact (d.onSeam h.symm).symm
  · exact d.onSheet_eq h

/-- Descend through the quotient. -/
def lift (v : Space a) : Y := d.raw (glue_surjective a v).choose

@[simp]
theorem lift_glue (v : Source K) : d.lift (glue a v) = d.raw v :=
  d.compatible _ _ (glue_surjective a _).choose_spec

@[simp]
theorem lift_base (y : K) : d.lift (base a y) = d.onBase y :=
  d.lift_glue _

@[simp]
theorem lift_collar (r t : I) : d.lift (collar a r t) = d.onCollar r t :=
  d.lift_glue _

@[simp]
theorem lift_sheet (t : I) (z : HawaiianEarring) : d.lift (sheet a t z) = d.onSheet t z :=
  d.lift_glue _

end Data

end TopologyByExample.EarringTorus
