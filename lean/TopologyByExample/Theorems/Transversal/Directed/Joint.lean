/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Directed.Positive
public import TopologyByExample.Theorems.Transversal.Coordinates
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.Transversal.Basic
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Spaces.LeafBundle013

/-!
# One obstruction in the product

The unused strips meet every test in finitely many points. They supply
transversals for all thinnings of the columns in all coordinates at once.
Infinite capture in the product would give a common infinite member of
the ideals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals

open Cardinal hiding univ
open CardinalCharacteristics

open TopologyByExample.Alpha.Matrix Triple

/-- Every thinning of the standard columns admits a single set meeting
them all and converging in every coordinate. No bound on the number of
coordinates is needed. -/
theorem Supply.reserve (P : Supply) (t : ℕ → Set D) (ht : ∀ n, t n ⊆ row n)
    (hi : ∀ n, (t n).Infinite) :
    ∃ A : Set D, (∀ {J : Set (Set ℕ)} (B : Bounds J), Converges (B.apex P) A) ∧
      ∀ n, (t n ∩ A).Nonempty := by
  obtain ⟨a, ha⟩ := P.catches (⋃ n, t n)
  obtain ⟨b, hb, hn⟩ := P.reserves a
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ha b hb)
  refine ⟨P.band b ∪ ⋃ n ∈ Iio N, row n, fun {J} B ↦ (B.converges P).mpr ?_, fun n ↦ ?_⟩
  · intro c hc
    have hbc : b ≠ c := fun he ↦ hn (he ▸ hc)
    have he := (P.finite_inter hbc).union ((finite_Iio N).biUnion fun n _ ↦ P.finite_rows c n)
    apply he.subset
    rintro d ⟨hd, hs, -⟩
    rcases hd with hd | hd
    · exact .inl ⟨hd, hs⟩
    obtain ⟨n, he, hd⟩ := mem_iUnion₂.mp hd
    exact .inr (mem_iUnion₂.mpr ⟨n, he, hd, hs⟩)
  rcases lt_or_ge n N with h | h
  · obtain ⟨d, hd⟩ := (hi n).nonempty
    exact ⟨d, hd, .inr (mem_iUnion₂.mpr ⟨n, h, ht n hd⟩)⟩
  have hm := mem_many.mpr ((hi n).mono (subset_inter (ht n) (subset_iUnion t n)))
  obtain ⟨m, he, hs⟩ := hN n h hm
  obtain ⟨j, hj⟩ := mem_iUnion.mp he
  have he : n = j := ht j hj
  subst j
  exact ⟨_, hj, .inl hs⟩

variable {I : Type} {J : I → Set (Set ℕ)} (B : ∀ i, Bounds (J i)) (P : Supply)

/-- Any injection of the array which tests convergence jointly carries
the same simultaneous obstruction to both dichotomies. -/
theorem obstruction {X : Type*} [TopologicalSpace X] {x : X} {p : D → X}
    (hp : Injective p) (hc : ∀ A, Converges x (p '' A) ↔ ∀ i, Converges ((B i).apex P) A)
    (hj : ∀ i, Good (J i)) (hf : ∀ E, (∀ i, E ∈ J i) → E.Finite) :
    ¬FullAt x ∧ ¬PartialAt x := by
  let s (n : ℕ) := p '' row n
  have hs : Rows x s := fun n ↦ ⟨(to_countable _).image _, (row_infinite n).image hp.injOn,
    (hc _).mpr fun i ↦ ((B i).rows P n).2.2⟩
  have hd : Pairwise (Disjoint on s) := fun _ _ h ↦
    disjoint_image_of_injective hp (Timing.disjoint_rows h)
  have hh : HasFull x s := by
    intro t ht hi
    have ht' (n) : p ⁻¹' t n ⊆ row n := by
      intro d he
      obtain ⟨z, hz, he⟩ := ht n he
      exact hp he ▸ hz
    have hi' (n) : (p ⁻¹' t n).Infinite := by
      refine fun he ↦ hi n ((he.image p).subset ?_)
      intro d hd
      obtain ⟨z, -, rfl⟩ := ht n hd
      exact ⟨z, hd, rfl⟩
    obtain ⟨A, ha, he⟩ := P.reserve _ ht' hi'
    refine ⟨_, (hc _).mpr (fun i ↦ ha (B i)), fun n _ ↦ ?_⟩
    obtain ⟨d, hd, hz⟩ := he n
    exact ⟨p d, hd, mem_image_of_mem _ hz⟩
  have hn (A) (ha : Converges x A) : ¬Large s A := by
    have he := (hc _).mp (ha.subset (image_preimage_subset p A))
    have hm := hf _ fun i ↦ (B i).many_small P (hj i) (he i)
    intro hl
    apply hl
    refine hm.subset fun n h ↦ mem_many.mpr ?_
    intro hd
    apply h
    refine (hd.image p).subset ?_
    rintro _ ⟨⟨d, hd, rfl⟩, he⟩
    exact ⟨_, ⟨hd, he⟩, rfl⟩
  constructor
  · intro h
    obtain ⟨A, ha, hm⟩ := h s hs hd hh
    change {i | (s i \ A).Finite}.Infinite at hm
    apply hn A ha
    refine hm.mono fun i he ↦ ?_
    simpa only [mem_ofPred_eq, _root_.sdiff_sdiff_right_self] using (hs i).2.1.sdiff he
  intro h
  apply (show ¬∃ A, Converges x A ∧ Captures s A .three from fun ⟨A, ha, hm⟩ ↦ hn A ha hm)
  apply h s hs hd
  intro t ht hi
  obtain ⟨A, ha, he⟩ := hh t ht hi
  exact ⟨A, ha, infinite_univ.mono he⟩

end TopologyByExample.Alpha.Transversal.DirectedIdeals
