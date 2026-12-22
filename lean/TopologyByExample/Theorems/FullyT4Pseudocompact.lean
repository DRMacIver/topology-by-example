/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.FullNormality

/-!
# Fully `T₄` pseudocompact spaces are compact

A fully `T₄` pseudocompact space is compact without any separation axiom: if an open cover
had no finite subcover, a point-star refinement would separate the terms of a sequence,
and numbering those terms extends continuously to the closure of the sequence and then, by
normality, to an unbounded real-valued function on the entire space.

Extracted from `TopologyByExample.OpenProblems.Solutions.PointStars` (written by Codex
under the direction of Evgenii Pavlov) by Gemini (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Every fully `T₄` pseudocompact space is compact. -/
theorem compactSpace_of_fullyT4Space_of_pseudocompactSpace {X : Type*} [TopologicalSpace X]
    [FullyT4Space X] [PseudocompactSpace X] : CompactSpace X := by
  classical
  constructor
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨V, hv, hvc, hvs⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨x, rfl⟩; exact ho _) (by rw [sUnion_range]; exact univ_subset_iff.mp hcov)
  have hp (x : X) : ∃ i, ∀ v ∈ V, x ∈ v → v ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hvs x
    exact ⟨i, hi⟩
  choose i hi using hp
  by_contra hn
  push Not at hn
  obtain ⟨x, _, hx⟩ := exists_seq_of_forall_finset_exists (fun _ : X ↦ True)
    (fun x y ↦ y ∉ U (i x)) fun s _ ↦ by
      obtain ⟨y, _, hy⟩ := not_subset.mp (hn (s.image i))
      exact ⟨y, trivial, fun z hz h ↦ hy (mem_iUnion₂.mpr
        ⟨_, Finset.mem_image_of_mem i hz, h⟩)⟩
  have unique {v : Set X} (h : v ∈ V) {n m : ℕ} (hn : x n ∈ v) (hm : x m ∈ v) : n = m := by
    rcases lt_trichotomy n m with he | he | he
    · exact (hx n m he (hi _ v h hn hm)).elim
    · exact he
    · exact (hx m n he (hi _ v h hm hn)).elim
  let S := closure (range x)
  have label (y : S) : ∃ n, ∀ v ∈ V, y.val ∈ v → x n ∈ v := by
    obtain ⟨u, hu, hy⟩ := mem_sUnion.mp (show y.val ∈ ⋃₀ V by rw [hvc]; trivial)
    obtain ⟨_, hn, ⟨n, rfl⟩⟩ := mem_closure_iff.mp y.property u (hv u hu) hy
    refine ⟨n, fun v h h' ↦ ?_⟩
    obtain ⟨_, ⟨hm, hv'⟩, ⟨m, rfl⟩⟩ := mem_closure_iff.mp y.property _
      ((hv u hu).inter (hv v h)) ⟨hy, h'⟩
    exact unique hu hm hn ▸ hv'
  choose a ha using label
  have hc : Continuous (fun y : S ↦ (a y : ℝ)) := by
    apply continuous_iff_continuousAt.mpr
    intro y
    obtain ⟨v, h, h'⟩ := mem_sUnion.mp (show y.val ∈ ⋃₀ V by rw [hvc]; trivial)
    apply tendsto_const_nhds.congr'
    filter_upwards [((hv v h).preimage (continuous_subtypeVal (p := (· ∈ S)))).mem_nhds h']
      with z hz
    exact congrArg Nat.cast (unique h (ha y v h h') (ha z v h hz))
  let g : C(S, ℝ) := ⟨_, hc⟩
  obtain ⟨G, hg⟩ := g.exists_restrict_eq isClosed_closure
  obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_and_bddBelow_range G |>.1
  obtain ⟨n, hn⟩ := exists_nat_gt M
  let y : S := ⟨x n, subset_closure (mem_range_self n)⟩
  obtain ⟨v, h, h'⟩ := mem_sUnion.mp (show x n ∈ ⋃₀ V by rw [hvc]; trivial)
  have he : G (x n) = (n : ℝ) := (DFunLike.congr_fun hg y).trans
    (congrArg Nat.cast (unique h (ha y v h h') h'))
  exact hn.not_ge (hM ⟨_, he⟩)

end TopologyByExample
