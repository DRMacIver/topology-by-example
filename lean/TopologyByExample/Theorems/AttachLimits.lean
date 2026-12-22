/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.LocallyCompact
import Mathlib.Topology.Separation.Hausdorff

/-!
# Attaching limits of sequences of compact open sets

Let `K i` be a sequence of compact open sets of a space `Y` for each `i : I`. We attach the
elements of `I` to `Y` as new points, so that the tails of the sequence `K i` form the punctured
neighbourhoods of `i`. If each sequence is locally finite and distinct sequences have disjoint
tails then the new space inherits from `Y` the Hausdorff property and the existence of bases of
compact open sets. It also inherits first countability and scatteredness, and separability if all
tails are nonempty.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- Every neighbourhood of a point contains a compact open neighbourhood of the point. -/
def HasCompactOpenNhds (Y : Type*) [TopologicalSpace Y] : Prop :=
  ∀ y : Y, ∀ U : Set Y, IsOpen U → y ∈ U → ∃ V ⊆ U, IsOpen V ∧ IsCompact V ∧ y ∈ V

namespace HasCompactOpenNhds

variable {Y : Type*} [TopologicalSpace Y]

theorem of_discreteTopology [DiscreteTopology Y] : HasCompactOpenNhds Y := fun y _ _ hy ↦
  ⟨{y}, singleton_subset_iff.2 hy, isOpen_discrete _, isCompact_singleton, rfl⟩

theorem locallyCompactSpace (h : HasCompactOpenNhds Y) : LocallyCompactSpace Y :=
  ⟨fun y s hs ↦ by
    obtain ⟨U, hU, hUo, hy⟩ := mem_nhds_iff.1 hs
    obtain ⟨V, hVU, hV, hVc, hyV⟩ := h y U hUo hy
    exact ⟨V, hV.mem_nhds hyV, hVU.trans hU, hVc⟩⟩

theorem isTopologicalBasis [T2Space Y] (h : HasCompactOpenNhds Y) :
    IsTopologicalBasis {s : Set Y | IsClopen s} :=
  isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun y U hy hU ↦ by
    obtain ⟨V, hVU, hV, hVc, hyV⟩ := h y U hU hy
    exact ⟨V, ⟨hVc.isClosed, hV⟩, hyV, hVU⟩

end HasCompactOpenNhds

/-- The space `Y` with a new point for each sequence `K i` of subsets of `Y`. -/
def Attach (Y : Type*) {I : Type*} (_K : I → ℕ → Set Y) := Y ⊕ I

namespace Attach

variable {Y I : Type*} {K : I → ℕ → Set Y}

/-- An old point. -/
def old (y : Y) : Attach Y K := Sum.inl y

/-- A new point. -/
def new (i : I) : Attach Y K := Sum.inr i

theorem old_injective : Function.Injective (old : Y → Attach Y K) := Sum.inl_injective

theorem new_injective : Function.Injective (new : I → Attach Y K) := Sum.inr_injective

theorem old_ne_new (y : Y) (i : I) : (old y : Attach Y K) ≠ new i := Sum.inl_ne_inr

/-- Case distinction between old and new points. -/
theorem cases {motive : Attach Y K → Prop} (hold : ∀ y, motive (old y))
    (hnew : ∀ i, motive (new i)) : ∀ x, motive x
  | .inl y => hold y
  | .inr i => hnew i

/-- The union of a tail of the sequence `K i`. -/
def tail (K : I → ℕ → Set Y) (i : I) (m : ℕ) : Set Y := ⋃ k ≥ m, K i k

theorem mem_tail {i : I} {m : ℕ} {y : Y} : y ∈ tail K i m ↔ ∃ k ≥ m, y ∈ K i k := by
  simp [tail]

theorem tail_anti {i : I} {m n : ℕ} (h : m ≤ n) : tail K i n ⊆ tail K i m := fun _ hy ↦ by
  obtain ⟨k, hk, hy⟩ := mem_tail.1 hy
  exact mem_tail.2 ⟨k, h.trans hk, hy⟩

/-- A basic neighbourhood of a new point. -/
def basic (K : I → ℕ → Set Y) (i : I) (m : ℕ) : Set (Attach Y K) :=
  insert (new i) (old '' tail K i m)

