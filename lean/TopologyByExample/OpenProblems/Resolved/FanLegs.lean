/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Theorems.IrreducibleBetween
import TopologyByExample.Theorems.PathToArc

/-!
# Fans from compact families of arcs

Suppose a compact metrizable space is the union of arcs that leave a common point `v` and are
otherwise pairwise disjoint, the arcs being indexed by a totally separated space so
that a closed set of indices gives a closed union. Then the space is a fan: a subcontinuum meets
every arc in a preconnected set, and lies on one arc if it misses `v`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch18To37

namespace TopologyByExample.FanLegs

universe u v

variable {X : Type u} [TopologicalSpace X] {Z : Type v} [TopologicalSpace Z]

/-- A family of arcs leaving `v`, disjoint apart from `v`, that covers the space and in which
every closed set of indices has a closed union. -/
structure IsLegSystem (leg : Z → I → X) (v : X) : Prop where
  /-- Every leg is continuous. -/
  continuous (z : Z) : Continuous (leg z)
  /-- Every leg is injective. -/
  injective (z : Z) : Function.Injective (leg z)
  /-- Every leg starts at `v`. -/
  zero (z : Z) : leg z 0 = v
  /-- The legs cover the space. -/
  cover (x : X) : ∃ z s, leg z s = x
  /-- Different legs meet only at `v`. -/
  disjoint {z w : Z} {s t : I} (h : leg z s = leg w t) (hzw : z ≠ w) : leg z s = v
  /-- A closed set of indices has a closed union. -/
  closed {W : Set Z} (hW : IsClosed W) : IsClosed (⋃ z ∈ W, range (leg z))

