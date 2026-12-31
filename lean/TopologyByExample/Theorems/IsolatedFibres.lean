/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Sequences

/-!
# Replacing isolated points by spaces

Give each fibre its own topology and use inverse images of neighbourhoods
at nonisolated indices. When the latter fibres are singletons, compactness,
the KC condition and the Fréchet–Urysohn property pass to this construction
under corresponding hypotheses on the fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A family of spaces over an index space, with whole fibres in neighbourhoods
at nonisolated indices. -/
structure IsolatedFibres {X : Type*} (F : X → Type*) where
  /-- Index of the fibre. -/
  base : X
  /-- Position in the fibre. -/
  entry : F base

namespace IsolatedFibres

variable {X : Type*} [TopologicalSpace X] {F : X → Type*} [∀ i, TopologicalSpace (F i)]

instance : TopologicalSpace (IsolatedFibres F) where
  IsOpen U := (∀ i, IsOpen (mk i ⁻¹' U)) ∧
    ∀ x ∈ U, ¬IsOpen ({x.base} : Set X) → ∃ V ∈ 𝓝 x.base, base ⁻¹' V ⊆ U
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ _ ↦ ⟨univ, univ_mem, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun i ↦ (hu.1 i).inter (hv.1 i), fun x hx hi ↦ ?_⟩
    obtain ⟨A, ha, ha'⟩ := hu.2 x hx.1 hi
    obtain ⟨B, hb, hb'⟩ := hv.2 x hx.2 hi
    exact ⟨A ∩ B, inter_mem ha hb, fun _ h ↦ ⟨ha' h.1, hb' h.2⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · intro i
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1 i
    · rintro x ⟨U, hu, hx⟩ hi
      obtain ⟨V, hv, hv'⟩ := (hs U hu).2 x hx hi
      exact ⟨V, hv, hv'.trans (subset_sUnion_of_mem hu)⟩

/-- The natural projection. -/
theorem continuous_base : Continuous (base : IsolatedFibres F → X) := by
  refine continuous_def.mpr fun U hu ↦ ⟨fun i ↦ ?_, fun x hx _ ↦
    ⟨U, hu.mem_nhds hx, Subset.rfl⟩⟩
  exact hu.preimage (continuous_const (y := i))

/-- Inclusion of a fibre. -/
theorem continuous_mk (i : X) : Continuous (mk i : F i → IsolatedFibres F) :=
  continuous_def.mpr fun _ hu ↦ hu.1 i

omit [TopologicalSpace X] [∀ i, TopologicalSpace (F i)] in
theorem range_mk (i : X) : range (mk i : F i → IsolatedFibres F) = base ⁻¹' {i} := by
  ext ⟨j, z⟩
  constructor
  · rintro ⟨_, he⟩
    exact (congrArg base he).symm
  · rintro (rfl : j = i)
    exact mem_range_self _

omit [TopologicalSpace X] [∀ i, TopologicalSpace (F i)] in
theorem inj_mk (i : X) : Function.Injective (mk i : F i → IsolatedFibres F) := by
  rintro a b h
  cases h
  rfl

/-- A fibre over an isolated point is an open subspace. -/
theorem openEmbedding {i : X} (hi : IsOpen ({i} : Set X)) :
    IsOpenEmbedding (mk i : F i → IsolatedFibres F) := by
  refine .of_continuous_injective_isOpenMap (continuous_mk i) (inj_mk i) ?_
  intro U hu
  constructor
  · intro j
    by_cases h : j = i
    · subst j
      rwa [preimage_image_eq _ (inj_mk i)]
    · have he : mk j ⁻¹' (mk i '' U) = (∅ : Set (F j)) := by
        apply eq_empty_of_forall_notMem
        rintro y ⟨z, _, hz⟩
        exact h (congrArg base hz).symm
      rw [he]
      exact isOpen_empty
  · rintro _ ⟨a, _, rfl⟩ h
    exact (h hi).elim

/-- Choosing one point of each fibre defines a continuous section. -/
theorem continuous_section (s : ∀ i, F i) : Continuous (fun i ↦ mk i (s i)) := by
  apply continuous_iff_continuousAt.mpr
  intro i
  apply tendsto_nhds.mpr
  intro U hu hi
  by_cases ho : IsOpen ({i} : Set X)
  · filter_upwards [ho.mem_nhds (mem_singleton i)] with j hj
    exact (show j = i from hj).symm ▸ hi
  obtain ⟨V, hv, hv'⟩ := hu.2 _ hi ho
  filter_upwards [hv] with j hj
  exact hv' (show mk j (s j) ∈ base ⁻¹' V from hj)

theorem proper [∀ i, CompactSpace (F i)] [∀ i, Nonempty (F i)] :
    IsProperMap (base : IsolatedFibres F → X) := by
  refine isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨continuous_base, ?_, fun i ↦ ?_⟩
  · intro K hk
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro i hi
    by_cases ho : IsOpen ({i} : Set X)
    · exact mem_of_superset (ho.mem_nhds rfl) (singleton_subset_iff.mpr hi)
    · obtain ⟨a⟩ := ‹∀ i, Nonempty (F i)› i
      obtain ⟨V, hv, hv'⟩ := hk.isOpen_compl.2 (mk i a) (fun ha ↦ hi ⟨_, ha, rfl⟩) ho
      refine mem_of_superset hv ?_
      rintro _ hx ⟨z, hz, rfl⟩
      exact hv' hx hz
  · rw [← range_mk]
    exact isCompact_range (continuous_mk i)

/-- A compact index space with nonempty compact fibres gives a compact total space. -/
instance [CompactSpace X] [∀ i, CompactSpace (F i)] [∀ i, Nonempty (F i)] :
    CompactSpace (IsolatedFibres F) :=
  ⟨(proper (F := F)).isCompact_preimage isCompact_univ⟩

/-- A compact set meets each clopen fibre in a compact set. -/
theorem compact_slice [T1Space X] {i : X} (hi : IsOpen ({i} : Set X))
    {K : Set (IsolatedFibres F)} (hk : IsCompact K) :
    IsCompact (mk i ⁻¹' K : Set (F i)) := by
  rw [(openEmbedding hi).isEmbedding.isCompact_iff, image_preimage_eq_inter_range, range_mk]
  exact hk.inter_right (isClosed_singleton.preimage continuous_base)

/-- Compact subsets are closed when they are closed in the open fibres and project
to closed sets at the remaining indices. -/
theorem kcSpace [KCSpace X] [∀ i, T2Space (F i)]
    (hs : ∀ i, ¬IsOpen ({i} : Set X) → Subsingleton (F i)) : KCSpace (IsolatedFibres F) := by
  have : T1Space X := ⟨fun i ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  refine ⟨fun K hk ↦ isOpen_compl_iff.mp ⟨fun i ↦ ?_, ?_⟩⟩
  · by_cases ho : IsOpen ({i} : Set X)
    · exact (compact_slice ho hk).isClosed.isOpen_compl
    have := hs i ho
    exact isOpen_discrete _
  · rintro ⟨i, x⟩ hx hi
    have hc := KCSpace.isClosed_of_isCompact _ (hk.image continuous_base)
    have hn : i ∉ base '' K := by
      rintro ⟨⟨j, y⟩, hy, he⟩
      change j = i at he
      subst j
      have := hs i hi
      exact hx (Subsingleton.elim y x ▸ hy)
    exact ⟨_, hc.isOpen_compl.mem_nhds hn, fun _ h hy ↦ h (mem_image_of_mem _ hy)⟩

/-- Over a nonisolated index, convergence of projections suffices for convergence. -/
theorem tendsto_of_base {Y : Type*} {l : Filter Y} {u : Y → IsolatedFibres F}
    {x : IsolatedFibres F} (hi : ¬IsOpen ({x.base} : Set X))
    (h : Tendsto (base ∘ u) l (𝓝 x.base)) : Tendsto u l (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  obtain ⟨V, hv, hs⟩ := hu.2 x hx hi
  filter_upwards [h hv] with a ha
  exact hs ha

/-- Lift a sequence of indices or work in a single open fibre. -/
instance [FrechetUrysohnSpace X] [∀ i, FrechetUrysohnSpace (F i)] :
    FrechetUrysohnSpace (IsolatedFibres F) where
  closure_subset_seqClosure A := by
    rintro ⟨i, x⟩ hx
    by_cases hi : IsOpen ({i} : Set X)
    · have hc : x ∈ closure (mk i ⁻¹' A) := (openEmbedding hi).isOpenMap
        |>.preimage_closure_subset_closure_preimage (show x ∈ mk i ⁻¹' closure A from hx)
      obtain ⟨u, hu, h⟩ := mem_closure_iff_seq_limit.mp hc
      exact ⟨mk i ∘ u, fun n ↦ hu n, ((continuous_mk i).tendsto x).comp h⟩
    have hm : i ∈ closure (base '' A) :=
      image_closure_subset_closure_image continuous_base (mem_image_of_mem _ hx)
    obtain ⟨u, hu, h⟩ := mem_closure_iff_seq_limit.mp hm
    choose v hv hv' using hu
    exact ⟨v, hv, tendsto_of_base hi (by rwa [show base ∘ v = u from funext hv'])⟩

end IsolatedFibres

end TopologyByExample
