/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactLeaves
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.RetractGames
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace

/-!
# Compact generation and extensions by isolated points

Compactly coherent spaces and compactly generated spaces pass to retracts. Conversely, let `X` be a
`T₁` space and let `Y` be obtained from `X` by adding isolated points, with a retraction `p : Y → X`
such that every open set containing a point `x` of `X` contains the preimage under `p` of a
neighbourhood of `x` up to finitely many points. If `X` is compactly coherent or compactly
generated, then so is `Y`. A space obtained from a well-filtered closed subspace by adding isolated
points is well-filtered.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {i : X → Y} {p : Y → X}

/-- A retract of a compactly coherent space is compactly coherent. -/
theorem compactlyCoherentSpace_of_retract [CompactlyCoherentSpace Y] (hi : Continuous i)
    (hp : Continuous p) (hpi : Function.LeftInverse p i) : CompactlyCoherentSpace X := by
  refine .of_isOpen fun A hA ↦ ?_
  have : IsOpen (p ⁻¹' A) := CompactlyCoherentSpace.isOpen_iff.mpr fun K hK ↦
    (hA _ (hK.image hp)).preimage (f := fun y : K ↦ (⟨p y, mem_image_of_mem p y.property⟩ : p '' K))
      (by fun_prop)
  simpa only [← preimage_comp, hpi.comp_eq_id, preimage_id] using this.preimage hi

/-- A retract of a compactly generated space is compactly generated. -/
theorem compactlyGeneratedSpace_of_retract [CompactlyGeneratedSpace Y] (hi : Continuous i)
    (hp : Continuous p) (hpi : Function.LeftInverse p i) : CompactlyGeneratedSpace X :=
  compactlyGeneratedSpace_of_coinduced hp (IsQuotientMap.of_inverse hi hp hpi).eq_coinduced

/-- Preimages of compact sets are compact if every open set containing `i x` contains the preimage
of a neighbourhood of `x` up to finitely many points. -/
theorem isCompact_preimage_of_finite
    (hf : ∀ V : Set Y, IsOpen V → ∀ x, i x ∈ V →
      ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (p ⁻¹' W \ V).Finite)
    {K : Set X} (hK : IsCompact K) (hiK : ∀ x ∈ K, i x ∈ p ⁻¹' K) : IsCompact (p ⁻¹' K) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hc ↦ ?_
  have h (x : K) : ∃ j, ∃ W : Set X, IsOpen W ∧ x.val ∈ W ∧ (p ⁻¹' W \ U j).Finite := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hc (hiK x x.property))
    exact ⟨j, hf _ (ho j) x hj⟩
  choose j W hW hxW hfin using h
  obtain ⟨t, hcov⟩ := hK.elim_finite_subcover W hW
    fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxW ⟨x, hx⟩⟩
  have hR : (⋃ x ∈ t, p ⁻¹' W x \ U (j x)).Finite := t.finite_toSet.biUnion fun x _ ↦ hfin x
  obtain ⟨s, hs⟩ := (hR.inter_of_left (p ⁻¹' K)).isCompact.elim_finite_subcover U ho
    (inter_subset_right.trans hc)
  refine ⟨t.image j ∪ s, fun y hy ↦ ?_⟩
  obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (hcov hy)
  by_cases hu : y ∈ U (j x)
  · exact mem_iUnion₂.mpr ⟨j x, Finset.mem_union_left _ (Finset.mem_image_of_mem j hx), hu⟩
  · obtain ⟨l, hl, hm⟩ := mem_iUnion₂.mp (hs ⟨mem_iUnion₂.mpr ⟨x, hx, hyx, hu⟩, hy⟩)
    exact mem_iUnion₂.mpr ⟨l, Finset.mem_union_right _ hl, hm⟩

/-- A set is open if its trace on `X` is open and the points missing over the trace are finite in
number over each point and lie over a closed discrete subset of the trace. -/
private theorem isOpen_of_missing (hp : Continuous p)
    (ho : ∀ y, y ≠ i (p y) → IsOpen ({y} : Set Y)) {A : Set Y}
    (hd : ∀ C ⊆ p '' {y | i (p y) ∈ A ∧ y ∉ A}, IsOpen (i ⁻¹' A \ C))
    (hfin : ∀ x, i x ∈ A → {y | p y = x ∧ y ∉ A}.Finite)
    (hc : ∀ x, i x ∈ A → ∀ F : Set Y, F.Finite → i x ∉ F → ∃ O, IsOpen O ∧ i x ∈ O ∧ Disjoint O F) :
    IsOpen A := by
  refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
  by_cases hyi : y = i (p y)
  · set x := p y
    have hx : i x ∈ A := hyi ▸ hy
    obtain ⟨O, hO, hxO, hOF⟩ := hc x hx _ (hfin x hx) fun h ↦ h.2 hx
    refine ⟨p ⁻¹' (i ⁻¹' A \ (p '' {y | i (p y) ∈ A ∧ y ∉ A} \ {x})) ∩ O, fun z ⟨hz, hzO⟩ ↦ ?_,
      ((hd _ sdiff_subset).preimage hp).inter hO, ⟨⟨hx, fun h ↦ h.2 rfl⟩, hyi ▸ hxO⟩⟩
    by_contra hzA
    by_cases hzx : p z = x
    · exact disjoint_left.mp hOF hzO ⟨hzx, hzA⟩
    · exact hz.2 ⟨mem_image_of_mem p ⟨hz.1, hzA⟩, hzx⟩
  · exact ⟨{y}, singleton_subset_iff.mpr hy, ho y hyi, rfl⟩

/-- If `X` is a closed subspace of `Y` with isolated complement and `X` is well-filtered, then so is
`Y`. -/
theorem wellFilteredSpace_of_isolated [WellFilteredSpace X] (hi : IsClosedEmbedding i)
    (ho : ∀ y ∉ range i, IsOpen ({y} : Set Y)) : WellFilteredSpace Y where
  exists_subset_of_sInter_subset 𝒦 hne hd hK U hU hs := by
    -- pass to the traces on `X`
    obtain ⟨_, ⟨K, hKm, rfl⟩, hKU⟩ := WellFilteredSpace.exists_subset_of_sInter_subset
      (preimage i '' 𝒦) (hne.image _) (by
        rintro _ ⟨A, hA, rfl⟩ _ ⟨B, hB, rfl⟩
        obtain ⟨C, hC, hCA, hCB⟩ := hd A hA B hB
        exact ⟨_, mem_image_of_mem _ hC, preimage_mono hCA, preimage_mono hCB⟩) (by
        rintro _ ⟨A, hA, rfl⟩
        refine ⟨hi.isCompact_preimage (hK A hA).1, isSaturated_iff_forall_specLE.mpr
          fun x hx z hz ↦ isSaturated_iff_forall_specLE.mp (hK A hA).2 _ hx _ ?_⟩
        exact specLE_iff_forall_isOpen.mpr fun V hV ↦
          specLE_iff_forall_isOpen.mp hz _ (hV.preimage hi.continuous)) (i ⁻¹' U)
      (hU.preimage hi.continuous) (fun x hx ↦ hs fun A hA ↦ hx _ (mem_image_of_mem _ hA))
    -- the rest of a member of the family is finite
    have hfin : (K \ U).Finite := by
      obtain ⟨t, htK, ht, hcov⟩ := ((hK K hKm).1.diff hU).elim_finite_subcover_image
        (b := K \ U) (c := fun y ↦ ({y} : Set Y)) (fun y hy ↦ ho y (by
          rintro ⟨x, rfl⟩
          exact hy.2 (hKU hy.1))) fun y hy ↦ mem_iUnion₂.mpr ⟨y, hy, rfl⟩
      exact ht.subset (by simpa using hcov)
    have key : ∀ F : Set Y, F.Finite → Disjoint F U → ∃ L ∈ 𝒦, L ⊆ K ∧ Disjoint L F := by
      intro F hF
      induction F, hF using Set.Finite.induction_on with
      | empty => exact fun _ ↦ ⟨K, hKm, Subset.rfl, disjoint_empty _⟩
      | insert _ _ ih =>
        rename_i a F _ _
        intro h
        obtain ⟨L, hL, hLK, hLF⟩ := ih (h.mono_left (subset_insert _ _))
        obtain ⟨A, hA, haA⟩ : ∃ A ∈ 𝒦, a ∉ A := by
          by_contra! hc
          exact disjoint_left.mp h (mem_insert _ _) (hs hc)
        obtain ⟨M, hM, hML, hMA⟩ := hd L hL A hA
        refine ⟨M, hM, hML.trans hLK, disjoint_insert_right.mpr ⟨fun hm ↦ haA (hMA hm),
          hLF.mono_left hML⟩⟩
    obtain ⟨L, hL, hLK, hLF⟩ := key _ hfin disjoint_sdiff_left
    refine ⟨L, hL, fun y hy ↦ ?_⟩
    by_contra h
    exact disjoint_left.mp hLF hy ⟨hLK hy, h⟩

variable [T1Space X]

private theorem avoid_finite (hp : Continuous p) (hpi : Function.LeftInverse p i)
    (ho : ∀ y, y ≠ i (p y) → IsClosed ({y} : Set Y)) (x : X) (F : Set Y) (hF : F.Finite)
    (hx : i x ∉ F) : ∃ O, IsOpen O ∧ i x ∈ O ∧ Disjoint O F := by
  classical
  refine ⟨⋂ y ∈ F, if y = i (p y) then p ⁻¹' {p y}ᶜ else {y}ᶜ, hF.isOpen_biInter fun y _ ↦ ?_,
    mem_iInter₂.mpr fun y hy ↦ ?_, disjoint_right.mpr fun y hy h ↦ ?_⟩
  · split_ifs with h
    · exact isOpen_compl_singleton.preimage hp
    · exact (ho y h).isOpen_compl
  · split_ifs with h
    · rintro he
      rw [mem_singleton_iff, hpi x] at he
      exact hx (by rw [he, ← h]; exact hy)
    · rintro rfl
      exact hx hy
  · have := mem_iInter₂.mp h y hy
    split_ifs at this <;> exact this rfl

/-- If `X` is `T₁` and compactly coherent, then so is an extension of `X` by clopen points in which
every neighbourhood of `x` contains the preimage of a neighbourhood of `x` up to finitely many
points. -/
theorem compactlyCoherentSpace_of_isolated [CompactlyCoherentSpace X] (hi : Continuous i)
    (hp : Continuous p) (hpi : Function.LeftInverse p i)
    (ho : ∀ y, y ≠ i (p y) → IsClopen ({y} : Set Y))
    (hf : ∀ V : Set Y, IsOpen V → ∀ x, i x ∈ V →
      ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (p ⁻¹' W \ V).Finite) : CompactlyCoherentSpace Y := by
  refine .of_isOpen fun A hA ↦ ?_
  -- on a compact set, the points missing near `x` are finite in number
  have key (K : Set X) (hK : IsCompact K) (x) (hxK : x ∈ K) (hx : i x ∈ A) : ∃ W : Set X,
      IsOpen W ∧ x ∈ W ∧ ((p ⁻¹' W ∩ p ⁻¹' K) \ A).Finite ∧ ∀ z ∈ W ∩ K, i z ∈ A := by
    have hc := isCompact_preimage_of_finite hf hK fun x hx ↦
      show p (i x) ∈ K from (hpi x).symm ▸ hx
    obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp (hA _ hc)
    have hiff (y) (hy : p y ∈ K) : y ∈ O ↔ y ∈ A := Set.ext_iff.mp he ⟨y, hy⟩
    obtain ⟨W, hW, hxW, hfin⟩ := hf O hO x ((hiff _ ((hpi x).symm ▸ hxK)).mpr hx)
    refine ⟨W ∩ i ⁻¹' O, hW.inter (hO.preimage hi),
      ⟨hxW, (hiff _ ((hpi x).symm ▸ hxK)).mpr hx⟩, hfin.subset fun y hy ↦
      ⟨hy.1.1.1, fun h ↦ hy.2 ((hiff y hy.1.2).mp h)⟩, fun z hz ↦
      (hiff _ ((hpi z).symm ▸ hz.2)).mp hz.1.2⟩
  refine isOpen_of_missing hp (fun y hy ↦ (ho y hy).isOpen) (fun C hC ↦ ?_) (fun x hx ↦ ?_)
    fun x _ F hF hxF ↦ avoid_finite hp hpi (fun y hy ↦ (ho y hy).isClosed) x F hF hxF
  · refine CompactlyCoherentSpace.isOpen_iff.mpr fun K hK ↦ isOpen_iff_mem_nhds.mpr ?_
    rintro ⟨x, hxK⟩ ⟨hx, hxC⟩
    obtain ⟨W, hW, hxW, hfin, hWA⟩ := key K hK x hxK hx
    have hD : (p '' ((p ⁻¹' W ∩ p ⁻¹' K) \ A) \ {x}).Finite := (hfin.image p).sdiff
    refine mem_of_superset (((hW.sdiff hD.isClosed).preimage continuous_subtypeVal).mem_nhds
      ⟨hxW, fun h ↦ h.2 rfl⟩) ?_
    rintro ⟨z, hzK⟩ ⟨hzW, hzD⟩
    refine ⟨hWA z ⟨hzW, hzK⟩, fun hzC ↦ hzD ⟨?_, fun h ↦ hxC (mem_singleton_iff.mp h ▸ hzC)⟩⟩
    obtain ⟨y, hy, rfl⟩ := hC hzC
    exact ⟨y, ⟨⟨hzW, hzK⟩, hy.2⟩, rfl⟩
  · obtain ⟨W, -, hxW, hfin, -⟩ := key {x} isCompact_singleton x rfl hx
    exact hfin.subset fun y ⟨hy, hyA⟩ ↦ ⟨⟨by rwa [mem_preimage, hy], hy⟩, hyA⟩

/-- If `X` is `T₁` and compactly generated, then so is an extension of `X` by clopen points in which
every neighbourhood of `x` contains the preimage of a neighbourhood of `x` up to finitely many
points. -/
theorem compactlyGeneratedSpace_of_isolated [CompactlyGeneratedSpace X] (hi : Continuous i)
    (hp : Continuous p) (hpi : Function.LeftInverse p i)
    (ho : ∀ y, y ≠ i (p y) → IsClopen ({y} : Set Y))
    (hf : ∀ V : Set Y, IsOpen V → ∀ x, i x ∈ V →
      ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (p ⁻¹' W \ V).Finite) : CompactlyGeneratedSpace Y := by
  refine compactlyGeneratedSpace_of_isOpen fun A hA ↦ ?_
  have hopen : IsOpen (i ⁻¹' A) := CompactlyGeneratedSpace.isOpen' fun K _ _ _ g hg ↦ by
    exact hA K _ (hi.comp hg)
  -- over a compact subset of the trace, only finitely many points are missing
  have key (S : Type u) [TopologicalSpace S] [CompactSpace S] [T2Space S] (g : S → X)
      (hg : Continuous g) (D : Set S) (hDc : IsClosed D) (hD : ∀ s ∈ D, i (g s) ∈ A) :
      {y | p y ∈ g '' D ∧ y ∉ A}.Finite := by
    by_contra hinf
    let e := (show Set.Infinite _ from hinf).natEmbedding
    choose t htD ht using fun n ↦ (e n).property.1
    have heA (n) : (e n : Y) ∉ A := (e n).property.2
    let T : Set (FiniteLeafExtension S) := {z | ∀ q, z = .leaf q → t q.2 = q.1}
    have hT : IsClosed T := by
      have : Tᶜ = ⋃ q : {q : S × ℕ // t q.2 ≠ q.1}, {FiniteLeafExtension.leaf q.val} := by
        ext z
        simp only [T, mem_compl_iff, mem_ofPred_eq, not_forall, mem_iUnion, mem_singleton_iff,
          Subtype.exists, exists_prop]
        exact ⟨fun ⟨q, h1, h2⟩ ↦ ⟨q, h2, h1⟩, fun ⟨q, h1, h2⟩ ↦ ⟨q, h2, h1⟩⟩
      exact isOpen_compl_iff.mp (this ▸ isOpen_iUnion fun q ↦
        (FiniteLeafExtension.clopen_leaf q.val).isOpen)
    have : CompactSpace (FiniteLeafExtension S) :=
      FiniteLeafExtension.compact_iff.mpr inferInstance
    have : T2Space (FiniteLeafExtension S) := inferInstance
    have : CompactSpace T := isCompact_iff_compactSpace.mp hT.isCompact
    let φ : FiniteLeafExtension S → Y
      | .base s => i (g s)
      | .leaf q => e q.2
    have hφ : Continuous fun z : T ↦ φ z := by
      refine continuous_iff_continuousAt.mpr ?_
      rintro ⟨s | q, hz⟩
      · refine tendsto_nhds.mpr fun O hO hs ↦ ?_
        obtain ⟨W, hW, hsW, hfin⟩ := hf O hO (g s) hs
        have hN : {n | (e n : Y) ∈ p ⁻¹' W \ O}.Finite :=
          hfin.preimage fun a _ b _ h ↦ e.injective (Subtype.ext h)
        have hb := (FiniteLeafExtension.open_basic ((hW.inter (hO.preimage hi)).preimage hg)
          (hN.image fun n ↦ (t n, n))).preimage (continuous_subtypeVal (p := (· ∈ T)))
        refine mem_of_superset (hb.mem_nhds (FiniteLeafExtension.base_mem.mpr ⟨hsW, hs⟩)) ?_
        rintro ⟨r | ⟨r, n⟩, hr⟩ hm
        · exact (FiniteLeafExtension.base_mem.mp hm).2
        · obtain ⟨⟨h1, -⟩, h2⟩ := FiniteLeafExtension.leaf_mem.mp hm
          have hrn : t n = r := hr _ rfl
          subst hrn
          by_contra hO
          refine h2 ⟨n, ⟨?_, hO⟩, rfl⟩
          change p (e n) ∈ W
          rw [← ht n]
          exact h1
      · have : IsOpen ({⟨.leaf q, hz⟩} : Set T) := by
          have hq := (FiniteLeafExtension.clopen_leaf q).isOpen.preimage
            (continuous_subtypeVal (p := (· ∈ T)))
          convert hq using 1
          ext w
          simp [Subtype.ext_iff]
        rw [ContinuousAt, isOpen_singleton_iff_nhds_eq_pure _ |>.mp this]
        exact tendsto_pure_left.mpr fun s hs ↦ mem_of_mem_nhds hs
    have hop := hA T _ hφ
    -- the added points accumulate at a point of `D`
    obtain ⟨s, hsD, hs⟩ := hDc.isCompact.exists_mapClusterPt_of_frequently
      (l := atTop) (f := t) (Eventually.of_forall htD).frequently
    obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp hop
    have hsT : FiniteLeafExtension.base s ∈ T := fun q h ↦ by cases h
    have hsO : FiniteLeafExtension.base s ∈ O := (Set.ext_iff.mp he ⟨_, hsT⟩).mpr (hD s hsD)
    obtain ⟨S', F, hS', hsS', hF, hsub⟩ := hO s hsO
    have h1 := (hF.image Prod.snd).eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at h1
    obtain ⟨n, hn, hnF⟩ := ((hs.frequently (hS'.mem_nhds hsS')).and_eventually h1).exists
    have hnT : FiniteLeafExtension.leaf (t n, n) ∈ T := by
      intro q h
      cases h
      rfl
    exact heA n ((Set.ext_iff.mp he ⟨_, hnT⟩).mp (hsub (FiniteLeafExtension.leaf_mem.mpr
      ⟨hn, fun h ↦ hnF (mem_image_of_mem _ h)⟩)))
  refine isOpen_of_missing hp (fun y hy ↦ (ho y hy).isOpen) (fun C hC ↦ ?_) (fun x hx ↦ ?_)
    fun x _ F hF hxF ↦ avoid_finite hp hpi (fun y hy ↦ (ho y hy).isClosed) x F hF hxF
  · refine CompactlyGeneratedSpace.isOpen' fun S _ _ _ g hg ↦ isOpen_iff_mem_nhds.mpr ?_
    rintro s ⟨hs, hsC⟩
    obtain ⟨D, hD, hDA, hDc⟩ := local_compact_nhds
      ((hopen.preimage hg).mem_nhds (show s ∈ g ⁻¹' (i ⁻¹' A) from hs))
    have hfin := (key S g hg D hDc.isClosed fun z hz ↦ hDA hz).image p
    have hE : (C ∩ g '' D).Finite := hfin.subset fun z ⟨hz, hzD⟩ ↦ by
      obtain ⟨y, hy, rfl⟩ := hC hz
      exact ⟨y, ⟨hzD, hy.2⟩, rfl⟩
    refine mem_of_superset (inter_mem hD ((hE.isClosed.isOpen_compl.preimage
      hg).mem_nhds fun h ↦ hsC h.1)) fun z hz ↦ ⟨hDA hz.1, fun h ↦ hz.2
        ⟨h, mem_image_of_mem _ hz.1⟩⟩
  · exact (key PUnit (fun _ ↦ x) continuous_const univ isClosed_univ fun _ _ ↦ hx).subset
      fun y ⟨hy, hyA⟩ ↦ ⟨⟨⟨⟩, trivial, hy.symm⟩, hyA⟩

end TopologyByExample
