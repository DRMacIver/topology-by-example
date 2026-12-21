/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactGDeltaBounds
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Criteria for KC spaces to be strongly KC

A KC space is strongly KC whenever every countably compact subset is compact, or whenever
closedness can be tested on compact subsets where countably compact subsets are compact.
We establish four ZFC criteria:
- meta-Lindelöf KC spaces with $G_\delta$ points are strongly KC;
- submetacompact KC spaces with $G_\delta$ points are strongly KC;
- compactly coherent ($k_1$) KC spaces with $G_\delta$ points are strongly KC;
- KC spaces with a $\sigma$-locally finite network are strongly KC.

For the first two, a maximal open family without a finite subcover of a countably compact
subset cannot cover the whole space (by Aquaro's finite-stars argument on stage-countable
refinements) and cannot omit a point (because each singleton is $G_\delta$).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.StronglyKCCriteria

universe u

variable {X : Type u} [TopologicalSpace X]

private def Avoids (A : Set X) (M : Set (Set X)) : Prop :=
  (∀ U ∈ M, IsOpen U) ∧ ∀ F ⊆ M, F.Finite → ¬ A ⊆ ⋃₀ F

private theorem extend_cover {A : Set X} (h : ¬ IsCompact A) :
    ∃ M, Maximal (Avoids A) M ∧ A ⊆ ⋃₀ M := by
  classical
  rw [isCompact_iff_finite_subcover] at h
  push Not at h
  obtain ⟨ι, U, ho, hc, hn⟩ := h
  have hr : Avoids A (range U) := by
    refine ⟨forall_mem_range.mpr ho, fun F hf hfin hcov ↦ ?_⟩
    have := hfin.fintype
    choose g hg using fun V : F ↦ hf V.property
    refine hn (Finset.univ.image g) (fun x hx ↦ ?_)
    obtain ⟨V, hv, hxv⟩ := mem_sUnion.mp (hcov hx)
    exact mem_iUnion₂.mpr ⟨g ⟨V, hv⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _),
      (hg ⟨V, hv⟩).symm ▸ hxv⟩
  obtain ⟨M, hm, hmax⟩ := zorn_subset_nonempty {M | Avoids A M} (fun c hc hch hn ↦ by
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ ht ↦ subset_sUnion_of_mem ht⟩
    · rintro U ⟨T, ht, hu⟩
      exact (hc ht).1 U hu
    intro F hf hfin
    obtain ⟨T, ht, hs⟩ :=
      hch.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hn hfin hf
    exact (hc ht).2 F hs hfin) _ hr
  exact ⟨M, hmax, hc.trans (by rw [← sUnion_range]; exact sUnion_mono hm)⟩

private theorem finite_supplement {A : Set X} {M : Set (Set X)} (hm : Maximal (Avoids A) M)
    {V : Set X} (ho : IsOpen V) (hv : V ∉ M) :
    ∃ F ⊆ M, F.Finite ∧ A ⊆ V ∪ ⋃₀ F := by
  by_contra! hn
  suffices Avoids A (insert V M) from hv (hm.2 this (subset_insert _ _) (mem_insert _ _))
  constructor
  · rintro _ (rfl | h)
    · exact ho
    exact hm.1.1 _ h
  intro F hf hfin hc
  have hs : F \ {V} ⊆ M := fun U hu ↦ (mem_insert_iff.mp (hf hu.1)).resolve_left hu.2
  refine hn _ hs hfin.sdiff (fun x hx ↦ ?_)
  obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp (hc hx)
  by_cases he : U = V
  · exact Or.inl (he ▸ hxu)
  exact Or.inr ⟨U, ⟨hu, he⟩, hxu⟩

