/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.FiniteT0SmallSplitting
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Beat-point reduction for two-colour splittings

If a nonmaximal point has only one maximal point above it, choose a maximal
nonmaximal point above the given one. Its strict upper set consists of that single
maximum, so moving the chosen point up to it gives a monotone retraction.
Dually one can move a point down.

Pull a splitting back along this retraction, correcting each vertex potential
by the label of the move from the image back to the original vertex. The triangle
law then gives the potential equation on each monochromatic edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SmallSplitting

open EdgePath Set

variable {X G : Type} [PartialOrder X] [Group G] {L : Edge X → G}

/-- A nonmaximal point with fewer than two maximal points above it yields an up beat point. -/
private theorem exists_raise [Finite X] (x : X) (hx : ¬ IsMax x)
    (hc : ¬ 2 ≤ {a : X | IsMax a ∧ x ≤ a}.ncard) :
    ∃ (s : Set X) (_ : Nat.card s < Nat.card X) (r : X → s),
      Monotone r ∧ ∀ a, a ≤ (r a).val := by
  classical
  have hs : {a : X | IsMax a ∧ x ≤ a}.Subsingleton :=
    ncard_le_one_iff_subsingleton.mp (by omega)
  obtain ⟨y, hxy, hy, hmax⟩ := exists_maximal_ge_of_wellFoundedGT (fun a ↦ ¬ IsMax a) x hx
  obtain ⟨z, hyz, -, hz⟩ := exists_maximal_ge_of_wellFoundedGT (fun _ : X ↦ True) y trivial
  have hzm : IsMax z := fun _ h ↦ hz trivial h
  have hne : z ≠ y := fun e ↦ hy (e ▸ hzm)
  have hbeat : ∀ a, y < a → z = a := by
    intro a ha
    have ham : IsMax a := by
      by_contra hn
      exact ha.not_ge (hmax hn ha.le)
    exact hs ⟨hzm, hxy.trans hyz⟩ ⟨ham, hxy.trans ha.le⟩
  let s := {a : X | a ≠ y}
  have hcard : Nat.card s < Nat.card X := by
    rw [Nat.card_coe_set_eq, ← ncard_univ]
    exact ncard_lt_ncard ⟨subset_univ _, fun h ↦ h (mem_univ y) rfl⟩
  let r : X → s := fun a ↦ if e : a = y then ⟨z, hne⟩ else ⟨a, e⟩
  have hr (a : X) : a ≤ (r a).val := by
    by_cases e : a = y
    · simpa [r, e] using hyz
    · simp [r, e]
  refine ⟨s, hcard, r, ?_, hr⟩
  intro a b hab
  change (r a).val ≤ (r b).val
  by_cases e : a = y
  · subst a
    rcases hab.eq_or_lt with rfl | h
    · exact le_rfl
    · simp [r, h.ne', hbeat b h]
  · simpa [r, e] using hab.trans (hr b)

private theorem extend (hL : IsCocycle L) (s : Set X) (r : X → s) (hr : Monotone r)
    (hdir : (∀ a, a ≤ (r a).val) ∨ (∀ a, (r a).val ≤ a))
    (ih : ∀ M : Edge s → G, IsCocycle M → Splits M) : Splits L := by
  let M : Edge s → G := fun e ↦ L ⟨(e.val.1.val, e.val.2.val), e.property⟩
  have hm : IsCocycle M := fun a b c hab hbc ↦ hL a.val b.val c.val hab hbc
  obtain ⟨c, u, hu⟩ := ih M hm
  have he (a b : s) (hab : a ≤ b) : eps M a b = eps L a.val b.val := by
    rcases hab.eq_or_lt with rfl | h
    · simp
    rw [eps_of_lt M h, eps_of_lt L (show a.val < b.val from h)]
  obtain ⟨v, hv⟩ : ∃ v : X → G, ∀ a b, a ≤ b →
      v a * eps L a b = eps L (r a).val (r b).val * v b := by
    rcases hdir with h | h
    · refine ⟨fun a ↦ (eps L a (r a).val)⁻¹, fun a b hab ↦ ?_⟩
      rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, eps_mul hL (h a) (hr hab),
        eq_mul_inv_iff_mul_eq, eps_mul hL hab (h b)]
    · refine ⟨fun a ↦ eps L (r a).val a, fun a b hab ↦ ?_⟩
      rw [eps_mul hL (h a) hab, eps_mul hL (show (r a).val ≤ (r b).val from hr hab) (h b)]
  refine ⟨fun a ↦ c (r a), fun a ↦ u (r a) * v a, fun a b hab hc ↦ ?_⟩
  rw [mul_assoc, hv a b hab, ← he _ _ (hr hab), ← mul_assoc, hu _ _ (hr hab) hc]

/-- It suffices to split cocycles on posets with at least two maximal points above and
two minimal points below each nonextremal point. -/
theorem splits_of_reduction
    (step : ∀ {X : Type} [PartialOrder X] [Finite X] {G : Type} [Group G] {L : Edge X → G},
      Nat.card X ≤ 12 → (∀ x : X, ¬ IsMax x → ¬ IsMin x →
        2 ≤ {a : X | IsMax a ∧ x ≤ a}.ncard ∧ 2 ≤ {b : X | IsMin b ∧ b ≤ x}.ncard) →
        IsCocycle L → Splits L)
    {X : Type} [PartialOrder X] [Finite X] {G : Type} [Group G] {L : Edge X → G}
    (hc : Nat.card X ≤ 12) (hL : IsCocycle L) : Splits L := by
  by_cases h : ∀ x : X, ¬ IsMax x → ¬ IsMin x →
      2 ≤ {a : X | IsMax a ∧ x ≤ a}.ncard ∧ 2 ≤ {b : X | IsMin b ∧ b ≤ x}.ncard
  · exact step hc h hL
  obtain ⟨x, hx⟩ := not_forall.mp h
  obtain ⟨hm, hx⟩ := not_imp.mp hx
  obtain ⟨hn, hx⟩ := not_imp.mp hx
  rcases not_and_or.mp hx with h | h
  · obtain ⟨s, hs, r, hr, ht⟩ := exists_raise x hm h
    exact extend hL s r hr (.inl ht) fun _ hM ↦
      splits_of_reduction step (hs.le.trans hc) hM
  · obtain ⟨s, hs, r, hr, ht⟩ := exists_raise (X := Xᵒᵈ) x hn h
    exact extend hL s r (fun _ _ hab ↦ hr hab) (.inr ht) fun _ hM ↦
      splits_of_reduction step (hs.le.trans hc) hM
termination_by Nat.card X

assert_standard_axioms splits_of_reduction

end TopologyByExample.FinitePoset.SmallSplitting
