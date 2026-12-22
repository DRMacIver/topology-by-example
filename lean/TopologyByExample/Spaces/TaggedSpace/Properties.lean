/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.TaggedSpace.Basic
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Properties of tagged spaces

The last point makes every tagged space compact and ultraconnected. When `N` is Hausdorff, the
tagged space is sober and coherent, and it inherits regular open bases, local connectedness, the
Baire property, countable dimension, the Fréchet–Urysohn property and the property α₄ from `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample.TaggedSpace

variable {N P : Type*} [TopologicalSpace N] {H : P → Set N}

theorem isClosed_last : IsClosed ({last} : Set (TaggedSpace H)) := by
  refine ⟨isOpen_iff.2 ⟨?_, by simp, by simp⟩⟩
  convert isOpen_univ
  ext
  simp

instance hasClosedPoint : HasClosedPoint (TaggedSpace H) := ⟨last, isClosed_last⟩

instance ultraconnectedSpace : UltraconnectedSpace (TaggedSpace H) :=
  ⟨fun _ _ ↦ ⟨last, last_mem_closure (singleton_nonempty _),
    last_mem_closure (singleton_nonempty _)⟩⟩

instance compactSpace : CompactSpace (TaggedSpace H) := by
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hc ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hc (mem_univ last))
  exact ⟨{i}, by simp [(hU i).2.2 hi]⟩

/-! ### Sobriety and coherence -/

/-- An irreducible closed set with a relatively open singleton is the closure of that point. -/
private theorem isGenericPoint_of_isolated {X : Type*} [TopologicalSpace X] {Z W : Set X} {z : X}
    (hZ : IsIrreducible Z) (hc : IsClosed Z) (hW : IsOpen W) (hz : z ∈ Z) (hzW : z ∈ W)
    (h : ∀ w ∈ Z, w ∈ W → w = z) : IsGenericPoint z Z := by
  refine Subset.antisymm (closure_minimal (singleton_subset_iff.2 hz) hc) fun w hw ↦
    mem_closure_iff.2 fun U hU hwU ↦ ?_
  obtain ⟨v, hv, hvU, hvW⟩ := hZ.2 U W hU hW ⟨w, hw, hwU⟩ ⟨z, hz, hzW⟩
  exact ⟨v, hvU, h v hv hvW⟩

instance quasiSober [T2Space N] : QuasiSober (TaggedSpace H) := by
  refine ⟨fun {Z} hZ hc ↦ ?_⟩
  by_cases hn : ∃ x, node x ∈ Z
  · obtain ⟨x, hx⟩ := hn
    refine ⟨_, isGenericPoint_of_isolated hZ hc (isOpen_image isOpen_univ) hx
      (mem_image_of_mem _ (mem_univ x)) ?_⟩
    rintro _ hy ⟨y, -, rfl⟩
    by_contra hne
    obtain ⟨U, V, hU, hV, hyU, hxV, hd⟩ := t2_separation fun h : y = x ↦ hne (h ▸ rfl)
    obtain ⟨_, -, ⟨a, ha, rfl⟩, b, hb, hab⟩ := hZ.2 _ _ (isOpen_image hU) (isOpen_image hV)
      ⟨_, hy, mem_image_of_mem _ hyU⟩ ⟨_, hx, mem_image_of_mem _ hxV⟩
    exact hd.le_bot ⟨ha, node_injective hab ▸ hb⟩
  by_cases ht : ∃ p, tag p ∈ Z
  · obtain ⟨p, hp⟩ := ht
    exact ⟨_, isGenericPoint_of_isolated hZ hc (isOpen_tag p) hp rfl fun w _ h ↦ h⟩
  by_cases ho : ∃ i, own i ∈ Z
  · obtain ⟨i, hi⟩ := ho
    exact ⟨_, isGenericPoint_of_isolated hZ hc (isOpen_own i) hi rfl fun w _ h ↦ h⟩
  push Not at hn ht ho
  by_cases hj : ∃ i, join i ∈ Z
  · obtain ⟨i, hi⟩ := hj
    refine ⟨_, isGenericPoint_of_isolated hZ hc (isOpen_cone (i := i) isOpen_univ (mem_univ _)) hi
      rfl ?_⟩
    rintro (x | p | j | j | _) hw h
    · exact (hn _ hw).elim
    · exact (ht _ hw).elim
    · exact (ho _ hw).elim
    · rw [join_mem_cone.1 h]
    · exact h.elim
  push Not at hj
  obtain ⟨z, hz⟩ := hZ.1
  refine ⟨z, isGenericPoint_of_isolated hZ hc isOpen_univ hz trivial ?_⟩
  have key : ∀ w ∈ Z, w = last := by
    rintro (x | p | j | j | _) hw
    · exact (hn _ hw).elim
    · exact (ht _ hw).elim
    · exact (ho _ hw).elim
    · exact (hj _ hw).elim
    · rfl
  exact fun w hw _ ↦ (key w hw).trans (key z hz).symm

/-- A compact saturated set without the last point is a compact subset of `N` together with
finitely many points. -/
private theorem compact_parts {K : Set (TaggedSpace H)} (hK : IsCompact K) (hs : IsSaturated K)
    (hl : last ∉ K) : IsCompact (node ⁻¹' K : Set N) ∧ (K \ range node).Finite := by
  constructor
  · refine isCompact_of_finite_subcover fun {ι} U hU hc ↦ ?_
    refine hK.induction_on (p := fun s ↦ ∃ t : Finset ι, node ⁻¹' s ⊆ ⋃ i ∈ t, U i) ⟨∅, by simp⟩
      (fun s t hst ⟨u, hu⟩ ↦ ⟨u, (preimage_mono hst).trans hu⟩) ?_ ?_
    · classical
      rintro s t ⟨u, hu⟩ ⟨v, hv⟩
      refine ⟨u ∪ v, ?_⟩
      rw [preimage_union, Finset.set_biUnion_union]
      exact union_subset_union hu hv
    · have key (x : N) (hx : node x ∈ K) : ∃ i, x ∈ U i := mem_iUnion.1 (hc hx)
      rintro (x | p | j | j | _) hz
      · obtain ⟨i, hi⟩ := key x hz
        refine ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpen_image (hU i)).mem_nhds
          (mem_image_of_mem _ hi)), {i}, ?_⟩
        rw [preimage_image_eq _ node_injective]
        simp
      · exact ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpen_tag p).mem_nhds rfl), ∅, by simp [preimage]⟩
      · exact ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpen_own j).mem_nhds rfl), ∅, by simp [preimage]⟩
      · obtain ⟨i, hi⟩ := key j.pt (isSaturated_iff_forall_specLE.1 hs _ hz _
          (specLE_iff_specializes.2 (node_specializes_join j)))
        refine ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpen_cone (hU i) hi).mem_nhds rfl), {i}, ?_⟩
        intro y hy
        simpa using hy
      · exact (hl hz).elim
  · refine hK.induction_on (p := fun s ↦ (s \ range node).Finite) (by simp)
      (fun s t hst h ↦ h.subset (sdiff_subset_sdiff_left hst))
      (fun s t h h' ↦ by rw [union_sdiff_distrib]; exact h.union h') ?_
    rintro (x | p | j | j | _) hz
    · refine ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpen_image isOpen_univ).mem_nhds
        (mem_image_of_mem _ (mem_univ x))), by simp⟩
    · exact ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpen_tag p).mem_nhds rfl),
        (finite_singleton _).subset sdiff_subset⟩
    · exact ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpen_own j).mem_nhds rfl),
        (finite_singleton _).subset sdiff_subset⟩
    · refine ⟨_, mem_nhdsWithin_of_mem_nhds ((isOpen_cone isOpen_univ (mem_univ _)).mem_nhds rfl),
        (toFinite {tag j.idx, own j, join j}).subset ?_⟩
      rintro (x | p | i | i | _) ⟨h, h'⟩
      · exact (h' (mem_range_self x)).elim
      · simp [tag_mem_cone.1 h]
      · simp [own_mem_cone.1 h]
      · simp [join_mem_cone.1 h]
      · exact h.elim
    · exact (hl hz).elim

instance coherentSpace [T2Space N] : CoherentSpace (TaggedSpace H) := by
  refine ⟨fun K L hK hKs hL hLs ↦ ?_⟩
  have full {K : Set (TaggedSpace H)} (hs : IsSaturated K) (h : last ∈ K) : K = univ :=
    eq_univ_of_forall fun z ↦ isSaturated_iff_forall_specLE.1 hs _ h _
      (specLE_iff_specializes.2 (specializes_last z))
  by_cases hk : last ∈ K
  · rwa [full hKs hk, univ_inter]
  by_cases hl : last ∈ L
  · rwa [full hLs hl, inter_univ]
  obtain ⟨h1, h2⟩ := compact_parts hK hKs hk
  obtain ⟨h3, -⟩ := compact_parts hL hLs hl
  have : K ∩ L = node '' (node ⁻¹' K ∩ node ⁻¹' L) ∪ (K \ range node) ∩ L := by
    ext z
    by_cases hz : z ∈ range node
    · obtain ⟨x, rfl⟩ := hz
      simp [node_injective.eq_iff]
    · have : z ∉ node '' (node ⁻¹' K ∩ node ⁻¹' L : Set N) := fun h ↦ hz (image_subset_range _ _ h)
      simp [hz, this]
  rw [this]
  exact ((h1.inter h3).image isOpenEmbedding_node.continuous).union
    (h2.subset inter_subset_left).isCompact

/-! ### Bases -/

/-- The parts of the interior of a closure. -/
private theorem interior_closure_parts {S : Set (TaggedSpace H)} :
    (∀ x, node x ∈ interior (closure S) → x ∈ interior (closure (node ⁻¹' S))) ∧
    (∀ p, tag p ∈ interior (closure S) → tag p ∈ S) ∧
    (∀ i, own i ∈ interior (closure S) → own i ∈ S) := by
  refine ⟨fun x hx ↦ ?_, fun p hp ↦ ?_, fun i hi ↦ ?_⟩
  · refine mem_interior.2 ⟨node ⁻¹' interior (closure S), fun y hy ↦ ?_,
      isOpen_interior.preimage isOpenEmbedding_node.continuous, hx⟩
    have : y ∈ node ⁻¹' closure S := interior_subset (s := closure S) hy
    rwa [isOpenEmbedding_node.isOpenMap.preimage_closure_eq_closure_preimage
      isOpenEmbedding_node.continuous] at this
  · obtain ⟨_, rfl, h⟩ := mem_closure_iff.1 (interior_subset hp) _ (isOpen_tag p) rfl
    exact h
  · obtain ⟨_, rfl, h⟩ := mem_closure_iff.1 (interior_subset hi) _ (isOpen_own i) rfl
    exact h

private theorem join_mem_interior {S : Set (TaggedSpace H)} {i : Incidence H}
    (h : join i ∈ interior S) : node i.pt ∈ interior S ∧ tag i.idx ∈ interior S ∧
      own i ∈ interior S :=
  (isOpen_iff.1 isOpen_interior).2.1 i h

private theorem last_mem_interior {S : Set (TaggedSpace H)} (h : last ∈ interior S)
    (z : TaggedSpace H) : z ∈ interior S :=
  (isOpen_iff.1 isOpen_interior).2.2 h ▸ mem_univ z

theorem semiregularSpace [RegularSpace N] [Nonempty N] [Nontrivial P] :
    SemiregularSpace (TaggedSpace H) := by
  have reg {S : Set (TaggedSpace H)} (hS : IsOpen S) (h : interior (closure S) ⊆ S) :
      S ∈ {s : Set (TaggedSpace H) | interior (closure s) = s} :=
    h.antisymm (hS.subset_interior_iff.2 subset_closure)
  have basis (x : N) (U : Set N) (hU : IsOpen U) (hx : x ∈ U) :
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ interior (closure V) ⊆ V := by
    obtain ⟨C, hC, hc, hCU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
    refine ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.2 hC,
      interior_subset.trans hCU, interior_mono (closure_minimal interior_subset hc)⟩
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun S hS ↦ ?_) ?_⟩
  · rw [← show interior (closure S) = S from hS]
    exact isOpen_interior
  rintro (x | p | i | i | _) U hz hU
  · obtain ⟨V, hV, hx, hVU, hr⟩ := basis x _ hU.1 hz
    refine ⟨node '' V, reg (isOpen_image hV) ?_, mem_image_of_mem _ hx, image_subset_iff.2 hVU⟩
    obtain ⟨h1, h2, h3⟩ := interior_closure_parts (S := (node '' V : Set (TaggedSpace H)))
    rw [preimage_image_eq _ node_injective] at h1
    rintro (y | p | i | i | _) h
    · exact mem_image_of_mem _ (hr (h1 y h))
    · exact h2 p h
    · exact h3 i h
    · simpa using h3 i (join_mem_interior h).2.2
    · obtain ⟨p⟩ : Nonempty P := inferInstance
      simpa using h2 p (last_mem_interior h _)
  · refine ⟨{tag p}, reg (isOpen_tag p) ?_, rfl, singleton_subset_iff.2 hz⟩
    obtain ⟨h1, h2, h3⟩ := interior_closure_parts (S := ({tag p} : Set (TaggedSpace H)))
    have h1 (y : N) : node y ∉ interior (closure {(tag p : TaggedSpace H)}) :=
      fun h ↦ by simpa [preimage] using h1 y h
    rintro (y | q | i | i | _) h
    · exact (h1 y h).elim
    · exact h2 q h
    · exact h3 i h
    · simpa using h3 i (join_mem_interior h).2.2
    · obtain ⟨y⟩ : Nonempty N := inferInstance
      exact (h1 y (last_mem_interior h _)).elim
  · refine ⟨{own i}, reg (isOpen_own i) ?_, rfl, singleton_subset_iff.2 hz⟩
    obtain ⟨h1, h2, h3⟩ := interior_closure_parts (S := ({own i} : Set (TaggedSpace H)))
    rintro (y | q | j | j | _) h
    · simpa [preimage] using h1 y h
    · exact h2 q h
    · exact h3 j h
    · simpa using h2 _ (join_mem_interior h).2.1
    · obtain ⟨p⟩ : Nonempty P := inferInstance
      simpa using h2 p (last_mem_interior h _)
  · obtain ⟨W, hW, hi, hWU⟩ := mem_nhds_join.1 (hU.mem_nhds hz)
    obtain ⟨V, hV, hx, hVW, hr⟩ := basis _ _ hW hi
    refine ⟨cone i V, reg (isOpen_cone hV hx) ?_, rfl, Subset.trans ?_ hWU⟩
    · obtain ⟨h1, h2, h3⟩ := interior_closure_parts (S := cone i V)
      rintro (y | q | j | j | _) h
      · exact hr (h1 y h)
      · exact h2 q h
      · exact h3 j h
      · exact h3 j (join_mem_interior h).2.2
      · obtain ⟨p, hp⟩ := exists_ne i.idx
        exact (hp (h2 p (last_mem_interior h _))).elim
    · rintro (y | q | j | j | _) h
      exacts [hVW h, h, h, h, h]
  · obtain rfl := hU.2.2 hz
    exact ⟨univ, by simp, trivial, Subset.rfl⟩

instance locallyConnectedSpace [LocallyConnectedSpace N] :
    LocallyConnectedSpace (TaggedSpace H) := by
  refine locallyConnectedSpace_iff_connected_subsets.2 ?_
  have basis (x : N) (U : Set N) (hU : IsOpen U) (hx : x ∈ U) :
      ∃ V, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsPreconnected V := by
    obtain ⟨V, hVU, hV, hx, hc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 ‹_› x U (hU.mem_nhds hx)
    exact ⟨V, hV, hx, hVU, hc.isPreconnected⟩
  rintro (x | p | i | i | _) U hz
  · obtain ⟨V, hV, hx, hVU, hc⟩ := basis x _ (isOpen_interior (s := U)).1
      (mem_interior_iff_mem_nhds.2 hz)
    exact ⟨_, (isOpen_image hV).mem_nhds (mem_image_of_mem _ hx),
      hc.image _ isOpenEmbedding_node.continuous.continuousOn,
      (image_subset_iff.2 hVU).trans interior_subset⟩
  · exact ⟨_, (isOpen_tag p).mem_nhds rfl, isPreconnected_singleton,
      singleton_subset_iff.2 (mem_of_mem_nhds hz)⟩
  · exact ⟨_, (isOpen_own i).mem_nhds rfl, isPreconnected_singleton,
      singleton_subset_iff.2 (mem_of_mem_nhds hz)⟩
  · obtain ⟨W, hW, hi, hWU⟩ := mem_nhds_join.1 hz
    obtain ⟨V, hV, hx, hVW, hc⟩ := basis _ _ hW hi
    refine ⟨cone i V, (isOpen_cone hV hx).mem_nhds rfl, ?_, Subset.trans ?_ hWU⟩
    · refine isPreconnected_of_forall (join i) fun z hzc ↦ ?_
      have pair {w : TaggedSpace H} (hw : w ⤳ join i) : IsPreconnected {join i, w} := by
        rw [pair_comm]
        exact isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert _ _))
          (insert_subset (subset_closure rfl) (singleton_subset_iff.2
            (hw.mem_closed isClosed_closure (subset_closure rfl))))
      rcases z with y | q | j | j | _
      · have hcl : join i ∈ closure (node '' V : Set (TaggedSpace H)) :=
          (node_specializes_join i).mem_closed isClosed_closure
            (subset_closure (mem_image_of_mem _ hx))
        refine ⟨insert (join i) (node '' V), ?_, mem_insert _ _,
          mem_insert_of_mem _ (mem_image_of_mem _ hzc),
          (hc.image _ isOpenEmbedding_node.continuous.continuousOn).subset_closure
            (subset_insert _ _) (insert_subset hcl subset_closure)⟩
        rintro _ (rfl | ⟨y, hy, rfl⟩)
        exacts [rfl, hy]
      · obtain rfl := tag_mem_cone.1 hzc
        exact ⟨_, by rintro _ (rfl | rfl) <;> rfl, mem_insert _ _, by simp,
          pair (tag_specializes_join i)⟩
      · obtain rfl := own_mem_cone.1 hzc
        exact ⟨_, by rintro _ (rfl | rfl) <;> rfl, mem_insert _ _, by simp,
          pair (own_specializes_join _)⟩
      · obtain rfl := join_mem_cone.1 hzc
        exact ⟨{join j}, by rintro _ rfl; rfl, rfl, rfl, isPreconnected_singleton⟩
      · exact hzc.elim
    · rintro (y | q | j | j | _) h
      exacts [hVW h, h, h, h, h]
  · rw [nhds_last, mem_top] at hz
    exact ⟨univ, univ_mem, isPreconnected_univ, hz ▸ Subset.rfl⟩

instance baireSpace [BaireSpace N] [Nonempty N] : BaireSpace (TaggedSpace H) := by
  refine ⟨fun f ho hd ↦ dense_iff_inter_open.2 fun U hU hne ↦ ?_⟩
  by_cases hn : ∃ x, node x ∈ U
  · have hD := dense_iInter_of_isOpen (f := fun n ↦ (node ⁻¹' f n : Set N)) (fun n ↦ (ho n).1)
      fun n ↦ (hd n).preimage isOpenEmbedding_node.isOpenMap
    obtain ⟨x, hx, hxf⟩ := hD.inter_open_nonempty _ hU.1 hn
    exact ⟨node x, hx, mem_iInter.2 fun n ↦ mem_iInter.1 hxf n⟩
  · have iso {z : TaggedSpace H} (hz : IsOpen {z}) (h : z ∈ U) : (U ∩ ⋂ n, f n).Nonempty :=
      ⟨z, h, mem_iInter.2 fun n ↦ by
        obtain ⟨w, hw, hf⟩ := (hd n).inter_open_nonempty _ hz ⟨z, rfl⟩
        exact mem_singleton_iff.1 hw ▸ hf⟩
    obtain ⟨x | p | i | i | _, hz⟩ := hne
    · exact (hn ⟨x, hz⟩).elim
    · exact iso (isOpen_tag p) hz
    · exact iso (isOpen_own i) hz
    · exact (hn ⟨_, (hU.2.1 i hz).1⟩).elim
    · obtain ⟨x⟩ := ‹Nonempty N›
      exact (hn ⟨x, hU.2.2 hz ▸ mem_univ _⟩).elim

theorem countableDimensionalSpace [CountableDimensionalSpace N] :
    CountableDimensionalSpace (TaggedSpace H) := by
  obtain ⟨A, hA, hz⟩ := CountableDimensionalSpace.out (X := N)
  let B : ℕ → Set (TaggedSpace H)
    | 0 => range tag
    | 1 => range own
    | 2 => range join
    | 3 => {last}
    | n + 4 => node '' A n
  refine ⟨B, eq_univ_of_forall ?_, ?_⟩
  · rintro (x | p | i | i | _)
    · obtain ⟨n, hn⟩ := mem_iUnion.1 (hA ▸ mem_univ x)
      exact mem_iUnion.2 ⟨n + 4, mem_image_of_mem _ hn⟩
    · exact mem_iUnion.2 ⟨0, mem_range_self p⟩
    · exact mem_iUnion.2 ⟨1, mem_range_self i⟩
    · exact mem_iUnion.2 ⟨2, mem_range_self i⟩
    · exact mem_iUnion.2 ⟨3, rfl⟩
  · have disc {S : Set (TaggedSpace H)} (h : ∀ z ∈ S, ∃ U, IsOpen U ∧ z ∈ U ∧
        ∀ w ∈ S, w ∈ U → w = z) : ZeroDimensionalSpace S := by
      have : DiscreteTopology S := by
        refine discreteTopology_iff_isOpen_singleton.2 fun z ↦ ?_
        obtain ⟨U, hU, hzU, hu⟩ := h z z.property
        refine ⟨U, hU, ?_⟩
        ext w
        exact ⟨fun hw ↦ Subtype.ext (hu w w.property hw), fun hw ↦ (mem_singleton_iff.1 hw) ▸ hzU⟩
      infer_instance
    rintro (_ | _ | _ | _ | n)
    · refine disc ?_
      rintro _ ⟨p, rfl⟩
      exact ⟨_, isOpen_tag p, rfl, fun _ _ h ↦ h⟩
    · refine disc ?_
      rintro _ ⟨p, rfl⟩
      exact ⟨_, isOpen_own p, rfl, fun _ _ h ↦ h⟩
    · refine disc ?_
      rintro _ ⟨i, rfl⟩
      refine ⟨_, isOpen_cone (i := i) isOpen_univ (mem_univ _), rfl, ?_⟩
      rintro _ ⟨j, rfl⟩ h
      rw [join_mem_cone.1 h]
    · exact disc fun z hz ↦ ⟨univ, isOpen_univ, trivial, fun w hw _ ↦
        (mem_singleton_iff.1 hw).trans (mem_singleton_iff.1 hz).symm⟩
    · have := hz n
      let e := (isOpenEmbedding_node (H := H)).isEmbedding.homeomorphImage (A n)
      exact zeroDimensionalSpace_of_isInducing e.symm.isInducing

/-! ### Convergence -/

instance frechetUrysohnSpace [FrechetUrysohnSpace N] : FrechetUrysohnSpace (TaggedSpace H) := by
  refine ⟨fun S z hz ↦ ?_⟩
  by_cases hzS : z ∈ S
  · exact subset_seqClosure hzS
  have const {w : TaggedSpace H} (hw : w ∈ S) (h : w ⤳ z) : z ∈ seqClosure S :=
    ⟨fun _ ↦ w, fun _ ↦ hw, tendsto_const_nhds.mono_right h⟩
  have lift {x : N} (hx : x ∈ closure (node ⁻¹' S)) (h : node x ⤳ z) : z ∈ seqClosure S := by
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.1 hx
    exact ⟨fun n ↦ node (u n), hu,
      ((isOpenEmbedding_node.continuous.tendsto x).comp ht).mono_right h⟩
  rcases z with x | p | i | i | _
  · refine lift (x := x) ?_ specializes_rfl
    rwa [← isOpenEmbedding_node.isOpenMap.preimage_closure_eq_closure_preimage
      isOpenEmbedding_node.continuous]
  · obtain ⟨_, rfl, h⟩ := mem_closure_iff.1 hz _ (isOpen_tag p) rfl
    exact (hzS h).elim
  · obtain ⟨_, rfl, h⟩ := mem_closure_iff.1 hz _ (isOpen_own i) rfl
    exact (hzS h).elim
  · by_cases ho : own i ∈ S
    · exact const ho (own_specializes_join i)
    by_cases ht : tag i.idx ∈ S
    · exact const ht (tag_specializes_join i)
    refine lift (x := i.pt) (mem_closure_iff.2 fun V hV hi ↦ ?_) (node_specializes_join i)
    obtain ⟨x | p | j | j | _, hw, hS⟩ := mem_closure_iff.1 hz _ (isOpen_cone hV hi) rfl
    · exact ⟨x, hw, hS⟩
    · exact (ht (tag_mem_cone.1 hw ▸ hS)).elim
    · exact (ho (own_mem_cone.1 hw ▸ hS)).elim
    · exact (hzS (join_mem_cone.1 hw ▸ hS)).elim
    · exact hw.elim
  · obtain ⟨w, hw⟩ := closure_nonempty_iff.1 ⟨_, hz⟩
    exact const hw (specializes_last w)

theorem alpha_four [Alpha.Space .four N] : Alpha.Space .four (TaggedSpace H) := by
  refine ⟨fun z s hs _ ↦ ?_⟩
  have lift (x : N) (h : ∀ V, IsOpen V → x ∈ V → ∃ U ∈ 𝓝 z, node ⁻¹' U ⊆ V ∧
      (U \ range node).Finite) (hx : node x ⤳ z) : ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧
      Alpha.Converges z A ∧ Alpha.Captures s A .four := by
    have hs' (n : ℕ) : (node ⁻¹' s n).Countable ∧ (node ⁻¹' s n).Infinite ∧
        Alpha.Converges x (node ⁻¹' s n) := by
      refine ⟨(hs n).1.preimage node_injective, fun hf ↦ ?_, fun V hV ↦ ?_⟩
      · obtain ⟨U, hU, -, hfin⟩ := h univ isOpen_univ trivial
        refine (hs n).2.1 (((hf.image node).union ((hs n).2.2 U hU)).union hfin |>.subset ?_)
        intro w hw
        by_cases hwU : w ∈ U
        · by_cases hwn : w ∈ range node
          · obtain ⟨y, rfl⟩ := hwn
            exact Or.inl (Or.inl ⟨y, hw, rfl⟩)
          · exact Or.inr ⟨hwU, hwn⟩
        · exact Or.inl (Or.inr ⟨hw, hwU⟩)
      · obtain ⟨U, hU, hUV, -⟩ := h _ isOpen_interior (mem_interior_iff_mem_nhds.2 hV)
        exact (((hs n).2.2 U hU).preimage node_injective.injOn).subset fun y hy ↦
          ⟨hy.1, fun h ↦ hy.2 (interior_subset (hUV h))⟩
    obtain ⟨A, hA, hc, hi, ht, hk⟩ := Alpha.Space.out (k := .four) x _ hs' (by simp)
    refine ⟨node '' A, ?_, hc.image _, hi.image node_injective.injOn, fun U hU ↦ ?_, ?_⟩
    · rw [image_subset_iff, preimage_iUnion]
      exact hA
    · refine ((ht (node ⁻¹' U) (isOpenEmbedding_node.continuous.continuousAt.preimage_mem_nhds
        (hx hU))).image node).subset ?_
      rintro _ ⟨⟨y, hy, rfl⟩, hyU⟩
      exact ⟨y, ⟨hy, hyU⟩, rfl⟩
    · refine hk.mono ?_
      rintro n ⟨y, hy, hyA⟩
      exact ⟨node y, hy, mem_image_of_mem _ hyA⟩
  have iso (hz : IsOpen {z}) : False :=
    (hs 0).2.1 ((((hs 0).2.2 _ (hz.mem_nhds rfl)).union (finite_singleton z)).subset fun w hw ↦ by
      by_cases h : w = z
      · exact Or.inr h
      · exact Or.inl ⟨hw, h⟩)
  rcases z with x | p | i | i | _
  · refine lift x (fun V hV hx ↦ ⟨_, (isOpen_image hV).mem_nhds (mem_image_of_mem _ hx), ?_, ?_⟩)
      specializes_rfl
    · rw [preimage_image_eq _ node_injective]
    · rw [sdiff_eq_empty.2 (image_subset_range _ _)]
      exact finite_empty
  · exact (iso (isOpen_tag p)).elim
  · exact (iso (isOpen_own i)).elim
  · refine lift i.pt (fun V hV hx ↦ ⟨_, (isOpen_cone hV hx).mem_nhds rfl, fun _ h ↦ h,
      (toFinite {tag i.idx, own i, join i}).subset ?_⟩) (node_specializes_join i)
    rintro (x | p | j | j | _) ⟨h, h'⟩
    · exact (h' (mem_range_self x)).elim
    · simp [tag_mem_cone.1 h]
    · simp [own_mem_cone.1 h]
    · simp [join_mem_cone.1 h]
    · exact h.elim
  · refine ⟨_, Subset.rfl, countable_iUnion fun n ↦ (hs n).1,
      (hs 0).2.1.mono (subset_iUnion s 0), fun U hU ↦ ?_, ?_⟩
    · rw [nhds_last, mem_top] at hU
      simp [hU]
    · refine infinite_univ.mono fun n _ ↦ ?_
      obtain ⟨w, hw⟩ := (hs n).2.1.nonempty
      exact ⟨w, hw, mem_iUnion.2 ⟨n, hw⟩⟩

theorem not_countablePiCharacter (h : ¬CountablePiCharacter N) :
    ¬CountablePiCharacter (TaggedSpace H) := by
  refine fun ⟨hX⟩ ↦ h ⟨fun x ↦ ?_⟩
  obtain ⟨B, hB, hc⟩ := hX (node x)
  refine ⟨{V | V.Nonempty ∧ ∃ W ∈ B, V = node ⁻¹' W}, ⟨?_, fun U hU hx ↦ ?_⟩, ?_⟩
  · rintro _ ⟨hn, W, hW, rfl⟩
    exact ⟨(hB.1 W hW).1.1, hn⟩
  · obtain ⟨W, hW, hWU⟩ := hB.2 _ (isOpen_image hU) (mem_image_of_mem _ hx)
    obtain ⟨_, h⟩ := (hB.1 W hW).2
    obtain ⟨y, -, rfl⟩ := hWU h
    refine ⟨_, ⟨⟨y, h⟩, W, hW, rfl⟩, fun a ha ↦ ?_⟩
    obtain ⟨b, hb, hab⟩ := hWU ha
    exact node_injective hab ▸ hb
  · refine (hc.image fun W ↦ node ⁻¹' W).mono ?_
    rintro _ ⟨-, W, hW, rfl⟩
    exact mem_image_of_mem _ hW

end TopologyByExample.TaggedSpace
