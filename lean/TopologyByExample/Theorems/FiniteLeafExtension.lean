/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Private sequences with finite deletions

An open neighbourhood of an original point contains all the leaves above
some open neighbourhood except for finitely many leaves in total. Each
basic open set is regular open, since a point outside its trace has a
sequence of isolated leaves missing it entirely.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- A space with one private row of isolated leaves at each point. -/
inductive FiniteLeafExtension (X : Type*)
  /-- An original point. -/
  | base (x : X)
  /-- An isolated leaf indexed by a point and a natural number. -/
  | leaf (p : X × ℕ)

namespace FiniteLeafExtension

variable {X : Type*}

/-- Project a leaf to its original point. -/
def proj : FiniteLeafExtension X → X
  | base x => x
  | leaf p => p.1

/-- Include every leaf over a set. -/
def expand (S : Set X) : Set (FiniteLeafExtension X) := proj ⁻¹' S

/-- Expand a set, then omit specified leaves. -/
def basic (S : Set X) (F : Set (X × ℕ)) := expand S \ leaf '' F

@[simp] theorem base_mem {x : X} {S : Set X} {F : Set (X × ℕ)} :
    base x ∈ basic S F ↔ x ∈ S := by simp [basic, expand, proj]

@[simp] theorem leaf_mem {p : X × ℕ} {S : Set X} {F : Set (X × ℕ)} :
    leaf p ∈ basic S F ↔ p.1 ∈ S ∧ p ∉ F := by simp [basic, expand, proj]

instance [Countable X] : Countable (FiniteLeafExtension X) := by
  let f : FiniteLeafExtension X → X ⊕ (X × ℕ)
    | base x => Sum.inl x
    | leaf p => Sum.inr p
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

