/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactProbes
public import TopologyByExample.Theorems.CompactTestsR1
public import TopologyByExample.Theorems.TotallyCountablyCompact
public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Theorems.LocallyCompactCoherentProduct

/-!
# Compact tests in a product with a regular countably compact factor

For a sequential second factor it suffices to put a subsequence in
a compact subspace of the first. For a countably tight second factor
we can instead use compact closure of a countable set in the first.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open scoped Set.Notation

namespace TopologyByExample.Alpha.CompactProducts

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The projection of a set of pairs over a given subset of X. -/
def overSet (A : Set (X × Y)) (K : Set X) := {y | ∃ x ∈ K, (x, y) ∈ A}

/-- For projection onto Y over a closed set, it suffices to test
over compact subsets. -/
def ProjectionTest (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ A : Set (X × Y), (∀ K, IsCompact K → IsClosed (overSet A K)) →
    ∀ F, IsClosed F → IsClosed (overSet A F)

/-- Total countable compactness gives the test when Y is sequential. -/
theorem projection_seq [SequentialSpace Y] (h : TotallyCountablyCompactSpace X) :
    ProjectionTest X Y := by
  intro A ha F hf
  refine IsSeqClosed.isClosed fun v y hv ht ↦ ?_
  choose w hw he using hv
  obtain ⟨K, hk, φ, hφ, hm⟩ := TotallyCountablyCompactSpace.iff_subseq.mp h w
  obtain ⟨x, hx, hxy⟩ := (ha (K ∩ F) (hk.inter_right hf)).mem_of_tendsto
    (ht.comp hφ.tendsto_atTop) (Eventually.of_forall fun n ↦
      ⟨_, ⟨hm n, hw (φ n)⟩, he (φ n)⟩)
  exact ⟨x, hx.2, hxy⟩

/-- Compact closure of countable sets gives the test when Y has
countable tightness. -/
theorem projection_tight [CountablyTightSpace Y]
    (h : ∀ D : Set X, D.Countable → IsCompact (closure D)) :
    ProjectionTest X Y := by
  intro A ha F hf
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  obtain ⟨T, ht, hc, hy'⟩ := CountablyTightSpace.out _ _ hy
  choose w hw he using fun z : T ↦ ht z.property
  have : Countable T := hc
  have hs : T ⊆ overSet A (closure (range w)) := fun z hz ↦
    ⟨_, subset_closure (mem_range_self (⟨z, hz⟩ : T)), he _⟩
  obtain ⟨x, hx, hxy⟩ := (ha _ (h _ (countable_range w))).closure_subset (closure_mono hs hy')
  exact ⟨x, closure_minimal (range_subset_iff.mpr hw) hf hx, hxy⟩

/-- Closed sections and closed projections over closed sets suffice
for closedness when the first factor is regular. -/
theorem closed_of_projection [RegularSpace X] {A : Set (X × Y)}
    (hs : ∀ y, IsClosed {x | (x, y) ∈ A}) (hp : ∀ F, IsClosed F → IsClosed (overSet A F)) :
    IsClosed A := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  rintro ⟨x, y⟩ hxy
  obtain ⟨F, hf, hc, he⟩ := exists_mem_nhds_isClosed_subset ((hs y).isOpen_compl.mem_nhds hxy)
  have hy : y ∉ overSet A F := fun ⟨_, hz, hm⟩ ↦ he hz hm
  exact mem_of_superset (prod_mem_nhds hf ((hp F hc).isOpen_compl.mem_nhds hy))
    fun p h h' ↦ h.2 ⟨p.1, h.1, h'⟩

variable [RegularSpace X] [CompactlyCoherentSpace X]

/-- The projection test gives compact generation of the product. -/
theorem generated [CompactlyGeneratedSpace Y] (hp : ProjectionTest X Y) :
    CompactlyGeneratedSpace (X × Y) := by
  have : CompactlyGeneratedSpace X := CompactTests.two_of_coherent_r1
  refine compactlyGeneratedSpace_of_isClosed fun A ha ↦ ?_
  have h := probes_of_maps ha
  exact closed_of_projection h.section_closed (hp A h.projection)

/-- A regular countably compact compactly coherent factor gives compact
generation in products with sequential spaces. -/
theorem generated_seq [CountablyCompactSpace X] [SequentialSpace Y] :
    CompactlyGeneratedSpace (X × Y) :=
  generated (projection_seq TotallyCountablyCompactSpace.of_compactlyCoherent)

/-- An ω-bounded regular compactly coherent factor gives compact generation
in products with countably tight compactly generated spaces. -/
theorem generated_tight [CountablyTightSpace Y] [CompactlyGeneratedSpace Y]
    (h : ∀ D : Set X, D.Countable → IsCompact (closure D)) :
    CompactlyGeneratedSpace (X × Y) :=
  generated (projection_tight h)

/-- The corresponding compact coherence theorem only requires compact
coherence of the second factor. -/
theorem coherent_tight [CountablyTightSpace Y] [CompactlyCoherentSpace Y]
    (h : ∀ D : Set X, D.Countable → IsCompact (closure D)) :
    CompactlyCoherentSpace (X × Y) := by
  refine .of_isClosed fun A ha ↦ closed_of_projection
    (probes_of_traces ha).section_closed (projection_tight h A ?_)
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  refine (CompactlyCoherentSpace.isClosed_iff _).mpr fun L hl ↦ ?_
  have := isCompact_iff_compactSpace.mp hl
  have hc := CompactTests.isClosed_preimage_of_traces ha
    (f := fun p : K × L ↦ (p.1.val, p.2.val))
    ((continuous_subtypeVal.comp continuous_fst).prodMk
      (continuous_subtypeVal.comp continuous_snd))
  convert isClosedMap_snd_of_compactSpace _ hc
  ext y
  simp [overSet]

end TopologyByExample.Alpha.CompactProducts
