/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.Resolved.Coarsening
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.WeakLocalArcs
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.Metrizable.Basic

/-!
# The σ-compact coarsening of Hilbert space

The proper closed sets of the space are the closed σ-compact subsets of the Hilbert space `ℓ²`,
which is not σ-compact. Two points outside such a set `F` can be joined outside `F` by two
segments, because the cones over `F` from the two points are σ-compact. A compact subset of the
coarse space is compact in the norm topology. On compact sets the two topologies agree, and so all
compact subsets of the square are closed. In weak Hausdorff spaces paths can be replaced by arcs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Coarsening

open FrontierMined

/-! ### Compact sets in the coarse space -/

section Compact

variable {E : Type} [TopologicalSpace E] [MetrizableSpace E] {I : ClosedIdeal E}

private theorem exists_cluster (hc : ∀ F : Set E, IsClosed F → F.Countable → I.Mem F)
    {Q : Set (Coarse I)} (hQ : IsCompact Q) (x : ℕ → E) (hx : ∀ n, Coarse.mk (x n) ∈ Q) :
    ∃ y, Coarse.mk y ∈ Q ∧ MapClusterPt y atTop x := by
  by_contra! hn
  -- it is enough to find a closed countable set without cluster points in `Q`
  have key : ∀ φ : ℕ → ℕ, StrictMono φ → ∀ T : Set E, (T ⊆ {y | Coarse.mk y ∉ Q}) → T.Countable →
      (∀ m, IsClosed (T ∪ ⋃ n ∈ Ici m, {x (φ n)})) → (∀ y, Coarse.mk y ∈ Q →
        ∃ m, ∀ n, m ≤ n → x (φ n) ≠ y) → False := by
    intro φ hφ T hT hTc hcl hy
    let U (m : ℕ) : Set (Coarse I) := {p | p.val ∉ T ∪ ⋃ n ∈ Ici m, {x (φ n)}}
    have hU (m : ℕ) : IsOpen (U m) := by
      refine .inr ?_
      have h1 : (Coarse.mk ⁻¹' (U m)ᶜ : Set E) = T ∪ ⋃ n ∈ Ici m, {x (φ n)} := by
        ext y
        exact not_not
      rw [h1]
      exact hc _ (hcl m) (hTc.union ((to_countable _).biUnion fun n _ ↦ countable_singleton _))
    suffices h : ∃ m, Q ⊆ U m by
      obtain ⟨m, hm⟩ := h
      exact hm (hx (φ m)) (.inr (mem_iUnion₂.mpr ⟨m, self_mem_Ici, rfl⟩))
    refine hQ.elim_directed_cover U hU (fun p hp ↦ ?_) ?_
    · obtain ⟨m, hm⟩ := hy p.val hp
      refine mem_iUnion.mpr ⟨m, ?_⟩
      rintro (h | h)
      · exact hT h hp
      · obtain ⟨n, hn, h⟩ := mem_iUnion₂.mp h
        exact hm n hn h.symm
    · refine directed_of_isDirected_le fun a b hab p hp h ↦ hp ?_
      rcases h with h | h
      · exact .inl h
      · obtain ⟨n, hn, h⟩ := mem_iUnion₂.mp h
        exact .inr (mem_iUnion₂.mpr ⟨n, hab.trans hn, h⟩)
  by_cases h : ∃ y, MapClusterPt y atTop x
  · obtain ⟨y, hy⟩ := h
    have hyQ : Coarse.mk y ∉ Q := fun h ↦ hn y h hy
    obtain ⟨φ, hφ, ht⟩ := hy.tendsto_subseq
    refine key φ hφ {y} (by simpa using hyQ) (countable_singleton _) (fun m ↦ ?_) fun z hz ↦ ?_
    · have h1 : Tendsto (fun n ↦ x (φ (n + m))) atTop (𝓝 y) := ht.comp (tendsto_add_atTop_nat m)
      convert h1.isCompact_insert_range.isClosed using 1
      ext z
      simp only [singleton_union, mem_insert_iff, mem_iUnion, mem_Ici, mem_singleton_iff,
        exists_prop, mem_range]
      refine or_congr_right ⟨fun ⟨n, hn, h⟩ ↦ ⟨n - m, by rw [Nat.sub_add_cancel hn, h]⟩,
        fun ⟨n, h⟩ ↦ ⟨n + m, Nat.le_add_left _ _, h.symm⟩⟩
    · have h1 : y ≠ z := fun h ↦ hyQ (h ▸ hz)
      obtain ⟨m, hm⟩ := eventually_atTop.mp (ht.eventually_ne h1)
      exact ⟨m, hm⟩
  · push Not at h
    have h1 (y : E) : ∃ U ∈ 𝓝 y, ∃ m, ∀ n, m ≤ n → x n ∉ U := by
      have h2 := h y
      rw [mapClusterPt_iff_frequently] at h2
      push Not at h2
      obtain ⟨U, hU, h3⟩ := h2
      obtain ⟨m, hm⟩ := eventually_atTop.mp h3
      exact ⟨U, hU, m, hm⟩
    refine key id strictMono_id ∅ (empty_subset _) countable_empty (fun m ↦ ?_) fun z _ ↦ ?_
    · rw [empty_union, biUnion_eq_iUnion]
      refine LocallyFinite.isClosed_iUnion (fun y ↦ ?_) fun _ ↦ isClosed_singleton
      obtain ⟨U, hU, k, hk⟩ := h1 y
      refine ⟨U, hU, ((finite_lt_nat k).preimage Subtype.val_injective.injOn).subset ?_⟩
      rintro ⟨n, hn⟩ ⟨z, rfl, hz⟩
      exact lt_of_not_ge fun h ↦ hk n h hz
    · obtain ⟨U, hU, m, hm⟩ := h1 z
      exact ⟨m, fun n hn h ↦ hm n hn (h ▸ mem_of_mem_nhds hU)⟩

private theorem isCompact_preimage (hc : ∀ F : Set E, IsClosed F → F.Countable → I.Mem F)
    {Q : Set (Coarse I)} (hQ : IsCompact Q) : IsCompact (Coarse.mk ⁻¹' Q) := by
  let := metrizableSpaceMetric E
  refine isCompact_iff_isSeqCompact.mpr fun x hx ↦ ?_
  obtain ⟨y, hy, h⟩ := exists_cluster hc hQ x hx
  obtain ⟨φ, hφ, ht⟩ := h.tendsto_subseq
  exact ⟨y, hy, φ, hφ, ht⟩

private theorem kcSquare (hc : ∀ F : Set E, IsClosed F → F.Countable → I.Mem F)
    (hk : ∀ F : Set E, IsCompact F → I.Mem F) : TopologyByExample.KCSquare (Coarse I) := by
  refine ⟨⟨fun K hK ↦ ?_⟩⟩
  let m : E × E → Coarse I × Coarse I := Prod.map Coarse.mk Coarse.mk
  have hm : Continuous m := continuous_mk.prodMap continuous_mk
  have h1 : IsCompact (Coarse.mk ⁻¹' (Prod.fst '' K) : Set E) :=
    isCompact_preimage hc (hK.image continuous_fst)
  have h2 : IsCompact (Coarse.mk ⁻¹' (Prod.snd '' K) : Set E) :=
    isCompact_preimage hc (hK.image continuous_snd)
  -- closed subsets of the compact box
  have h3 : ∀ C : Set (E × E), IsCompact C → IsClosed (m '' C) := by
    intro C hC
    refine isClosed_of_closure_subset fun p hp ↦ ?_
    by_contra hn
    have hn' : (p.1.val, p.2.val) ∉ C := fun h ↦ hn ⟨_, h, rfl⟩
    obtain ⟨G, G', hG, hG', hpG, hpG', hGG⟩ := isOpen_prod_iff.mp hC.isClosed.isOpen_compl _ _ hn'
    have h4 (H : Set E) (hH : IsOpen H) (f : E × E → E) (hf : Continuous f) :
        IsOpen {q : Coarse I | q.val ∉ f '' C \ H} := by
      refine .inr (hk _ ?_)
      have : (Coarse.mk ⁻¹' {q : Coarse I | q.val ∉ f '' C \ H}ᶜ : Set E) = f '' C \ H := by
        ext y
        exact not_not
      rw [this]
      exact (hC.image hf).diff hH
    have h5 := (h4 G hG _ continuous_fst).prod (h4 G' hG' _ continuous_snd)
    obtain ⟨_, ⟨hq1, hq2⟩, q, hq, rfl⟩ := mem_closure_iff.mp hp _ h5
      ⟨fun h ↦ h.2 hpG, fun h ↦ h.2 hpG'⟩
    refine hGG ⟨?_, ?_⟩ hq
    · exact by_contra fun h ↦ hq1 ⟨⟨q, hq, rfl⟩, h⟩
    · exact by_contra fun h ↦ hq2 ⟨⟨q, hq, rfl⟩, h⟩
  let B : Set (E × E) := (Coarse.mk ⁻¹' (Prod.fst '' K)) ×ˢ (Coarse.mk ⁻¹' (Prod.snd '' K))
  have hB : IsCompact B := h1.prod h2
  have h6 : m ⁻¹' K ⊆ B := fun q hq ↦ ⟨⟨_, hq, rfl⟩, ⟨_, hq, rfl⟩⟩
  -- a compact subset of the box is compact in the original topology
  have h7 : IsClosed (m ⁻¹' K) := by
    refine isClosed_of_closure_subset fun q hq ↦ ?_
    by_contra hqK
    have hqB : q ∈ B := hB.isClosed.closure_subset_iff.mpr h6 hq
    obtain ⟨N, hN⟩ := (𝓝 q).exists_antitone_basis
    -- the closed neighbourhoods of `q` in the box
    have h8 : (K ∩ ⋂ V : {V : Set (E × E) // V ∈ 𝓝 q ∧ IsClosed V}, m '' (B ∩ V.val)).Nonempty := by
      have : Nonempty {V : Set (E × E) // V ∈ 𝓝 q ∧ IsClosed V} := ⟨⟨univ, univ_mem, isClosed_univ⟩⟩
      refine hK.inter_iInter_nonempty _ (fun V ↦ h3 _ (hB.inter_right V.property.2)) fun S ↦ ?_
      have h9 : (⋂ V ∈ S, V.val) ∈ 𝓝 q := (Finset.iInter_mem_sets S).mpr fun V _ ↦ V.property.1
      obtain ⟨r, hr, hrK⟩ := mem_closure_iff_nhds.mp hq _ h9
      refine ⟨m r, hrK, mem_iInter₂.mpr fun V hV ↦ ⟨r, ⟨h6 hrK, mem_iInter₂.mp hr V hV⟩, rfl⟩⟩
    obtain ⟨p, hpK, hp⟩ := h8
    have h10 : p = m q := by
      by_contra hne
      have hne' : (p.1.val, p.2.val) ≠ q := fun h ↦ hne (by rw [← h]; rfl)
      obtain ⟨V, ⟨hV, hVc⟩, hVp⟩ := (closed_nhds_basis q).mem_iff.mp
        (isOpen_ne.mem_nhds hne'.symm)
      obtain ⟨r, ⟨-, hr⟩, rfl⟩ := mem_iInter.mp hp ⟨V, hV, hVc⟩
      exact hVp hr rfl
    exact hqK (show m q ∈ K from h10 ▸ hpK)
  have h8 : m '' (m ⁻¹' K) = K := image_preimage_eq _ fun p ↦ ⟨(p.1.val, p.2.val), rfl⟩
  exact h8 ▸ h3 _ (hB.of_isClosed_subset h7 h6)

end Compact

/-! ### Hilbert space -/

private abbrev H : Type := lp (fun _ : ℕ ↦ ℝ) 2

private theorem infinite_dimensional : ¬ FiniteDimensional ℝ H := by
  intro h
  let b : HilbertBasis ℕ ℝ H := HilbertBasis.ofRepr (LinearIsometryEquiv.refl ℝ H)
  exact not_finite_iff_infinite.mpr inferInstance b.orthonormal.linearIndependent.finite

private theorem not_isSigmaCompact : ¬ IsSigmaCompact (univ : Set H) := by
  rintro ⟨K, hK, hu⟩
  obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed (fun n ↦ (hK n).isClosed) hu
  obtain ⟨r, hr, h⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  exact infinite_dimensional (FiniteDimensional.of_isCompact_closedBall ℝ hr
    ((hK n).of_isClosed_subset Metric.isClosed_closedBall h))

private theorem union_sigma {F G : Set H} (hF : IsSigmaCompact F) (hG : IsSigmaCompact G) :
    IsSigmaCompact (F ∪ G) := by
  rw [union_eq_iUnion]
  exact isSigmaCompact_iUnion _ (Bool.forall_bool.mpr ⟨hG, hF⟩)

private def ideal : ClosedIdeal H where
  Mem F := IsClosed F ∧ IsSigmaCompact F
  isClosed h := h.1
  empty := ⟨isClosed_empty, isCompact_empty.isSigmaCompact⟩
  union h h' := ⟨h.1.union h'.1, union_sigma h.2 h'.2⟩
  mono h hG hs := ⟨hG, h.2.of_isClosed_subset hG hs⟩
  singleton _ := ⟨isClosed_singleton, isCompact_singleton.isSigmaCompact⟩
  not_univ h := not_isSigmaCompact h.2

private def cone (F : Set H) (x : H) : Set H :=
  (fun p : ℝ × H ↦ x + p.1 • (p.2 - x)) '' (univ ×ˢ F)

private theorem isSigmaCompact_cone {F : Set H} (hF : IsSigmaCompact F) (x : H) :
    IsSigmaCompact (cone F x) := by
  obtain ⟨K, hK, rfl⟩ := hF
  have h1 : cone (⋃ n, K n) x = ⋃ q : ℕ × ℕ,
      (fun p : ℝ × H ↦ x + p.1 • (p.2 - x)) '' (Icc (-q.1 : ℝ) q.1 ×ˢ K q.2) := by
    rw [← image_iUnion, cone]
    congr 1
    ext ⟨t, y⟩
    simp only [mem_prod, mem_univ, true_and, mem_iUnion, Prod.exists, mem_Icc]
    refine ⟨fun ⟨n, hn⟩ ↦ ?_, fun ⟨_, n, _, hn⟩ ↦ ⟨n, hn⟩⟩
    obtain ⟨k, hk⟩ := exists_nat_ge |t|
    exact ⟨k, n, abs_le.mp hk, hn⟩
  rw [h1]
  exact isSigmaCompact_iUnion_of_isCompact _ fun q ↦
    (isCompact_Icc.prod (hK _)).image (by fun_prop)

private theorem segment_disjoint {F : Set H} {x z : H} (hx : x ∉ F) (hz : z ∉ cone F x) :
    segment ℝ x z ⊆ Fᶜ := by
  intro e he heF
  rw [segment_eq_image'] at he
  obtain ⟨t, -, rfl⟩ := he
  by_cases ht : t = 0
  · exact hx (by simpa [ht] using heF)
  · refine hz ⟨(t⁻¹, _), ⟨mem_univ _, heF⟩, ?_⟩
    simp [smul_smul, ht]

/-- The σ-compact coarsening of Hilbert space is a locally arc-connected space with KC square that
is not sober. -/
public theorem op9247 : Curated100Frontier9247 := by
  have h1 : TopologyByExample.KCSquare (Coarse ideal) := kcSquare
    (fun F hF hc ↦ ⟨hF, by
      rw [← biUnion_of_singleton F]
      have := hc.to_subtype
      rw [biUnion_eq_iUnion]
      exact isSigmaCompact_iUnion_of_isCompact _ fun _ ↦ isCompact_singleton⟩)
    fun F hF ↦ ⟨hF.isClosed, hF.isSigmaCompact⟩
  have h2 : LocallyPathConnectedSpace (Coarse ideal) := by
    refine locallyPathConnectedSpace fun F hF x hx y hy ↦ ?_
    obtain ⟨z, hz⟩ : ∃ z, z ∉ cone F x ∪ cone F y := by
      by_contra! h
      refine not_isSigmaCompact ?_
      rw [← eq_univ_of_forall h]
      exact union_sigma (isSigmaCompact_cone hF.2 x) (isSigmaCompact_cone hF.2 y)
    exact (JoinedIn.of_segment_subset (segment_disjoint hx fun h ↦ hz (.inl h))).trans
      (JoinedIn.of_segment_subset (segment_disjoint hy fun h ↦ hz (.inr h))).symm
  have h3 : TopologyByExample.KCSpace (Coarse ideal) := by
    refine ⟨fun K hK ↦ ?_⟩
    have h4 := h1.kc.isClosed_of_isCompact _ (hK.image (continuous_id.prodMk continuous_id))
    convert h4.preimage (continuous_id.prodMk continuous_id) using 1
    ext x
    simp
  have := weakHausdorff_of_kc (X := Coarse ideal)
  exact ⟨Coarse ideal, _, h1, locallyArcConnectedSpace_of_weakHausdorff, not_soberSpace⟩

end TopologyByExample.OpenProblems.Resolved.Coarsening
