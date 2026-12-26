/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.TinyBundle007

/-!
# Countable-cover selections on an uncountable discrete space

If the bounding number exceeds ℵ₁, the discrete space of size ℵ₁ admits
finite selections eventually covering every point for sequences of countable
covers. The singleton cover obstructs the full Menger property.

The example appears in Bukovský's survey *Hurewicz properties, non distinguishing
convergence properties and sequence selection properties* (2003).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved

open SpmAndArxivSurveys CardinalCharacteristics SelectionPrinciples

private theorem countable_covers_of_small {X : Type} [TopologicalSpace X]
    (hX : Cardinal.mk X < CardinalCharacteristics.boundingNumber) : IsEStarStarOmegaSpace X := by
  classical
  intro U hu
  by_cases h : ∀ n, NoFiniteSubcover (U n)
  · choose f hf using fun n ↦ (hu n).2.exists_eq_range (hu n).1.nonempty
    have hmem (n k) : f n k ∈ U n := (hf n).symm ▸ mem_range_self k
    have hit (x : X) (n : ℕ) : ∃ k, x ∈ f n k := by
      obtain ⟨V, hv, hx⟩ := (hu n).1.covers x
      rw [hf n] at hv
      obtain ⟨k, rfl⟩ := hv
      exact ⟨k, hx⟩
    choose a ha using hit
    obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
      (Cardinal.mk_range_le.trans_lt hX :
        Cardinal.mk (range a) < CardinalCharacteristics.boundingNumber)
    let F (n) := initialSelection (f n) (g n)
    have hF (n) : (F n : Set (Set X)) ⊆ U n := initialSelection_subset (hmem n) _
    refine ⟨fun n ↦ F n, fun n ↦ ⟨(F n).finite_toSet, hF n⟩, Or.inl ?_⟩
    refine (gammaCovers_of_eventual_finite_selections (fun n ↦ (hu n).1) h F hF ?_).2
    intro x
    filter_upwards [hg _ (mem_range_self x)] with n hn
    exact mem_sUnion_initialSelection hn (ha x n)
  obtain ⟨n, hn⟩ := not_forall.mp h
  unfold NoFiniteSubcover at hn
  push Not at hn
  obtain ⟨F, hF, hc⟩ := hn
  let V (k : ℕ) : Set (Set X) := if k = n then F else ∅
  refine ⟨V, fun k ↦ ?_, Or.inr ⟨?_, ?_⟩⟩
  · by_cases h : k = n
    · subst k
      simpa [V] using And.intro F.finite_toSet hF
    simp [V, h]
  · refine ((finite_singleton (∅ : Set X)).insert univ).subset ?_
    rintro _ ⟨k, rfl⟩
    by_cases h : k = n <;> simp [V, h, hc]
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨univ, ⟨n, by simp [V, hc]⟩, mem_univ x⟩

private theorem discrete_not_menger {X : Type} [TopologicalSpace X]
    [DiscreteTopology X] [Uncountable X] : ¬ IsMengerSpace X := by
  intro h
  let f (x : X) := ({x} : Set X)
  have hu : IsOpenCover (range f) := by
    refine ⟨⟨range_nonempty _, fun x ↦ ⟨_, mem_range_self x, rfl⟩, ?_⟩,
      fun _ _ ↦ isOpen_discrete _⟩
    rintro ⟨x, hx⟩
    exact not_countable_univ (α := X) (hx ▸ (show (f x).Countable from countable_singleton x))
  obtain ⟨V, hv, hc⟩ := h (fun _ ↦ range f) (fun _ ↦ hu)
  have hi : Function.Injective f := fun _ _ h ↦ singleton_injective h
  refine not_countable_univ (α := X)
    (((countable_iUnion fun n ↦ (hv n).1.countable).preimage hi).mono fun x _ ↦ ?_)
  obtain ⟨W, hw, hx⟩ := hc.covers x
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  obtain ⟨y, rfl⟩ := (hv n).2 hn
  exact mem_iUnion.mpr ⟨n, (show x = y from hx).symm ▸ hn⟩

/-- If the bounding number differs from ℵ₁, the discrete space of cardinality
ℵ₁ witnesses TBE-OP-3754. -/
theorem op3754_of_not_boundingNumber_eq_aleph_one
    (hb : ¬ CardinalCharacteristics.boundingNumber = ℵ₁) :
    SpmPerfectlyNormalEStarStarOmegaNotMenger := by
  let X := (ℵ₁ : Cardinal.{0}).out
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  have hX : Cardinal.mk X = ℵ₁ := Cardinal.mk_out _
  have : Uncountable X := not_countable_iff.mp fun h ↦
    Cardinal.aleph0_lt_aleph_one.not_ge (hX ▸ Cardinal.mk_le_aleph0 (α := X))
  have hp : PerfectlyNormalSpace X := ⟨fun _ _ ↦ (isOpen_discrete _).isGδ⟩
  exact ⟨X, inferInstance, hp, inferInstance,
    countable_covers_of_small (hX.trans_lt (aleph_one_le_boundingNumber.lt_of_ne (Ne.symm hb))),
    discrete_not_menger⟩

end TopologyByExample.OpenProblems.Resolved
