/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Rows
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Timing conditions on individual supports

Test a timing rule on the hit ideals of just the matrices carried by
one set D. This allows even the parameters presenting convergence to
depend on the support.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal Function TopologicalSpace

namespace TopologyByExample.Alpha.Timing

open Choice

variable {X P : Type*} [TopologicalSpace X] {x : X} {D : Set X}
  {J : Set (Set ℕ)}

/-- The static point condition on the given rows, localized to D. -/
def On (x : X) (D : Set X) (J : Set (Set ℕ)) : Prop :=
  ∀ s, Rows x s → (∀ i, s i ⊆ D) → ∃ H ∈ rowIdeal .hit x s, H ∉ J

/-- It suffices to test on individual countable supports. -/
theorem static_iff_on (hj : Law J) :
    Static x (· ∉ J) ↔ ∀ D : Set X, D.Countable → On x D J := by
  constructor
  · intro h D _ s hs _
    obtain ⟨H, hp, u, hu, hm⟩ := h fun n ↦
      ⟨s n, offer_of_converges (hs n).2.2 (hs n).2.1⟩
    exact ⟨H, ⟨range u, converges_range_of_tendsto hu,
      fun n hn ↦ ⟨u n, hm n hn, mem_range_self n⟩⟩, hp⟩
  intro h
  exact (Choice.static_iff hj.proper).mpr fun s hs _ ↦
    h _ (countable_iUnion fun i ↦ (hs i).1) _ hs (subset_iUnion s)

/-- Restrict to fewer rows. -/
theorem On.mono (h : On x D J) {C : Set X} (hs : C ⊆ D) : On x C J :=
  fun s he ht ↦ h s he fun i ↦ (ht i).trans hs

/-- Every proper timing ideal works if α₂ holds. -/
theorem on_of_two (hj : Law J) (h : SelectsOn .two x D) : On x D J := by
  intro s hs hd
  obtain ⟨A, -, -, -, ha, he⟩ := h s hs hd (by intro e; cases e)
  exact ⟨_, ⟨A, ha, fun n _ ↦ (he n).nonempty⟩, hj.proper⟩

/-- Every timing ideal containing Fin requires α₄. -/
theorem On.four (h : On x D J) (hj : Law J) : SelectsOn .four x D := by
  intro s hs hd _
  obtain ⟨t, ht, hp, he⟩ := hs.split
  obtain ⟨H, ⟨A, ha, hh⟩, hn⟩ := h _ ht fun i ↦ (he i).trans (hd i)
  have hi : H.Infinite := fun hf ↦ hn (hj.finite hf)
  let B := A ∩ ⋃ n, s n
  have hm (n) (h : n ∈ H) : (t n ∩ B).Nonempty := by
    obtain ⟨z, hz, hA⟩ := hh _ h
    exact ⟨z, hz, hA, mem_iUnion.mpr ⟨n, he n hz⟩⟩
  have hb : B.Infinite := by
    have : Nonempty X := ⟨x⟩
    choose! u hu using hm
    have hv : InjOn u H := fun i hi j hj h ↦ by_contra fun hne ↦
      disjoint_left.mp (hp hne) (hu i hi).1 (h.symm ▸ (hu j hj).1)
    exact (hi.image hv).mono (image_subset_iff.mpr fun i h ↦ (hu i h).2)
  refine ⟨B, inter_subset_right, (countable_iUnion fun i ↦ (hs i).1).mono inter_subset_right,
    hb, ha.subset inter_subset_left, hi.mono ?_⟩
  exact fun n h ↦ (hm n h).mono (inter_subset_inter (he n) Subset.rfl)

/-- The lower tier in the presence of hereditarily Baire tests. -/
theorem on_iff_four [TopologicalSpace P] [SecondCountableTopology P] {B : P → Set X}
    (hb : TestedBy x D B) (ho : ∀ z ∈ D, IsOpen {p | z ∈ B p})
    (baire : ∀ K : Set P, IsClosed K → BaireSpace K) (hj : Law J) (hi : Iterated J) :
    On x D J ↔ SelectsOn .four x D := by
  refine ⟨fun h ↦ h.four hj, fun h s hs hd ↦ ?_⟩
  obtain ⟨A, -, ha, ht⟩ := (hb.bisequentialOn ho baire h).infinite hi hs hd
  exact ⟨_, rowIdeal.infinite_subset ⟨A, ha, fun _ h ↦ h⟩, ht⟩

end TopologyByExample.Alpha.Timing
