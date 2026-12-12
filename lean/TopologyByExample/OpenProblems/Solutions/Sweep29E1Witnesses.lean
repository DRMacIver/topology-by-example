/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.LocallyConstant.Algebra
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.CompactUncountableStar
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.WithTopology

/-!
# Small facts shared by several frontier-row witnesses

Facts about library spaces and products used by the solutions of several rows of the
"Other properties" frontier: the Alexandroff duplicate of the Cantor set and the compact
uncountable star are not separable, the duplicate is not perfectly normal, a product with the
two-point indiscrete space is not $T_0$, the sequentially compact Tychonoff corkscrew is not
totally separated, the cofinite topology on `ℝ` is not normal, and a few product facts. Short
arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.Sweep29E1

open TopologyByExample TopologyByExample.OpenProblemFrontierSpaces Filter TopologicalSpace

/-- The two-point indiscrete space. -/
abbrev IndiscreteBool : Type := WithTopology Bool ⊤

/-- The Alexandroff duplicate of the Cantor set is not separable: it fails the countable chain
condition. -/
theorem alexandroffDuplicateCantor_not_separableSpace :
    ¬SeparableSpace AlexandroffDuplicateCantor.Space := fun _ ↦
  AlexandroffDuplicateCantor.not_countableChainCondition countableChainCondition_of_separableSpace

/-- The Alexandroff duplicate of the Cantor set is not perfectly normal: a Lindelöf perfectly
normal space is hereditarily Lindelöf, hence has the countable chain condition. -/
theorem alexandroffDuplicateCantor_not_perfectlyNormalSpace :
    ¬PerfectlyNormalSpace AlexandroffDuplicateCantor.Space := fun _ ↦
  AlexandroffDuplicateCantor.not_countableChainCondition
    (have := hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
      (X := AlexandroffDuplicateCantor.Space)
     countableChainCondition_of_hereditarilyLindelofSpace)

/-- The compact uncountable star is not separable: it fails the countable chain condition. -/
theorem compactUncountableStar_not_separableSpace : ¬SeparableSpace CompactUncountableStar :=
  fun _ ↦ CompactHausdorff.compactUncountableStar_not_ccc countableChainCondition_of_separableSpace

/-- The deleted rational Bernstein–Niemytzki corkscrew is nonempty. -/
theorem deletedRatNiemytzkiCorkscrew_nonempty : Nonempty DeletedRatNiemytzkiCorkscrew :=
  ⟨⟨.pos, by simp⟩⟩

/-- A product with the two-point indiscrete space is not $T_0$. -/
theorem not_t0Space_prod_indiscreteBool {X : Type} [TopologicalSpace X] [Nonempty X] :
    ¬T0Space (X × IndiscreteBool) := by
  intro h
  have := (t0Space_prod_iff.1 h).2
  obtain ⟨x, y, hxy⟩ := exists_pair_ne IndiscreteBool
  exact hxy (Inseparable.all x y).eq

/-- A product with a nonempty first factor and a noncompact second factor is not compact. -/
theorem not_compactSpace_prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X]
    (hY : ¬CompactSpace Y) : ¬CompactSpace (X × Y) := by
  intro h
  have := (isCompact_univ (X := X × Y)).image continuous_snd
  rw [Set.image_univ, Prod.snd_surjective.range_eq] at this
  exact hY ⟨this⟩

/-- A product of a nonempty space with `ℝ` is not sequentially compact. -/
theorem not_seqCompactSpace_prod_real {X : Type} [TopologicalSpace X] [Nonempty X] :
    ¬SeqCompactSpace (X × ℝ) := by
  intro h
  have h2 : IsSeqCompact (Set.range (Prod.snd : X × ℝ → ℝ)) :=
    IsSeqCompact.range continuous_snd.seqContinuous
  rw [Prod.snd_surjective.range_eq] at h2
  have : SeqCompactSpace ℝ := ⟨h2⟩
  have : CompactSpace ℝ := compactSpace_iff_seqCompactSpace.2 this
  exact noncompact_univ ℝ isCompact_univ

