/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ProjectiveIsolated

/-!
# Projective selection criteria for retractions with isolated complement

In each metrizable image, the points at which a map disagrees with its
restriction to the base followed by projection lie in a countable union
of closed discrete sets. Countable extent makes the exceptional image
countable. For countably additive properties one can instead apply the
discrete size bound to each exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function TopologicalSpace Filter Topology

namespace TopologyByExample.Projectively.IsolatedRetraction

universe u

variable {E : Type u} {X : Type*} [TopologicalSpace E] [TopologicalSpace X]
  {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}

/-- Countable extent allows every stable property to lift from the base. -/
theorem lift (r : IsolatedRetraction E X) (hst : Stable P) (h : Projectively P X)
    (he : ∀ A : Set E, ¬ A.Countable → ∃ x, AccPt x (𝓟 A)) : Projectively P E := by
  intro Z _ _ _ f hf hs
  let := metrizableSpaceMetric Z
  have hm := FunctionallyCountable.countable_disagreement he hf
    (hf.comp (r.continuous_base.comp r.continuous_proj)) (by
      intro x hx
      refine r.isolated _ ?_
      rintro ⟨a, rfl⟩
      exact hx (by simp only [comp_apply, r.left_base a]))
  have hr : (range (f ∘ r.base))ᶜ.Countable := by
    refine (hm.image f).mono fun z hz ↦ ?_
    obtain ⟨x, rfl⟩ := hs z
    exact ⟨x, fun ha ↦ hz ⟨r.proj x, ha.symm⟩, rfl⟩
  exact hst.of_remainder h (hf.comp r.continuous_base) hr Z id continuous_id surjective_id

/-- For a countably additive test property it suffices to check the base
and all closed discrete subspaces. -/
theorem iff_discrete (r : IsolatedRetraction E X) (hst : Stable P)
    (ha : CountablyAdditive P) :
    Projectively P E ↔ Projectively P X ∧
      ∀ D : Set E, IsClosed D → IsDiscrete D → Projectively P D := by
  refine ⟨fun h ↦ ⟨r.reflect h, fun _ ↦ r.closed_discrete hst h⟩, ?_⟩
  rintro ⟨h, hd⟩ Z _ _ _ f hf hs
  let := metrizableSpaceMetric Z
  let g := f ∘ r.base ∘ r.proj
  have hg : Continuous g := hf.comp (r.continuous_base.comp r.continuous_proj)
  let A (n : ℕ) := {x | 1 / ((n : ℝ) + 1) ≤ dist (f x) (g x)}
  have ht (n : ℕ) : Projectively P (A n) := by
    refine hd _ (isClosed_le continuous_const (hf.dist hg))
      (isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
        ⟨{x}, r.isolated _ ?_, singleton_inter_of_mem hx⟩)
    rintro ⟨a, rfl⟩
    have hn : f (r.base a) ≠ g (r.base a) :=
      dist_pos.mp (lt_of_lt_of_le (by positivity) hx)
    exact hn (by simp only [g, comp_apply, r.left_base a])
  let B : ℕ → Set Z
    | 0 => range (f ∘ r.base)
    | n + 1 => range (f ∘ (Subtype.val : A n → E))
  refine ha B ?_ fun z ↦ ?_
  · rintro (_ | n)
    · exact h.range_image (hf.comp r.continuous_base)
    exact (ht n).range_image (hf.comp continuous_subtypeVal)
  obtain ⟨x, rfl⟩ := hs z
  by_cases he : f x = g x
  · exact ⟨0, r.proj x, he.symm⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr he)
  exact ⟨n + 1, ⟨x, hn.le⟩, rfl⟩

/-- If the property forces countability on discrete spaces, it forces
countable extent on the extension. -/
theorem extent (r : IsolatedRetraction E X) (hst : Stable P) (h : Projectively P E)
    (hm : ∀ {Y : Type u} [TopologicalSpace Y] [DiscreteTopology Y],
      Projectively P Y → Countable Y) :
    ∀ S : Set E, ¬ S.Countable → ∃ x, AccPt x (𝓟 S) := by
  intro S hs
  by_contra! hn
  obtain ⟨hc, he⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr hn
  have := isDiscrete_iff_discreteTopology.mp he
  exact hs (countable_coe_iff.mp (hm (r.closed_discrete hst h hc he)))

end TopologyByExample.Projectively.IsolatedRetraction
