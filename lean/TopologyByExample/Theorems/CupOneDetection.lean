/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerCup
public import TopologyByExample.Spaces.CWPowerClasses
import TopologyByExample.Spaces.CWPowerSuspensionClasses

/-!
# Transferring detection by the cup-one square

Injectivity on third homology modulo two lets us write any three-cocycle
as a pullback up to a coboundary. Surjectivity on fifth homology then
detects nonvanishing of its cup-one square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWPower

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

/-- A surjection on homology detects coboundaries among cocycles by pullback. -/
theorem exact_of_pull (p : C(X, Y)) (hs : Function.Surjective (singularHomologyMap F p (n + 1)))
    (a : Co Y (n + 1)) (ha : δ a = 0) (he : Exact (pull p a)) : Exact a := by
  have hp : δ (pull p a) = 0 := by simp [ha]
  have hz := (cls_zero_iff _ hp).mpr he
  rw [cls_pull _ _ ha] at hz
  apply (cls_zero_iff a ha).mp
  refine LinearMap.ext fun x ↦ ?_
  obtain ⟨z, rfl⟩ := hs x
  exact LinearMap.congr_fun hz z

/-- An injection on homology makes every cocycle cohomologous to a pullback. -/
theorem exists_pull (p : C(X, Y)) (hi : Function.Injective (singularHomologyMap F p (n + 1)))
    (a : Co X (n + 1)) (ha : δ a = 0) :
    ∃ b : Co Y (n + 1), δ b = 0 ∧ Exact (a + pull p b) := by
  obtain ⟨s, hs⟩ := (singularHomologyMap F p (n + 1)).hom.exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr hi)
  obtain ⟨b, hb, he⟩ := exists_co ((cls a ha).comp s)
  have hp : δ (pull p b) = 0 := by simp [hb]
  have h : cls (pull p b) hp = cls a ha := by
    rw [cls_pull _ _ hb, he, LinearMap.comp_assoc, hs, LinearMap.comp_id]
  refine ⟨b, hb, (cls_zero_iff _ (by rw [δ_add, ha, hp, add_zero])).mp ?_⟩
  change cls a ha + cls (pull p b) hp = 0
  rw [h, ← two_smul F, show (2 : F) = 0 by decide, zero_smul]

/-- Detection of the nonzero classes by the cup-one square descends along a
map injective on third and surjective on fifth homology modulo two. -/
theorem sq_detect_of_map (p : C(X, Y)) (hi : Function.Injective (singularHomologyMap F p 3))
    (hs : Function.Surjective (singularHomologyMap F p 5))
    (detect : ∀ b : Co Y 3, δ b = 0 → (Exact (sq b) ↔ Exact b))
    (a : Co X 3) (ha : δ a = 0) : Exact (sq a) ↔ Exact a := by
  constructor
  · intro h
    obtain ⟨b, hb, he⟩ := exists_pull p hi a ha
    have hh := h.add (sq_congr _ _ ha he)
    rw [← add_assoc, co_add_self, zero_add, ← pull_sq] at hh
    have hb' := (detect b hb).mp (exact_of_pull p hs _ (sq_closed _ hb) hh)
    simpa only [add_assoc, co_add_self, add_zero] using he.add (hb'.pull p)
  · rintro ⟨b, rfl⟩
    exact ⟨primitive b, δ_primitive b⟩

end TopologyByExample.CWPower
