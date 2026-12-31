/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IrreducibleSequences
public import TopologyByExample.Theorems.FiniteDimensionalFilterLimits
public import TopologyByExample.Theorems.DimensionPointClosures
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Metacompactness
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import TopologyByExample.Theorems.MetaLindelofPoints
import Mathlib.Tactic.TypeStar

/-!
# Compact tests for irreducible subsets

If closed irreducible subspaces are compact, the irreducible subset of
a sequentially closed set witnessing nonclosedness gives a compact test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X]

/-- In finite dimension, compact point closures suffice for compactness of
the closure of every irreducible subset. -/
theorem compact_irreducible [FiniteDimensionalSpace X]
    (hp : ∀ x : X, IsCompact (closure ({x} : Set X))) {B : Set X} (hi : IsIrreducible B) :
    IsCompact (closure B) := by
  let F : Filter X := {
    sets := {s | ∃ U, IsOpen U ∧ (B ∩ U).Nonempty ∧ B ∩ U ⊆ s}
    univ_sets := ⟨univ, isOpen_univ, by simpa using hi.1, subset_univ _⟩
    sets_of_superset := by
      rintro s t ⟨U, hu, hn, h⟩ hst
      exact ⟨U, hu, hn, h.trans hst⟩
    inter_sets := by
      rintro s t ⟨U, hu, hn, hs⟩ ⟨V, hv, hm, ht⟩
      exact ⟨U ∩ V, hu.inter hv, hi.2 U V hu hv hn hm, fun y hy ↦
        ⟨hs ⟨hy.1, hy.2.1⟩, ht ⟨hy.1, hy.2.2⟩⟩⟩ }
  have : F.NeBot := neBot_iff.mpr fun h ↦ by
    have hempty : (∅ : Set X) ∈ F := h.symm ▸ mem_bot
    obtain ⟨U, -, ⟨y, hy⟩, hsub⟩ := hempty
    exact hsub hy
  have he : closure B = {x : X | F ≤ 𝓝 x} := by
    ext x
    constructor
    · intro hx s hs
      obtain ⟨U, hu, ho, hxU⟩ := mem_nhds_iff.mp hs
      obtain ⟨y, hyU, hyB⟩ := mem_closure_iff.mp hx U ho hxU
      exact ⟨U, ho, ⟨y, hyB, hyU⟩, inter_subset_right.trans hu⟩
    intro hx
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨V, -, ⟨y, hy⟩, hs⟩ := (show F ≤ 𝓝 x from hx) (ho.mem_nhds hu)
    exact ⟨y, hs hy, hy.1⟩
  rw [he]
  exact TailDimension.compact_limits hp F

variable [RadialMore.Pseudo X] [HereditarilyLindelofSpace X]

/-- Compactness of closed irreducible sets gives a compact test at every
missing closure point of a sequentially closed set. -/
theorem compact_test (h : FanTightness .fin X)
    (hk : ∀ B : Set X, IsIrreducible B → IsCompact (closure B)) :
    CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_
  have test {K : Set X} (hK : IsCompact K) {x : X} (hx : x ∈ K)
      {D : Set X} (hd : D ⊆ K) (hda : D ⊆ A) (hc : x ∈ closure D) : x ∈ A := by
    suffices (⟨x, hx⟩ : K) ∈ closure (Subtype.val ⁻¹' A : Set K) from
      closure_minimal Subset.rfl (hA K hK) this
    rw [closure_subtype]
    refine closure_mono ?_ hc
    exact fun y hy ↦ ⟨⟨y, hd hy⟩, hda hy, rfl⟩
  have ha : IsSeqClosed A := by
    intro u x hu ht
    exact test ht.isCompact_insert_range (mem_insert _ _) (subset_insert _ _)
      (range_subset_iff.mpr hu)
      (mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n))
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  obtain ⟨B, hb, hi, hc⟩ := irreducible_subset h ha hx hn
  exact hn (test (hk B hi) hc subset_closure hb hc)

/-- Countable paracompactness makes each closed irreducible subset compact. -/
theorem compact_test_para [CountablyParacompactSpace X] (h : FanTightness .fin X) :
    CompactlyCoherentSpace X := by
  refine compact_test h fun B hi ↦ isCompact_iff_compactSpace.mpr ?_
  have : CountablyParacompactSpace (closure B) :=
    isClosed_closure.isClosedEmbedding_subtypeVal.countablyParacompactSpace
  have : PreirreducibleSpace (closure B) := isPreirreducible_iff_preirreducibleSpace.mp hi.closure.2
  have : CountablyCompactSpace (closure B) :=
    countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
  exact LindelofSpace.compactSpace

omit [RadialMore.Pseudo X] in
private theorem compact_points [CountablyMetacompactSpace X] (x : X) :
    IsCompact (closure ({x} : Set X)) := by
  have : CountablyCompactSpace (closure ({x} : Set X)) :=
    isCountablyCompact_iff_countablyCompactSpace.mp
      (isCountablyCompact_closure_singleton_of_countablyMetacompact x)
  exact isCompact_iff_compactSpace.mpr LindelofSpace.compactSpace

/-- In a quasi-sober space it suffices to have countable metacompactness. -/
theorem compact_test_sober [CountablyMetacompactSpace X] [QuasiSober X]
    (h : FanTightness .fin X) : CompactlyCoherentSpace X :=
  compact_test h fun _ hi ↦ hi.genericPoint_closure_eq ▸ compact_points hi.genericPoint

variable [FiniteDimensionalSpace X]

/-- In finite dimension, countable metacompactness suffices. -/
theorem compact_test_meta [CountablyMetacompactSpace X] (h : FanTightness .fin X) :
    CompactlyCoherentSpace X :=
  compact_test h fun _ ↦ compact_irreducible compact_points

/-- The R₀ axiom gives compact point closures. -/
theorem compact_test_r0 [R0Space X] (h : FanTightness .fin X) : CompactlyCoherentSpace X :=
  compact_test h fun _ ↦ compact_irreducible fun _ ↦ isCompact_closure_singleton

/-- Closed specialisations supplied by closed discrete kernels suffice. -/
theorem compact_test_dSpace (hd : VanDouwenDSpace X) (h : FanTightness .fin X) :
    CompactlyCoherentSpace X :=
  compact_test h fun _ ↦ compact_irreducible (Escape.kernel_points hd)

/-- Fixed points supply closed specialisations. -/
theorem compact_test_fixed [FixedPointProperty X] (h : FanTightness .fin X) :
    CompactlyCoherentSpace X :=
  compact_test h fun _ ↦ compact_irreducible Escape.fixed_points

/-- Finite orbit decompositions and periodic homeomorphisms suffice. -/
theorem compact_test_orbits [FinitelyManyOrbitsSpace X] [TorsionHomeomorphismGroup X]
    (h : FanTightness .fin X) : CompactlyCoherentSpace X :=
  compact_test h fun _ ↦ compact_irreducible Escape.orbit_points

end TopologyByExample.FanTightness