/-- `ℝ` is not totally disconnected. -/
theorem real_not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace ℝ := fun _ ↦ by
  have hs := TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := ℝ) _
    (Set.subset_univ _) isPreconnected_univ
  exact absurd (hs (Set.mem_univ 0) (Set.mem_univ 1)) (by simp)

/-- The unit interval is not totally disconnected. -/
theorem unitInterval_not_totallyDisconnectedSpace : ¬TotallyDisconnectedSpace unitInterval :=
  fun _ ↦ by
  have hs := TotallyDisconnectedSpace.isTotallyDisconnected_univ (α := unitInterval) _
    (Set.subset_univ _) isPreconnected_univ
  exact absurd (hs (Set.mem_univ 0) (Set.mem_univ 1)) (by simp)

/-- The cofinite topology on `ℝ` is not normal: two points are disjoint closed sets, and any two
nonempty open sets meet. -/
theorem cofiniteReal_not_normalSpace : ¬NormalSpace (CofiniteTopology ℝ) := by
  intro h
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := h.normal _ _
    (isClosed_singleton (x := CofiniteTopology.of (0 : ℝ)))
    (isClosed_singleton (x := CofiniteTopology.of (1 : ℝ)))
    (by simp [CofiniteTopology.of])
  obtain ⟨z, hz⟩ := CofiniteTopology.nonempty_inter hU hV ⟨_, hxU rfl⟩ ⟨_, hyV rfl⟩
  exact Set.disjoint_left.mp hUV hz.1 hz.2

/-- In the Cantor space `ℕ → Bool`, the indicator functions of the singletons `{n}` converge to
the constant function `false`. -/
theorem tendsto_indicator_singleton :
    Tendsto (fun n : ℕ ↦ fun k : ℕ ↦ decide (k = n)) atTop (nhds fun _ ↦ false) := by
  refine tendsto_pi_nhds.2 fun k ↦ ?_
  rw [nhds_discrete, tendsto_pure]
  exact eventually_atTop.2 ⟨k + 1, fun n hn ↦ by simp; omega⟩

/-- The indicator functions of singletons in `ℕ → Bool` differ from the constant `false`. -/
theorem indicator_singleton_ne (n : ℕ) : (fun k : ℕ ↦ decide (k = n)) ≠ fun _ ↦ false :=
  fun h ↦ by simpa using congrFun h n

open TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew in
/-- The sequentially compact Tychonoff corkscrew is not totally separated: a clopen set separating
its two ends would give a continuous real function taking different values at them. -/
theorem seqCompactTychonoffCorkscrew_not_totallySeparatedSpace :
    ¬TotallySeparatedSpace SeqCompactTychonoffCorkscrew := by
  intro h
  have hne : (TopologyByExample.DoubleJones.Space.neg : Corkscrew) ≠ .pos := by simp
  obtain ⟨u, v, hu, hv, hneg, hpos, huv, hd⟩ :=
    h.isTotallySeparated_univ (Set.mem_univ _) (Set.mem_univ _) hne
  have hcl : IsClopen u := by
    refine ⟨?_, hu⟩
    have : u = vᶜ := by
      ext x
      constructor
      · exact fun hx hx' ↦ Set.disjoint_left.mp hd hx hx'
      · intro hx
        rcases huv (Set.mem_univ x) with h | h
        · exact h
        · exact absurd h hx
    rw [this]
    exact hv.isClosed_compl
  have := ideal_values_eq (LocallyConstant.charFn ℝ hcl).continuous
  rw [LocallyConstant.coe_charFn] at this
  have hpu : DoubleJones.Space.pos ∉ u := fun h' ↦ Set.disjoint_left.mp hd h' hpos
  simp [Set.indicator, hneg, hpu] at this

/-- The sequentially compact Tychonoff corkscrew is nonempty. -/
theorem seqCompactTychonoffCorkscrew_nonempty : Nonempty SeqCompactTychonoffCorkscrew :=
  ⟨.pos⟩

end TopologyByExample.OpenProblems.Solutions.Sweep29E1
