/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SameOpens
public import TopologyByExample.Theorems.QuotientLifts
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Collectionwise
import all TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Tactic.TypeStar

/-!
# Point properties and the Kolmogorov quotient

Transfer results between a space and its Kolmogorov quotient for properties defined through points,
convergence, games, order, group structures and homeomorphisms.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function SeparationQuotient
open scoped Cardinal

universe u

namespace TopologyByExample

namespace SameOpens

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {g : Y → X}

/-- Saturated sets are unchanged by going to `X` and back. -/
theorem preimage_saturation (h : SameOpens f g) (T : Set Y) :
    g ⁻¹' (f ⁻¹' saturation T) = saturation T := by
  ext y
  simp only [saturation, mem_preimage, mem_sInter, mem_ofPred_eq]
  exact forall₂_congr fun U hU ↦ Set.ext_iff.mp (h.preimage_right U hU.1) y

/-- The specialisation saturation of a point is transported by the maps. -/
theorem saturation_singleton (h : SameOpens f g) (y : Y) :
    saturation {g y} = f ⁻¹' saturation {y} := by
  ext z
  simp only [mem_preimage, mem_saturation_iff, mem_singleton_iff, exists_eq_left,
    specLE_iff_forall_isOpen]
  constructor
  · intro hz W hW hy
    exact hz _ (hW.preimage h.left) ((Set.ext_iff.mp (h.preimage_right W hW) y).mpr hy)
  · intro hz U hU hy
    exact (Set.ext_iff.mp (h.preimage_left U hU) z).mp (hz _ (hU.preimage h.right) hy)

/-- The saturation of a point of `X` is the preimage of the saturation of its image. -/
theorem saturation_singleton' (h : SameOpens f g) (x : X) :
    saturation {x} = f ⁻¹' saturation {f x} := by
  rw [← h.saturation_singleton]
  ext z
  simp only [mem_saturation_iff, mem_singleton_iff, exists_eq_left, specLE_iff_forall_isOpen]
  exact forall₂_congr fun U hU ↦ by rw [(h.symm.inseparable x).mem_open_iff hU]