instance [Nonempty X] : Nontrivial (FiniteLeafExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨base x, leaf (x, 0), by simp⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (FiniteLeafExtension X) where
  IsOpen U := ∀ x, base x ∈ U → ∃ S F, IsOpen S ∧ x ∈ S ∧ Set.Finite F ∧ basic S F ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨univ, ∅, isOpen_univ, trivial, finite_empty, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨S, F, hs, hxS, hf, hsub⟩ := hu x hx.1
    obtain ⟨T, G, ht, hxT, hg, hsub'⟩ := hv x hx.2
    refine ⟨S ∩ T, F ∪ G, hs.inter ht, ⟨hxS, hxT⟩, hf.union hg, fun z hz ↦ ?_⟩
    rw [basic, image_union] at hz
    exact ⟨hsub ⟨hz.1.1, fun h ↦ hz.2 (.inl h)⟩, hsub' ⟨hz.1.2, fun h ↦ hz.2 (.inr h)⟩⟩
  isOpen_sUnion A h := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨S, F, hs, hxS, hf, hsub⟩ := h U hu x hx
    exact ⟨S, F, hs, hxS, hf, hsub.trans (subset_sUnion_of_mem hu)⟩

/-- Basic sets over open sets are open after finite deletions. -/
theorem open_basic {S : Set X} {F : Set (X × ℕ)} (hs : IsOpen S) (hf : F.Finite) :
    IsOpen (basic S F) :=
  fun _ hx ↦ ⟨S, F, hs, base_mem.mp hx, hf, Subset.rfl⟩

/-- Projection is continuous. -/
theorem continuous_proj : Continuous (proj : FiniteLeafExtension X → X) := by
  refine continuous_def.mpr fun S hs ↦ ?_
  simpa [basic, expand] using open_basic hs (finite_empty (α := X × ℕ))

/-- Original points form a closed copy of the original space. -/
theorem embedding : IsClosedEmbedding (base : X → FiniteLeafExtension X) := by
  refine ⟨⟨⟨?_⟩, fun _ _ e ↦ base.inj e⟩, isOpen_compl_iff.mp ?_⟩
  · refine TopologicalSpace.ext (funext fun S ↦ propext ?_)
    rw [isOpen_induced_iff]
    refine ⟨fun hs ↦ ⟨expand S, hs.preimage continuous_proj, rfl⟩, ?_⟩
    rintro ⟨U, hu, rfl⟩
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨V, F, hv, hxV, _, hs⟩ := hu x hx
    exact mem_of_superset (hv.mem_nhds hxV) fun _ hy ↦ hs (base_mem.mpr hy)
  exact fun x hx ↦ (hx (mem_range_self x)).elim

/-- Every leaf is isolated and closed. -/
theorem clopen_leaf (p : X × ℕ) : IsClopen {leaf p} := by
  refine ⟨isOpen_compl_iff.mp ?_, fun _ hx ↦ by cases hx⟩
  simpa [basic, expand, ← compl_eq_univ_sdiff] using
    open_basic (isOpen_univ (X := X)) (finite_singleton p)

instance [Nonempty X] : HasIsolatedPoint (FiniteLeafExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact ⟨_, (clopen_leaf (x, 0)).isOpen⟩

instance [T1Space X] : T1Space (FiniteLeafExtension X) where
  t1 z := by
    cases z with
    | base x => simpa using embedding.isClosedMap _ (isClosed_singleton (x := x))
    | leaf p => exact (clopen_leaf p).isClosed

/-- Taking leaf number n over term n of a convergent sequence preserves its limit. -/
theorem tendsto_leaf {u : ℕ → X} {x : X} (h : Tendsto u atTop (𝓝 x)) :
    Tendsto (fun n ↦ leaf (u n, n)) atTop (𝓝 (base x)) := by
  refine tendsto_nhds.mpr fun U ho hx ↦ ?_
  obtain ⟨S, F, hs, hxs, hf, hsub⟩ := ho x hx
  have hm := (hf.image Prod.snd).eventually_cofinite_notMem
  rw [Nat.cofinite_eq_atTop] at hm
  filter_upwards [hm, h.eventually (hs.eventually_mem hxs)] with n hn hy
  exact hsub (leaf_mem.mpr ⟨hy, fun h' ↦ hn (mem_image_of_mem _ h')⟩)

private theorem regular_basic {S : Set X} {F : Set (X × ℕ)} (hs : IsOpen S) (hf : F.Finite) :
    IsRegularOpen (basic S F) := by
  have isolated (p : X × ℕ) (h : leaf p ∈ closure (basic S F)) : leaf p ∈ basic S F := by
    obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp h _ (clopen_leaf p).isOpen rfl
    exact hm
  refine Subset.antisymm ?_ (interior_maximal subset_closure (open_basic hs hf))
  rintro (x | p) hx
  · have ht := tendsto_leaf (tendsto_const_nhds (x := x))
    obtain ⟨n, hn⟩ := (ht.eventually (isOpen_interior.eventually_mem hx)).exists
    exact base_mem.mpr (leaf_mem.mp (isolated (x, n) (interior_subset hn))).1
  exact isolated p (interior_subset hx)

instance : SemiregularSpace (FiniteLeafExtension X) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro (x | p) U hx hu
  · obtain ⟨S, F, hs, hxS, hf, hsub⟩ := hu x hx
    exact ⟨_, regular_basic hs hf, base_mem.mpr hxS, hsub⟩
  exact ⟨_, IsClopen.isRegularOpen (clopen_leaf p), rfl, singleton_subset_iff.mpr hx⟩

/-- The non-original points are all isolated. -/
theorem scattered_iff : ScatteredSpace (FiniteLeafExtension X) ↔ ScatteredSpace X := by
  refine ⟨fun _ ↦ ScatteredSpace.of_injective embedding.injective embedding.continuous, fun _ ↦ ?_⟩
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : S ⊆ range base
  · exact ScatteredSpace.exists_isolated_of_isEmbedding embedding.isEmbedding h hs
  obtain ⟨z, hz, ho⟩ := not_subset.mp h
  cases z with
  | base x => exact (ho (mem_range_self x)).elim
  | leaf p => exact ⟨_, hz, _, (clopen_leaf p).isOpen.mem_nhds rfl, inter_subset_left⟩

/-- Above a compact set the union of the original points and their rows is compact. -/
theorem compact_expand {K : Set X} (hk : IsCompact K) : IsCompact (expand K) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hc ↦ ?_
  have aux (x : K) : ∃ S : Set X, IsOpen S ∧ x.val ∈ S ∧
      ∃ F : Finset ι, expand K ∩ expand S ⊆ ⋃ i ∈ F, U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show base x.val ∈ expand K from x.property))
    obtain ⟨S, A, hs, hx, ha, hsub⟩ := ho i x.val hi
    have hfin := (ha.image leaf).inter_of_right (expand K)
    obtain ⟨F, hf⟩ := hfin.isCompact.elim_finite_subcover U ho (inter_subset_left.trans hc)
    refine ⟨S, hs, hx, insert i F, fun z hz ↦ ?_⟩
    by_cases hm : z ∈ leaf '' A
    · obtain ⟨j, hj, hjz⟩ := mem_iUnion₂.mp (hf ⟨hz.1, hm⟩)
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hjz⟩
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hsub ⟨hz.2, hm⟩⟩
  choose S hs hx F hf using aux
  obtain ⟨G, hg⟩ := hk.elim_finite_subcover S hs fun x hx' ↦
    mem_iUnion.mpr ⟨⟨x, hx'⟩, hx _⟩
  refine ⟨G.biUnion F, fun z hz ↦ ?_⟩
  obtain ⟨x, hx', hzx⟩ := mem_iUnion₂.mp (hg (show proj z ∈ K from hz))
  obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp (hf x ⟨hz, hzx⟩)
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨x, hx', hi⟩, hzi⟩

