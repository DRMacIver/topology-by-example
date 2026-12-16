/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GoSpaceAndStronglyParacompact
public import TopologyByExample.Theorems.PerfectOrderParacompact
public import TopologyByExample.Theorems.CountablyCompactSeqCompact
public import TopologyByExample.Theorems.OrderedCCC
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Generalized ordered spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.GeneralizedOrderedSpace

universe u

variable {X : Type u} [t : TopologicalSpace X]

/-- The order and convex neighbourhoods restrict along the embedding. -/
theorem of_real_embedding [h : EmbeddableInRealLine X] : GeneralizedOrderedSpace X := by
  obtain ⟨f, hf⟩ := h.out
  have : GeneralizedOrderedSpace ℝ :=
    generalizedOrdered_of_orderable ⟨inferInstance, inferInstance⟩
  exact generalizedOrdered_of_embedding hf

private abbrev ConvexBasis (X : Type*) [TopologicalSpace X] [LinearOrder X] :=
  ∀ x : X, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U

private theorem dual [LinearOrder X] (h : ConvexBasis X) : ConvexBasis Xᵒᵈ := by
  intro x U hu
  obtain ⟨V, hv, ho, hs⟩ := h x U hu
  exact ⟨V, hv, ho.dual, hs⟩

private theorem finer [LinearOrder X] [T1Space X] (h : ConvexBasis X) :
    t ≤ Preorder.topology X := by
  have ho : @OrderTopology X (Preorder.topology X) _ :=
    @OrderTopology.mk X (Preorder.topology X) _ rfl
  exact (@continuous_id_iff_le X t (Preorder.topology X)).mp
    ((@OrderTopology.continuous_iff X X (Preorder.topology X) _ ho t id).mpr
    fun a ↦ ⟨SatV1.isOpen_Ioi_of_convex_nhds h a, SatV1.isOpen_Iio_of_convex_nhds h a⟩)

