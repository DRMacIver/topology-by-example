/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.LindelofCoherentCore
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.CompactTestTightness
import Mathlib.Tactic.TypeStar

/-!
# Sequentiality and tightness from compact Hausdorff tests

A sequentially closed set intersects every compact set in a compact
set if all compact subspaces are hereditarily Lindelöf. This includes
spaces with a σ-locally finite network. The same holds for ω-closed sets
in spaces of countable spread. On a compact Hausdorff test domain,
a failure of closedness therefore persists on a minimal closed part
of the target. Countably many open constraints meeting that minimal
part can be realised simultaneously. This rules out a countable cover
by zero-dimensional layers. Well-filteredness and locally closed
singletons give another way to rule out the same obstruction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactRadialLayers

variable {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]
  {A : Set X} {f : K → X} {t : K}

/-- A sequentially closed set cuts out compact subsets of compact sets. -/
theorem compact_inter [HereditarilyLindelofSpace X] (ha : IsSeqClosed A) {C : Set X}
    (hc : IsCompact C) :
    IsCompact (A ∩ C) := by
  refine (HereditarilyLindelofSpace.isLindelof _).isCompact (IsCountablyCompact.of_seq_clusterPt ?_)
  intro u hu
  obtain ⟨g, hg, hmem⟩ := exists_seq_forall_of_frequently hu.frequently
  obtain ⟨φ, hφ, hlim⟩ := SequenceLimits.converges_at_clusters (u ∘ g)
  obtain ⟨x, hx, hcl⟩ := hc.isCountablyCompact.seq_clusterPt ((u ∘ g) ∘ φ)
    (Eventually.of_forall fun n ↦ (hmem (φ n)).2)
  exact ⟨x, ⟨ha (fun n ↦ (hmem (φ n)).1) (hlim x hcl), hx⟩,
    hcl.of_comp (hg.comp hφ.tendsto_atTop)⟩

/-- The compact intersection and subsequence hypotheses used in the
compact Hausdorff test for closedness. -/
structure StableOnCompact (A : Set X) : Prop where
  /-- Sequences in the set have all their limits in the set. -/
  seq : IsSeqClosed A
  /-- The intersection with each compact set is compact. -/
  compact : ∀ {C : Set X}, IsCompact C → IsCompact (A ∩ C)
  /-- Sequences in the trace on a compact subspace have a subsequence
  with all its cluster points in that trace. -/
  clusters : ∀ {C : Set X}, IsCompact C → ∀ u : ℕ → C, (∀ n, (u n).val ∈ A) →
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ x : C, MapClusterPt x atTop (u ∘ φ) → x.val ∈ A