/-- Compactness is preserved and reflected. -/
theorem compact_iff : CompactSpace (FiniteLeafExtension X) ↔ CompactSpace X :=
  ⟨fun _ ↦ isCompact_univ_iff.mp (embedding.isCompact_preimage isCompact_univ),
    fun _ ↦ isCompact_univ_iff.mp (compact_expand (X := X) isCompact_univ)⟩

/-- Compact neighbourhood bases are preserved and reflected. -/
theorem locallyCompact_iff : LocallyCompactSpace (FiniteLeafExtension X) ↔
    LocallyCompactSpace X := by
  refine ⟨fun _ ↦ embedding.locallyCompactSpace, fun _ ↦ ⟨?_⟩⟩
  rintro (x | p) U hu
  · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨S, F, hs, hxS, hf, hsub⟩ := ho x hx
    obtain ⟨K, hm, hk, hc⟩ := LocallyCompactSpace.local_compact_nhds x _ (hs.mem_nhds hxS)
    have hc' : IsClosed ((leaf '' F)ᶜ) := by
      rw [isClosed_compl_iff]
      apply isOpen_iff_mem_nhds.mpr
      rintro _ ⟨p, hp, rfl⟩
      exact mem_of_superset ((clopen_leaf p).isOpen.mem_nhds rfl)
        (singleton_subset_iff.mpr (mem_image_of_mem _ hp))
    refine ⟨basic K F, ?_, fun _ hz ↦ hv (hsub ⟨hk hz.1, hz.2⟩),
      (compact_expand hc).inter_right hc'⟩
    obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp hm
    exact mem_of_superset ((open_basic hwo hf).mem_nhds (base_mem.mpr hxw))
      fun _ hz ↦ ⟨hw hz.1, hz.2⟩
  exact ⟨_, (clopen_leaf p).isOpen.mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hu),
    isCompact_singleton⟩

/-- Compact neighbourhoods are preserved and reflected. -/
theorem weaklyLocallyCompact_iff : WeaklyLocallyCompactSpace (FiniteLeafExtension X) ↔
    WeaklyLocallyCompactSpace X := by
  constructor
  · intro _
    constructor
    intro x
    obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds (base x)
    exact ⟨_, embedding.isCompact_preimage hk,
      embedding.continuous.continuousAt.preimage_mem_nhds hx⟩
  intro _
  constructor
  rintro (x | p)
  · obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
    exact ⟨_, compact_expand hk, continuous_proj.continuousAt.preimage_mem_nhds hx⟩
  exact ⟨_, isCompact_singleton, (clopen_leaf p).isOpen.mem_nhds rfl⟩

end FiniteLeafExtension
end TopologyByExample