private theorem finite_stars {s : Set X} (hs : IsCountablyCompact s) {d : Set X}
    (hd : d ⊆ s) {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ) :
    ∃ F : Finset X, (∀ x ∈ F, x ∈ d) ∧ ∀ y ∈ d, ∃ x ∈ F, ∃ v ∈ V, x ∈ v ∧ y ∈ v := by
  classical
  by_contra! h
  let T := {F : Finset X // ∀ x ∈ F, x ∈ d}
  choose x hx he using fun F : T ↦ h F.val F.property
  let F : ℕ → T := Nat.rec ⟨∅, by simp⟩ (fun _ t ↦
    ⟨insert (x t) t.val, by
      intro y hy
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact hx _
      · exact t.property y hy⟩)
  have hstep (n : ℕ) : (F (n + 1)).val = insert (x (F n)) (F n).val := rfl
  have hmono : Monotone fun n ↦ (F n).val := monotone_nat_of_le_succ fun n ↦ by
    simp only [hstep]
    exact Finset.subset_insert _ _
  have honce (m n : ℕ) (hmn : m < n) (v) (hv : v ∈ V) (hm : x (F m) ∈ v) :
      x (F n) ∉ v := by
    apply he (F n) _ _ v hv hm
    apply hmono (Nat.succ_le_of_lt hmn)
    change x (F m) ∈ (F (m + 1)).val
    rw [hstep]
    exact Finset.mem_insert_self _ _
  obtain ⟨a, _, ha⟩ := hs.seq_clusterPt (fun n ↦ x (F n))
    (Eventually.of_forall fun _ ↦ hd (hx _))
  obtain ⟨v, hv, hav⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ a)
  have hf := ha.frequently ((ho v hv).mem_nhds hav)
  rw [Nat.frequently_atTop_iff_infinite] at hf
  apply hf
  apply Set.Subsingleton.finite
  intro m hm n hn
  exact le_antisymm (le_of_not_gt fun h ↦ honce n m h v hv hn hm)
    (le_of_not_gt fun h ↦ honce m n h v hv hm hn)

private theorem exists_finite_subcover_of_stages {s : Set X} (hs : IsCountablyCompact s)
    (h : CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable)
    {M : Set (Set X)} (ho : ∀ U ∈ M, IsOpen U) (hc : ⋃₀ M = univ) :
    ∃ F ⊆ M, F.Finite ∧ s ⊆ ⋃₀ F := by
  classical
  obtain ⟨V, hv, hp⟩ := h.refineCover M ho hc
  let D (n : ℕ) := {x ∈ s | {v ∈ V n | x ∈ v}.Countable}
  choose F hF hstars using fun n ↦ finite_stars hs (d := D n) (fun _ hx ↦ hx.1)
    (hv n).isOpen (hv n).cover
  let B := ⋃ n, ⋃ x ∈ F n, {v ∈ V n | x ∈ v}
  have hb : B.Countable := countable_iUnion fun n ↦
    (F n).countable_toSet.biUnion fun x hx ↦ (hF n x hx).2
  have hsub : ∀ v ∈ B, ∃ U ∈ M, v ⊆ U := by
    intro v hm
    obtain ⟨n, hn⟩ := mem_iUnion.mp hm
    obtain ⟨x, _, hv', _⟩ := mem_iUnion₂.mp hn
    exact (hv n).refines v hv'
  choose g hgM hgsub using fun v : B ↦ hsub v v.property
  have := hb.to_subtype
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover (U := g) (fun v ↦ ho _ (hgM v)) (by
    intro y hy
    obtain ⟨n, hn⟩ := hp y
    obtain ⟨x, hx, v, hv', hxv, hyv⟩ := hstars n y ⟨hy, hn⟩
    have hm : v ∈ B := mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨x, hx, hv', hxv⟩⟩
    exact mem_iUnion.mpr ⟨⟨v, hm⟩, hgsub ⟨v, hm⟩ hyv⟩)
  refine ⟨g '' (t : Set B), ?_, t.finite_toSet.image g, ?_⟩
  · rintro _ ⟨v, _, rfl⟩
    exact hgM v
  · intro y hy
    obtain ⟨v, hv', hyv⟩ := mem_iUnion₂.mp (ht hy)
    exact mem_sUnion.mpr ⟨g v, mem_image_of_mem g hv', hyv⟩

private theorem isCompact_of_isCountablyCompact_of_stages {A : Set X}
    (h : CoverRefinable X fun V ↦ ∀ x, ∃ n, {v ∈ V n | x ∈ v}.Countable)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) (ha : IsCountablyCompact A) : IsCompact A := by
  by_contra hnc
  obtain ⟨M, hm, hc⟩ := extend_cover hnc
  have he : ¬ univ ⊆ ⋃₀ M := by
    intro hcov
    obtain ⟨F, hFM, hfin, hAF⟩ :=
      exists_finite_subcover_of_stages ha h hm.1.1 (univ_subset_iff.mp hcov)
    exact hm.1.2 F hFM hfin hAF
  obtain ⟨x, _, hx⟩ := not_subset.mp he
  obtain ⟨U, hu, hu'⟩ := (hg x).eq_iInter_nat
  have hxU : x ∈ ⋂ n, U n := hu' ▸ mem_singleton x
  choose F hf hfin hcov using fun n ↦ finite_supplement hm (hu n)
    (fun hM ↦ hx (mem_sUnion_of_mem (mem_iInter.mp hxU n) hM))
  have hsub : A ⊆ ⋃ n, ⋃₀ F n := by
    intro y hy
    have hne : y ∉ ⋂ n, U n := by
      rw [← hu']
      exact fun heq ↦ hx (hc (mem_singleton_iff.mp heq ▸ hy))
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hne)
    exact mem_iUnion.mpr ⟨n, (hcov n hy).resolve_left hn⟩
  obtain ⟨t, ht⟩ := ha.elim_finite_subcover
    (fun n ↦ isOpen_sUnion (fun V hv ↦ hm.1.1 V (hf n hv))) hsub
  refine hm.1.2 (⋃ n ∈ t, F n) (iUnion₂_subset fun n _ ↦ hf n)
    (t.finite_toSet.biUnion fun n _ ↦ hfin n) (fun y hy ↦ ?_)
  obtain ⟨n, hn, V, hv, hyv⟩ := mem_iUnion₂.mp (ht hy)
  exact ⟨V, mem_iUnion₂.mpr ⟨n, hn, hv⟩, hyv⟩

