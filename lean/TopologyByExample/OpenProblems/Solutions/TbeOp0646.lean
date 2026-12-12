/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Solutions.TbeOp0646.Graph
public import TopologyByExample.OpenProblems.Solutions.TbeOp0646.Local
public import TopologyByExample.OpenProblems.Solutions.TbeOp0646.Rigid

/-!
# A compact metrizable space failing both linear stability and S-stability

For TBE-OP-0646, TBE-OP-0448, TBE-OP-1482 and TBE-OP-1417 we use a compact
metric space in which every nonempty open set contains a whole graph that cannot
be embedded into its complement. These graphs are chains of parallel arcs of
different lengths.

Both stability conditions would give two independent output readings over each
point. Finite coordinate controls force a match away from that point. A Baire
argument on countably many closed matchings then gives a continuous injection
of an open set off itself.

The negative answers also follow from Krupski and Marciszewski (arXiv:1503.04229,
Proposition 5.5). For a Cook continuum they exclude even a continuous linear
surjection onto the square, strengthening the obstruction attributed there to R. Pol.
For linear stability take the whole space as the embedded subspace. For S-stability
restrict functions on the product to two isolated slices of the convergent sequence.
The graph construction here uses the linear homeomorphism in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open TopologicalSpace TopologyByExample.OpenProblems.TkachukCpVol4

namespace TopologyByExample.OpenProblems.Op0646

/-- One compact metric space built from planar graphs violates both stability conditions. -/
theorem exists_not_stable :
    ∃ (X : Type) (_ : TopologicalSpace X), Infinite X ∧ CompactSpace X ∧ MetrizableSpace X ∧
      ¬ IsLStable X ∧ ¬ IsSStable X := by
  obtain ⟨X, t, hinf, hcomp, hmet, hr⟩ :=
    exists_compact_no_disjoint_injection (fun n ↦ ↥(Chain.graph n)) Chain.antichain
  refine ⟨X, t, hinf, hcomp, hmet, ?_, ?_⟩
  · intro h
    obtain ⟨V, ho, hv, g, hc, hi, hm⟩ := injection_of_lStable h
    obtain ⟨x, hx⟩ := hr V ho hv g hc hi
    exact hm x hx
  · intro h
    obtain ⟨V, ho, hv, g, hc, hi, hm⟩ := injection_of_sStable h
    obtain ⟨x, hx⟩ := hr V ho hv g hc hi
    exact hm x hx

/-- Negative answer to the linear stability part of Tkachuk's Problem 4.4.7. -/
theorem disproved : ¬ InfiniteCompactMetrizableIsLStable := by
  obtain ⟨X, _, hinf, hcomp, hmet, h, _⟩ := exists_not_stable
  exact fun hs ↦ h (hs X inferInstance hinf hcomp hmet)

/-- Negative answer to the S-stability part of Tkachuk's Problem 4.4.7. -/
theorem disproved_sStable : ¬ InfiniteCompactMetrizableIsSStable := by
  obtain ⟨X, _, hinf, hcomp, hmet, _, h⟩ := exists_not_stable
  exact fun hs ↦ h (hs X inferInstance hinf hcomp hmet)

/-- Negative answer to the linear stability part of Tkachuk's Problem 4.4.8. -/
theorem disproved_metrizable : ¬ InfiniteMetrizableIsLStable :=
  fun h ↦ disproved fun X _ hX hinf _ hmet ↦ h X hX hinf hmet

/-- Negative answer to the compact metrizable linear square problem. -/
theorem disproved_square : ¬ CpTheoryAndFunctionSpaces.CpSquareLinearHomeoCompactMetrizable := by
  obtain ⟨X, _, hinf, hcomp, hmet, hr⟩ :=
    exists_compact_no_disjoint_injection (fun n ↦ ↥(Chain.graph n)) Chain.antichain
  intro h
  let s : Bool → X → X ⊕ X
    | false => Sum.inl
    | true => Sum.inr
  have hc : ∀ i, Continuous (s i) := by
    rintro (_ | _)
    · exact continuous_inl
    · exact continuous_inr
  have hi : ∀ i, Function.Injective (s i) := by
    rintro (_ | _)
    · exact Sum.inl_injective
    · exact Sum.inr_injective
  obtain ⟨V, ho, hv, g, hcg, hig, hm⟩ :=
    injection_of_equiv s hc hi (by intro x; simp [s]) (h X inferInstance hinf hcomp hmet)
  obtain ⟨x, hx⟩ := hr V ho hv g hcg hig
  exact hm x hx

end TopologyByExample.OpenProblems.Op0646
