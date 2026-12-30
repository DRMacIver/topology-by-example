/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionLocal
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CountableHulls
public import TopologyByExample.Theorems.CpDevelopable
public import TopologyByExample.Theorems.GDeltaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Selection on countably compact subspaces

The arguments only require a countably compact neighbourhood at each
point. Countable tightness reduces the selection problems to a countable
union of countable sets. Near the given point the closure of this union
is first countable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable local base on every countable trace, together with
countable tightness, allows a convergent choice from arbitrary rows. -/
theorem strict_of_countable_traces [CountablyTightSpace Y]
    (ht : ∀ p : Y, ∀ S : Set Y, S.Countable → (𝓝[S] p).IsCountablyGenerated) :
    StrictlyFrechetUrysohn Y := by
  intro A p hp
  choose B hb hc hp' using fun n ↦ CountablyTightSpace.out (A n) p (hp n)
  let S := ⋃ n, B n
  have := ht p S (countable_iUnion hc)
  obtain ⟨U, hu⟩ := (𝓝[S] p).exists_antitone_basis
  have hex (n) : ∃ x ∈ U n, x ∈ B n := by
    obtain ⟨V, hv, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (hu.mem n)
    obtain ⟨x, hx, hx'⟩ := mem_closure_iff_nhds.mp (hp' n) _ hv
    exact ⟨x, hsub ⟨hx, subset_iUnion B n hx'⟩, hx'⟩
  choose a ha hm using hex
  refine ⟨a, fun n ↦ hb n (hm n), Tendsto.mono_right ?_ (nhdsWithin_le_nhds (s := S))⟩
  apply hu.toHasBasis.tendsto_right_iff.mpr
  exact fun n _ ↦ (eventually_ge_atTop n).mono fun i hi ↦ hu.antitone hi (ha i)

variable [MonotonicallyNormalSpace X] [StronglyKCSpace X]

/-- A locally ccc countably compact domain is first countable. -/
theorem first_of_injection [CountablyCompactSpace Y] [LocallyCCCSpace Y]
    {e : Y → X}
    (he : Continuous e) (hi : Function.Injective e) : FirstCountableTopology Y := by
  have := t4 X
  have := (closedEmbedding he hi).isInducing.regularSpace
  exact firstCountable_of_countablyCompact_of_gdeltaPoints (gdelta_of_injection he hi)

/-- The trace of the neighbourhood filter on any countable set is countably
generated when the point has a countably compact neighbourhood. -/
theorem countable_trace {e : Y → X}
    (he : Continuous e) (hi : Function.Injective e) {p : Y} {K : Set Y}
    (hn : K ∈ 𝓝 p) (hk : IsCountablyCompact K) (S : Set Y) (hc : S.Countable) :
    (𝓝[S] p).IsCountablyGenerated := by
  have := stronglyKC_of_continuous_injective he hi
  let B := insert p (S ∩ K)
  have hb : B.Countable := (hc.mono inter_subset_left).insert _
  have hsub : B ⊆ K := insert_subset (mem_of_mem_nhds hn) inter_subset_right
  have hcc := hk.of_isClosed_subset isClosed_closure
    (closure_minimal hsub (StronglyKCSpace.out K hk))
  have := isCountablyCompact_iff_countablyCompactSpace.mp hcc
  have := hb.to_subtype
  have : SeparableSpace (closure B) :=
    (denseRange_inclusion_iff (subset_closure (s := B))).mpr Subset.rfl |>.separableSpace'
  have : LocallyCCCSpace (closure B) :=
    LocallyCCCSpace.of_global countableChainCondition_of_separableSpace
  have := first_of_injection (he.comp (continuous_subtypeVal (p := (· ∈ closure B))))
    (hi.comp Subtype.val_injective)
  have hp : p ∈ closure B := subset_closure (mem_insert p _)
  have : (𝓝[closure B] p).IsCountablyGenerated := by
    rw [nhdsWithin_eq_map_subtypeVal hp]
    infer_instance
  have hv : closure B ∈ 𝓝[S] p := mem_of_superset
    (inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds hn))
    (fun _ h ↦ subset_closure (mem_insert_of_mem _ h))
  rw [← nhdsWithin_inter_of_mem hv, nhdsWithin_inter']
  infer_instance

/-- Every domain with countably compact neighbourhoods admitting a continuous
injection into the given space has both strict Fréchet selection and α₁. -/
theorem selection {e : Y → X}
    (he : Continuous e) (hi : Function.Injective e)
    (hl : ∀ p : Y, ∃ K ∈ 𝓝 p, IsCountablyCompact K) :
    StrictlyFrechetUrysohn Y ∧ Alpha.Space .one Y := by
  have := stronglyKC_of_continuous_injective he hi
  have : CountablyTightSpace Y := by
    constructor
    intro A p hp
    obtain ⟨K, hn, hk⟩ := hl p
    have hsub : A ∩ K ⊆ {x | ∃ C ⊆ A, C.Countable ∧ x ∈ closure C} ∩ K :=
      fun y hy ↦ ⟨⟨{y}, singleton_subset_iff.mpr hy.1, countable_singleton _,
        subset_closure rfl⟩, hy.2⟩
    exact (closure_minimal hsub (isClosed_countableHull_inter A hk)
      (mem_closure_inter hp hn)).1
  have ht (p : Y) (S : Set Y) (hc : S.Countable) : (𝓝[S] p).IsCountablyGenerated := by
    obtain ⟨K, hn, hk⟩ := hl p
    exact countable_trace he hi hn hk S hc
  exact ⟨strict_of_countable_traces ht, Alpha.of_countably_generated ht⟩

/-- Every countably compact subspace admits strict Fréchet selection and
amalgamates converging sets modulo finite errors. -/
theorem selection_of_countablyCompact [CountablyCompactSpace Y]
    {e : Y → X}
    (he : Continuous e) (hi : Function.Injective e) :
    StrictlyFrechetUrysohn Y ∧ Alpha.Space .one Y :=
  selection he hi fun _ ↦ ⟨univ, univ_mem, CountablyCompactSpace.isCountablyCompact_univ⟩

/-- A compactly coherent domain admitting such an injection is sequential. -/
theorem sequential_of_injection [CompactlyCoherentSpace Y]
    {e : Y → X}
    (he : Continuous e) (hi : Function.Injective e) : SequentialSpace Y := by
  constructor
  intro A ha
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  have := isCountablyCompact_iff_countablyCompactSpace.mp hk.isCountablyCompact
  have := (selection_of_countablyCompact
    (he.comp (continuous_subtypeVal (p := (· ∈ K)))) (hi.comp Subtype.val_injective)).1.frechet
  exact (ha.preimage continuous_subtypeVal.seqContinuous).isClosed

end TopologyByExample.MonotoneContraction
