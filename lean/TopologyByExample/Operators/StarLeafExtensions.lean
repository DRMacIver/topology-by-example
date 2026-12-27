/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarClosedMarks
public import TopologyByExample.Operators.FunctionallyCountableLeaves
public import TopologyByExample.Theorems.MarkedCompactness
import Mathlib.Tactic.TypeStar

/-!
# Star tests on duplicates and private sequences

The outer point of each duplicate fibre and the first leaf of each private
sequence provide sections of isolated closed points. Countable compactness
also lifts through these projections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

open StarCover

/-- Transfer laws for spaces with a section of clopen singleton marks. -/
def StarLeafTests (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  (StarCompact Y → CountablyCompactSpace X) ∧
  (CountablyCompactSpace X → StronglyStarCompact Y) ∧
  (StarLindelof Y → ∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) ∧
  (T1Space X → (∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) → StronglyStarLindelof Y) ∧
  (SequentiallyPseudocompactSpace Y → SeqCompactSpace X) ∧
  (WeaklyCompactBoundedSpace Y → TotallyCountablyCompactSpace X) ∧
  (CompactBoundedSpace Y → KCSpace X → ∀ A : Set X, A.Countable → IsCompact (closure A))

theorem StarLeafTests.of_section {p : Y → X} {s : X → Y} (hp : Continuous p)
    (hs : Function.LeftInverse p s) (ho : ∀ x, IsClopen ({s x} : Set Y))
    (hc : CountablyCompactSpace X → CountablyCompactSpace Y) (ht : T1Space X → T1Space Y)
    (he : T1Space X → (∀ D : Set X, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) →
      ∀ D : Set Y, ¬ D.Countable → ∃ x, AccPt x (𝓟 D)) : StarLeafTests X Y := by
  let M : OpenMarks X Y := ⟨s, fun x ↦ (ho x).isOpen, univ, isClosed_univ, fun _ ↦ trivial,
    p, hp.continuousOn, hs⟩
  refine ⟨fun h ↦ countablyCompact_of_marks hp hs ho h.pseudocompact, ?_,
    StarLindelof.countableExtent_of_marks hp hs ho, ?_, M.seqCompact,
    M.totallyCountablyCompact, fun h _ ↦ M.omegaBounded h⟩
  · intro h
    have := hc h
    exact StronglyStarCompact.of_countablyCompact
  intro h e U hu hw
  have := ht h
  obtain ⟨D, hd, _, _, hs⟩ := closed_discrete_selection (he h e) U hu hw
  exact ⟨D, hd, hs⟩

/-- Use the outer point of each pair. -/
theorem AlexandroffDuplicate.starLeafTests : StarLeafTests X (AlexandroffDuplicate X) := by
  exact StarLeafTests.of_section AlexandroffDuplicate.continuous_fst
    AlexandroffDuplicate.fst_outer AlexandroffDuplicate.isClopen_singleton_outer
    AlexandroffDuplicate.countablyCompactSpace_iff.mpr AlexandroffDuplicate.t1Space_iff.mpr
    fun _ ↦ AlexandroffDuplicate.countableExtent_preserve

namespace FiniteLeafExtension

theorem countablyCompact_lift [h : CountablyCompactSpace X] :
    CountablyCompactSpace (FiniteLeafExtension X) := by
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_)
  by_cases hr : ∃ d, ∃ᶠ n in atTop, u n = leaf d
  · obtain ⟨d, hd⟩ := hr
    exact ⟨leaf d, trivial, mapClusterPt_iff_frequently.mpr fun _ hw ↦
      hd.mono fun _ he ↦ he.symm ▸ mem_of_mem_nhds hw⟩
  obtain ⟨x, _, hx⟩ := (isCountablyCompact_univ_iff.mpr h).seq_clusterPt
    (proj ∘ u) (Eventually.of_forall fun _ ↦ trivial)
  refine ⟨base x, trivial, mapClusterPt_iff_frequently.mpr fun W hW ↦ ?_⟩
  obtain ⟨V, hVW, hv, hvx⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, F, ho, hu, hf, hb⟩ := hv x hvx
  have hm : ∀ᶠ n in atTop, ∀ d ∈ F, u n ≠ leaf d :=
    hf.eventually_all.mpr fun d _ ↦ not_frequently.mp fun hd ↦ hr ⟨d, hd⟩
  refine ((mapClusterPt_iff_frequently.mp hx U (ho.mem_nhds hu)).and_eventually hm).mono ?_
  rintro n ⟨hn, he⟩
  refine hVW (hb ⟨hn, ?_⟩)
  rintro ⟨d, hd, heq⟩
  exact he d hd heq.symm

theorem countablyCompact_of_pseudocompact (h : PseudocompactSpace (FiniteLeafExtension X)) :
    CountablyCompactSpace X :=
  countablyCompact_of_marks continuous_proj (s := fun x ↦ leaf (x, 0)) (fun _ ↦ rfl)
    (fun _ ↦ clopen_leaf _) h

/-- Use leaf zero from each private sequence. -/
theorem starLeafTests : StarLeafTests X (FiniteLeafExtension X) :=
  StarLeafTests.of_section continuous_proj (s := fun x ↦ leaf (x, 0)) (fun _ ↦ rfl)
    (fun _ ↦ clopen_leaf _) (fun _ ↦ countablyCompact_lift) (fun _ ↦ inferInstance)
    (fun _ ↦ countableExtent_preserve)

end FiniteLeafExtension

end TopologyByExample