/-- It is enough to have hereditary Lindelöfness on compact subspaces. -/
theorem stable_of_compact (h : ∀ C : Set X, IsCompact C → HereditarilyLindelofSpace C)
    (ha : IsSeqClosed A) : StableOnCompact A := by
  refine ⟨ha, ?_, ?_⟩
  · intro C hc
    have := h C hc
    have hc' := isCompact_iff_isCompact_univ.mp hc
    have hs : IsSeqClosed ((↑) ⁻¹' A : Set C) := ha.preimage continuous_subtypeVal.seqContinuous
    simpa only [inter_univ, image_preimage_eq_inter_range, Subtype.range_coe] using
      Subtype.isCompact_iff.mp (compact_inter hs hc')
  · intro C hc u hu
    have := h C hc
    obtain ⟨φ, hφ, hlim⟩ := SequenceLimits.converges_at_clusters u
    exact ⟨φ, hφ, fun x hx ↦ ha (fun i ↦ hu (φ i))
      (continuous_subtypeVal.continuousAt.tendsto.comp (hlim x hx))⟩

/-- On a compact subspace a σ-locally finite network restricts to a countable network. -/
theorem stable_network [SigmaLocallyFiniteNetwork X] (ha : IsSeqClosed A) : StableOnCompact A := by
  refine stable_of_compact (fun C hc ↦ ?_) ha
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have : SigmaLocallyFiniteNetwork C := SigmaLocallyFiniteNetwork.of_isInducing
    (f := ((↑) : C → X)) IsInducing.subtypeVal
  have : CountableNetwork C := SigmaLocallyFiniteNetwork.countable_of_lindelof
  exact CountableNetwork.hereditarilyLindelof

/-- The compact intersection and subsequence hypotheses used in the
compact Hausdorff test for closedness. -/
structure Stable (A : Set X) : Prop where
  /-- Sequences in the set have all their limits in the set. -/
  seq : IsSeqClosed A
  /-- The intersection with each compact set is compact. -/
  compact : ∀ {C : Set X}, IsCompact C → IsCompact (A ∩ C)
  /-- Each sequence has a subsequence with all cluster points in the set. -/
  clusters : ∀ u : ℕ → X, (∀ n, u n ∈ A) → ∃ φ : ℕ → ℕ, StrictMono φ ∧
    ∀ x, MapClusterPt x atTop (u ∘ φ) → x ∈ A

/-- Hereditary Lindelöfness gives both conditions for sequentially closed sets. -/
theorem stable_seq [HereditarilyLindelofSpace X] (ha : IsSeqClosed A) : Stable A := by
  refine ⟨ha, fun hc ↦ compact_inter ha hc, fun u hu ↦ ?_⟩
  obtain ⟨φ, hφ, hlim⟩ := SequenceLimits.converges_at_clusters u
  exact ⟨φ, hφ, fun x hx ↦ ha (fun i ↦ hu (φ i)) (hlim x hx)⟩

/-- Countable spread gives the conditions for ω-closed sets. -/
theorem stable_omega [CountableSpread X] (ha : OmegaClosed A) : Stable A := by
  refine ⟨ha.isSeqClosed, fun hc ↦ ha.compact_inter hc, fun u hu ↦
    ⟨id, strictMono_id, fun x hx ↦ ha _ (range_subset_iff.mpr hu) (countable_range u) ?_⟩⟩
  exact isClosed_closure.mem_of_mapClusterPt hx (Eventually.of_forall fun n ↦
    subset_closure (mem_range_self n))

/-- A global cluster condition restricts to every compact subspace. -/
theorem Stable.onCompact (h : Stable A) : StableOnCompact A := by
  refine ⟨h.seq, fun hc ↦ h.compact hc, fun _ u hu ↦ ?_⟩
  obtain ⟨φ, hφ, hlim⟩ := h.clusters (Subtype.val ∘ u) hu
  exact ⟨φ, hφ, fun x hx ↦ hlim x.val (hx.continuousAt_comp continuous_subtypeVal.continuousAt)⟩

section CompactTraces

variable [CompactSpace K]

private def Meets (f : K → X) (t : K) (A D : Set X) : Prop :=
  ∀ N ∈ 𝓝 t, IsClosed N → (A ∩ f '' N ∩ D).Nonempty

private theorem minimal_closed_of_compact_inter (hf : Continuous f)
    (ha : ∀ {C : Set X}, IsCompact C → IsCompact (A ∩ C))
    (ht : t ∈ closure (f ⁻¹' A)) :
    ∃ D : Set X, IsClosed D ∧ Meets f t A D ∧
      ∀ U : Set X, IsOpen U → (D ∩ U).Nonempty →
        ∃ N ∈ 𝓝 t, IsClosed N ∧ A ∩ f '' N ∩ D ⊆ U := by
  classical
  let P := {D : Set X | IsClosed D ∧ Meets f t A D}
  have h0 : univ ∈ P := by
    refine ⟨isClosed_univ, fun N hn _ ↦ ?_⟩
    obtain ⟨s, hs, hsa⟩ := mem_closure_iff_nhds.mp ht N hn
    exact ⟨f s, ⟨hsa, mem_image_of_mem f hs⟩, trivial⟩
  obtain ⟨D, -, hd⟩ := zorn_superset_nonempty P (fun c hc hch hne ↦ by
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun _ h ↦ (hc h).1, fun N hn hnc ↦ ?_⟩,
      fun _ h ↦ sInter_subset_of_mem h⟩
    have hk := ha (hnc.isCompact.image hf)
    have hi := hk.inter_iInter_nonempty (fun s : c ↦ s.val) (fun s ↦ (hc s.property).1)
    suffices (A ∩ f '' N ∩ ⋂ s : c, s.val).Nonempty from
      this.imp fun _ h ↦ ⟨h.1, fun s hs ↦ mem_iInter.mp h.2 ⟨s, hs⟩⟩
    apply hi
    intro u
    obtain ⟨s, hs, hmin⟩ : ∃ s ∈ c, ∀ y ∈ u, s ⊆ y.val := by
      induction u using Finset.induction_on with
      | empty =>
        obtain ⟨s, hs⟩ := hne
        exact ⟨s, hs, by simp⟩
      | insert y u _ ih =>
        obtain ⟨s, hs, hmin⟩ := ih
        rcases hch.total hs y.property with h | h
        · refine ⟨s, hs, fun z hz ↦ ?_⟩
          rcases Finset.mem_insert.mp hz with rfl | hz
          · exact h
          exact hmin z hz
        · refine ⟨y, y.property, fun z hz ↦ ?_⟩
          rcases Finset.mem_insert.mp hz with rfl | hz
          · exact subset_rfl
          exact Subset.trans h (hmin z hz)
    obtain ⟨x, hx, hxs⟩ := (hc hs).2 N hn hnc
    exact ⟨x, hx, mem_iInter₂.mpr fun y hy ↦ hmin y hy hxs⟩) univ h0
  obtain ⟨hdc, hm⟩ := hd.prop
  refine ⟨D, hdc, hm, fun U hu hdu ↦ ?_⟩
  by_contra! h
  have hsub : D ∩ Uᶜ ∈ P := by
    refine ⟨hdc.inter hu.isClosed_compl, fun N hn hnc ↦ ?_⟩
    obtain ⟨x, ⟨hx, hxd⟩, hxu⟩ := not_subset.mp (h N hn hnc)
    exact ⟨x, hx, hxd, hxu⟩
  obtain ⟨x, hx, hxu⟩ := hdu
  exact (hd.2 hsub inter_subset_left hx).2 hxu

private theorem minimal_closed (hf : Continuous f) (ha : StableOnCompact A)
    (ht : t ∈ closure (f ⁻¹' A)) :
    ∃ D : Set X, IsClosed D ∧ Meets f t A D ∧
      ∀ U : Set X, IsOpen U → (D ∩ U).Nonempty →
        ∃ N ∈ 𝓝 t, IsClosed N ∧ A ∩ f '' N ∩ D ⊆ U :=
  minimal_closed_of_compact_inter hf ha.compact ht

/-- Compact tests pull a stable set back to a countably compact subspace. -/
theorem StableOnCompact.preimage_countablyCompact (ha : StableOnCompact A)
    (hf : Continuous f) : IsCountablyCompact (f ⁻¹' A) := by
  refine IsCountablyCompact.of_seq_clusterPt fun v hv ↦ ?_
  obtain ⟨g, hg, hmem⟩ := exists_seq_forall_of_frequently hv.frequently
  obtain ⟨φ, hφ, hlim⟩ := ha.clusters (isCompact_range hf) (rangeFactorization f ∘ (v ∘ g)) hmem
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map ((v ∘ g) ∘ φ) atTop)
  have hz' : MapClusterPt z atTop ((v ∘ g) ∘ φ) := hz
  have hcl := hz'.continuousAt_comp hf.rangeFactorization.continuousAt
  exact ⟨z, hlim _ hcl,
    hz'.of_comp (hg.comp hφ.tendsto_atTop)⟩

omit [CompactSpace K] in
private theorem countable_constraints_of_preimage (hf : Continuous f)
    (ha : IsCountablyCompact (f ⁻¹' A))
    {D : Set X} (hd : IsClosed D) (hm : Meets f t A D)
    (N : ℕ → Set K) (hn : ∀ n, N n ∈ 𝓝 t) (hc : ∀ n, IsClosed (N n)) :
    ∃ x ∈ A ∩ D, ∀ n, x ∈ f '' N n := by
  have step (n : ℕ) : ∃ y, f y ∈ A ∩ D ∧ ∀ i ≤ n, y ∈ N i := by
    obtain ⟨x, ⟨ha', y, hy, rfl⟩, hxd⟩ := hm (⋂ i ∈ Finset.range (n + 1), N i)
      ((biInter_finset_mem _).mpr fun i _ ↦ hn i) (isClosed_biInter fun i _ ↦ hc i)
    exact ⟨y, ⟨ha', hxd⟩, fun i hi ↦ mem_iInter₂.mp hy i
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hi))⟩
  choose y hy hle using step
  obtain ⟨z, hz, hz'⟩ := ha.seq_clusterPt y (Eventually.of_forall fun n ↦ (hy n).1)
  have htz := hz'.continuousAt_comp hf.continuousAt
  refine ⟨f z, ⟨hz, hd.mem_of_mapClusterPt htz (Eventually.of_forall fun n ↦
    (hy n).2)⟩, fun n ↦ mem_image_of_mem f ?_⟩
  exact (hc n).mem_of_mapClusterPt hz'
    ((eventually_ge_atTop n).mono fun k hk ↦ hle k n hk)

private theorem countable_constraints (hf : Continuous f) (ha : StableOnCompact A)
    {D : Set X} (hd : IsClosed D) (hm : Meets f t A D)
    (N : ℕ → Set K) (hn : ∀ n, N n ∈ 𝓝 t) (hc : ∀ n, IsClosed (N n)) :
    ∃ x ∈ A ∩ D, ∀ n, x ∈ f '' N n :=
  countable_constraints_of_preimage hf (ha.preimage_countablyCompact hf) hd hm N hn hc

end CompactTraces

private theorem mem_of_meets [RegularSpace K] (hf : Continuous f) {D : Set X} (hd : IsClosed D)
    (hm : Meets f t A D) : f t ∈ D := by
  by_contra hn
  obtain ⟨N, hnt, hc, hs⟩ :=
    exists_mem_nhds_isClosed_subset ((hd.isOpen_compl.preimage hf).mem_nhds hn)
  obtain ⟨_, ⟨_, y, hy, rfl⟩, hdy⟩ := hm N hnt hc
  exact hs hy hdy

private theorem open_omitting (ha : IsSeqClosed A) {p x : X} (hp : p ∉ A) (hx : x ∈ A) :
    ∃ U : Set X, IsOpen U ∧ p ∈ U ∧ x ∉ U := by
  by_contra! h
  exact hp (ha (x := fun _ ↦ x) (fun _ ↦ hx)
    (tendsto_nhds.mpr fun U hu hpu ↦ Eventually.of_forall fun _ ↦ h U hu hpu))

private theorem avoid_layer (ha : IsSeqClosed A) (ht : f t ∉ A) {D : Set X} (hp : f t ∈ D)
    (hmin : ∀ U : Set X, IsOpen U → (D ∩ U).Nonempty →
      ∃ N ∈ 𝓝 t, IsClosed N ∧ A ∩ f '' N ∩ D ⊆ U)
    (L : Set X) (hl : ZeroDimensionalSpace L) :
    ∃ N ∈ 𝓝 t, IsClosed N ∧ ∀ x ∈ A ∩ f '' N ∩ D, x ∉ L := by
  by_cases he : (D ∩ A ∩ L).Nonempty
  · obtain ⟨x, ⟨hxd, hxa⟩, hxl⟩ := he
    obtain ⟨U, hu, hpu, hxu⟩ := open_omitting ha ht hxa
    obtain ⟨N, hn, hc, hs⟩ := hmin U hu ⟨_, hp, hpu⟩
    by_cases he' : (A ∩ f '' N ∩ D ∩ L).Nonempty
    · obtain ⟨y, hy, hyl⟩ := he'
      obtain ⟨B, hb, hyb, hbu⟩ :=
        (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp hl).exists_subset_of_mem_open
          (show (⟨y, hyl⟩ : L) ∈ Subtype.val ⁻¹' U from hs hy)
          (hu.preimage continuous_subtypeVal)
      have hxb : (⟨x, hxl⟩ : L) ∉ B := fun h ↦ hxu (hbu h)
      obtain ⟨V, hv, hvb⟩ := isOpen_induced_iff.mp (show IsClopen B from hb).isOpen
      obtain ⟨W, hw, hwb⟩ :=
        isOpen_induced_iff.mp (show IsClopen B from hb).isClosed.isOpen_compl
      obtain ⟨P, hpt, hpc, hps⟩ := hmin V hv ⟨y, hy.2, show (⟨y, hyl⟩ : L) ∈
        Subtype.val ⁻¹' V from hvb.symm ▸ hyb⟩
      obtain ⟨Q, hqt, hqc, hqs⟩ := hmin W hw ⟨x, hxd, show (⟨x, hxl⟩ : L) ∈
        Subtype.val ⁻¹' W from hwb.symm ▸ (show (⟨x, hxl⟩ : L) ∈ Bᶜ from hxb)⟩
      refine ⟨P ∩ Q, inter_mem hpt hqt, hpc.inter hqc, ?_⟩
      rintro _ ⟨⟨ha', z, ⟨hzp, hzq⟩, rfl⟩, hzd⟩ hzl
      have hvz : (⟨f z, hzl⟩ : L) ∈ Subtype.val ⁻¹' V :=
        hps ⟨⟨ha', mem_image_of_mem _ hzp⟩, hzd⟩
      have hwz : (⟨f z, hzl⟩ : L) ∈ Subtype.val ⁻¹' W :=
        hqs ⟨⟨ha', mem_image_of_mem _ hzq⟩, hzd⟩
      rw [hvb] at hvz
      rw [hwb] at hwz
      exact hwz hvz
    exact ⟨N, hn, hc, fun y hy hyl ↦ he' ⟨y, hy, hyl⟩⟩
  exact ⟨univ, univ_mem, isClosed_univ, fun y hy hyl ↦ he ⟨y, ⟨hy.2, hy.1.1⟩, hyl⟩⟩

/-- Countably many zero-dimensional layers suffice to test closedness. -/
theorem StableOnCompact.closed_of_countableDimensional [CompactlyGeneratedSpace X]
    [CountableDimensionalSpace X] (ha : StableOnCompact A) : IsClosed A := by
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
    isClosed_of_closure_subset fun t ht ↦ ?_
  by_contra hn
  obtain ⟨D, hd, hm, hmin⟩ := minimal_closed hf ha ht
  obtain ⟨L, hl, hz⟩ := CountableDimensionalSpace.out (X := X)
  choose N hnt hnc havoid using fun n ↦
    avoid_layer ha.seq hn (mem_of_meets hf hd hm) hmin (L n) (hz n)
  obtain ⟨x, ⟨hxa, hxd⟩, hx⟩ := countable_constraints hf ha hd hm N hnt hnc
  obtain ⟨n, hxl⟩ := iUnion_eq_univ_iff.mp hl x
  exact havoid n x ⟨⟨hxa, hx n⟩, hxd⟩ hxl

/-- A locally closed generic point in the minimal closed set detects closedness. -/
theorem StableOnCompact.closed_of_wellFiltered_td [CompactlyGeneratedSpace X]
    [WellFilteredSpace X] [TDSpace X] (ha : StableOnCompact A) : IsClosed A := by
  refine CompactlyGeneratedSpace.isClosed' fun K _ _ _ f hf ↦
    isClosed_of_closure_subset fun t ht ↦ ?_
  by_contra hn
  obtain ⟨D, hd, hm, hmin⟩ := minimal_closed hf ha ht
  let B (N : Set K) := A ∩ f '' N ∩ D
  let F := {S | ∃ N ∈ 𝓝 t, IsClosed N ∧ saturation (B N) = S}
  have hne : F.Nonempty := ⟨_, univ, univ_mem, isClosed_univ, rfl⟩
  have mono (M N : Set K) (h : M ⊆ N) : saturation (B M) ⊆ saturation (B N) :=
    fun _ hx U hu ↦ hx U ⟨hu.1, fun _ hy ↦
      hu.2 ⟨⟨hy.1.1, image_mono h hy.1.2⟩, hy.2⟩⟩
  have hdir : DirectedOn (· ⊇ ·) F := by
    rintro _ ⟨M, hmt, hmc, rfl⟩ _ ⟨N, hnt, hnc, rfl⟩
    exact ⟨_, ⟨M ∩ N, inter_mem hmt hnt, hmc.inter hnc, rfl⟩, mono _ _ inter_subset_left,
      mono _ _ inter_subset_right⟩
  have hcs : ∀ S ∈ F, IsCompact S ∧ IsSaturated S := by
    rintro _ ⟨N, -, hnc, rfl⟩
    exact ⟨IsCompact.saturation ((ha.compact (hnc.isCompact.image hf)).inter_right hd),
      isSaturated_saturation _⟩
  have hmeet : ¬ ⋂₀ F ⊆ Dᶜ := by
    intro h
    obtain ⟨_, ⟨N, hnt, hnc, rfl⟩, hs⟩ :=
      WellFilteredSpace.exists_subset_of_sInter_subset F hne hdir hcs _ hd.isOpen_compl h
    obtain ⟨x, hx⟩ := hm N hnt hnc
    exact hs (subset_saturation _ hx) hx.2
  obtain ⟨z, hz, hzd⟩ := not_subset.mp hmeet
  have hzU (U : Set X) (hu : IsOpen U) (hdu : (D ∩ U).Nonempty) : z ∈ U := by
    obtain ⟨N, hnt, hnc, hsub⟩ := hmin U hu hdu
    exact hz _ ⟨N, hnt, hnc, rfl⟩ U ⟨hu, hsub⟩
  obtain ⟨U, C, hu, hc, heq⟩ := TDSpace.isLocallyClosed_singleton z
  have hzc : z ∈ U ∩ C := heq.symm ▸ mem_singleton z
  obtain ⟨N, hnt, hnc, hsub⟩ := hmin U hu ⟨z, not_not.mp hzd, hzc.1⟩
  obtain ⟨x, hx⟩ := hm N hnt hnc
  have hxc : x ∈ C := by_contra fun h ↦
    hzU Cᶜ hc.isOpen_compl ⟨x, hx.2, h⟩ hzc.2
  have hxz : x = z := mem_singleton_iff.mp (heq ▸ (show x ∈ U ∩ C from ⟨hsub hx, hxc⟩))
  obtain ⟨V, hv, htv, hzv⟩ := open_omitting ha.seq hn (hxz ▸ hx.1.1 : z ∈ A)
  exact hzv (hzU V hv ⟨_, mem_of_meets hf hd hm, htv⟩)

/-- Countably many zero-dimensional layers suffice to test closedness. -/
theorem closed_of_countableDimensional [CompactlyGeneratedSpace X]
    [CountableDimensionalSpace X] (ha : Stable A) : IsClosed A :=
  StableOnCompact.closed_of_countableDimensional ha.onCompact

/-- A locally closed generic point in the minimal closed set detects closedness. -/
theorem closed_of_wellFiltered_td [CompactlyGeneratedSpace X]
    [WellFilteredSpace X] [TDSpace X] (ha : Stable A) : IsClosed A :=
  StableOnCompact.closed_of_wellFiltered_td ha.onCompact

variable [CompactlyGeneratedSpace X]

/-- A hereditarily Lindelöf compactly generated space of countable dimension
is sequential. -/
theorem sequential_of_countableDimensional [HereditarilyLindelofSpace X]
    [CountableDimensionalSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_countableDimensional (stable_seq ha)⟩

/-- Well-filteredness and locally closed singletons also force sequentiality
in a hereditarily Lindelöf compactly generated space. -/
theorem sequential_of_wellFiltered_td [HereditarilyLindelofSpace X]
    [WellFilteredSpace X] [TDSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ closed_of_wellFiltered_td (stable_seq ha)⟩

/-- Countable dimension and a σ-locally finite network suffice for
sequentiality in a compactly generated space. -/
theorem sequential_network_of_countableDimensional [SigmaLocallyFiniteNetwork X]
    [CountableDimensionalSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ StableOnCompact.closed_of_countableDimensional (stable_network ha)⟩

/-- A well-filtered compactly generated space with locally closed singletons
and a σ-locally finite network is sequential. -/
theorem sequential_network_of_wellFiltered_td [SigmaLocallyFiniteNetwork X]
    [WellFilteredSpace X] [TDSpace X] : SequentialSpace X :=
  ⟨fun _ ha ↦ StableOnCompact.closed_of_wellFiltered_td (stable_network ha)⟩

/-- Countable spread implies countable tightness in compactly generated
spaces of countable dimension. -/
theorem tight_of_countableDimensional [CountableSpread X] [CountableDimensionalSpace X] :
    CountablyTightSpace X :=
  tight_of_closed fun _ ha ↦ closed_of_countableDimensional (stable_omega ha)

/-- Countable spread implies countable tightness in compactly generated
well-filtered spaces with locally closed singletons. -/
theorem tight_of_wellFiltered_td [CountableSpread X] [WellFilteredSpace X] [TDSpace X] :
    CountablyTightSpace X :=
  tight_of_closed fun _ ha ↦ closed_of_wellFiltered_td (stable_omega ha)

end TopologyByExample.CompactRadialLayers