/-- In a meta-Lindelöf space with $G_\delta$ points, every countably compact subset is
compact. -/
theorem isCompact_of_isCountablyCompact_metaLindelof_gdelta [h : MetaLindelofSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) {A : Set X} (ha : IsCountablyCompact A) :
    IsCompact A := by
  refine isCompact_of_isCountablyCompact_of_stages ?_ hg ha
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  exact ⟨V, hv, fun x ↦ ⟨0, hp x⟩⟩

/-- In a submetacompact space with $G_\delta$ points, every countably compact subset is
compact. -/
theorem isCompact_of_isCountablyCompact_submetacompact_gdelta [h : SubmetacompactSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) {A : Set X} (ha : IsCountablyCompact A) :
    IsCompact A := by
  refine isCompact_of_isCountablyCompact_of_stages ?_ hg ha
  constructor
  intro U ho hu
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hu
  refine ⟨V, hv, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hp x
  exact ⟨n, hn.countable⟩

/-- Every meta-Lindelöf KC space with $G_\delta$ points is strongly KC. -/
theorem stronglyKC_of_metaLindelof_gdelta_kc [MetaLindelofSpace X] [KCSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : StronglyKCSpace X :=
  ⟨fun A ha ↦ KCSpace.isClosed_of_isCompact A
    (isCompact_of_isCountablyCompact_metaLindelof_gdelta hg ha)⟩

/-- Every submetacompact KC space with $G_\delta$ points is strongly KC. -/
theorem stronglyKC_of_submetacompact_gdelta_kc [SubmetacompactSpace X] [KCSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : StronglyKCSpace X :=
  ⟨fun A ha ↦ KCSpace.isClosed_of_isCompact A
    (isCompact_of_isCountablyCompact_submetacompact_gdelta hg ha)⟩

/-- Every compactly coherent ($k_1$) KC space with $G_\delta$ points is strongly KC. -/
theorem stronglyKC_of_k1_gdelta_kc [CompactlyCoherentSpace X] [KCSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) : StronglyKCSpace X := by
  refine ⟨fun A hA ↦ (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hK ↦ ?_⟩
  have hKc : IsClosed K := KCSpace.isClosed_of_isCompact K hK
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have hAK_cc : IsCountablyCompact (A ∩ K) := by
    have hcl : IsClosed ((Subtype.val : A → X) ⁻¹' K) := hKc.preimage continuous_subtypeVal
    have : CountablyCompactSpace A := isCountablyCompact_iff_countablyCompactSpace.mp hA
    have hsub : IsCountablyCompact ((Subtype.val : A → X) ⁻¹' K) := hcl.isCountablyCompact
    have himg := hsub.image continuous_subtypeVal
    rwa [Subtype.image_preimage_coe] at himg
  have hpre_cc : IsCountablyCompact ((Subtype.val : K → X) ⁻¹' A) := by
    rwa [Subtype.isCountablyCompact_iff, Subtype.image_preimage_coe, inter_comm]
  have hgk : ∀ x : K, IsGδ ({x} : Set K) := fun x ↦ by
    have he : (Subtype.val : K → X) ⁻¹' {x.val} = {x} := by
      ext y; exact Subtype.val_injective.eq_iff
    rw [← he]
    exact (hg x.val).preimage continuous_subtypeVal
  have hpre_c : IsCompact ((Subtype.val : K → X) ⁻¹' A) :=
    CompactGDelta.compact_of_countablyCompact hgk hpre_cc
  have hAK_c : IsCompact (A ∩ K) := by
    simpa only [Subtype.image_preimage_coe, inter_comm] using hpre_c.image continuous_subtypeVal
  have hAK_cl : IsClosed (A ∩ K) := KCSpace.isClosed_of_isCompact (A ∩ K) hAK_c
  simpa only [preimage_inter, Subtype.coe_preimage_self, inter_univ] using
    hAK_cl.preimage (continuous_subtypeVal : Continuous (Subtype.val : K → X))

/-- In a countably compact space, a locally finite family of nonempty sets is finite. -/
private theorem finite_nonempty_of_locallyFinite {Y : Type*} [TopologicalSpace Y]
    [CountablyCompactSpace Y] {ι : Type*} {f : ι → Set Y} (hf : LocallyFinite f) :
    {i : ι | (f i).Nonempty}.Finite := by
  by_contra hinf
  have hinf' : {i : ι | (f i).Nonempty}.Infinite := hinf
  let e : ℕ ↪ {i : ι | (f i).Nonempty} := hinf'.natEmbedding
  choose x hx using fun n ↦ (e n).property
  obtain ⟨y, _, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x
    (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨U, hU, hfin⟩ := hf y
  have hfreq := hy.frequently hU
  rw [Nat.frequently_atTop_iff_infinite] at hfreq
  have hsub : {n : ℕ | x n ∈ U} ⊆ (fun n ↦ (e n).val) ⁻¹' {i : ι | (f i ∩ U).Nonempty} :=
    fun n hn ↦ ⟨x n, hx n, hn⟩
  have hinj : Function.Injective (fun n ↦ (e n).val) := Subtype.val_injective.comp e.injective
  exact hfreq ((hfin.preimage hinj.injOn).subset hsub)

/-- Every countably compact space with a $\sigma$-locally finite network is compact. -/
theorem compactSpace_of_countablyCompact_sigmaLocallyFiniteNetwork
    [CountablyCompactSpace X] [SigmaLocallyFiniteNetwork X] : CompactSpace X := by
  classical
  obtain ⟨B, hnet, hlf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let B' (n : ℕ) : Set (Set X) := {s ∈ B n | s.Nonempty}
  have hfin (n : ℕ) : (B' n).Finite := by
    have h := finite_nonempty_of_locallyFinite (hlf n)
    have himg : B' n = Subtype.val '' {b : B n | (b : Set X).Nonempty} := by
      ext s
      simp only [B', mem_ofPred_eq, mem_image, Subtype.exists]
      exact ⟨fun ⟨h1, h2⟩ ↦ ⟨s, h1, h2, rfl⟩, fun ⟨_, h1, h2, h3⟩ ↦ h3 ▸ ⟨h1, h2⟩⟩
    rw [himg]
    exact h.image _
  let N : Set (Set X) := ⋃ n, B' n
  have hNc : N.Countable := countable_iUnion fun n ↦ (hfin n).countable
  refine isCompact_univ_iff.mp (isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_)
  let M : Set (Set X) := {s ∈ N | ∃ i : ι, s ⊆ U i}
  have hMc : M.Countable := hNc.mono fun _ h ↦ h.1
  choose idx hidx using fun s : M ↦ s.property.2
  have := hMc.to_subtype
  obtain ⟨t, ht⟩ := CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover
    (U := fun s : M ↦ U (idx s)) (fun s ↦ hUo (idx s)) (fun x _ ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov (mem_univ x))
      obtain ⟨s, hs, hxs, hsU⟩ := hnet x (U i) (hUo i) hi
      obtain ⟨n, hn⟩ := mem_iUnion.mp hs
      have hsM : s ∈ M := ⟨mem_iUnion.mpr ⟨n, hn, x, hxs⟩, i, hsU⟩
      exact mem_iUnion.mpr ⟨⟨s, hsM⟩, hidx ⟨s, hsM⟩ hxs⟩)
  refine ⟨t.image idx, fun x hx ↦ ?_⟩
  obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.mp (ht hx)
  exact mem_iUnion₂.mpr ⟨idx s, Finset.mem_image_of_mem idx hs, hxs⟩

/-- Every KC space with a $\sigma$-locally finite network is strongly KC. -/
theorem stronglyKC_of_sigmaLocallyFiniteNetwork_kc [SigmaLocallyFiniteNetwork X] [KCSpace X] :
    StronglyKCSpace X := by
  refine ⟨fun A hA ↦ ?_⟩
  have : CountablyCompactSpace A := isCountablyCompact_iff_countablyCompactSpace.mp hA
  have : SigmaLocallyFiniteNetwork A :=
    SigmaLocallyFiniteNetwork.of_isInducing IsInducing.subtypeVal
  have : CompactSpace A := compactSpace_of_countablyCompact_sigmaLocallyFiniteNetwork
  exact KCSpace.isClosed_of_isCompact A (isCompact_iff_compactSpace.mpr this)

end TopologyByExample.StronglyKCCriteria
