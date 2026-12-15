/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerPeakReflect
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Avoiding all scale points on several coordinates

Countable products of one-point compactifications of discrete alphabets
embed in cubes by recording the finite letter at each place. The images
have countable support. Combining reflection with the category argument
therefore gives simultaneous avoidance on any compact subspace, without
assuming second countability of the alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {I L J T : Type} [TopologicalSpace I] [DiscreteTopology I]
  [Countable J] [TopologicalSpace T]

private def bits (f : T → J → Word I) (x : T) (p : J × ℕ × I) : Bool :=
  by classical exact decide (f x p.1 p.2.1 = p.2.2)

omit [Countable J] in
private theorem bits_continuous {f : T → J → Word I} (hc : Continuous f) :
    Continuous (bits f) := by
  refine continuous_pi fun ⟨j, k, a⟩ => (continuous_bool_rng true).mpr ?_
  have h : IsClopen ({(a : OnePoint I)} : Set (OnePoint I)) :=
    ⟨isClosed_singleton, isOpen_letter a⟩
  have h' : Continuous (fun x => f x j k) :=
    (continuous_apply k).comp ((continuous_apply j).comp hc)
  simpa only [bits, preimage, mem_singleton_iff, decide_eq_true_eq] using h.preimage h'

omit [Countable J] [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem bits_injective {f : T → J → Word I} (hi : Injective f) : Injective (bits f) := by
  intro x y h
  refine hi (funext fun j => funext fun k => ?_)
  have hiff (a : I) : f x j k = a ↔ f y j k = a := by
    have he := Bool.eq_iff_iff.mp (congrFun h (j, k, a))
    simpa [bits] using he
  rcases eq_or_ne (f x j k) OnePoint.infty with hx | hx
  · rcases eq_or_ne (f y j k) OnePoint.infty with hy | hy
    · exact hx.trans hy.symm
    obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.mp hy
    exact ((hiff a).mpr ha.symm).trans ha
  obtain ⟨a, ha⟩ := OnePoint.ne_infty_iff_exists.mp hx
  exact ha.symm.trans ((hiff a).mp ha.symm).symm

omit [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem bits_countable (f : T → J → Word I) (x : T) :
    {p | bits f x p = true}.Countable := by
  refine countable_of_injective_of_countable_image
    (f := fun p : J × ℕ × I => (p.1, p.2.1)) ?_ (to_countable _)
  rintro ⟨j, k, a⟩ ha ⟨j', k', b⟩ hb h
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
  simp only [mem_ofPred, bits, decide_eq_true_eq] at ha hb
  rw [OnePoint.coe_injective (ha.symm.trans hb)]

variable [LinearOrder I] [LinearOrder L] [WellFoundedLT L]

/-- If all scale fibers over the specified coordinates have empty interior,
then some point avoids the scale on all those coordinates. -/
theorem exists_avoiding [Nonempty T] [CompactSpace T]
    {b : L → ℕ → I} (hb : Increasing b) {f : T → J → Word I}
    (hc : Continuous f) (hi : Injective f) (A : Set J)
    (hempty : ∀ j ∈ A, ∀ α : L, interior {x : T | f x j = plain (b α)} = ∅) :
    ∃ x : T, ∀ j ∈ A, ∀ α : L, f x j ≠ plain (b α) := by
  obtain ⟨S, hs, hsc, hs2, hr⟩ := reflect_fibers (bits f) (bits_continuous hc)
    (bits_injective hi) (bits_countable f) f
  have : Nonempty S := hs.to_subtype
  have : CompactSpace S := isCompact_iff_compactSpace.mp hsc
  have : T2Space T := (hc.isClosedEmbedding hi).isEmbedding.t2Space
  have hm (j : J) (hj : j ∈ A) : IsMeagre {x : S | ∃ α, f x.val j = plain (b α)} :=
    meagre_scale hb (((continuous_apply j).comp hc).comp continuous_subtypeVal)
      (fun α => hr j _ (hempty j hj α))
  by_contra! h
  apply not_isMeagre_of_isOpen (isOpen_univ (X := S)) univ_nonempty
  refine (isMeagre_biUnion (to_countable A) hm).mono ?_
  intro x _
  obtain ⟨j, hj, α, he⟩ := h x.val
  exact mem_iUnion₂.mpr ⟨j, hj, α, he⟩

assert_standard_axioms exists_avoiding

end ScaleCone

end TopologyByExample.Cardinals
