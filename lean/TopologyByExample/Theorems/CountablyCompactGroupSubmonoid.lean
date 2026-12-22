/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FragaRodriguesWallace
public import TopologyByExample.Theorems.GroupCellularity
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.ExtremallyDisconnectedInvolution

/-!
# Generating subsemigroups of countably compact groups

In a countably compact topological group each element has multiples in every neighbourhood of the
identity. Hence a submonoid whose differences give the whole group is dense. This is applied to the
Fraga–Rodrigues group and to its nonnegative cone.

## Main results

* `TopologyByExample.CountablyCompactGroup.exists_nsmul_mem`
* `TopologyByExample.CountablyCompactGroup.dense_submonoid`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

namespace CountablyCompactGroup

variable {G : Type*} [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [CountablyCompactSpace G]

/-- Each element of a countably compact group has a positive multiple in every neighbourhood of
zero. -/
theorem exists_nsmul_mem (t : G) {N : Set G} (hN : N ∈ 𝓝 0) : ∃ m : ℕ, 0 < m ∧ m • t ∈ N := by
  obtain ⟨a, -, ha⟩ := isCountablyCompact_iff_seq_clusterPt.mp
    (isCountablyCompact_univ_iff.mpr ‹CountablyCompactSpace G›) (fun n : ℕ ↦ n • t)
    (Eventually.of_forall fun _ ↦ mem_univ _)
  have hc : Tendsto (fun p : G × G ↦ p.1 - p.2) (𝓝 a ×ˢ 𝓝 a) (𝓝 0) := by
    have := (continuous_sub (G := G)).tendsto (a, a)
    rwa [sub_self, nhds_prod_eq] at this
  obtain ⟨V, hV, hVN⟩ := mem_prod_same_iff.mp (hc hN)
  have hf : ∃ᶠ n : ℕ in atTop, n • t ∈ V := mapClusterPt_iff_frequently.mp ha V hV
  obtain ⟨n, -, hn⟩ := frequently_atTop.mp hf 0
  obtain ⟨k, hk, hkV⟩ := frequently_atTop.mp hf (n + 1)
  refine ⟨k - n, by lia, ?_⟩
  have h : (k - n) • t = k • t - n • t := by
    rw [eq_sub_iff_add_eq, ← add_nsmul, Nat.sub_add_cancel (by lia)]
  rw [h]
  exact hVN (mk_mem_prod hkV hn)

/-- A submonoid of a countably compact group is dense if its differences give the whole group. -/
theorem dense_submonoid (S : AddSubmonoid G) (hS : ∀ g : G, ∃ s ∈ S, ∃ t ∈ S, g = s - t) :
    Dense (S : Set G) := by
  intro z
  obtain ⟨s, hs, t, ht, rfl⟩ := hS z
  refine mem_closure_iff_nhds.mpr fun W hW ↦ ?_
  have hN : {n : G | s - t + n ∈ W} ∈ 𝓝 0 := by
    refine (continuous_const.add continuous_id).continuousAt.preimage_mem_nhds ?_
    simpa using hW
  obtain ⟨m, hm, hmN⟩ := exists_nsmul_mem t hN
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by lia⟩
  refine ⟨s + k • t, ?_, S.add_mem hs (S.nsmul_mem ht k)⟩
  have : s - t + (k + 1) • t = s + k • t := by rw [succ_nsmul]; abel
  exact this ▸ hmN

end CountablyCompactGroup

/-- If a Hausdorff space has a dense subspace that is locally compact at a point, then the whole
space is locally compact at this point. -/
theorem exists_isCompact_mem_nhds_of_isDenseInducing {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space X] {i : Y → X} (hi : IsDenseInducing i) {y : Y} {K : Set Y}
    (hK : IsCompact K) (hy : K ∈ 𝓝 y) : i '' K ∈ 𝓝 (i y) := by
  rw [hi.isInducing.nhds_eq_comap, mem_comap] at hy
  obtain ⟨W, hW, hWK⟩ := hy
  obtain ⟨O, hOW, hO, hyO⟩ := mem_nhds_iff.mp hW
  refine mem_of_superset (hO.mem_nhds hyO) fun x hx ↦ ?_
  refine closure_minimal ?_ (hK.image hi.continuous).isClosed
    (Dense.open_subset_closure_inter hi.dense hO hx)
  rintro _ ⟨hz, z, rfl⟩
  exact ⟨z, hWK (hOW hz), rfl⟩

namespace Spaces.FragaRodriguesWallace

open TopologyByExample.Wallace TopologyByExample.Wallace.TriangularPreprocess

/-- The free abelian group underlying the space, with its topology. -/
noncomputable local instance topo : TopologicalSpace ContinuumFreeGroup :=
  continuumFullSeparationPackage.initialTopology

private theorem topGroup : IsTopologicalAddGroup ContinuumFreeGroup :=
  continuumFullSeparationPackage.initial_isTopologicalAddGroup

private theorem hausdorff : T2Space ContinuumFreeGroup :=
  continuumFullSeparationPackage.initial_t2Space

private theorem cc : CountablyCompactSpace ContinuumFreeGroup :=
  continuumFullSeparationPackage.initial_countablyCompactSpace

private theorem not_isCompact_univ : ¬ IsCompact (univ : Set ContinuumFreeGroup) :=
  fun h ↦ group_not_omegaBounded fun _ _ ↦ h.of_isClosed_subset isClosed_closure (subset_univ _)

private theorem punctured : (𝓝[≠] (0 : ContinuumFreeGroup)).NeBot := by
  have := topGroup
  have := cc
  rw [neBot_iff, ne_eq, ← isOpen_singleton_iff_punctured_nhds]
  intro ho
  have hi : Nonempty ContinuumIndex := (continuumIndex_infinite).nonempty
  obtain ⟨m, hm, h⟩ := CountablyCompactGroup.exists_nsmul_mem
    (Finsupp.single hi.some (1 : ℤ) : ContinuumFreeGroup) (ho.mem_nhds rfl)
  have := DFunLike.congr_fun (mem_singleton_iff.mp h) hi.some
  simp at this
  lia

private theorem neg_fixed (x : ContinuumFreeGroup) (h : -x = x) : x = 0 := by
  ext i
  have := DFunLike.congr_fun h i
  simp only [Finsupp.coe_neg, Pi.neg_apply] at this
  simp only [Finsupp.coe_zero, Pi.zero_apply]
  lia

/-- The nonnegative cone is dense in the group. -/
theorem isDenseInducing_wallaceToGroup : IsDenseInducing wallaceToGroup := by
  refine ⟨⟨rfl⟩, ?_⟩
  have := topGroup
  have := cc
  have hd := CountablyCompactGroup.dense_submonoid (positiveCone ContinuumIndex) fun g ↦ by
    refine ⟨g.mapRange (fun n ↦ max n 0) (by simp), fun i ↦ by simp,
      g.mapRange (fun n ↦ max (-n) 0) (by simp), fun i ↦ by simp, ?_⟩
    ext i
    simp only [Finsupp.coe_sub, Pi.sub_apply, Finsupp.mapRange_apply]
    lia
  intro x
  refine closure_mono ?_ (hd x)
  intro y hy
  exact ⟨⟨y, hy⟩, rfl⟩

/-- The Fraga–Rodrigues group is not extremally disconnected. -/
theorem group_not_extremallyDisconnected : ¬ ExtremallyDisconnected FragaRodriguesGroup := by
  have := topGroup
  have := hausdorff
  have := punctured
  exact not_extremallyDisconnected_of_involution (X := ContinuumFreeGroup) continuous_neg
    neg_involutive neg_zero neg_fixed (i := id) ⟨.id, denseRange_id⟩ rfl

/-- The nonnegative cone is not extremally disconnected. -/
theorem wallace_not_extremallyDisconnected :
    ¬ ExtremallyDisconnected FragaRodriguesWallaceSemigroup := by
  have := topGroup
  have := hausdorff
  have := punctured
  exact not_extremallyDisconnected_of_involution (X := ContinuumFreeGroup) continuous_neg
    neg_involutive neg_zero neg_fixed isDenseInducing_wallaceToGroup
    (q := (0 : positiveCone ContinuumIndex)) rfl

/-- The nonnegative cone satisfies the countable chain condition. -/
theorem wallace_ccc : ∀ S : Set (Set FragaRodriguesWallaceSemigroup),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_of_isDenseInducing isDenseInducing_wallaceToGroup
    (have := group_countablyCompactSpace
     have := group_admitsTopologicalGroupStructure
     GroupCellularity.ccc_of_pseudocompact)

/-- The nonnegative cone is not weakly locally compact. -/
theorem wallace_not_weaklyLocallyCompactSpace :
    ¬ WeaklyLocallyCompactSpace FragaRodriguesWallaceSemigroup := by
  intro h
  have := topGroup
  have := hausdorff
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds (0 : positiveCone ContinuumIndex)
  have hn := exists_isCompact_mem_nhds_of_isDenseInducing (X := ContinuumFreeGroup)
    isDenseInducing_wallaceToGroup hK hKn
  have hc : IsCompact (wallaceToGroup '' K : Set ContinuumFreeGroup) :=
    hK.image isDenseInducing_wallaceToGroup.continuous
  let u : UniformSpace ContinuumFreeGroup := continuumFullSeparationPackage.initialUniformSpace
  have : IsUniformAddGroup ContinuumFreeGroup :=
    continuumFullSeparationPackage.initial_isUniformAddGroup
  obtain ⟨t, ht, htU⟩ := totallyBounded_iff_subset_finite_iUnion_nhds_zero.mp
    continuumFullSeparationPackage.initial_totallyBounded _ hn
  refine not_isCompact_univ ((ht.isCompact_biUnion fun y _ ↦ ?_).of_isClosed_subset isClosed_univ
    htU)
  exact hc.image (f := fun x ↦ y +ᵥ x) (continuous_const.add continuous_id)

/-- The nonnegative cone has no dispersion point. -/
theorem wallace_not_hasDispersionPoint :
    ¬ HasDispersionPoint FragaRodriguesWallaceSemigroup := by
  intro h
  have := topGroup
  obtain ⟨p, hp⟩ := h.exists_point
  have : Infinite ContinuumIndex := continuumIndex_infinite
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset (p.val : ContinuumFreeGroup).support
  let e : positiveCone ContinuumIndex := ⟨_, single_one_mem_positiveCone ContinuumIndex i⟩
  let f : FragaRodriguesWallaceSemigroup → FragaRodriguesWallaceSemigroup :=
    fun x ↦ HAdd.hAdd (α := positiveCone ContinuumIndex) (β := positiveCone ContinuumIndex) x e
  have hf : Continuous f := by
    refine continuous_induced_rng.mpr ?_
    have h : Continuous fun x : FragaRodriguesWallaceSemigroup ↦
        (x.val : ContinuumFreeGroup) := continuous_induced_dom (f := wallaceToGroup)
    exact h.add continuous_const
  have hr : range f ⊆ {p}ᶜ := by
    rintro _ ⟨x, rfl⟩ he
    have h1 := congrArg (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup) i)
      (mem_singleton_iff.mp he)
    have h2 : (p.val : ContinuumFreeGroup) i = 0 := Finsupp.notMem_support_iff.mp hi
    have h3 : 0 ≤ (x.val : ContinuumFreeGroup) i := x.property i
    change (x.val : ContinuumFreeGroup) i + (Finsupp.single i (1 : ℤ)) i =
      (p.val : ContinuumFreeGroup) i at h1
    rw [h2, Finsupp.single_eq_same] at h1
    lia
  have hs := hp _ hr (isPreconnected_range hf)
  obtain ⟨a, b, hab⟩ := exists_pair_ne FragaRodriguesWallaceSemigroup
  have he := congrArg (fun z : positiveCone ContinuumIndex ↦ (z : ContinuumFreeGroup))
    (hs (mem_range_self a) (mem_range_self b))
  exact hab (Subtype.ext (add_right_cancel he))

end Spaces.FragaRodriguesWallace

end TopologyByExample