/-- If two closed sets cover the space and share at most one point, each of them meets a closed
preconnected set in a preconnected set. -/
theorem isPreconnected_inter_of_cover {K P Q : Set X} {v : X}
    (hKp : IsPreconnected K) (hP : IsClosed P) (hQ : IsClosed Q) (hU : P ∪ Q = univ)
    (hv : P ∩ Q ⊆ {v}) : IsPreconnected (K ∩ P) := by
  have key {t t' : Set X} (ht : IsClosed t) (ht' : IsClosed t') (hc : K ∩ P ⊆ t ∪ t')
      (h1 : (K ∩ P ∩ t).Nonempty) (h2 : (K ∩ P ∩ t').Nonempty) (hvt : v ∈ K ∩ P → v ∈ t) :
      (K ∩ P ∩ (t ∩ t')).Nonempty := by
    obtain ⟨x, ⟨hxK, hxP⟩, hx⟩ := h1
    obtain ⟨y, ⟨hyK, hyP⟩, hy⟩ := h2
    obtain ⟨w, hwK, hw, hwP, hwt'⟩ := isPreconnected_closed_iff.mp hKp (t ∪ Q) (P ∩ t')
      (ht.union hQ) (hP.inter ht') (fun z hz ↦ by
        by_cases hzP : z ∈ P
        · rcases hc ⟨hz, hzP⟩ with h | h
          · exact .inl (.inl h)
          · exact .inr ⟨hzP, h⟩
        · exact .inl (.inr ((hU.ge (mem_univ z)).resolve_left hzP)))
      ⟨x, hxK, .inl hx⟩ ⟨y, hyK, hyP, hy⟩
    refine ⟨w, ⟨hwK, hwP⟩, ?_, hwt'⟩
    rcases hw with h | h
    · exact h
    · have hwv : w = v := hv ⟨hwP, h⟩
      rw [hwv]
      exact hvt (hwv ▸ ⟨hwK, hwP⟩)
  refine isPreconnected_closed_iff.mpr fun t t' ht ht' hc h1 h2 ↦ ?_
  by_cases hvt : v ∈ K ∩ P → v ∈ t
  · exact key ht ht' hc h1 h2 hvt
  · have h : v ∈ K ∩ P → v ∈ t' := fun h ↦ (hc h).resolve_left fun h' ↦ hvt fun _ ↦ h'
    rw [inter_comm t]
    exact key ht' ht (by rwa [union_comm]) h2 h1 h

namespace IsLegSystem

variable {leg : Z → I → X} {v : X} (H : IsLegSystem leg v)

include H

theorem part_union (W : Set Z) :
    (⋃ z ∈ W, range (leg z)) ∪ ⋃ z ∈ Wᶜ, range (leg z) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨z, s, rfl⟩ := H.cover x
  by_cases hz : z ∈ W
  · exact .inl (mem_biUnion hz (mem_range_self s))
  · exact .inr (mem_biUnion (show z ∈ Wᶜ from hz) (mem_range_self s))

theorem part_inter (W : Set Z) :
    (⋃ z ∈ W, range (leg z)) ∩ (⋃ z ∈ Wᶜ, range (leg z)) ⊆ {v} := by
  rintro x ⟨h1, h2⟩
  simp only [mem_iUnion] at h1 h2
  obtain ⟨z, hz, s, rfl⟩ := h1
  obtain ⟨w, hw, t, h⟩ := h2
  exact H.disjoint h.symm fun hzw ↦ hw (hzw ▸ hz)

theorem range_eq [TotallySeparatedSpace Z] (z : Z) :
    ⋂ W : {W : Set Z // IsClopen W ∧ z ∈ W}, ⋃ w ∈ W.val, range (leg w) = range (leg z) := by
  refine Subset.antisymm (fun x hx ↦ ?_) (subset_iInter fun W ↦ subset_biUnion_of_mem
    (u := fun w ↦ range (leg w)) W.property.2)
  obtain ⟨w, s, rfl⟩ := H.cover x
  by_cases hzw : z = w
  · exact hzw ▸ mem_range_self s
  obtain ⟨W, hW, hzW, hwW⟩ := exists_isClopen_of_totally_separated hzw
  have h := mem_iInter.mp hx ⟨W, hW, hzW⟩
  simp only [mem_iUnion] at h
  obtain ⟨w', hw', t, ht⟩ := h
  have hne : w ≠ w' := fun h ↦ hwW (h ▸ hw')
  rw [H.disjoint ht.symm hne]
  exact ⟨0, H.zero z⟩

variable [CompactSpace X] [T2Space X] [TotallySeparatedSpace Z]

theorem isPreconnected_inter_range {K : Set X} (hK : IsClosed K) (hp : IsPreconnected K) (z : Z) :
    IsPreconnected (K ∩ range (leg z)) := by
  have : Nonempty {W : Set Z // IsClopen W ∧ z ∈ W} := ⟨univ, isClopen_univ, mem_univ z⟩
  rw [← H.range_eq z, inter_iInter]
  refine isPreconnected_iInter_of_directed (fun W ↦ hK.inter (H.closed W.property.1.isClosed))
    (fun W ↦ isPreconnected_inter_of_cover hp (H.closed W.property.1.isClosed)
      (H.closed W.property.1.compl.isClosed) (H.part_union W) (H.part_inter W)) ?_
  intro V W
  refine ⟨⟨V.val ∩ W.val, V.property.1.inter W.property.1, V.property.2, W.property.2⟩, ?_, ?_⟩
  · exact inter_subset_inter_right _ (biUnion_subset_biUnion_left inter_subset_left)
  · exact inter_subset_inter_right _ (biUnion_subset_biUnion_left inter_subset_right)

/-- A closed preconnected set pulls back to a preconnected set of parameters on every leg. -/
theorem isPreconnected_preimage {K : Set X} (hK : IsClosed K) (hp : IsPreconnected K) (z : Z) :
    IsPreconnected (leg z ⁻¹' K) := by
  have he := ((H.continuous z).isClosedEmbedding (H.injective z)).isInducing
  rw [← he.isPreconnected_image, image_preimage_eq_inter_range]
  exact H.isPreconnected_inter_range hK hp z

omit [CompactSpace X] [T2Space X] in
/-- A closed preconnected set that misses `v` lies on one leg. -/
theorem subset_range {K : Set X} (hp : IsPreconnected K) (hv : v ∉ K) {z : Z} {s : I}
    (hz : leg z s ∈ K) : K ⊆ range (leg z) := by
  rw [← H.range_eq z]
  refine subset_iInter fun W x hx ↦ ?_
  by_contra hxW
  have hx' := ((H.part_union W).ge (mem_univ x)).resolve_left hxW
  obtain ⟨y, hyK, hy⟩ := isPreconnected_closed_iff.mp hp _ _ (H.closed W.property.1.isClosed)
    (H.closed W.property.1.compl.isClosed) (by rw [H.part_union]; exact subset_univ K)
    ⟨_, hz, mem_biUnion W.property.2 (mem_range_self s)⟩ ⟨x, hx, hx'⟩
  have hyv : y = v := H.part_inter W hy
  exact hv (hyv ▸ hyK)

theorem isPreconnected_inter {A B : Set X} (hA : IsClosed A) (hAp : IsPreconnected A)
    (hB : IsClosed B) (hBp : IsPreconnected B) : IsPreconnected (A ∩ B) := by
  have hz (z : Z) : IsPreconnected (A ∩ B ∩ range (leg z)) := by
    rw [← image_preimage_eq_inter_range, preimage_inter]
    refine IsPreconnected.image ?_ _ (H.continuous z).continuousOn
    exact ((H.isPreconnected_preimage hA hAp z).ordConnected.inter
      (H.isPreconnected_preimage hB hBp z).ordConnected).isPreconnected
  have one {A B : Set X} (hAp : IsPreconnected A) (hv : v ∉ A)
      (hz : ∀ z, IsPreconnected (A ∩ B ∩ range (leg z))) : IsPreconnected (A ∩ B) := by
    rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · rw [empty_inter]
      exact isPreconnected_empty
    obtain ⟨z, s, rfl⟩ := H.cover x
    have h := hz z
    rwa [inter_eq_left.mpr (inter_subset_left.trans (H.subset_range hAp hv hx))] at h
  by_cases hvA : v ∈ A
  · by_cases hvB : v ∈ B
    · have hU : A ∩ B = ⋃ z, A ∩ B ∩ range (leg z) := by
        rw [← inter_iUnion, eq_comm, inter_eq_left]
        intro x _
        obtain ⟨z, s, rfl⟩ := H.cover x
        exact mem_iUnion.mpr ⟨z, mem_range_self s⟩
      rw [hU]
      exact isPreconnected_iUnion ⟨v, mem_iInter.mpr fun z ↦ ⟨⟨hvA, hvB⟩, 0, H.zero z⟩⟩ hz
    · rw [inter_comm]
      exact one hBp hvB fun z ↦ by rw [inter_comm B]; exact hz z
  · exact one hAp hvA hz

omit [CompactSpace X] [T2Space X] [TotallySeparatedSpace Z] in
theorem pathConnectedSpace : PathConnectedSpace X := by
  have h (x : X) : Joined v x := by
    obtain ⟨z, s, rfl⟩ := H.cover x
    exact ⟨⟨⟨fun t ↦ leg z (t * s), (H.continuous z).comp (continuous_id.mul continuous_const)⟩,
      by simp only [zero_mul, H.zero], by simp only [one_mul]⟩⟩
  exact ⟨⟨v⟩, fun x y ↦ (h x).symm.trans (h y)⟩

/-- The common point is the only possible ramification point. -/
theorem eq_of_isRamificationPoint {p : X} (hp : IsRamificationPoint p) : p = v := by
  by_contra hpv
  obtain ⟨e, he, hd⟩ := hp
  obtain ⟨z, s, rfl⟩ := H.cover p
  have key (i : Fin 3) : ∃ (J : Set I) (j : I), IsPreconnected J ∧ s ∈ J ∧ j ∈ J ∧ j ≠ s ∧
      leg z '' J ⊆ range (e i) := by
    have hc := (he i).1.continuous
    have hnhds : e i ⁻¹' {v}ᶜ ∈ 𝓝 0 := by
      refine hc.continuousAt (isOpen_compl_singleton.mem_nhds ?_)
      rw [(he i).2]
      exact hpv
    obtain ⟨t, ht, hts⟩ := exists_Ico_subset_of_mem_nhds hnhds ⟨1, zero_lt_one⟩
    obtain ⟨t', ht0, ht'⟩ := exists_between ht
    have hvK : v ∉ e i '' Icc 0 t' := by
      rintro ⟨x, hx, hxv⟩
      exact hts ⟨hx.1, hx.2.trans_lt ht'⟩ hxv
    have hKp : IsPreconnected (e i '' Icc 0 t') := isPreconnected_Icc.image _ hc.continuousOn
    have hs : leg z s ∈ e i '' Icc 0 t' := ⟨0, ⟨le_rfl, ht0.le⟩, (he i).2⟩
    have hKc : IsClosed (e i '' Icc 0 t') := (isCompact_Icc.image hc).isClosed
    obtain ⟨j, hj⟩ := H.subset_range hKp hvK hs (mem_image_of_mem _ ⟨ht0.le, le_rfl⟩)
    refine ⟨leg z ⁻¹' (e i '' Icc 0 t'), j, H.isPreconnected_preimage hKc hKp z, hs, ?_, ?_, ?_⟩
    · rw [mem_preimage, hj]
      exact mem_image_of_mem _ ⟨ht0.le, le_rfl⟩
    · rintro rfl
      rw [← (he i).2] at hj
      exact ht0.ne ((he i).1.injective hj)
    · exact (image_preimage_subset _ _).trans (image_subset_range _ _)
  choose J j hJp hJs hjJ hjs hJe using key
  obtain ⟨i, k, hik, hb⟩ := Fintype.exists_ne_map_eq_of_card_lt
    (fun i ↦ decide (s < j i)) (by simp)
  have hcommon {x : I} (h1 : x ∈ J i) (h2 : x ∈ J k) : x = s := by
    have h : leg z x ∈ range (e i) ∩ range (e k) :=
      ⟨hJe i (mem_image_of_mem _ h1), hJe k (mem_image_of_mem _ h2)⟩
    rw [hd i k hik] at h
    exact H.injective z h
  by_cases hi : s < j i
  · have hk : s < j k := (decide_eq_decide.mp hb).mp hi
    have h1 := (hJp i).ordConnected.out (hJs i) (hjJ i) ⟨(lt_min hi hk).le, min_le_left _ _⟩
    have h2 := (hJp k).ordConnected.out (hJs k) (hjJ k) ⟨(lt_min hi hk).le, min_le_right _ _⟩
    exact (lt_min hi hk).ne' (hcommon h1 h2)
  · have hk : ¬ s < j k := fun h ↦ hi ((decide_eq_decide.mp hb).mpr h)
    have hi' := lt_of_le_of_ne (not_lt.mp hi) (hjs i)
    have hk' := lt_of_le_of_ne (not_lt.mp hk) (hjs k)
    have h1 := (hJp i).ordConnected.out (hjJ i) (hJs i) ⟨le_max_left _ _, (max_lt hi' hk').le⟩
    have h2 := (hJp k).ordConnected.out (hjJ k) (hJs k) ⟨le_max_right _ _, (max_lt hi' hk').le⟩
    exact (max_lt hi' hk').ne (hcommon h1 h2)

/-- A compact metrizable space with a system of legs is a fan. -/
theorem isFanSpace [TopologicalSpace.MetrizableSpace X] [Nonempty Z] :
    IsFanSpace X := by
  obtain ⟨z⟩ := ‹Nonempty Z›
  have : PathConnectedSpace X := H.pathConnectedSpace
  have : Nontrivial X := (H.injective z).nontrivial
  have hc : IsContinuum X :=
    ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩
  refine ⟨⟨⟨hc, inferInstance⟩, arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected, hc, fun A B hA hB ↦
      H.isPreconnected_inter hA.1.isClosed hA.2.isPreconnected hB.1.isClosed hB.2.isPreconnected⟩,
    fun p hp q hq ↦ ?_⟩
  rw [H.eq_of_isRamificationPoint hp, H.eq_of_isRamificationPoint hq]

end IsLegSystem

end TopologyByExample.FanLegs
