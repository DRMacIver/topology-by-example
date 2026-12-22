/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateRay
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.CoarseningSequences
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sequences in private extensions

The fibres of the projection from a private extension have three points. So countable
tightness and the property α₁ pass from the original space to its private extension.
Coherence passes as well when the original space is pseudoradial and sequentially
compact and its sequences have unique limits.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
/-- Finite sets have finite expansions. -/
theorem finite_expand {S : Set X} (h : S.Finite) : (expand S).Finite := by
  refine ((h.image base).union (h.image2 leaf (finite_univ (α := Bool)))).subset ?_
  rintro (x | ⟨x, i⟩) hx
  · exact Or.inl ⟨x, hx, rfl⟩
  · exact Or.inr ⟨x, hx, i, mem_univ i, rfl⟩

omit [TopologicalSpace X] in
private theorem infinite_proj {S : Set (PrivateExtension X)} (h : S.Infinite) :
    (proj '' S).Infinite :=
  fun hf ↦ h ((finite_expand hf).subset fun _ hx ↦ mem_image_of_mem proj hx)

/-- A private extension of a countably tight space is countably tight. -/
theorem countablyTight [h : CountablyTightSpace X] :
    CountablyTightSpace (PrivateExtension X) := by
  refine ⟨fun A a ha ↦ ?_⟩
  cases a with
  | leaf x i =>
    obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp ha _ (open_leaf x i) rfl
    exact ⟨{leaf x i}, singleton_subset_iff.mpr hm, countable_singleton _,
      subset_closure rfl⟩
  | base x =>
    obtain ⟨C, hs, hc, hx⟩ := h.out (proj '' A) x
      (image_closure_subset_closure_image continuous_proj (mem_image_of_mem _ ha))
    choose f hf he using fun y (hy : y ∈ C) ↦ hs hy
    have := hc.to_subtype
    refine ⟨{b | ∃ y hy, f y hy = b}, by rintro _ ⟨y, hy, rfl⟩; exact hf y hy,
      (countable_range fun y : C ↦ f y y.property).mono
        (by rintro _ ⟨y, hy, rfl⟩; exact ⟨⟨y, hy⟩, rfl⟩),
      mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
    obtain ⟨y, hy, hm⟩ := mem_closure_iff.mp hx _ ho.1 hu
    exact ⟨f y hm, expand_subset ho (show proj (f y hm) ∈ base ⁻¹' U from
      (he y hm).symm ▸ hy), y, hm, rfl⟩

/-- A private extension of an α₁ space is an α₁ space. -/
theorem alphaOne [h : Alpha.Space .one X] : Alpha.Space .one (PrivateExtension X) := by
  constructor
  intro a s hs _
  cases a with
  | leaf x i =>
    exact ((hs 0).2.1 (((finite_singleton (leaf x i)).union
      ((hs 0).2.2 _ ((open_leaf x i).mem_nhds rfl))).subset fun y hy ↦
        (em (y ∈ ({leaf x i} : Set _))).imp id fun hn ↦ ⟨hy, hn⟩)).elim
  | base x =>
    obtain ⟨A, _, _, _, ht, hk⟩ := h.out x (fun n ↦ proj '' s n)
      (fun n ↦ ⟨(hs n).1.image _, infinite_proj (hs n).2.1, fun U hu ↦
        (((hs n).2.2 _ (continuous_proj.continuousAt.preimage_mem_nhds hu)).image proj).subset
          (by rintro _ ⟨⟨y, hy, rfl⟩, hn⟩; exact ⟨y, ⟨hy, hn⟩, rfl⟩)⟩) (by simp)
    have fin (n : ℕ) : (s n \ expand A).Finite :=
      (finite_expand (hk n)).subset fun y hy ↦ ⟨mem_image_of_mem proj hy.1, hy.2⟩
    refine ⟨expand A ∩ ⋃ n, s n, inter_subset_right,
      (countable_iUnion fun n ↦ (hs n).1).mono inter_subset_right, ?_, fun U hu ↦ ?_,
      fun n ↦ (fin n).subset fun y hy ↦
        ⟨hy.1, fun hm ↦ hy.2 ⟨hm, mem_iUnion.mpr ⟨n, hy.1⟩⟩⟩⟩
    · exact ((hs 0).2.1.sdiff (fin 0)).mono fun y (hy : y ∈ s 0 \ (s 0 \ expand A)) ↦
        ⟨not_not.mp fun hn ↦ hy.2 ⟨hy.1, hn⟩, mem_iUnion.mpr ⟨0, hy.1⟩⟩
    · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
      exact (finite_expand (ht _ (ho.1.mem_nhds hx))).subset fun y hy ↦
        ⟨hy.1.1, fun hm ↦ hy.2 (hv (expand_subset ho hm))⟩

