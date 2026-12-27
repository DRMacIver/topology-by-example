/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.Capture
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# An unbounded tower when 𝔱 equals 𝔟

At each stage thin an infinite pseudo-intersection until the increasing enumeration
exceeds the corresponding function in a fixed unbounded family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

private theorem thin_above (A : Set ℕ) (hA : A.Infinite) (g : ℕ → ℕ) :
    ∃ B ⊆ A, B.Infinite ∧ (A \ B).Infinite ∧
    ∃ u : ℕ → ℕ, StrictMono u ∧ range u = B ∧ ∀ n, g n ≤ u n := by
  classical
  obtain ⟨C, hc, hi, hd⟩ := exists_infinite_subset_infinite_sdiff hA
  obtain ⟨b, hb, hgb⟩ := exists_strictMono_majorant g
  let u (n) := Nat.nth (· ∈ C) (b n)
  have hu : StrictMono u := (Nat.nth_strictMono hi).comp hb
  have hsub : range u ⊆ C := range_subset_iff.mpr fun n ↦ Nat.nth_mem_of_infinite hi (b n)
  exact ⟨range u, hsub.trans hc, infinite_range_of_injective hu.injective,
    hd.mono (sdiff_subset_sdiff_right hsub), u, hu, rfl,
    fun n ↦ (hgb n).trans ((Nat.nth_strictMono hi).id_le _)⟩

/-- When 𝔱 = 𝔟, there is an unbounded family of increasing functions whose ranges
are strictly decreasing modulo finite sets. -/
theorem exists_unbounded_tower (ht : towerNumber = boundingNumber) :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ a, StrictMono (f a)) ∧ IsUnbounded (range f) ∧
      ∀ a b, a < b → range (f b) ⊆* range (f a) ∧ (range (f a) \ range (f b)).Infinite := by
  obtain ⟨d, hd⟩ := exists_indexed_unbounded
  let P (a : BoundingIndex) (B : Set ℕ) := ∃ u : ℕ → ℕ, StrictMono u ∧ range u = B ∧
    ∀ n, d a n ≤ u n
  have hsmall (a : BoundingIndex) : #(Iio a) < towerNumber :=
    (cardinal_initial_boundingIndex a).trans_eq ht.symm
  obtain ⟨T, h⟩ := exists_almostDecreasing_of_step hsmall P fun a A ha ↦ thin_above A ha (d a)
  choose f hf he hle using fun a ↦ (h a).2.1
  refine ⟨f, hf, ?_, fun a b hab ↦ ?_⟩
  · rintro ⟨g, hg⟩
    apply hd
    refine ⟨g, ?_⟩
    rintro _ ⟨a, rfl⟩
    exact (hg _ (mem_range_self a)).mono fun n hn ↦ (hle a n).trans hn
  · rw [he a, he b]
    exact (h b).2.2 a hab

/-- In the equal-cardinal case the tower with finite supports has size 𝔟. -/
theorem cardinal_withFiniteSupport_of_unbounded {f : BoundingIndex → ℕ → ℕ}
    (hf : ∀ a, StrictMono (f a)) (hu : IsUnbounded (range f)) :
    #(withFiniteSupport f) = boundingNumber := by
  have he : Set.InjOn rangeCode (range f) := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
    exact rangeCode_injective_on_strictMono (hf a) (hf b) hab
  have hcard : #(range fun a ↦ rangeCode (f a)) = boundingNumber := by
    rw [show (fun a ↦ rangeCode (f a)) = rangeCode ∘ f from rfl, range_comp,
      mk_image_eq_of_injOn _ _ he]
    exact (mk_range_le.trans cardinal_boundingIndex.le).antisymm hu.boundingNumber_le
  apply le_antisymm
  · exact (mk_union_le _ _).trans ((add_le_add
      (le_aleph0_iff_set_countable.mpr countable_finiteSupport) hcard.le).trans
      (Cardinal.add_eq_right aleph0_lt_boundingNumber.le aleph0_lt_boundingNumber.le).le)
  · exact hcard.ge.trans (mk_le_mk_of_subset subset_union_right)

end TopologyByExample.ScaleSets