/-- The identity onto the order topology is a continuous bijection from a compact space. -/
theorem orderable_of_compact [h : GeneralizedOrderedSpace X] [CompactSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, ho⟩ := h.out
  have haus : @T2Space X (Preorder.topology X) := by
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    infer_instance
  have hc := @Continuous.isClosedMap X X t (Preorder.topology X) _ haus id
    (continuous_id_iff_le.mpr (finer ho))
  refine ⟨o, ⟨le_antisymm (finer ho) fun U hu ↦ ?_⟩⟩
  have hh := hc Uᶜ hu.isClosed_compl
  rw [image_id] at hh
  exact (@isClosed_compl_iff X (Preorder.topology X) U).mp hh

private theorem lower [LinearOrder X] [T1Space X] [PreconnectedSpace X]
    (h : ConvexBasis X) {V : Set X} {x : X} (hv : V ∈ 𝓝 x) (ho : OrdConnected V) :
    ∃ U ∈ @nhds X (Preorder.topology X) x, ∀ y ∈ U, y ≤ x → y ∈ V := by
  by_cases hn : ∃ a ∈ V, a < x
  · obtain ⟨a, ha, hax⟩ := hn
    refine ⟨Ioi a, ?_, fun y hy hyx ↦ ho.out ha (mem_of_mem_nhds hv) ⟨hy.le, hyx⟩⟩
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    exact isOpen_Ioi.mem_nhds hax
  have op : IsOpen (Ici x) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    rcases (show x ≤ y from hy).eq_or_lt with rfl | hl
    · exact mem_of_superset hv fun z hz ↦ le_of_not_gt fun e ↦ hn ⟨z, hz, e⟩
    exact mem_of_superset ((SatV1.isOpen_Ioi_of_convex_nhds h _).mem_nhds hl) Ioi_subset_Ici_self
  have cl : IsClosed (Ici x) := by
    rw [← isOpen_compl_iff, compl_Ici]
    exact SatV1.isOpen_Iio_of_convex_nhds h _
  have he := IsClopen.eq_univ ⟨cl, op⟩ ⟨x, le_rfl⟩
  exact ⟨univ, univ_mem, fun y _ hy ↦
    (hy.antisymm (show y ∈ Ici x from he.symm ▸ mem_univ y)).symm ▸ mem_of_mem_nhds hv⟩

/-- Connectedness rules out a one-sided neighbourhood except at an endpoint. -/
theorem orderable_of_connected [h : GeneralizedOrderedSpace X] [PreconnectedSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  obtain ⟨o, ho⟩ := h.out
  refine ⟨o, ⟨le_antisymm (finer ho) fun U hu ↦ ?_⟩⟩
  refine (@isOpen_iff_mem_nhds X (Preorder.topology X) U).mpr fun x hx ↦ ?_
  obtain ⟨V, hv, hc, hs⟩ := ho x U (hu.mem_nhds hx)
  obtain ⟨A, ha, hl⟩ := lower ho hv hc
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  have : PreconnectedSpace Xᵒᵈ := inferInstanceAs (PreconnectedSpace X)
  obtain ⟨B, hb, hr⟩ := lower (dual ho) (x := OrderDual.toDual x) hv hc.dual
  have he : Preorder.topology Xᵒᵈ = Preorder.topology X := by
    let := Preorder.topology X
    have : OrderTopology X := ⟨rfl⟩
    exact (OrderTopology.topology_eq_generate_intervals (α := Xᵒᵈ)).symm
  rw [he] at hb
  exact mem_of_superset (inter_mem ha hb) fun y hy ↦ hs
    ((le_total y x).elim (hl y hy.1) (hr y hy.2))

private theorem radial_left [LinearOrder X] (h : ConvexBasis X) {A : Set X} {x : X}
    (hx : x ∈ closure (A ∩ Iio x)) :
    ∃ (I : Type u) (_ : Nonempty I) (_ : LinearOrder I) (_ : WellFoundedLT I) (f : I → X),
      (∀ i, f i ∈ A) ∧ Tendsto f atTop (𝓝 x) := by
  obtain ⟨S, hs, hw, hc⟩ := PerfectOrder.exists_isWF_cofinal (A ∩ Iio x)
  obtain ⟨a, -, ha⟩ := mem_closure_iff.mp hx univ isOpen_univ (mem_univ _)
  obtain ⟨b, hb, -⟩ := hc a ha
  have : Nonempty S := ⟨⟨b, hb⟩⟩
  refine ⟨S, inferInstance, inferInstance, hw, Subtype.val, fun i ↦ (hs i.property).1, ?_⟩
  intro U hu
  obtain ⟨V, hv, ho, hvu⟩ := h x U hu
  obtain ⟨y, hy, hya⟩ := mem_closure_iff_nhds.mp hx V hv
  obtain ⟨z, hz, hyz⟩ := hc y hya
  exact mem_atTop_sets.mpr ⟨⟨z, hz⟩, fun w hw ↦ hvu (ho.out hy (mem_of_mem_nhds hv)
    ⟨hyz.trans hw, (hs w.property).2.le⟩)⟩

/-- Approach a closure point by a well-ordered cofinal subset on one side. -/
theorem radial [h : GeneralizedOrderedSpace X] : RadialSpace X := by
  obtain ⟨o, ho⟩ := h.out
  apply RadialSpace.of_net.{u,u}
  intro A x hx
  by_cases ha : x ∈ A
  · exact ⟨PUnit, inferInstance, inferInstance, inferInstance, fun _ ↦ x, fun _ ↦ ha,
      tendsto_const_nhds⟩
  have hsub : A ⊆ (A ∩ Iio x) ∪ (A ∩ Ioi x) := by
    intro y hy
    rcases lt_trichotomy y x with hl | rfl | hr
    · exact Or.inl ⟨hy, hl⟩
    · exact (ha hy).elim
    · exact Or.inr ⟨hy, hr⟩
  have hh := closure_mono hsub hx
  rw [closure_union] at hh
  exact hh.elim (radial_left ho) (radial_left (dual ho) (x := OrderDual.toDual x) (A := A))

/-- Radiality suffices to extract a convergent subsequence. -/
theorem sequentiallyCompact [GeneralizedOrderedSpace X] [CountablyCompactSpace X] :
    SeqCompactSpace X := by
  have := radial (X := X)
  exact seqCompactSpace_of_countablyCompactSpace_of_radialSpace

private theorem countable_left [LinearOrder X] [T1Space X] (h : ConvexBasis X)
    (x : X) (S : Set X) (hs : S ⊆ Iio x)
    (hc : x ∈ closure S → ∃ D ⊆ S, D.Countable ∧ x ∈ closure D) :
    (𝓝[S] x).IsCountablyGenerated := by
  by_cases hx : x ∈ closure S
  · obtain ⟨D, hd, hcount, he⟩ := hc hx
    have := hcount.to_subtype
    have hb : (𝓝[S] x).HasBasis (fun _ : D ↦ True) (fun y ↦ Ioi y.val ∩ S) := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
      · obtain ⟨W, hw, hsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hu
        obtain ⟨V, hv, ho, hvw⟩ := h x W hw
        obtain ⟨y, hy, hyd⟩ := mem_closure_iff_nhds.mp he V hv
        refine ⟨⟨y, hyd⟩, trivial, fun z hz ↦ hsub ⟨hvw ?_, hz.2⟩⟩
        exact ho.out hy (mem_of_mem_nhds hv) ⟨hz.1.le, (hs hz.2).le⟩
      · rintro ⟨y, -, hy⟩
        exact mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr
          ⟨_, (SatV1.isOpen_Ioi_of_convex_nhds h _).mem_nhds (hs (hd y.property)), hy⟩
    exact hb.isCountablyGenerated
  · rw [mem_closure_iff_nhdsWithin_neBot, not_neBot] at hx
    rw [hx]
    exact isCountablyGenerated_bot

private theorem combine [LinearOrder X] (x : X) (S : Set X)
    (hl : (𝓝[S ∩ Iio x] x).IsCountablyGenerated)
    (hr : (𝓝[S ∩ Ioi x] x).IsCountablyGenerated) : (𝓝[S] x).IsCountablyGenerated := by
  have he : S = ((S ∩ Iio x) ∪ (S ∩ Ioi x)) ∪ (S ∩ {x}) := by
    ext y
    simp only [mem_union, mem_inter_iff, mem_Iio, mem_Ioi, mem_singleton_iff]
    grind [lt_trichotomy y x]
  have hc : (𝓝[S ∩ {x}] x).IsCountablyGenerated := by
    by_cases h : x ∈ S
    · rw [inter_eq_self_of_subset_right (singleton_subset_iff.mpr h), nhdsWithin_singleton]
      infer_instance
    · rw [disjoint_iff_inter_eq_empty.mp (disjoint_singleton_right.mpr h), nhdsWithin_empty]
      exact isCountablyGenerated_bot
  rw [he, nhdsWithin_union, nhdsWithin_union]
  infer_instance

/-- Countable tightness yields countable bases for both one-sided filters. -/
theorem first_of_tight [h : GeneralizedOrderedSpace X] [CountablyTightSpace X] :
    FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨o, ho⟩ := h.out
    have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
    rw [← nhdsWithin_univ x]
    exact combine x univ (countable_left ho x _ inter_subset_right (CountablyTightSpace.out _ x))
      (countable_left (dual ho) (OrderDual.toDual x) _ inter_subset_right
        (CountablyTightSpace.out (univ ∩ Ioi x) x))

/-- On any countable trace, the filters on either side have countable local bases. -/
theorem alphaOne [h : GeneralizedOrderedSpace X] : Alpha.Space .one X := by
  obtain ⟨o, ho⟩ := h.out
  have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
  apply Alpha.of_countably_generated
  intro x S hs
  exact combine x S (countable_left ho x _ inter_subset_right
      (fun hx ↦ ⟨_, subset_rfl, hs.mono inter_subset_left, hx⟩))
    (countable_left (dual ho) (OrderDual.toDual x) _ inter_subset_right
      (fun hx ↦ ⟨_, subset_rfl, hs.mono inter_subset_left, hx⟩))

/-- Disjoint intervals with room to separate two points can be found arbitrarily far
up the lower ray of any left limit point. -/
private theorem intervals [LinearOrder X] [T1Space X] (h : ConvexBasis X)
    {x : X} (hx : x ∈ closure (Iio x)) :
    ∃ M : Set (Set X), M.PairwiseDisjoint id ∧
      (∀ U ∈ M, IsOpen U ∧ U.Nontrivial ∧ U ⊆ Iio x) ∧
      ∀ a < x, ∃ U ∈ M, U ⊆ Ioi a := by
  let F := {U : Set X | ∃ a b : X, b < x ∧ U = Ioo a b ∧ U.Nontrivial}
  obtain ⟨M, hM, hd, hmax⟩ := exists_maximal_disjoint_subfamily F
  have step (a : X) (ha : a < x) : ∃ b, a < b ∧ b < x :=
    mem_closure_iff.mp hx (Ioi a) (SatV1.isOpen_Ioi_of_convex_nhds h _) ha
  have meet (a : X) (ha : a < x) : ∃ U ∈ M, ∃ y ∈ U, a < y := by
    obtain ⟨b, hab, hb⟩ := step a ha
    obtain ⟨c, hbc, hc⟩ := step b hb
    obtain ⟨d, hcd, hd'⟩ := step c hc
    have hf : Ioo a d ∈ F := ⟨a, d, hd', rfl, b, ⟨hab, hbc.trans hcd⟩,
      c, ⟨hab.trans hbc, hcd⟩, hbc.ne⟩
    by_contra! hn
    have hdisj (V : Set X) (hv : V ∈ M) : Disjoint (Ioo a d) V :=
      disjoint_left.mpr fun y hy hyv ↦ (hn V hv y hyv).not_gt hy.1
    exact (hn _ (hmax _ hf hdisj) b ⟨hab, hbc.trans hcd⟩).not_gt hab
  refine ⟨M, hd, ?_, ?_⟩
  · intro U hu
    obtain ⟨a, b, hb, rfl, hn⟩ := hM hu
    exact ⟨(SatV1.isOpen_Ioi_of_convex_nhds h a).inter
      (SatV1.isOpen_Iio_of_convex_nhds h b), hn, fun _ hy ↦ hy.2.trans hb⟩
  · intro a ha
    obtain ⟨U, hu, y, hy, hay⟩ := meet a ha
    obtain ⟨l, b, hb, rfl, -⟩ := hM hu
    obtain ⟨V, hv, z, hz, hbz⟩ := meet b hb
    have hne : Ioo l b ≠ V := fun he ↦ hbz.not_ge (show z ∈ Ioo l b from he.symm ▸ hz).2.le
    obtain ⟨r, s, _, rfl, _⟩ := hM hv
    refine ⟨_, hv, fun w hw ↦ lt_of_not_ge fun hwa ↦ ?_⟩
    exact disjoint_left.mp (hd hu hv hne) hy
      ⟨hw.1.trans_le (hwa.trans hay.le), hy.2.trans (hbz.trans hz.2)⟩

private theorem closure_left [LinearOrder X] (h : ConvexBasis X) {x : X} {S : Set X}
    (hx : x ∈ closure (Iio x)) (hc : ∀ a < x, ∃ y ∈ S, a < y ∧ y < x) :
    x ∈ closure S := by
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, ho, hs⟩ := h x U hu
  obtain ⟨a, ha, hax⟩ := mem_closure_iff_nhds.mp hx V hv
  obtain ⟨y, hy, hay, hyx⟩ := hc a hax
  exact ⟨y, hs (ho.out ha (mem_of_mem_nhds hv) ⟨hay.le, hyx.le⟩), hy⟩

private theorem left_ccc [LinearOrder X] [T1Space X] (h : ConvexBasis X)
    (ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (x : X) :
    (𝓝[univ ∩ Iio x] x).IsCountablyGenerated := by
  rw [univ_inter]
  refine countable_left h x _ subset_rfl fun hx ↦ ?_
  obtain ⟨M, hd, hm, hc⟩ := intervals h hx
  have := (ccc M (fun U hu ↦ ⟨(hm _ hu).1, (hm _ hu).2.1.nonempty⟩) hd).to_subtype
  choose f hf using fun U : M ↦ (hm _ U.property).2.1.nonempty
  have hs (U : M) : f U < x := (hm _ U.property).2.2 (hf U)
  refine ⟨range f, range_subset_iff.mpr hs, countable_range f, closure_left h hx ?_⟩
  intro a ha
  obtain ⟨U, hu, hsub⟩ := hc a ha
  exact ⟨_, mem_range_self ⟨U, hu⟩, hsub (hf ⟨U, hu⟩), hs _⟩

/-- The countable chain condition provides countably many cofinal intervals on each side. -/
theorem first_of_ccc [h : GeneralizedOrderedSpace X]
    (ccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : FirstCountableTopology X where
  nhds_generated_countable x := by
    obtain ⟨o, ho⟩ := h.out
    have : T1Space Xᵒᵈ := inferInstanceAs (T1Space X)
    rw [← nhdsWithin_univ x]
    exact combine x univ (left_ccc ho ccc x) (left_ccc (dual ho) ccc x)

private theorem no_left [LinearOrder X] [T2Space X] [ExtremallyDisconnected X]
    (h : ConvexBasis X) (x : X) : x ∉ closure (Iio x) := by
  intro hx
  obtain ⟨M, hd, hm, hc⟩ := intervals h hx
  have split (U : M) : ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧
      A ⊆ U.val ∧ B ⊆ U.val ∧ Disjoint A B := by
    obtain ⟨ho, ⟨a, ha, b, hb, he⟩, -⟩ := hm _ U.property
    obtain ⟨A, B, hu, hv, hxA, hxB, hd'⟩ := t2_separation he
    exact ⟨_, _, ho.inter hu, ho.inter hv, ⟨a, ha, hxA⟩, ⟨b, hb, hxB⟩, inter_subset_left,
      inter_subset_left, hd'.mono inter_subset_right inter_subset_right⟩
  choose A B ha hb hna hnb hsa hsb hd' using split
  have key (V : M → Set X) (hn : ∀ U, (V U).Nonempty) (hs : ∀ U, V U ⊆ U.val) :
      x ∈ closure (⋃ U, V U) := by
    apply closure_left h hx
    intro a hax
    obtain ⟨U, hu, hsub⟩ := hc a hax
    obtain ⟨y, hy⟩ := hn ⟨U, hu⟩
    have hyU := hs ⟨U, hu⟩ hy
    exact ⟨y, mem_iUnion.mpr ⟨_, hy⟩, hsub hyU, (hm _ hu).2.2 hyU⟩
  have disj : Disjoint (⋃ U, A U) (⋃ U, B U) := by
    refine disjoint_iUnion_left.mpr fun U ↦ disjoint_iUnion_right.mpr fun V ↦ ?_
    by_cases he : U = V
    · exact he ▸ hd' U
    exact (hd U.property V.property (fun e ↦ he (Subtype.ext e))).mono (hsa U) (hsb V)
  exact disjoint_left.mp ((disj.closure_left (isOpen_iUnion hb)).closure_right
    (ExtremallyDisconnected.open_closure _ (isOpen_iUnion ha))) (key A hna hsa) (key B hnb hsb)

/-- Disjoint cofinal open sets cannot accumulate at the same point. -/
theorem discrete_of_extremallyDisconnected [h : GeneralizedOrderedSpace X]
    [ExtremallyDisconnected X] : DiscreteTopology X := by
  obtain ⟨o, ho⟩ := h.out
  have := t2_of_go (X := X)
  have : T2Space Xᵒᵈ := inferInstanceAs (T2Space X)
  have : ExtremallyDisconnected Xᵒᵈ := inferInstanceAs (ExtremallyDisconnected X)
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  have he : ({x} : Set X) = (closure (Iio x))ᶜ ∩ (closure (Ioi x))ᶜ := by
    ext y
    constructor
    · rintro rfl
      exact ⟨no_left ho _, no_left (dual ho) _⟩
    · intro hy
      exact le_antisymm (le_of_not_gt fun h ↦ hy.2 (subset_closure h))
        (le_of_not_gt fun h ↦ hy.1 (subset_closure h))
  rw [he]
  exact isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl

end TopologyByExample.GeneralizedOrderedSpace