section Limits

variable [hp : RadialMore.Pseudo X] [UniqueSequentialLimitsSpace X]

/-- In a pseudoradial space with unique sequential limits, a convergent sequence
together with its limit is closed. -/
theorem _root_.TopologyByExample.isClosed_insert_range_of_pseudo {u : ℕ → X} {x : X}
    (h : Tendsto u atTop (𝓝 x)) : IsClosed (insert x (range u)) := by
  refine hp.out _ fun S _ _ _ hs y hy ↦ ?_
  have hc := (countable_range u).insert x
  have : Countable S := (hc.mono hs).to_subtype
  obtain ⟨v, hv⟩ := exists_seq_tendsto (atTop : Filter S)
  obtain ⟨z, hz, φ, hφ, ht⟩ := isSeqCompact_of_isCompact_countable h.isCompact_insert_range hc
    (x := fun n ↦ (v n).val) fun n ↦ hs (v n).property
  exact UniqueSequentialLimitsSpace.eq_of_tendsto ht
    ((hy.comp hv).comp hφ.tendsto_atTop) ▸ hz

/-- In a pseudoradial space with unique sequential limits, compact sets contain the
limits of their sequences. -/
theorem _root_.TopologyByExample.isSeqClosed_of_pseudo {K : Set X} (hk : IsCompact K) :
    IsSeqClosed K := by
  intro u x hu hx
  have hd := isClosed_insert_range_of_pseudo hx
  obtain ⟨z, hz, φ, hφ, ht⟩ := isSeqCompact_of_isCompact_countable (hk.inter_right hd)
    (((countable_range u).insert x).mono inter_subset_right)
    (x := u) fun n ↦ ⟨hu n, Or.inr (mem_range_self n)⟩
  exact UniqueSequentialLimitsSpace.eq_of_tendsto ht (hx.comp hφ.tendsto_atTop) ▸ hz.1

