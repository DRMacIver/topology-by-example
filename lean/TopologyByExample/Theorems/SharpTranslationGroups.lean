/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Actions by left translations

If all homeomorphisms are left translations, evaluation at the identity recovers
the translating element. When every left translation is also a homeomorphism,
the given group acts sharply transitively and determines the algebraic properties
of the full homeomorphism group.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.HomeoGroups

variable {G : Type} [Group G] [TopologicalSpace G]
  (L : G → G ≃ₜ G) (hl : ∀ g x, L g x = g * x)
  (ht : ∀ f : G ≃ₜ G, ∃ g, ∀ x, f x = g * x)

include hl ht in
/-- Exactly one translation sends a given point to another. -/
theorem sharp_of_translations : UniquelyHomogeneousSpace G where
  out x y := by
    refine ⟨L (y * x⁻¹), (hl _ _).trans (inv_mul_cancel_right _ _), fun f hf ↦ ?_⟩
    obtain ⟨a, ha⟩ := ht f
    have he : a = y * x⁻¹ := mul_right_cancel
      (((ha x).symm.trans hf).trans (inv_mul_cancel_right y x).symm)
    exact Homeomorph.ext fun z ↦ by rw [ha, hl, he]

include ht in
/-- Evaluation at the identity embeds the homeomorphisms into the group. -/
theorem countable_of_translations [Countable G] : CountableHomeomorphismGroup G := by
  refine ⟨Function.Injective.countable (f := fun e : G ≃ₜ G ↦ e 1) ?_⟩
  intro f g he
  obtain ⟨a, ha⟩ := ht f
  obtain ⟨b, hb⟩ := ht g
  have hab : a = b := mul_right_cancel ((ha 1).symm.trans (he.trans (hb 1)))
  exact Homeomorph.ext fun z ↦ by rw [ha, hb, hab]

include ht in
/-- Commuting group elements induce commuting translations. -/
theorem comm_of_translations (h : ∀ a b : G, a * b = b * a) :
    AbelianHomeomorphismGroup G where
  out f g := by
    obtain ⟨a, ha⟩ := ht f
    obtain ⟨b, hb⟩ := ht g
    apply Homeomorph.ext
    intro x
    change g (f x) = f (g x)
    rw [ha, hb, ha, hb, ← mul_assoc, h b a, mul_assoc]

include hl in
/-- A noncommuting pair remains noncommuting when acting by translations. -/
theorem noncomm_of_translations (h : ∃ a b : G, a * b ≠ b * a) :
    ¬ AbelianHomeomorphismGroup G := by
  obtain ⟨a, b, hab⟩ := h
  intro hc
  have he := DFunLike.congr_fun (hc.out (L b) (L a)) 1
  exact hab (by simpa only [Homeomorph.trans_apply, hl, mul_one] using he)

omit [TopologicalSpace G] in
private theorem iterate_translation {a : G} {f : G → G} (hf : ∀ x, f x = a * x)
    (n : ℕ) (x : G) : f^[n] x = a ^ n * x := by
  induction n with
  | zero => simp
  | succ n ih => rw [Function.iterate_succ_apply', hf, ih, pow_succ', mul_assoc]

include ht in
/-- The order of a translating element gives a period of the homeomorphism. -/
theorem torsion_of_translations (h : ∀ a : G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) :
    TorsionHomeomorphismGroup G where
  out f := by
    obtain ⟨a, ha⟩ := ht f
    obtain ⟨n, hn, he⟩ := h a
    exact ⟨n, hn, funext fun x ↦ by rw [iterate_translation ha, he, one_mul, id_eq]⟩

include hl in
/-- A translation by an element of infinite order never has a positive period. -/
theorem aperiodic_of_translations (h : ∃ a : G, ∀ n : ℕ, 0 < n → a ^ n ≠ 1) :
    ¬ TorsionHomeomorphismGroup G := by
  obtain ⟨a, ha⟩ := h
  intro hp
  obtain ⟨n, hn, he⟩ := hp.out (L a)
  have hx := iterate_translation (hl a) n 1
  rw [he, id_eq, mul_one] at hx
  exact ha n hn hx.symm

include hl in
/-- A translation of a Boolean group interchanges the two points it connects. -/
theorem bi_of_translations (h : ∀ a : G, a⁻¹ = a) : BihomogeneousSpace G where
  out x y := by
    refine ⟨L (y * x⁻¹), (hl _ _).trans (inv_mul_cancel_right _ _), ?_⟩
    rw [hl, ← h (y * x⁻¹)]
    simp [mul_assoc]

include ht in
/-- Interchanging the identity and a point forces that point to be its own inverse. -/
theorem nonbool_of_translations (h : ∃ a : G, a⁻¹ ≠ a) : ¬ BihomogeneousSpace G := by
  obtain ⟨a, ha⟩ := h
  intro hb
  obtain ⟨f, h1, h2⟩ := hb.out 1 a
  obtain ⟨b, hf⟩ := ht f
  rw [hf, mul_one] at h1
  rw [hf, h1] at h2
  exact ha (mul_right_cancel ((inv_mul_cancel a).trans h2.symm))

end TopologyByExample.HomeoGroups
