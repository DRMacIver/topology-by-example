/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Relative

/-!
# Extension from a relative class on a compact pair

Two equivariant maps from compact domains cover the target. If the
first is one-to-one outside the image of the second, a class on the
first domain trivial on the overlap extends to the target, trivially on
the second domain. Descend the normalized representative through the
quotient from the disjoint union.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

variable {A : Base G} {f : Base.Map X Z} {g : Base.Map Y Z}

/-- A cover of one compact space by two equivariant images. -/
def Cover (f : Base.Map X Z) (g : Base.Map Y Z) : Prop :=
  ∀ z, (∃ x, f x = z) ∨ ∃ y, g y = z

namespace Cover

theorem paste {V : Type} [TopologicalSpace V] (h : Cover f g)
    {a : X → V} {b : Y → V} (ha : Continuous a) (hb : Continuous b)
    (hf : ∀ x x', f x = f x' → a x = a x') (hg : ∀ y y', g y = g y' → b y = b y')
    (he : ∀ x y, f x = g y → a x = b y) :
    ∃ c : Z → V, Continuous c ∧ (∀ x, c (f x) = a x) ∧ ∀ y, c (g y) = b y := by
  let q := Sum.elim f.toFun g.toFun
  have hq : IsQuotientMap q := by
    refine .of_surjective_continuous ?_ (continuous_sum_dom.mpr ⟨f.cont, g.cont⟩)
    intro z
    rcases h z with ⟨x,hx⟩ | ⟨y,hy⟩
    · exact ⟨.inl x,hx⟩
    · exact ⟨.inr y,hy⟩
  have hu : Continuous (Sum.elim a b) := continuous_sum_dom.mpr ⟨ha, hb⟩
  have e (p r) (hr : q p = q r) : Sum.elim a b p = Sum.elim a b r := by
    rcases p with x | y <;> rcases r with u | v
    · exact hf x u hr
    · exact he x v hr
    · exact (he u y hr.symm).symm
    · exact hg y v hr
  obtain ⟨c, hc, ec⟩ := of_quotient hq hu e
  exact ⟨c, hc, fun x ↦ ec (.inl x), fun y ↦ ec (.inr y)⟩

theorem projectors (h : Cover f g) (E : Bundle X) (c : Idem E.V)
    (hf : ∀ x x', f x = f x' → E.p x = E.p x')
    (he : ∀ x y, f x = g y → E.p x = c.p) :
    ∃ P : Bundle Z, P.pull f = E ∧ P.pull g = c.bundle Y := by
  obtain ⟨p, hp, h₁, h₂⟩ := h.paste (a := E.p) (b := fun _ ↦ c.p) E.cont continuous_const
    hf (fun _ _ _ ↦ rfl) he
  let P : Bundle Z := {
    V := E.V
    p := p
    cont := hp
    idem := by
      intro z v
      rcases h z with ⟨x,rfl⟩ | ⟨y,rfl⟩
      · rw [h₁, E.idem]
      · rw [h₂, c.idem]
    equiv := by
      intro u z v
      rcases h z with ⟨x,rfl⟩ | ⟨y,rfl⟩
      · rw [← f.equiv, h₁, h₁, E.equiv]
      · rw [← g.equiv, h₂, h₂, c.equiv] }
  refine ⟨P, ?_, ?_⟩
  · have h₃ : (fun x ↦ p (f x)) = E.p := funext h₁
    unfold P Bundle.pull
    simp only [h₃]
  · have h₃ : (fun y ↦ p (g y)) = fun _ ↦ c.p := funext h₂
    unfold P Bundle.pull Idem.bundle
    simp only [h₃]

/-- Extension across the complement of a relative compact subspace. -/
theorem excision [Finite G] (h : Cover f g)
    (hf : ∀ x x', f x = f x' → x = x' ∨ ∃ y, f x = g y)
    (i : Base.Map A X) (hi : Injective i)
    (he : ∀ x y, f x = g y → ∃ a, i a = x)
    {q : K₀ X} (hq : pull i q = 0) : ∃ r : K₀ Z, pull f r = q ∧ pull g r = 0 := by
  obtain ⟨E, c, hq', hc⟩ := relative i hi hq
  have e (x y) (hxy : f x = g y) : E.p x = c.p := by
    obtain ⟨a, rfl⟩ := he x y hxy
    exact hc a
  have hi' (x x') (hxx : f x = f x') : E.p x = E.p x' := by
    rcases hf x x' hxx with rfl | ⟨y,hy⟩
    · rfl
    · exact (e x y hy).trans (e x' y (hxx.symm.trans hy)).symm
  obtain ⟨P, hp, hp'⟩ := h.projectors E c hi' e
  refine ⟨k P - k (c.bundle Z), ?_, ?_⟩
  · rw [map_sub, pull_k, pull_k, hp, hq']
  · rw [map_sub, pull_k, pull_k, hp']
    exact sub_self _

end Cover

end TopologyByExample.MaltsevCompact.K