/-- The leaves of a compact set accumulate only at its trace on the original space. -/
private theorem limit_mem {K : Set (PrivateExtension X)} (hk : IsCompact K) {v : ℕ → X}
    (hi : Injective v) (hv : ∀ n, ∃ a ∈ K, proj a = v n) {x : X}
    (hx : Tendsto v atTop (𝓝 x)) : base x ∈ K := by
  have h0 : IsCompact (base ⁻¹' K) := embedding.isCompact_preimage hk
  by_contra hn
  -- After finitely many terms the sequence avoids the trace, which contains its limits.
  have hev : ∀ᶠ n in atTop, v n ∉ base ⁻¹' K := by
    by_contra hf
    obtain ⟨φ, hφ, hm⟩ := extraction_of_frequently_atTop
      (show ∃ᶠ n in atTop, v n ∈ base ⁻¹' K from fun h ↦ hf h)
    exact hn (isSeqClosed_of_pseudo h0 hm (hx.comp hφ.tendsto_atTop))
  obtain ⟨N, hN⟩ := eventually_atTop.mp hev
  let w := fun n ↦ v (n + N)
  have hw : Tendsto w atTop (𝓝 x) := hx.comp (tendsto_add_atTop_nat N)
  have hD := isClosed_insert_range_of_pseudo hw
  have hdisj : ∀ y ∈ insert x (range w), base y ∉ K := by
    rintro _ (rfl | ⟨n, rfl⟩)
    exacts [hn, hN _ (Nat.le_add_left N n)]
  -- The rest of the compact set over this closed set is closed and discrete.
  have hL : IsCompact (K ∩ expand (insert x (range w))) :=
    hk.inter_right (hD.preimage continuous_proj)
  have hfin : (K ∩ expand (insert x (range w))).Finite := by
    refine hL.finite (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)
    rintro (y | ⟨y, i⟩) hy
    · exact (hdisj y hy.2 hy.1).elim
    · exact ⟨_, open_leaf y i, by
        ext z; exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, h ▸ hy⟩⟩⟩
  refine infinite_range_of_injective (hi.comp (add_left_injective N))
    ((hfin.image proj).subset ?_)
  rintro _ ⟨n, rfl⟩
  obtain ⟨a, ha, he⟩ := hv (n + N)
  exact ⟨a, ⟨ha, show proj a ∈ insert x (range w) from he.symm ▸ Or.inr ⟨n, rfl⟩⟩, he⟩

/-- A private extension is coherent when its base is coherent, sequentially compact and
pseudoradial and has unique sequential limits. -/
theorem coherent_of_pseudo [CoherentSpace X] [SeqCompactSpace X] :
    CoherentSpace (PrivateExtension X) := by
  constructor
  intro K L hk sk hl sl
  have trace {M : Set (PrivateExtension X)} (hs : IsSaturated M) :
      IsSaturated (base ⁻¹' M : Set X) := by
    refine isSaturated_iff_forall_specLE.mpr fun x hx y hy ↦ ?_
    exact isSaturated_iff_forall_specLE.mp hs _ hx _
      (specLE_iff_specializes.mpr ((specLE_iff_specializes.mp hy).map embedding.continuous))
  have h0 := CoherentSpace.isCompact_inter _ _ (embedding.isCompact_preimage hk) (trace sk)
    (embedding.isCompact_preimage hl) (trace sl)
  -- Only finitely many points lie outside a neighbourhood of the common trace.
  have fin {U : Set (PrivateExtension X)} (ho : IsOpen U)
      (hu : base '' (base ⁻¹' K ∩ base ⁻¹' L) ⊆ U) : ((K ∩ L) \ U).Finite := by
    by_contra hf
    have hinf := infinite_proj (hf : ((K ∩ L) \ U).Infinite)
    let e := hinf.natEmbedding
    choose a ha hp using fun n ↦ (e n).property
    obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ (e n).val
    have hi : Injective fun n ↦ (e (φ n)).val :=
      Subtype.val_injective.comp (e.injective.comp hφ.injective)
    have hm : base x ∈ U := hu ⟨x, ⟨limit_mem hk hi (fun n ↦ ⟨_, (ha _).1.1, hp _⟩) hx,
      limit_mem hl hi (fun n ↦ ⟨_, (ha _).1.2, hp _⟩) hx⟩, rfl⟩
    obtain ⟨n, hn⟩ := (hx.eventually (ho.1.mem_nhds hm)).exists
    exact (ha (φ n)).2 (expand_subset ho (show proj (a (φ n)) ∈ base ⁻¹' U from
      (hp (φ n)).symm ▸ hn))
  refine isCompact_of_finite_subcover fun {ι} U ho hc ↦ ?_
  obtain ⟨t, ht⟩ := (h0.image embedding.continuous).elim_finite_subcover U ho
    ((image_subset_iff.mpr fun _ h ↦ h).trans hc)
  classical
  have hf := fin (isOpen_biUnion fun i (_ : i ∈ t) ↦ ho i) ht
  obtain ⟨r, hr⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hc)
  refine ⟨t ∪ r, fun y hy ↦ ?_⟩
  rw [Finset.set_biUnion_union]
  exact (em (y ∈ ⋃ i ∈ t, U i)).imp id fun hn ↦ hr ⟨hy, hn⟩

end Limits

end TopologyByExample.PrivateExtension