theorem bSpace (h : SameOpens f g) [BSpace X] : BSpace Y := by
  refine ⟨fun U hU y hy ↦ ?_⟩
  have hgy : g y ∈ f ⁻¹' U := ((h.inseparable y).mem_open_iff hU).mpr hy
  obtain ⟨x, hx, ho, hm⟩ := BSpace.exists_open_saturation _ (hU.preimage h.left) _ hgy
  rw [h.saturation_singleton'] at ho hm
  refine ⟨f x, hx, ?_, ?_⟩
  · rw [← h.preimage_saturation]
    exact ho.preimage h.right
  · rw [← h.preimage_saturation]
    exact hm

theorem cSpace (h : SameOpens f g) [CSpace X] : CSpace Y := by
  refine ⟨fun U hU y hy ↦ ?_⟩
  have hgy : g y ∈ f ⁻¹' U := ((h.inseparable y).mem_open_iff hU).mpr hy
  obtain ⟨x, hx, hm⟩ := CSpace.exists_mem_interior_saturation _ (hU.preimage h.left) _ hgy
  refine ⟨f x, hx, ?_⟩
  refine interior_maximal ?_ (isOpen_interior.preimage h.right) hm
  refine (preimage_mono interior_subset).trans ?_
  rw [h.saturation_singleton', h.preimage_saturation]

theorem specLE_map_iff (h : SameOpens f g) (a b : X) : SpecLE (f a) (f b) ↔ SpecLE a b := by
  simp only [specLE_iff_forall_isOpen]
  constructor
  · intro hab U hU ha
    have := hab _ (hU.preimage h.right) ((Set.ext_iff.mp (h.preimage_left U hU) a).mpr ha)
    exact (Set.ext_iff.mp (h.preimage_left U hU) b).mp this
  · intro hab U hU ha
    exact hab _ (hU.preimage h.left) ha

theorem isScottOpenSpec_preimage (h : SameOpens f g) {U : Set Y} (hU : IsScottOpenSpec U) :
    IsScottOpenSpec (f ⁻¹' U) := by
  have hfg (y z : Y) : SpecLE (f (g y)) z ↔ SpecLE y z := by
    simp only [specLE_iff_forall_isOpen]
    exact forall₂_congr fun V hV ↦ by rw [(h.inseparable y).mem_open_iff hV]
  have hfg' (z y : Y) : SpecLE z (f (g y)) ↔ SpecLE z y := by
    simp only [specLE_iff_forall_isOpen]
    exact forall₂_congr fun V hV ↦ by rw [(h.inseparable y).mem_open_iff hV]
  have hgf (a : X) (b : X) : SpecLE (g (f a)) b ↔ SpecLE a b := by
    simp only [specLE_iff_forall_isOpen]
    exact forall₂_congr fun V hV ↦ by rw [(h.symm.inseparable a).mem_open_iff hV]
  obtain ⟨hsat, hdir⟩ := hU
  refine ⟨Subset.antisymm (fun z hz ↦ ?_) (subset_saturation _), ?_⟩
  · obtain ⟨x, hx, hxz⟩ := mem_saturation_iff.mp hz
    change f z ∈ U
    rw [← hsat]
    exact mem_saturation_iff.mpr ⟨f x, hx, (h.specLE_map_iff _ _).mpr hxz⟩
  · intro D hD hd s hs hsU
    have hlub : IsSpecLUB (f '' D) (f s) := by
      refine ⟨?_, fun v hv ↦ ?_⟩
      · rintro _ ⟨d, hd', rfl⟩
        exact (h.specLE_map_iff _ _).mpr (hs.1 d hd')
      · have : SpecLE s (g v) := hs.2 _ fun d hd' ↦ by
          have := (h.symm.specLE_map_iff _ _).mpr (hv _ (mem_image_of_mem f hd'))
          exact (hgf _ _).mp this
        exact (hfg' _ _).mp ((h.specLE_map_iff _ _).mpr this)
    have hdd : DirectedOn SpecLE (f '' D) := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      obtain ⟨c, hc, hac, hbc⟩ := hd a ha b hb
      exact ⟨f c, mem_image_of_mem f hc, (h.specLE_map_iff _ _).mpr hac,
        (h.specLE_map_iff _ _).mpr hbc⟩
    obtain ⟨_, ⟨d, hd', rfl⟩, hdU⟩ := hdir _ (hD.image f) hdd _ hlub hsU
    exact ⟨d, hd', hdU⟩

theorem scott (h : SameOpens f g) [ScottTopologySpace X] : ScottTopologySpace Y := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun hU ↦ ?_⟩⟩
  · have := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mp (hU.preimage h.left)
    have := h.symm.isScottOpenSpec_preimage this
    rwa [h.preimage_right U hU] at this
  · have ho := (ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr
      (h.isScottOpenSpec_preimage hU)
    have he : g ⁻¹' (f ⁻¹' U) = U := by
      rw [← hU.1]
      exact h.preimage_saturation U
    exact he ▸ ho.preimage h.right

private theorem mem_of_closed_trace {Z : Type*} [TopologicalSpace Z] {S A : Set Z}
    (hA : IsClosed ((Subtype.val : S → Z) ⁻¹' A)) {a b : Z} (hab : Inseparable a b)
    (ha : a ∈ S) (hb : b ∈ S) : a ∈ A ↔ b ∈ A := by
  have : Inseparable (⟨a, ha⟩ : S) ⟨b, hb⟩ := IsInducing.subtypeVal.inseparable_iff.mp hab
  exact this.mem_closed_iff hA

theorem compactlyCoherent (h : SameOpens f g) [CompactlyCoherentSpace X] :
    CompactlyCoherentSpace Y := by
  apply CompactlyCoherentSpace.of_isClosed
  intro A hA
  have hs : g ⁻¹' (f ⁻¹' A) = A := by
    ext y
    have hK : IsCompact ({f (g y), y} : Set Y) := (toFinite _).isCompact
    exact mem_of_closed_trace (hA _ hK) (h.inseparable y) (mem_insert _ _)
      (mem_insert_of_mem _ rfl)
  have hc : IsClosed (f ⁻¹' A) := by
    apply (CompactlyCoherentSpace.isClosed_iff _).mpr
    intro K hK
    exact (hA _ (hK.image h.left)).preimage
      (f := fun x : K ↦ (⟨f x, mem_image_of_mem f x.property⟩ : f '' K))
      ((h.left.comp continuous_subtypeVal).subtype_mk _)
  exact hs ▸ hc.preimage h.right

theorem kOmega (h : SameOpens f g) [CompactTests.KOmega false X] :
    CompactTests.KOmega false Y := by
  obtain ⟨K, hm, hk, -, hu, ha⟩ := CompactTests.KOmega.out (haus := false) (X := X)
  let L : ℕ → Set Y := fun n ↦ {y | ∃ x ∈ K n, Inseparable y (f x)}
  have hmem (n : ℕ) (x : X) (hx : x ∈ K n) : f x ∈ L n := ⟨x, hx, .rfl⟩
  have hcover (y : Y) : ∃ n, y ∈ L n := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ (g y))
    exact ⟨n, g y, hn, (h.inseparable y).symm⟩
  refine ⟨L, fun a b hab y ⟨x, hx, hy⟩ ↦ ⟨x, hm hab hx, hy⟩, fun n ↦ ?_, by simp,
    eq_univ_of_forall fun y ↦ mem_iUnion.mpr (hcover y), fun A hA ↦ ?_⟩
  · apply isCompact_of_finite_subcover
    intro ι U hU hc
    obtain ⟨t, ht⟩ := ((hk n).image h.left).elim_finite_subcover U hU
      (by rintro _ ⟨x, hx, rfl⟩; exact hc (hmem n x hx))
    refine ⟨t, fun y ⟨x, hx, hy⟩ ↦ ?_⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht (mem_image_of_mem f hx))
    exact mem_iUnion₂.mpr ⟨i, hi, (hy.mem_open_iff (hU i)).mpr hxi⟩
  · have hs : g ⁻¹' (f ⁻¹' A) = A := by
      ext y
      obtain ⟨n, x, hx, hy⟩ := hcover y
      exact mem_of_closed_trace (hA n) (h.inseparable y)
        ⟨x, hx, (h.inseparable y).trans hy⟩ ⟨x, hx, hy⟩
    have hc : IsClosed (f ⁻¹' A) := ha _ fun n ↦
      (hA n).preimage (f := fun x : K n ↦ (⟨f x, hmem n x x.property⟩ : L n))
        ((h.left.comp continuous_subtypeVal).subtype_mk _)
    exact hs ▸ hc.preimage h.right

end SameOpens

private theorem wellBased_of_isInducing {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [RadialMore.WellBased Y] {f : X → Y} (hf : IsInducing f) : RadialMore.WellBased X := by
  refine ⟨fun x ↦ ?_⟩
  rw [hf.nhds_eq_comap]
  exact (RadialMore.WellBased.out _).comap _

private theorem fanTightness_of_isInducing {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {r : CoverGames.Size} {f : X → Y} (he : IsInducing f) (h : FanTightness r Y) :
    FanTightness r X := by
  constructor
  intro x S hS
  have hi (n : ℕ) : f x ∈ closure (f '' S n) := by
    simpa only [he.closure_eq_preimage_closure_image, mem_preimage] using hS n
  obtain ⟨B, hB, hr, hx⟩ := h.out (f x) _ hi
  choose g hg heq using fun n (y : B n) ↦ hB n y.property
  refine ⟨fun n ↦ range (g n), fun n ↦ range_subset_iff.mpr (hg n),
    fun n ↦ CoverGames.Size.allows_range (hr n) _, ?_⟩
  rw [he.closure_eq_preimage_closure_image, mem_preimage]
  refine closure_mono (fun y hy ↦ ?_) hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  exact ⟨_, mem_iUnion.mpr ⟨n, mem_range_self ⟨y, hn⟩⟩, heq n ⟨y, hn⟩⟩

private theorem alpha_of_quotient (X : Type*) [TopologicalSpace X] {k : Alpha.Kind}
    (hk : k ≠ .half) [Alpha.Space k (SeparationQuotient X)] : Alpha.Space k X := by
  classical
  constructor
  intro x t ht _
  set N : Set X := {z | ∀ U ∈ 𝓝 x, z ∈ U}
  set R : ℕ → Set X := fun n ↦ t n \ N
  set M : Set ℕ := {n | (R n).Infinite}
  have hA0 : ∀ U ∈ 𝓝 x, ∀ B : Set X, ((⋃ n, t n ∩ N) ∪ B) \ U ⊆ B \ U := by
    rintro U hU B z ⟨hz | hz, hzU⟩
    · obtain ⟨n, -, hn⟩ := mem_iUnion.mp hz
      exact (hzU (hn U hU)).elim
    · exact ⟨hz, hzU⟩
  have hout (n : ℕ) (hn : n ∉ M) (A : Set X) (hA : (⋃ n, t n ∩ N) ⊆ A) :
      (t n \ A).Finite ∧ (t n ∩ A).Infinite := by
    have hfin : (R n).Finite := not_infinite.mp hn
    have h1 : (t n \ A).Finite := hfin.subset fun z hz ↦
      ⟨hz.1, fun hN ↦ hz.2 (hA (mem_iUnion.mpr ⟨n, hz.1, hN⟩))⟩
    refine ⟨h1, ?_⟩
    have := (ht n).2.1.sdiff h1
    rwa [sdiff_sdiff_right_self] at this
  rcases M.eq_empty_or_nonempty with hM | hM
  · set A : Set X := (⋃ n, t n ∩ N) ∪ ∅
    have hcap (n : ℕ) := hout n (by simp [hM]) A subset_union_left
    refine ⟨A, union_subset (iUnion_mono fun n ↦ inter_subset_left) (empty_subset _), ?_,
      (hcap 0).2.mono inter_subset_right, fun U hU ↦ finite_empty.subset
        ((hA0 U hU ∅).trans sdiff_subset), ?_⟩
    · exact ((countable_iUnion fun n ↦ (ht n).1).mono
        (iUnion_mono fun n ↦ inter_subset_left)).union countable_empty
    · cases k
      · exact fun n ↦ (hcap n).1
      · exact absurd rfl hk
      · exact fun n ↦ (hcap n).2
      · exact infinite_univ.mono fun n _ ↦ (hcap n).2
      · exact infinite_univ.mono fun n _ ↦ (hcap n).2.nonempty
  obtain ⟨e, he, heinj⟩ : ∃ e : ℕ → ℕ, range e = M ∧ (M.Infinite → Injective e) := by
    by_cases hi : M.Infinite
    · exact ⟨Nat.nth (· ∈ M), Nat.range_nth_of_infinite hi, fun _ ↦ Nat.nth_injective hi⟩
    · obtain ⟨e, he⟩ := M.to_countable.exists_eq_range hM
      exact ⟨e, he.symm, fun h ↦ (hi h).elim⟩
  have heM (m : ℕ) : (R (e m)).Infinite := by
    have : e m ∈ M := he ▸ mem_range_self m
    exact this
  have hfib (n : ℕ) (y : SeparationQuotient X) : {z ∈ R n | mk z = y}.Finite := by
    rcases {z ∈ R n | mk z = y}.eq_empty_or_nonempty with h | ⟨a, ha, hay⟩
    · simp [h]
    obtain ⟨U, hU, haU⟩ : ∃ U ∈ 𝓝 x, a ∉ U := by
      simpa only [N, mem_ofPred_eq, not_forall, exists_prop] using ha.2
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
    refine ((ht n).2.2 V (hV.mem_nhds hxV)).subset fun z hz ↦ ⟨hz.1.1, fun hzV ↦ haU (hVU ?_)⟩
    exact ((mk_eq_mk.mp (hz.2.trans hay.symm)).mem_open_iff hV).mp hzV
  have hpre (n : ℕ) (F : Set (SeparationQuotient X)) (hF : F.Finite) :
      {z ∈ R n | mk z ∈ F}.Finite := by
    refine (hF.biUnion fun y _ ↦ hfib n y).subset fun z hz ↦ ?_
    exact mem_iUnion₂.mpr ⟨_, hz.2, hz.1, rfl⟩
  have himg (m : ℕ) : (mk '' R (e m)).Infinite := fun hf ↦
    heM m ((hpre (e m) _ hf).subset fun z hz ↦ ⟨hz, mem_image_of_mem _ hz⟩)
  have hcount : (⋃ m, mk '' R (e m)).Countable :=
    countable_iUnion fun m ↦ ((ht (e m)).1.mono sdiff_subset).image _
  obtain ⟨b, hb⟩ := hcount.exists_eq_range
    (nonempty_iUnion.mpr ⟨0, (himg 0).nonempty⟩)
  set T : ℕ → Set (SeparationQuotient X) := fun m ↦ mk '' R (e m) \ b '' Iio m
  have hT (m : ℕ) : (T m).Countable ∧ (T m).Infinite ∧ Alpha.Converges (mk x) (T m) := by
    refine ⟨(((ht (e m)).1.mono sdiff_subset).image _).mono sdiff_subset,
      (himg m).sdiff ((finite_Iio m).image b), fun U hU ↦ ?_⟩
    refine (((ht (e m)).2.2 _ (continuous_mk.continuousAt.preimage_mem_nhds hU)).image mk).subset ?_
    rintro _ ⟨⟨⟨z, hz, rfl⟩, -⟩, hzU⟩
    exact ⟨z, ⟨hz.1, hzU⟩, rfl⟩
  obtain ⟨A', ha, hc, hi, hconv, hcap⟩ := Alpha.Space.out (k := k) (mk x) T hT
    (fun h ↦ (hk h).elim)
  set B : Set X := ⋃ m, {z ∈ R (e m) | mk z ∈ A' ∩ T m}
  set A : Set X := (⋃ n, t n ∩ N) ∪ B
  have hAsub : A ⊆ ⋃ n, t n := union_subset (iUnion_mono fun n ↦ inter_subset_left)
    (iUnion_subset fun m z hz ↦ mem_iUnion.mpr ⟨e m, hz.1.1⟩)
  have hA0' : (⋃ n, t n ∩ N) ⊆ A := subset_union_left
  have hBA (m : ℕ) : {z ∈ R (e m) | mk z ∈ A' ∩ T m} ⊆ t (e m) ∩ A := fun z hz ↦
    ⟨hz.1.1, Or.inr (mem_iUnion.mpr ⟨m, hz⟩)⟩
  have hinf (m : ℕ) (h : (T m ∩ A').Infinite) : (t (e m) ∩ A).Infinite := by
    refine Infinite.mono (hBA m) fun hf ↦ h ((hf.image mk).subset ?_)
    rintro y ⟨hyT, hyA⟩
    obtain ⟨z, hz, rfl⟩ := hyT.1
    exact ⟨z, ⟨hz, hyA, hyT⟩, rfl⟩
  have hne (m : ℕ) (h : (T m ∩ A').Nonempty) : (t (e m) ∩ A).Nonempty := by
    obtain ⟨y, hyT, hyA⟩ := h
    obtain ⟨z, hz, rfl⟩ := hyT.1
    exact ⟨z, hBA m ⟨hz, hyA, hyT⟩⟩
  have hAinf : A.Infinite := by
    refine fun hf ↦ hi ((hf.image mk).subset fun y hy ↦ ?_)
    obtain ⟨m, hm⟩ := mem_iUnion.mp (ha hy)
    obtain ⟨z, hz, rfl⟩ := hm.1
    exact ⟨z, Or.inr (mem_iUnion.mpr ⟨m, hz, hy, hm⟩), rfl⟩
  refine ⟨A, hAsub, (countable_iUnion fun n ↦ (ht n).1).mono hAsub, hAinf, ?_, ?_⟩
  · intro U hU
    obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
    have hF : (A' \ mk '' V).Finite :=
      hconv _ ((isOpenMap_mk V hV).mem_nhds (mem_image_of_mem _ hxV))
    choose j hj using fun y : {y // y ∈ A' \ mk '' V} ↦ show (y : SeparationQuotient X) ∈ range b by
      rw [← hb]
      obtain ⟨m, hm⟩ := mem_iUnion.mp (ha y.property.1)
      exact mem_iUnion.mpr ⟨m, hm.1⟩
    have := hF.to_subtype
    have hfin : (⋃ y : {y // y ∈ A' \ mk '' V}, ⋃ m ∈ Iic (j y), t (e m) \ V).Finite :=
      finite_iUnion fun y ↦ (finite_Iic _).biUnion fun m _ ↦
        (ht (e m)).2.2 V (hV.mem_nhds hxV)
    refine hfin.subset (((hA0 U hU B).trans (sdiff_subset_sdiff_right hVU)).trans ?_)
    rintro z ⟨hz, hzV⟩
    obtain ⟨m, hzR, hzA, hzT⟩ := mem_iUnion.mp hz
    have hy : mk z ∈ A' \ mk '' V := by
      refine ⟨hzA, fun ⟨w, hw, hwz⟩ ↦ hzV ?_⟩
      exact ((mk_eq_mk.mp hwz).mem_open_iff hV).mp hw
    refine mem_iUnion.mpr ⟨⟨_, hy⟩, mem_iUnion₂.mpr ⟨m, ?_, hzR.1, hzV⟩⟩
    by_contra h
    exact hzT.2 ⟨j ⟨_, hy⟩, not_le.mp (show ¬m ≤ j ⟨_, hy⟩ from h), hj ⟨_, hy⟩⟩
  have himage (S : Set ℕ) (hS : S.Infinite) (P : ℕ → Prop) (hP : ∀ m ∈ S, P (e m))
      (hP' : ∀ n ∉ M, P n) : {n | P n}.Infinite := by
    by_cases hMi : M.Infinite
    · exact (hS.image (heinj hMi).injOn).mono (image_subset_iff.mpr hP)
    · exact ((not_infinite.mp hMi).infinite_compl).mono fun n hn ↦ hP' n hn
  have hall (P : ℕ → Prop) (hP : ∀ m, P (e m)) (hP' : ∀ n ∉ M, P n) (n : ℕ) : P n := by
    by_cases hn : n ∈ M
    · rw [← he] at hn
      obtain ⟨m, rfl⟩ := hn
      exact hP m
    · exact hP' n hn
  cases k
  · refine hall (fun n ↦ (t n \ A).Finite) (fun m ↦ ?_) (fun n hn ↦ (hout n hn A hA0').1)
    have hF : (b '' Iio m ∪ T m \ A').Finite := ((finite_Iio m).image b).union (hcap m)
    refine (hpre (e m) _ hF).subset fun z hz ↦ ?_
    by_cases hzN : z ∈ N
    · exact (hz.2 (hA0' (mem_iUnion.mpr ⟨_, hz.1, hzN⟩))).elim
    refine ⟨⟨hz.1, hzN⟩, ?_⟩
    by_cases hzb : mk z ∈ b '' Iio m
    · exact Or.inl hzb
    have hzT : mk z ∈ T m := ⟨mem_image_of_mem _ ⟨hz.1, hzN⟩, hzb⟩
    exact Or.inr ⟨hzT, fun hzA ↦ hz.2 (Or.inr (mem_iUnion.mpr ⟨m, ⟨hz.1, hzN⟩, hzA, hzT⟩))⟩
  · exact absurd rfl hk
  · exact hall (fun n ↦ (t n ∩ A).Infinite) (fun m ↦ hinf m (hcap m))
      (fun n hn ↦ (hout n hn A hA0').2)
  · exact himage _ hcap (fun n ↦ (t n ∩ A).Infinite) hinf (fun n hn ↦ (hout n hn A hA0').2)
  · exact himage _ hcap (fun n ↦ (t n ∩ A).Nonempty) hne
      (fun n hn ↦ (hout n hn A hA0').2.nonempty)

private theorem embedsInWGroup_of_quotient (X : Type u) [TopologicalSpace X]
    [EmbedsInWGroup (SeparationQuotient X)] : EmbedsInWGroup X := by
  obtain ⟨G, _, ⟨_, _⟩, hW, e, he⟩ := EmbedsInWGroup.out (X := SeparationQuotient X)
  let : TopologicalSpace (FreeGroup X) := ⊤
  have : IsTopologicalGroup (FreeGroup X) :=
    { continuous_mul := continuous_top
      continuous_inv := continuous_top }
  have hF : WSpace (FreeGroup X) := ⟨fun w ↦
    ⟨fun _ _ ↦ univ, fun _ _ ↦ univ_mem, fun s _ ↦ by rw [nhds_top]; exact tendsto_top⟩⟩
  refine ⟨G × FreeGroup X, inferInstance, ⟨inferInstance, inferInstance⟩, hW.prod hF,
    fun x ↦ (e (mk x), FreeGroup.of x), ?_, ?_⟩
  · have hc : Continuous fun x : X ↦ (e (mk x), FreeGroup.of x) :=
      (he.continuous.comp continuous_mk).prodMk continuous_top
    exact IsInducing.of_comp hc continuous_fst (he.isInducing.comp isInducing_mk)
  · exact fun a b h ↦ FreeGroup.of_injective (congrArg Prod.snd h)

private theorem isClosed_isDiscrete_image {X : Type*} [TopologicalSpace X] {D : Set X}
    (hc : IsClosed D) (hd : IsDiscrete D) :
    IsClosed (mk '' D) ∧ IsDiscrete (mk '' D) ∧ InjOn mk D := by
  have := hd.to_subtype
  have hsub (E : Set X) (hE : E ⊆ D) : IsClosed E := by
    have h := (isClosed_discrete ((Subtype.val : D → X) ⁻¹' E))
    have := hc.isClosedMap_subtypeVal _ h
    rwa [Subtype.image_preimage_coe, inter_eq_right.mpr hE] at this
  refine ⟨isClosedMap_mk _ hc, ⟨discreteTopology_iff_forall_isClosed.mpr fun E ↦ ?_⟩,
    fun a ha b hb h ↦ ?_⟩
  · have hF : IsClosed (mk '' (D ∩ mk ⁻¹' (Subtype.val '' E))) :=
      isClosedMap_mk _ (hsub _ inter_subset_left)
    rw [image_inter_preimage, inter_eq_right.mpr (Subtype.coe_image_subset _ _)] at hF
    have := hF.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ mk '' D))
    rwa [preimage_image_eq _ Subtype.val_injective] at this
  · have : Inseparable (⟨a, ha⟩ : D) ⟨b, hb⟩ :=
      IsInducing.subtypeVal.inseparable_iff.mp (mk_eq_mk.mp h)
    exact congrArg Subtype.val this.eq

namespace KolmogorovQuotient

variable {X : Type u} [TopologicalSpace X]

/-- The B-space property is a property of the Kolmogorov quotient. -/
theorem bSpace_iff : BSpace (SeparationQuotient X) ↔ BSpace X :=
  SameOpens.iff_quotient (P := fun X _ ↦ BSpace X)
    (fun h p ↦ by have := p; exact h.bSpace) X

/-- The C-space property is a property of the Kolmogorov quotient. -/
theorem cSpace_iff : CSpace (SeparationQuotient X) ↔ CSpace X :=
  SameOpens.iff_quotient (P := fun X _ ↦ CSpace X)
    (fun h p ↦ by have := p; exact h.cSpace) X

/-- Having the Scott topology is a property of the Kolmogorov quotient. -/
theorem scottTopologySpace_iff :
    ScottTopologySpace (SeparationQuotient X) ↔ ScottTopologySpace X :=
  SameOpens.iff_quotient (P := fun X _ ↦ ScottTopologySpace X)
    (fun h p ↦ by have := p; exact h.scott) X

/-- Compact coherence is a property of the Kolmogorov quotient. -/
theorem compactlyCoherentSpace_iff :
    CompactlyCoherentSpace (SeparationQuotient X) ↔ CompactlyCoherentSpace X :=
  SameOpens.iff_quotient (P := fun X _ ↦ CompactlyCoherentSpace X)
    (fun h p ↦ by have := p; exact h.compactlyCoherent) X

/-- Being a k-omega-1-space is a property of the Kolmogorov quotient. -/
theorem kOmega_iff :
    CompactTests.KOmega false (SeparationQuotient X) ↔ CompactTests.KOmega false X :=
  SameOpens.iff_quotient (P := fun X _ ↦ CompactTests.KOmega false X)
    (fun h p ↦ by have := p; exact h.kOmega) X

/-- Being well-based is a property of the Kolmogorov quotient. -/
theorem wellBased_iff :
    RadialMore.WellBased (SeparationQuotient X) ↔ RadialMore.WellBased X :=
  SameOpens.iff_quotient (P := fun X _ ↦ RadialMore.WellBased X)
    (fun h p ↦ by have := p; exact wellBased_of_isInducing h.symm.isInducing) X

/-- Countable fan tightness is a property of the Kolmogorov quotient. -/
theorem countableFanTightness_iff :
    FanTightness .fin (SeparationQuotient X) ↔ FanTightness .fin X :=
  SameOpens.iff_quotient (P := fun X _ ↦ FanTightness .fin X)
    (fun h p ↦ fanTightness_of_isInducing h.symm.isInducing p) X

/-- Countable strong fan tightness is a property of the Kolmogorov quotient. -/
theorem countableStrongFanTightness_iff :
    FanTightness .one (SeparationQuotient X) ↔ FanTightness .one X :=
  SameOpens.iff_quotient (P := fun X _ ↦ FanTightness .one X)
    (fun h p ↦ fanTightness_of_isInducing h.symm.isInducing p) X

/-- Being a W-space is a property of the Kolmogorov quotient. -/
theorem wSpace_iff : WSpace (SeparationQuotient X) ↔ WSpace X :=
  SameOpens.iff_quotient (P := fun X _ ↦ WSpace X)
    (fun h p ↦ by have := p; exact WSpace.of_inducing h.symm.isInducing) X

/-- The α₁-property is a property of the Kolmogorov quotient. -/
theorem alphaOne_iff : Alpha.Space .one (SeparationQuotient X) ↔ Alpha.Space .one X :=
  ⟨fun _ ↦ alpha_of_quotient X (by simp),
    fun _ ↦ Alpha.of_embedding KolmogorovQuotient.isEmbedding_mkSection⟩

/-- The α₁.₅-property passes to the Kolmogorov quotient. -/
theorem alphaOneHalf (h : Alpha.Space .half X) : Alpha.Space .half (SeparationQuotient X) :=
  have := h
  Alpha.of_embedding KolmogorovQuotient.isEmbedding_mkSection

/-- The α₂-property is a property of the Kolmogorov quotient. -/
theorem alphaTwo_iff : Alpha.Space .two (SeparationQuotient X) ↔ Alpha.Space .two X :=
  ⟨fun _ ↦ alpha_of_quotient X (by simp),
    fun _ ↦ Alpha.of_embedding KolmogorovQuotient.isEmbedding_mkSection⟩

/-- The α₃-property is a property of the Kolmogorov quotient. -/
theorem alphaThree_iff : Alpha.Space .three (SeparationQuotient X) ↔ Alpha.Space .three X :=
  ⟨fun _ ↦ alpha_of_quotient X (by simp),
    fun _ ↦ Alpha.of_embedding KolmogorovQuotient.isEmbedding_mkSection⟩

/-- The α₄-property is a property of the Kolmogorov quotient. -/
theorem alphaFour_iff : Alpha.Space .four (SeparationQuotient X) ↔ Alpha.Space .four X :=
  ⟨fun _ ↦ alpha_of_quotient X (by simp),
    fun _ ↦ Alpha.of_embedding KolmogorovQuotient.isEmbedding_mkSection⟩

/-- Embedding in a topological W-group is a property of the Kolmogorov quotient. -/
theorem embedsInWGroup_iff : EmbedsInWGroup (SeparationQuotient X) ↔ EmbedsInWGroup X := by
  refine ⟨fun _ ↦ embedsInWGroup_of_quotient X, fun _ ↦ ?_⟩
  obtain ⟨G, _, hG, hW, e, he⟩ := EmbedsInWGroup.out (X := X)
  exact ⟨G, inferInstance, hG, hW, e ∘ mkSection, he.comp KolmogorovQuotient.isEmbedding_mkSection⟩

/-- A compatible group structure passes to the Kolmogorov quotient. -/
theorem admitsTopologicalGroupStructure (h : AdmitsTopologicalGroupStructure X) :
    AdmitsTopologicalGroupStructure (SeparationQuotient X) := by
  have := h
  obtain ⟨_, _⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  exact ⟨inferInstance, inferInstance⟩

/-- A real vector space topology passes to the Kolmogorov quotient. -/
theorem realVectorTopologySpace (h : RealVectorTopologySpace X) :
    RealVectorTopologySpace (SeparationQuotient X) := by
  have := h
  obtain ⟨_, _, _, _⟩ := RealVectorTopologySpace.out (X := X)
  exact ⟨inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- The Kolmogorov quotient of a homogeneous space is homogeneous. -/
theorem homogeneousSpace (h : HomogeneousSpace X) :
    HomogeneousSpace (SeparationQuotient X) := by
  have := h
  refine ⟨surjective_mk.forall₂.mpr fun x y ↦ ?_⟩
  obtain ⟨h, hh⟩ := HomogeneousSpace.out x y
  exact ⟨QuotientLifts.descend h, by rw [QuotientLifts.descend_mk, hh]⟩

/-- The Kolmogorov quotient of a bihomogeneous space is bihomogeneous. -/
theorem bihomogeneousSpace (h : BihomogeneousSpace X) :
    BihomogeneousSpace (SeparationQuotient X) := by
  have := h
  refine ⟨surjective_mk.forall₂.mpr fun x y ↦ ?_⟩
  obtain ⟨h, hx, hy⟩ := BihomogeneousSpace.out x y
  exact ⟨QuotientLifts.descend h, by rw [QuotientLifts.descend_mk, hx],
    by rw [QuotientLifts.descend_mk, hy]⟩

/-- Strong local homogeneity passes to the Kolmogorov quotient. -/
theorem stronglyLocallyHomogeneousSpace (h : StronglyLocallyHomogeneousSpace X) :
    StronglyLocallyHomogeneousSpace (SeparationQuotient X) := by
  have := h
  refine ⟨surjective_mk.forall.mpr fun x W hW hx ↦ ?_⟩
  obtain ⟨U, hU, hxU, hUW, ht⟩ :=
    StronglyLocallyHomogeneousSpace.out x _ (hW.preimage continuous_mk) hx
  refine ⟨mk '' U, isOpenMap_mk U hU, mem_image_of_mem _ hxU,
    image_subset_iff.mpr hUW, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
  obtain ⟨h, hab, hfix⟩ := ht a ha b hb
  refine ⟨QuotientLifts.descend h, by rw [QuotientLifts.descend_mk, hab],
    surjective_mk.forall.mpr fun z hz ↦ ?_⟩
  rw [QuotientLifts.descend_mk, hfix z fun hzU ↦ hz (mem_image_of_mem _ hzU)]

/-- Open homeomorphism orbits pass to the Kolmogorov quotient. -/
theorem openOrbitsSpace (h : OpenOrbitsSpace X) :
    OpenOrbitsSpace (SeparationQuotient X) := by
  have := h
  refine ⟨fun a ↦ isOpen_iff_mem_nhds.mpr ?_⟩
  rintro _ ⟨g, rfl⟩
  obtain ⟨x, hx⟩ := surjective_mk (g a)
  refine mem_of_superset ((isOpenMap_mk _ (OpenOrbitsSpace.out x)).mem_nhds
    ⟨x, ⟨Homeomorph.refl X, rfl⟩, hx⟩) ?_
  rintro _ ⟨_, ⟨h, rfl⟩, rfl⟩
  refine ⟨g.trans (QuotientLifts.descend h), ?_⟩
  rw [Homeomorph.trans_apply, ← hx, QuotientLifts.descend_mk]

/-- Having finitely many homeomorphism orbits passes to the Kolmogorov quotient. -/
theorem finitelyManyOrbitsSpace (h : FinitelyManyOrbitsSpace X) :
    FinitelyManyOrbitsSpace (SeparationQuotient X) := by
  have := h
  obtain ⟨S, hS, h⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    this
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨mk '' S, hS.image _, surjective_mk.forall.mpr fun x ↦ ?_⟩
  obtain ⟨s, hs, g, hg⟩ := h x
  exact ⟨mk s, mem_image_of_mem _ hs, QuotientLifts.descend g,
    by rw [QuotientLifts.descend_mk, hg]⟩

/-- Having a generic point is a property of the Kolmogorov quotient. -/
theorem hasGenericPoint_iff :
    HasGenericPoint (SeparationQuotient X) ↔ HasGenericPoint X := by
  constructor
  · rintro ⟨p, hp⟩
    obtain ⟨x, rfl⟩ := surjective_mk p
    exact ⟨x, fun y ↦ isInducing_mk.specializes_iff.mp (hp _)⟩
  · rintro ⟨p, hp⟩
    exact ⟨mk p, surjective_mk.forall.mpr fun y ↦ isInducing_mk.specializes_iff.mpr (hp y)⟩

/-- The Kolmogorov quotient of a locally countable space is locally countable. -/
theorem locallyCountableSpace (h : LocallyCountableSpace X) :
    LocallyCountableSpace (SeparationQuotient X) := by
  have := h
  refine ⟨surjective_mk.forall.mpr fun x ↦ ?_⟩
  obtain ⟨s, hs, hc⟩ := LocallyCountableSpace.out x
  exact ⟨mk '' s, isOpenMap_mk.image_mem_nhds hs, hc.image _⟩

/-- A nontrivial convergent sequence in the Kolmogorov quotient lifts to the space. -/
theorem hasNontrivialConvergentSequence
    (h : HasNontrivialConvergentSequence (SeparationQuotient X)) :
    HasNontrivialConvergentSequence X := by
  have := h
  obtain ⟨f, x, hf, ht⟩ := HasNontrivialConvergentSequence.out (X := SeparationQuotient X)
  exact ⟨mkSection ∘ f, mkSection x, KolmogorovQuotient.isEmbedding_mkSection.injective.comp hf,
    (continuous_mkSection.tendsto x).comp ht⟩

/-- A space is collectionwise Hausdorff if its Kolmogorov quotient is. -/
theorem collectionwiseHausdorffSpace
    (h : CollectionwiseHausdorffSpace (SeparationQuotient X)) : CollectionwiseHausdorffSpace X := by
  have := h
  refine ⟨fun D hc hd ↦ ?_⟩
  obtain ⟨hc', hd', hinj⟩ := isClosed_isDiscrete_image hc hd
  obtain ⟨U, ho, hm, hdis⟩ := CollectionwiseHausdorffSpace.expand _ hc' hd'
  refine ⟨fun i ↦ mk ⁻¹' U ⟨mk i.val, mem_image_of_mem _ i.property⟩,
    fun i ↦ (ho _).preimage continuous_mk, fun i ↦ hm ⟨mk i.val, _⟩, fun i j hij ↦ ?_⟩
  refine (hdis fun h ↦ hij (Subtype.ext ?_)).preimage _
  exact hinj i.property j.property (congrArg Subtype.val h)

/-- A space has countable extent if its Kolmogorov quotient has it. -/
theorem countableExtent
    (h : ∀ s : Set (SeparationQuotient X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro A hA
  by_cases hc : (mk '' A).Countable
  · have : ¬ InjOn mk A := fun hi ↦ hA ((mapsTo_image mk A).countable_of_injOn hi hc)
    obtain ⟨a, ha, b, hb, he, hne⟩ : ∃ a ∈ A, ∃ b ∈ A, mk a = mk b ∧ a ≠ b := by
      simpa only [InjOn, not_forall, exists_prop] using this
    refine ⟨b, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
    obtain ⟨V, hVU, hV, hbV⟩ := mem_nhds_iff.mp hU
    exact ⟨a, ⟨hVU (((mk_eq_mk.mp he).mem_open_iff hV).mpr hbV), ha⟩, hne⟩
  obtain ⟨y, hy⟩ := h _ hc
  refine ⟨mkSection y, accPt_iff_nhds.mpr fun U hU ↦ ?_⟩
  obtain ⟨V, hVU, hV, hyV⟩ := mem_nhds_iff.mp hU
  have hn : mk '' V ∈ 𝓝 y := (isOpenMap_mk V hV).mem_nhds ⟨_, hyV, mk_mkSection y⟩
  obtain ⟨_, ⟨⟨v, hv, rfl⟩, a, ha, he⟩, hne⟩ := accPt_iff_nhds.mp hy _ hn
  refine ⟨a, ⟨hVU (((mk_eq_mk.mp he).mem_open_iff hV).mpr hv), ha⟩, fun hay ↦ hne ?_⟩
  rw [← he, hay, mk_mkSection]

/-- A closed discrete set of size continuum survives in the Kolmogorov quotient. -/
theorem closedDiscreteContinuum
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ #s) :
    ∃ s : Set (SeparationQuotient X), IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ #s := by
  obtain ⟨D, hc, hd, hk⟩ := h
  obtain ⟨hc', hd', hinj⟩ := isClosed_isDiscrete_image hc hd
  exact ⟨mk '' D, hc', hd', by rwa [Cardinal.mk_image_eq_of_injOn _ _ hinj]⟩

/-- A space is weakly first countable if its Kolmogorov quotient is. -/
theorem weaklyFirstCountable
    (h : RadialMore.Weak (SeparationQuotient X)) : RadialMore.Weak X := by
  have := h
  obtain ⟨B, hr, ha, ho⟩ := RadialMore.Weak.out (X := SeparationQuotient X)
  refine ⟨fun x n ↦ mk ⁻¹' B (mk x) n, fun x n ↦ hr _ _,
    fun x _ _ h ↦ preimage_mono (ha _ h), fun U ↦ ⟨fun hU x hx ↦ ?_, fun h ↦ ?_⟩⟩
  · have himg : mk x ∈ mk '' U := mem_image_of_mem _ hx
    obtain ⟨n, hn⟩ := (ho _).mp (isOpenMap_mk U hU) _ himg
    exact ⟨n, (preimage_mono hn).trans (preimage_image_mk_open hU).subset⟩
  have hsat : mk ⁻¹' (mk '' U) = U := by
    refine Subset.antisymm (fun z ⟨x, hx, hxz⟩ ↦ ?_) (subset_preimage_image _ _)
    obtain ⟨n, hn⟩ := h x hx
    exact hn (show mk z ∈ B (mk x) n from hxz ▸ hr _ _)
  have hopen : IsOpen (mk '' U) := by
    refine (ho _).mpr ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := h x hx
    refine ⟨n, fun y hy ↦ ?_⟩
    obtain ⟨z, rfl⟩ := surjective_mk y
    exact mem_image_of_mem _ (hn hy)
  exact hsat ▸ hopen.preimage continuous_mk

end KolmogorovQuotient

end TopologyByExample
