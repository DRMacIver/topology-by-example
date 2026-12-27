/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailRecursion

/-!
# Synchronising countable tests below a common cut

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

/-- Every bounded initial segment has cardinality at most ℵ₁. -/
def Slim (I : Type) [LinearOrder I] : Prop := ∀ b : I, #(Iio b) ≤ ℵ₁

variable {I : Type} [LinearOrder I] [WellFoundedLT I]

theorem Slim.synchronise (h : Slim I) (hl : Long I) (f : Set I → I) :
    ∃ c : I, ∀ K : Set I, K.Countable → ∃ S : Set I,
      S.Countable ∧ K ∩ Iio c ⊆ S ∧ f S ≤ c := by
  classical
  let e := fun b ↦ Classical.choice <| (Cardinal.le_def (Iio b) OmegaOne).mp
    ((h b).trans_eq omega_card.symm)
  let test (a : OmegaOne) (g : Iio a → I) :=
    ⋃ i : Iio a, Subtype.val '' (e (g i) ⁻¹' Iio a)
  have ht (a g) : (test a g).Countable := by
    have := (OmegaOne.countable_Iio a).to_subtype
    exact countable_iUnion fun i ↦
      ((OmegaOne.countable_Iio a).preimage (e (g i)).injective).image _
  let b : OmegaOne → I := WellFoundedLT.fix
    fun a u ↦ f (test a (fun i ↦ u i.val i.property))
  let A (a : OmegaOne) := test a (fun i ↦ b i.val)
  have he (a : OmegaOne) : b a = f (A a) := by
    unfold A b
    rw [WellFoundedLT.fix_eq]
  let C := {c | ∀ i, b i ≤ c}
  obtain ⟨d, hd⟩ := hl.bound b
  have hc : C.Nonempty := ⟨d, fun i ↦ (hd i).le⟩
  let c := wellFounded_lt.min C hc
  have hc' : c ∈ C := wellFounded_lt.min_mem C hc
  have reach (i : Iio c) : ∃ a : OmegaOne, ∀ r > a, i.val ∈ A r := by
    have hm : ∃ j, i.val < b j := by
      by_contra! hn
      exact wellFounded_lt.not_lt_min C hn i.property
    obtain ⟨j, hj⟩ := hm
    refine ⟨max j (e (b j) ⟨i.val, hj⟩), fun r hr ↦ mem_iUnion.mpr
      ⟨⟨j, (max_lt_iff.mp hr).1⟩, ?_⟩⟩
    exact ⟨⟨i.val, hj⟩, (max_lt_iff.mp hr).2, rfl⟩
  choose g hg using reach
  refine ⟨c, fun K hk ↦ ?_⟩
  have hs : Countable (K ∩ Iio c : Set I) := (hk.mono inter_subset_left).to_subtype
  obtain ⟨a, ha⟩ := bound_countable (fun i : ↥(K ∩ Iio c) ↦ g ⟨i.val, i.property.2⟩)
  exact ⟨A a, ht _ _, fun i hi ↦ hg ⟨i, hi.2⟩ a (ha ⟨i, hi⟩),
    (he a).symm.trans_le (hc' a)⟩

end TopologyByExample.OrdinalTail
