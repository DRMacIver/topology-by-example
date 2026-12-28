/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SplittingCompacta.Space
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.Separation

/-!
# A partition principle for `ω₁` and separable compacta

Consider the following statement about relations `r` on `ω₁`: there is an uncountable set `A` such
that either `r a b` fails for all `a < b` in `A`, or for every finite subset `c` of `A` there is a
countable ordinal `b` above `c` with `r a b` for all `a` in `c`. The statement holds after forcing
with a coherent Souslin tree over a model of Martin's axiom for this tree.

* `FreeOrBounded`: the statement.
* `FreeOrBounded.separableSpace`: under this statement a compact Hausdorff space of countable
  tightness and countable spread is separable.
* `FreeOrBounded.separableSpace_of_perfectlyNormal`: in particular, perfectly normal compact
  Hausdorff spaces are separable.

If the space is not separable, then it has points `x a`, for `a < ω₁`, none of which is in the
closure of the earlier ones. Choose open sets `V a` which contain `x a` and whose closures do not
meet the closure of the earlier points, and let `r a b` say that `x b` is in `V a`. In the first
case the points `x a` for `a` in `A` form an uncountable discrete subspace. In the second case a
point of the closure of all the points is in the closures of all the sets `V a` for `a` in `A`, by
compactness. By countable tightness this point is in the closure of a countable initial segment, a
contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OrdinalCombinatorics

/-- For each relation on `ω₁` there is an uncountable set which is free for the relation, or all of
whose finite subsets have strict upper bounds for the relation. -/
@[expose] def FreeOrBounded : Prop :=
  ∀ r : OmegaOne → OmegaOne → Prop, ∃ A : Set OmegaOne, ¬A.Countable ∧
    ((∀ a ∈ A, ∀ b ∈ A, a < b → ¬r a b) ∨
      ∀ c : Set OmegaOne, c.Finite → c ⊆ A → ∃ b, ∀ a ∈ c, a < b ∧ r a b)

/-- Points of a space which is not separable, none of them in the closure of the earlier ones. -/
private theorem exists_leftSeparated {X : Type*} [TopologicalSpace X] (h : ¬SeparableSpace X) :
    ∃ x : OmegaOne → X, ∀ a, x a ∉ closure (x '' Iio a) := by
  have hd (s : Set X) (hs : s.Countable) : ∃ y, y ∉ closure s := by
    by_contra hn
    push Not at hn
    exact h ⟨s, hs, hn⟩
  have : Nonempty X := ⟨(hd ∅ countable_empty).choose⟩
  choose! y hy using hd
  let x : OmegaOne → X := WellFoundedLT.fix fun a f ↦ y (range fun b : Iio a ↦ f b b.property)
  refine ⟨x, fun a ↦ ?_⟩
  have hx : x a = y (x '' Iio a) := by
    rw [image_eq_range]
    exact WellFoundedLT.fix_eq _ a
  rw [hx]
  exact hy _ ((SplittingCompacta.countable_Iio a).image x)

/-- **Separable compacta.** Under the principle, a compact Hausdorff space with countable tightness
and countable spread is separable. -/
theorem FreeOrBounded.separableSpace (h : FreeOrBounded) {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [CountablyTightSpace X] [CountableSpread X] :
    SeparableSpace X := by
  by_contra hs
  obtain ⟨x, hx⟩ := exists_leftSeparated hs
  have hV (a) : ∃ V : Set X, IsOpen V ∧ x a ∈ V ∧ Disjoint (closure V) (closure (x '' Iio a)) := by
    obtain ⟨V, hV, hxV, hc⟩ := (isCompact_singleton (x := x a)).exists_isOpen_closure_subset
      (U := (closure (x '' Iio a))ᶜ) (by
        rw [nhdsSet_singleton]
        exact isClosed_closure.isOpen_compl.mem_nhds (hx a))
    exact ⟨V, hV, hxV rfl, disjoint_left.mpr fun _ h ↦ hc h⟩
  choose V hVo hxV hVd using hV
  obtain ⟨A, hA, hfree | hb⟩ := h fun a b ↦ x b ∈ V a
  · refine hA (countable_coe_iff.mp (CountableSpread.countable_index (fun a : A ↦ x a)
      (fun a : A ↦ V a) (fun a ↦ hVo a) fun a b ↦ ⟨fun hab ↦ ?_, fun hab ↦ hab ▸ hxV a⟩))
    rcases lt_trichotomy a.val b.val with h | h | h
    · exact (hfree a a.property b b.property h hab).elim
    · exact Subtype.ext h
    · exact (disjoint_left.mp (hVd a) (subset_closure hab)
        (subset_closure (mem_image_of_mem x h))).elim
  obtain ⟨z, hz⟩ : (closure (range x) ∩ ⋂ a : A, closure (V a)).Nonempty := by
    refine isClosed_closure.isCompact.inter_iInter_nonempty _ (fun _ ↦ isClosed_closure)
      fun u ↦ ?_
    obtain ⟨b, hb⟩ := hb (Subtype.val '' (u : Set A)) (u.finite_toSet.image _)
      (by rintro _ ⟨a, -, rfl⟩; exact a.property)
    refine ⟨x b, subset_closure (mem_range_self b), ?_⟩
    rw [mem_iInter₂]
    intro a ha
    exact subset_closure (hb a ⟨a, ha, rfl⟩).2
  obtain ⟨C, hC, hCc, hzC⟩ := CountablyTightSpace.out _ z hz.1
  obtain ⟨B, hB, rfl⟩ : ∃ B : Set OmegaOne, B.Countable ∧ x '' B = C := by
    choose! i hi using fun y (hy : y ∈ C) ↦ mem_range.mp (hC hy)
    exact ⟨i '' C, hCc.image i, by
      rw [image_image]
      exact (image_congr hi).trans (image_id' C)⟩
  obtain ⟨g, hg⟩ := SplittingCompacta.exists_forall_lt hB
  obtain ⟨a, ha, hga⟩ : ∃ a ∈ A, g ≤ a := by
    by_contra hn
    push Not at hn
    exact hA ((SplittingCompacta.countable_Iio g).mono fun a ha ↦ hn a ha)
  exact disjoint_left.mp (hVd a) (mem_iInter.mp hz.2 ⟨a, ha⟩)
    (closure_mono (image_mono fun b hb ↦ (hg b hb).trans_le hga) hzC)

/-- **Perfectly normal compacta.** Under the principle, every perfectly normal compact Hausdorff
space is separable. -/
theorem FreeOrBounded.separableSpace_of_perfectlyNormal (h : FreeOrBounded) {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X] :
    SeparableSpace X := by
  have : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have : CountableSpread X := countableSpread_of_hereditarilyLindelof
  have : FirstCountableTopology X :=
    firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  exact h.separableSpace

end TopologyByExample.OrdinalCombinatorics