theorem old_mem_basic {i : I} {m : ℕ} {y : Y} :
    (old y : Attach Y K) ∈ basic K i m ↔ y ∈ tail K i m :=
  ⟨fun h ↦ by
    rcases h with h | ⟨z, hz, h⟩
    · exact (old_ne_new _ _ h).elim
    · exact old_injective h ▸ hz, fun h ↦ .inr ⟨y, h, rfl⟩⟩

theorem new_mem_basic {i j : I} {m : ℕ} : (new j : Attach Y K) ∈ basic K i m ↔ j = i :=
  ⟨fun h ↦ by
    rcases h with h | ⟨z, -, h⟩
    · exact new_injective h
    · exact (old_ne_new _ _ h).elim, fun h ↦ .inl (congrArg new h)⟩

variable [TopologicalSpace Y]

instance : TopologicalSpace (Attach Y K) where
  IsOpen s := IsOpen (old ⁻¹' s) ∧ ∀ i, new i ∈ s → ∃ m, ∀ k ≥ m, K i k ⊆ old ⁻¹' s
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨0, fun _ _ ↦ subset_univ _⟩⟩
  isOpen_inter s t hs ht := ⟨hs.1.inter ht.1, fun i hi ↦ by
    obtain ⟨m, hm⟩ := hs.2 i hi.1
    obtain ⟨n, hn⟩ := ht.2 i hi.2
    exact ⟨max m n, fun k hk ↦ subset_inter (hm k ((le_max_left _ _).trans hk))
      (hn k ((le_max_right _ _).trans hk))⟩⟩
  isOpen_sUnion S hS := ⟨by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun s hs ↦ (hS s hs).1, fun i ⟨s, hs, hi⟩ ↦ by
    obtain ⟨m, hm⟩ := (hS s hs).2 i hi
    exact ⟨m, fun k hk ↦ (hm k hk).trans fun _ hy ↦ ⟨s, hs, hy⟩⟩⟩

theorem isOpen_iff {s : Set (Attach Y K)} :
    IsOpen s ↔ IsOpen (old ⁻¹' s) ∧ ∀ i, new i ∈ s → ∃ m, ∀ k ≥ m, K i k ⊆ old ⁻¹' s := Iff.rfl

theorem isOpenEmbedding_old : IsOpenEmbedding (old : Y → Attach Y K) :=
  .of_continuous_injective_isOpenMap (continuous_def.2 fun _ h ↦ h.1) old_injective fun U hU ↦
    ⟨(preimage_image_eq U old_injective).symm ▸ hU,
      fun _ ⟨_, _, h⟩ ↦ (old_ne_new _ _ h).elim⟩

/-- Every set of new points is closed. -/
theorem isClosed_image_new (S : Set I) : IsClosed (new '' S : Set (Attach Y K)) :=
  ⟨by
    have : (old ⁻¹' (new '' S : Set (Attach Y K))ᶜ : Set Y) = univ := by
      refine eq_univ_of_forall fun y ↦ ?_
      rintro ⟨i, _, h⟩
      exact old_ne_new y i h.symm
    exact ⟨this ▸ isOpen_univ, fun i _ ↦ ⟨0, fun _ _ ↦ this ▸ subset_univ _⟩⟩⟩

/-- The image of a closed set that meets only finitely many sets of each sequence is closed. -/
theorem isClosed_image_old {S : Set Y} (hS : IsClosed S)
    (h : ∀ i, ∃ m, ∀ k ≥ m, Disjoint (K i k) S) : IsClosed (old '' S : Set (Attach Y K)) :=
  ⟨by
    have he : (old ⁻¹' (old '' S : Set (Attach Y K))ᶜ : Set Y) = Sᶜ := by
      rw [preimage_compl, preimage_image_eq _ old_injective]
    refine ⟨he ▸ hS.isOpen_compl, fun i _ ↦ ?_⟩
    rw [he]
    exact (h i).imp fun m hm k hk ↦ (hm k hk).subset_compl_right⟩

section Open

variable (hKo : ∀ i k, IsOpen (K i k))

include hKo

theorem isOpen_basic (i : I) (m : ℕ) : IsOpen (basic K i m) := by
  have he : old ⁻¹' basic K i m = tail K i m := ext fun _ ↦ old_mem_basic
  have ho : IsOpen (tail K i m) := by
    unfold tail
    exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hKo i k
  refine ⟨he ▸ ho, fun j hj ↦ ⟨m, fun k hk y hy ↦ ?_⟩⟩
  obtain rfl := new_mem_basic.1 hj
  exact old_mem_basic.2 (mem_tail.2 ⟨k, hk, hy⟩)

theorem hasBasis_nhds_new (i : I) :
    (𝓝 (new i : Attach Y K)).HasBasis (fun _ : ℕ ↦ True) (basic K i) := by
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨m, _, hm⟩ ↦
    mem_of_superset ((isOpen_basic hKo i m).mem_nhds (.inl rfl)) hm⟩⟩
  obtain ⟨U, hUs, hU, hi⟩ := mem_nhds_iff.1 hs
  obtain ⟨m, hm⟩ := hU.2 i hi
  refine ⟨m, trivial, insert_subset (hUs hi) ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨k, hk, hy⟩ := mem_tail.1 hy
  exact hUs (hm k hk hy)

theorem firstCountableTopology [FirstCountableTopology Y] :
    FirstCountableTopology (Attach Y K) :=
  ⟨cases (fun y ↦ by rw [← isOpenEmbedding_old.map_nhds_eq]; infer_instance)
    fun i ↦ (hasBasis_nhds_new hKo i).isCountablyGenerated⟩

theorem scatteredSpace [ScatteredSpace Y] : ScatteredSpace (Attach Y K) := by
  refine ⟨fun s hs ↦ ?_⟩
  have h₀ : old ⁻¹' s = (∅ : Set Y) := by
    refine ScatteredSpace.eq_empty_of_preperfect _ fun y hy ↦ accPt_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨_, ⟨⟨z, hz, rfl⟩, hzs⟩, hne⟩ := accPt_iff_nhds.1 (hs _ hy) _
      (isOpenEmbedding_old.isOpenMap.image_mem_nhds hU)
    exact ⟨z, ⟨hz, hzs⟩, fun h ↦ hne (congrArg _ h)⟩
  refine eq_empty_of_forall_notMem (cases (fun y hy ↦ ?_) fun i hi ↦ ?_)
  · exact notMem_empty y (h₀ ▸ hy : y ∈ (∅ : Set Y))
  · obtain ⟨w, ⟨hw, hws⟩, hne⟩ := accPt_iff_nhds.1 (hs _ hi) _
      ((isOpen_basic hKo i 0).mem_nhds (.inl rfl))
    induction w using cases with
    | hold y => exact notMem_empty y (h₀ ▸ hws : y ∈ (∅ : Set Y))
    | hnew j => exact hne (congrArg new (new_mem_basic.1 hw))

theorem isCompact_basic (hKc : ∀ i k, IsCompact (K i k)) (i : I) (m : ℕ) :
    IsCompact (basic K i m) := by
  refine isCompact_iff_ultrafilter_le_nhds.2 fun f hf ↦ ?_
  have hf : basic K i m ∈ f := le_principal_iff.1 hf
  by_cases h : ∃ k ≥ m, old '' K i k ∈ f
  · obtain ⟨k, hk, hkf⟩ := h
    obtain ⟨_, ⟨y, hy, rfl⟩, hle⟩ := ((hKc i k).image
      isOpenEmbedding_old.continuous).ultrafilter_le_nhds f (le_principal_iff.2 hkf)
    exact ⟨_, old_mem_basic.2 (mem_tail.2 ⟨k, hk, hy⟩), hle⟩
  · push Not at h
    refine ⟨new i, .inl rfl, (hasBasis_nhds_new hKo i).ge_iff.2 fun n _ ↦ ?_⟩
    have hfin : (⋂ k ∈ Finset.Ico m n, (old '' K i k)ᶜ : Set (Attach Y K)) ∈ f :=
      (Filter.biInter_finset_mem _).2 fun k hk ↦
        Ultrafilter.compl_mem_iff_notMem.2 (h k (Finset.mem_Ico.1 hk).1)
    refine mem_of_superset (inter_mem hf hfin) ?_
    rintro _ ⟨rfl | ⟨y, hy, rfl⟩, hy'⟩
    · exact .inl rfl
    · obtain ⟨k, hk, hyk⟩ := mem_tail.1 hy
      refine old_mem_basic.2 (mem_tail.2 ⟨k, ?_, hyk⟩)
      by_contra! hkn
      exact mem_iInter₂.1 hy' k (Finset.mem_Ico.2 ⟨hk, hkn⟩) ⟨y, hyk, rfl⟩

theorem hasCompactOpenNhds (hY : HasCompactOpenNhds Y) (hKc : ∀ i k, IsCompact (K i k)) :
    HasCompactOpenNhds (Attach Y K) :=
  cases (fun y U hU hy ↦ by
    obtain ⟨V, hVU, hV, hVc, hyV⟩ := hY y _ hU.1 hy
    exact ⟨old '' V, image_subset_iff.2 hVU, isOpenEmbedding_old.isOpenMap _ hV,
      hVc.image isOpenEmbedding_old.continuous, ⟨y, hyV, rfl⟩⟩) fun i U hU hi ↦ by
    obtain ⟨m, -, hm⟩ := (hasBasis_nhds_new hKo i).mem_iff.1 (hU.mem_nhds hi)
    exact ⟨_, hm, isOpen_basic hKo i m, isCompact_basic hKo hKc i m, .inl rfl⟩

theorem t2Space [T2Space Y]
    (hf : ∀ y i, ∃ V ∈ 𝓝 y, ∃ m, Disjoint V (tail K i m))
    (hd : ∀ i j, i ≠ j → ∃ m, Disjoint (tail K i m) (tail K j m)) : T2Space (Attach Y K) := by
  have key : ∀ y i, Disjoint (𝓝 (old y : Attach Y K)) (𝓝 (new i)) := fun y i ↦ by
    obtain ⟨V, hV, m, hm⟩ := hf y i
    refine Filter.disjoint_iff.2 ⟨_, isOpenEmbedding_old.isOpenMap.image_mem_nhds hV, _,
      (isOpen_basic hKo i m).mem_nhds (.inl rfl), Set.disjoint_left.2 ?_⟩
    rintro _ ⟨z, hz, rfl⟩ hz'
    exact Set.disjoint_left.1 hm hz (old_mem_basic.1 hz')
  refine t2Space_iff_disjoint_nhds.2 (cases (fun y ↦ cases (fun z hne ↦ ?_) fun i _ ↦ key y i)
    fun i ↦ cases (fun y _ ↦ (key y i).symm) fun j hne ↦ ?_)
  · change Disjoint (𝓝 (old y)) (𝓝 (old z))
    rw [← isOpenEmbedding_old.map_nhds_eq, ← isOpenEmbedding_old.map_nhds_eq,
      disjoint_map old_injective]
    exact disjoint_nhds_nhds.2 fun h ↦ hne (congrArg _ h)
  · obtain ⟨m, hm⟩ := hd i j fun h ↦ hne (congrArg _ h)
    refine Filter.disjoint_iff.2 ⟨_, (isOpen_basic hKo i m).mem_nhds (.inl rfl), _,
      (isOpen_basic hKo j m).mem_nhds (.inl rfl), Set.disjoint_left.2 (cases (fun y h h' ↦ ?_)
        fun l h h' ↦ ?_)⟩
    · exact Set.disjoint_left.1 hm (old_mem_basic.1 h) (old_mem_basic.1 h')
    · exact hne (congrArg _ ((new_mem_basic.1 h).symm.trans (new_mem_basic.1 h')))

omit hKo in
/-- A dense set of old points is dense if the sequences have no empty tails. -/
theorem dense_image_old {S : Set Y} (hS : Dense S) (hne : ∀ i m, (tail K i m).Nonempty) :
    Dense (old '' S : Set (Attach Y K)) := by
  refine dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_
  have h : (old ⁻¹' U : Set Y).Nonempty := by
    induction x using cases with
    | hold y => exact ⟨y, hx⟩
    | hnew i =>
      obtain ⟨m, hm⟩ := hU.2 i hx
      obtain ⟨y, hy⟩ := hne i m
      obtain ⟨k, hk, hy⟩ := mem_tail.1 hy
      exact ⟨y, hm k hk hy⟩
  obtain ⟨y, hy, hyS⟩ := hS.inter_open_nonempty _ hU.1 h
  exact ⟨_, hy, y, hyS, rfl⟩

end Open

end Attach

end TopologyByExample
