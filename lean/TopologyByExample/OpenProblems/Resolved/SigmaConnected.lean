/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.Theorems.Consolidated.DoubleMidset
import Mathlib.Tactic

/-!
# Continua whose `σ`-connected subsets are semi-continua

If every `σ`-connected `F_σ` subset of a metric continuum is a semi-continuum, the continuum is
locally connected, and hence semi-aposyndetic. The only `σ`-connected sets used are those obtained
from a `σ`-compact semi-continuum by adding one point of its closure. The proof uses Sierpiński's
theorem on countable partitions of continua and boundary bumping. This answers Problems 72 and 73
of the Houston Problem Book, due to J. Grispolakis.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SigmaConnectedSemiContinua

open HoustonAndNadlerContinua

variable {X : Type*} [TopologicalSpace X]

/-- Any two points of `S` lie in a continuum contained in `S`. -/
private def Semi (S : Set X) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∃ C ⊆ S, IsCompact C ∧ IsConnected C ∧ x ∈ C ∧ y ∈ C

private theorem semi_of_isSemiContinuum {S : Set X} (h : IsSemiContinuum S) : Semi S := by
  intro x hx y hy
  obtain ⟨C, hC, hCc, hxC, hyC⟩ := h ⟨x, hx⟩ ⟨y, hy⟩
  exact ⟨Subtype.val '' C, Subtype.coe_image_subset _ _, hC.image continuous_subtypeVal,
    hCc.image _ continuous_subtypeVal.continuousOn, ⟨_, hxC, rfl⟩, ⟨_, hyC, rfl⟩⟩

private theorem Semi.isPreconnected {S : Set X} (h : Semi S) : IsPreconnected S :=
  isPreconnected_of_forall_pair fun x hx y hy ↦ by
    obtain ⟨C, hCS, -, hCc, hxC, hyC⟩ := h x hx y hy
    exact ⟨C, hCS, hxC, hyC, hCc.isPreconnected⟩

/-- The hypothesis on the continuum. -/
private def Hyp (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, IsFSigma S → IsSigmaConnected S → IsSemiContinuum S

/-- A semi-continuum with one point of its closure added is `σ`-connected. -/
private theorem isSigmaConnected_insert [T2Space X] {T : Set X} (hT : Semi T) (hne : T.Nonempty)
    {q : X} (hq : q ∈ closure T) : IsSigmaConnected ↥(insert q T) := by
  obtain ⟨x, hx⟩ := hne
  have hconn : IsConnected (insert q T) := ⟨⟨x, Or.inr hx⟩, hT.isPreconnected.subset_closure
    (subset_insert _ _) (insert_subset hq subset_closure)⟩
  refine ⟨isConnected_iff_connectedSpace.1 hconn, fun F hF hd hcov ↦ ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hcov ▸ mem_univ (⟨x, Or.inr hx⟩ : ↥(insert q T)))
  have hTm : Subtype.val ⁻¹' T ⊆ F m := by
    intro y hy
    obtain ⟨C, hCT, hC, hCc, hxC, hyC⟩ := hT x hx y hy
    have himg : Subtype.val '' (Subtype.val ⁻¹' C : Set ↥(insert q T)) = C := by
      rw [Subtype.image_preimage_coe, inter_eq_right]
      exact hCT.trans (subset_insert _ _)
    have hC' : IsCompact (Subtype.val ⁻¹' C : Set ↥(insert q T)) := by
      rw [IsEmbedding.subtypeVal.isCompact_iff, himg]; exact hC
    have hCc' : IsPreconnected (Subtype.val ⁻¹' C : Set ↥(insert q T)) := by
      rw [← IsInducing.subtypeVal.isPreconnected_image, himg]; exact hCc.isPreconnected
    obtain ⟨k, hk⟩ := mem_iUnion.1 (hcov ▸ mem_univ y)
    have := hCc'.subsingleton_setOf_inter_nonempty hF hd hC' (hcov ▸ subset_univ _)
      ⟨y, hyC, hk⟩ ⟨_, hxC, hm⟩
    exact this ▸ hk
  refine ⟨m, eq_univ_of_forall ?_⟩
  rintro ⟨y, rfl | hy⟩
  · refine closure_minimal hTm (hF m) ?_
    rw [closure_subtype, Subtype.image_preimage_coe, inter_eq_right.2 (subset_insert _ _)]
    exact hq
  · exact hTm hy

/-- A nonempty set in which any two points are joined by a continuum is `σ`-connected. -/
public theorem isSigmaConnected_of_joined [T2Space X] {S : Set X} (hne : S.Nonempty)
    (h : ∀ x ∈ S, ∀ y ∈ S, ∃ C ⊆ S, IsCompact C ∧ IsConnected C ∧ x ∈ C ∧ y ∈ C) :
    IsSigmaConnected ↥S := by
  obtain ⟨x, hx⟩ := hne
  have := isSigmaConnected_insert h ⟨x, hx⟩ (subset_closure hx)
  rwa [insert_eq_of_mem hx] at this

/-- A point of a `σ`-compact semi-continuum is joined to each point of the closure by a
continuum. -/
private theorem join [T2Space X] (H : Hyp X) {T : Set X} (hT : Semi T) (hσ : IsFSigma T)
    {x q : X} (hx : x ∈ T) (hq : q ∈ closure T) :
    ∃ C ⊆ insert q T, IsCompact C ∧ IsConnected C ∧ x ∈ C ∧ q ∈ C := by
  refine semi_of_isSemiContinuum (H _ ?_ (isSigmaConnected_insert hT ⟨x, hx⟩ hq)) x (Or.inr hx)
    q (Or.inl rfl)
  obtain ⟨F, hF, rfl⟩ := hσ
  refine ⟨fun n ↦ insert q (F n), fun n ↦ isClosed_singleton.union (hF n), ?_⟩
  ext y
  simp only [mem_insert_iff, mem_iUnion]
  exact ⟨fun h ↦ h.elim (fun h ↦ ⟨0, Or.inl h⟩) fun ⟨n, h⟩ ↦ ⟨n, Or.inr h⟩,
    fun ⟨n, h⟩ ↦ h.imp id fun h ↦ ⟨n, h⟩⟩

/-- Boundary bumping for a relatively open part of a subcontinuum. -/
private theorem bump [T2Space X] {Q O : Set X} (hQ : IsCompact Q) (hQc : IsConnected Q)
    (hO : IsOpen O) (hne : ¬ Q ⊆ O) {z : X} (hzQ : z ∈ Q) (hzO : z ∈ O) :
    ∃ C ⊆ closure O ∩ Q, IsCompact C ∧ IsConnected C ∧ z ∈ C ∧ ∃ w ∈ C, w ∉ O := by
  have : CompactSpace Q := isCompact_iff_compactSpace.1 hQ
  have : ConnectedSpace Q := isConnected_iff_connectedSpace.1 hQc
  let U : Set Q := Subtype.val ⁻¹' O
  have hU : IsOpen U := hO.preimage continuous_subtypeVal
  have hUne : U ≠ univ := fun h ↦ hne fun y hy ↦ by
    have : (⟨y, hy⟩ : Q) ∈ U := h ▸ mem_univ _
    exact this
  have hz : (⟨z, hzQ⟩ : Q) ∈ closure U := subset_closure hzO
  obtain ⟨w, hw, hw'⟩ := DoubleMidset.boundary_bumping hU hUne hz
  let C := Subtype.val '' connectedComponentIn (closure U) ⟨z, hzQ⟩
  have hCc : IsConnected C :=
    (isConnected_connectedComponentIn_iff.2 hz).image _ continuous_subtypeVal.continuousOn
  have hsub : C ⊆ closure O ∩ Q := by
    rintro _ ⟨y, hy, rfl⟩
    refine ⟨?_, y.property⟩
    have h2 := image_closure_subset_closure_image (continuous_subtypeVal (p := (· ∈ Q)))
      (mem_image_of_mem _ (connectedComponentIn_subset _ _ hy))
    exact closure_mono (image_preimage_subset _ _) h2
  have hcl : closure C ⊆ closure O ∩ Q :=
    closure_minimal hsub (isClosed_closure.inter hQ.isClosed)
  exact ⟨closure C, hcl, hQ.of_isClosed_subset isClosed_closure fun y hy ↦ (hcl hy).2, hCc.closure,
    subset_closure ⟨_, mem_connectedComponentIn hz, rfl⟩, w, subset_closure ⟨w, hw, rfl⟩, hw'.2⟩

private theorem isClosed_component {F : Set X} (hF : IsClosed F) (z : X) :
    IsClosed (connectedComponentIn F z) := by
  by_cases hz : z ∈ F
  · exact isClosed_of_closure_subset (isPreconnected_connectedComponentIn.closure
      |>.subset_connectedComponentIn (subset_closure (mem_connectedComponentIn hz))
        (closure_minimal (connectedComponentIn_subset _ _) hF))
  · rw [connectedComponentIn_eq_empty hz]; exact isClosed_empty

/-- A `σ`-compact semi-continuum disjoint from the component of `p` in a neighbourhood of `p` does
not accumulate at `p`. -/
private theorem notMem_closure [T2Space X] (H : Hyp X) {N : Set X} (hN : IsClosed N) {p : X}
    (hp : p ∈ interior N) {T : Set X} (hT : Semi T) (hσ : IsFSigma T) (hne : T.Nonempty)
    (hTK : Disjoint T (connectedComponentIn N p)) : p ∉ closure T := by
  intro hpT
  obtain ⟨t, ht⟩ := hne
  obtain ⟨D, hDT, hD, hDc, htD, hpD⟩ := join H hT hσ ht hpT
  by_cases hDN : D ⊆ interior N
  · exact disjoint_left.1 hTK ht (hDc.isPreconnected.subset_connectedComponentIn hpD
      (hDN.trans interior_subset) htD)
  · obtain ⟨C, hCN, -, hCc, hpC, w, hwC, hw⟩ := bump hD hDc isOpen_interior hDN hpD hp
    have h1 : C ⊆ N := fun y hy ↦ closure_minimal interior_subset hN (hCN hy).1
    have h2 := hCc.isPreconnected.subset_connectedComponentIn hpC h1 hwC
    rcases hDT (hCN hwC).2 with rfl | h
    · exact hw hp
    · exact disjoint_left.1 hTK h h2

/-- The union of the continua through `x` which miss `K`. -/
private def tri (K : Set X) (x : X) : Set X :=
  {y | ∃ C : Set X, IsCompact C ∧ IsConnected C ∧ Disjoint C K ∧ x ∈ C ∧ y ∈ C}

private theorem subset_tri {K : Set X} {x : X} {C : Set X} (h : IsCompact C) (h' : IsConnected C)
    (hd : Disjoint C K) (hx : x ∈ C) : C ⊆ tri K x := fun _ hy ↦ ⟨C, h, h', hd, hx, hy⟩

private theorem semi_tri (K : Set X) (x : X) : Semi (tri K x) := by
  rintro a ⟨A, hA, hAc, hAK, hxA, haA⟩ b ⟨B, hB, hBc, hBK, hxB, hbB⟩
  exact ⟨A ∪ B, union_subset (subset_tri hA hAc hAK hxA) (subset_tri hB hBc hBK hxB), hA.union hB,
    hAc.union ⟨x, hxA, hxB⟩ hBc, Or.inl haA, Or.inr hbB⟩

private theorem disjoint_tri (K : Set X) (x : X) : Disjoint (tri K x) K := by
  refine disjoint_left.2 ?_
  rintro y ⟨C, -, -, hd, -, hy⟩
  exact disjoint_left.1 hd hy

private theorem mem_tri {K : Set X} {x : X} (hx : x ∉ K) : x ∈ tri K x :=
  subset_tri isCompact_singleton isConnected_singleton (disjoint_singleton_left.2 hx) rfl rfl

private theorem disjoint_tri_tri {K : Set X} {x y : X} (h : y ∉ tri K x) :
    Disjoint (tri K x) (tri K y) := by
  refine disjoint_left.2 ?_
  rintro z ⟨A, hA, hAc, hAK, hxA, hzA⟩ ⟨B, hB, hBc, hBK, hyB, hzB⟩
  exact h ⟨A ∪ B, hA.union hB, hAc.union ⟨z, hzA, hzB⟩ hBc, hAK.union_left hBK, Or.inl hxA,
    Or.inr hyB⟩

private theorem isFSigma_tri [CompactSpace X] [MetrizableSpace X] {K : Set X}
    (hK : IsClosed K) (hne : K.Nonempty) (x : X) : IsFSigma (tri K x) := by
  let : MetricSpace X := metrizableSpaceMetric X
  let A (n : ℕ) : Set X := {y | 1 / ((n : ℝ) + 1) ≤ Metric.infDist y K}
  have hA (n) : IsClosed (A n) := isClosed_le continuous_const (Metric.continuous_infDist_pt K)
  refine ⟨fun n ↦ connectedComponentIn (A n) x, fun n ↦ isClosed_component (hA n) x, ?_⟩
  ext y
  rw [mem_iUnion]
  constructor
  · rintro ⟨C, hC, hCc, hCK, hxC, hyC⟩
    obtain ⟨c, hc, hmin⟩ := hC.exists_isMinOn ⟨x, hxC⟩
      (Metric.continuous_infDist_pt K).continuousOn
    have hpos : 0 < Metric.infDist c K :=
      (hK.notMem_iff_infDist_pos hne).1 (disjoint_left.1 hCK hc)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
    exact ⟨n, hCc.isPreconnected.subset_connectedComponentIn hxC
      (fun z hz ↦ hn.le.trans (hmin hz)) hyC⟩
  · rintro ⟨n, hn⟩
    have hx : x ∈ A n := by
      by_contra h
      rw [connectedComponentIn_eq_empty h] at hn
      exact hn
    refine ⟨_, (isClosed_component (hA n) x).isCompact, isConnected_connectedComponentIn_iff.2 hx,
      disjoint_left.2 fun z hz hzK ↦ ?_, mem_connectedComponentIn hx, hn⟩
    have h1 : 1 / ((n : ℝ) + 1) ≤ Metric.infDist z K := connectedComponentIn_subset _ _ hz
    rw [Metric.infDist_zero_of_mem hzK] at h1
    exact h1.not_gt (by positivity)

private theorem closure_tri [CompactSpace X] [T2Space X] [ConnectedSpace X] {K : Set X}
    (hK : IsClosed K) (hne : K.Nonempty) {x : X} (hx : x ∉ K) :
    (closure (tri K x) ∩ K).Nonempty := by
  by_contra h
  have hd : Disjoint (closure (tri K x)) K := disjoint_iff_inter_eq_empty.2
    (not_nonempty_iff_eq_empty.1 h)
  obtain ⟨O, hO, hTO, hOK⟩ := normal_exists_closure_subset isClosed_closure hK.isOpen_compl
    hd.subset_compl_right
  obtain ⟨k, hk⟩ := hne
  obtain ⟨C, hCO, hC, hCc, hxC, w, hwC, hw⟩ := bump isCompact_univ isConnected_univ hO
    (fun h ↦ hOK (subset_closure (h (mem_univ k))) hk) (mem_univ x)
    (hTO (subset_closure (mem_tri hx)))
  refine hw (hTO (subset_closure (subset_tri hC hCc ?_ hxC hwC)))
  exact disjoint_left.2 fun y hy ↦ hOK (hCO hy).1

/-- The component of a point in a closed neighbourhood is a neighbourhood. -/
private theorem component_mem_nhds [CompactSpace X] [T2Space X] [ConnectedSpace X]
    [MetrizableSpace X] (H : Hyp X) {N : Set X} {p : X} (hpN : N ∈ 𝓝 p) :
    connectedComponentIn N p ∈ 𝓝 p := by
  by_contra hK
  set K := connectedComponentIn N p with hKdef
  have hp : p ∈ interior N := mem_interior_iff_mem_nhds.2 hpN
  obtain ⟨N', hN', hN'c, hN'N⟩ := exists_mem_nhds_isClosed_subset (isOpen_interior.mem_nhds hp)
  have hp' : p ∈ interior N' := mem_interior_iff_mem_nhds.2 hN'
  set K' := connectedComponentIn N' p
  have hpK' : p ∈ K' := mem_connectedComponentIn (interior_subset hp')
  have hK'N' : K' ⊆ N' := connectedComponentIn_subset _ _
  have hK'c : IsClosed K' := isClosed_component hN'c p
  have hK'con : IsConnected K' := isConnected_connectedComponentIn_iff.2 (interior_subset hp')
  have hK'K : K' ⊆ K := hK'con.isPreconnected.subset_connectedComponentIn hpK'
    (hK'N'.trans (hN'N.trans interior_subset))
  have hσ (x : X) : IsFSigma (tri K' x) := isFSigma_tri hK'c ⟨p, hpK'⟩ x
  -- a sequence of points with pairwise disjoint semi-continua
  obtain ⟨x, hx, hxx⟩ := exists_seq_of_forall_finset_exists (fun x ↦ x ∈ interior N \ K)
    (fun x y ↦ y ∉ tri K' x) (by
      intro s hs
      have h1 : ∀ x ∈ s, (closure (tri K' x))ᶜ ∈ 𝓝 p := fun x hx ↦
        isClosed_closure.isOpen_compl.mem_nhds (notMem_closure H hN'c hp' (semi_tri K' x) (hσ x)
          ⟨x, mem_tri fun h ↦ (hs x hx).2 (hK'K h)⟩ (disjoint_tri K' x))
      have h2 := inter_mem (isOpen_interior.mem_nhds hp) ((Filter.biInter_finset_mem s).2 h1)
      obtain ⟨y, hy, hyK⟩ := not_subset.1 fun h ↦ hK (mem_of_superset h2 h)
      exact ⟨y, ⟨hy.1, hyK⟩, fun x hx h ↦ mem_iInter₂.1 hy.2 x hx (subset_closure h)⟩)
  have hxK' (n) : x n ∉ K' := fun h ↦ (hx n).2 (hK'K h)
  have hdisj {m n : ℕ} (h : m ≠ n) : Disjoint (tri K' (x m)) (tri K' (x n)) := by
    rcases h.lt_or_gt with h | h
    · exact disjoint_tri_tri (hxx m n h)
    · exact (disjoint_tri_tri (hxx n m h)).symm
  -- the continua
  have hC (n : ℕ) : ∃ C : Set X, IsCompact C ∧ IsConnected C ∧ (C ∩ K').Nonempty ∧
      C \ K' ⊆ tri K' (x n) ∧ ∃ q ∈ C, q ∉ N := by
    obtain ⟨r, hr, hrK⟩ := closure_tri hK'c ⟨p, hpK'⟩ (hxK' n)
    obtain ⟨C, hCT, hC, hCc, hxC, hrC⟩ := join H (semi_tri K' (x n)) (hσ (x n))
      (mem_tri (hxK' n)) hr
    refine ⟨C, hC, hCc, ⟨r, hrC, hrK⟩, fun y hy ↦ ?_, not_subset.1 fun hCN ↦ (hx n).2 ?_⟩
    · exact (hCT hy.1).resolve_left fun h ↦ hy.2 (h ▸ hrK)
    · have h1 : IsPreconnected (K' ∪ C) :=
        hK'con.isPreconnected.union r hrK hrC hCc.isPreconnected
      exact h1.subset_connectedComponentIn (Or.inl hpK') (union_subset (hK'K.trans
        (connectedComponentIn_subset _ _)) hCN) (Or.inr hxC)
  choose C hC hCc hCK hCT q hqC hqN using hC
  obtain ⟨z, hz⟩ : ∃ z, MapClusterPt z atTop q := exists_clusterPt_of_compactSpace _
  have hzN : z ∉ interior N := by
    intro h
    obtain ⟨n, hn⟩ := (hz.frequently (isOpen_interior.mem_nhds h)).exists
    exact hqN n (interior_subset hn)
  have hzK' : z ∉ K' := fun h ↦ hzN (hN'N (hK'N' h))
  have hCC {m n : ℕ} (h : m ≠ n) : C m ∩ C n ⊆ K' := by
    intro y hy
    by_contra hyK
    exact disjoint_left.1 (hdisj h) (hCT m ⟨hy.1, hyK⟩) (hCT n ⟨hy.2, hyK⟩)
  have hev : ∀ᶠ n in atTop, z ∉ C n := by
    by_cases h : ∃ m, z ∈ C m
    · obtain ⟨m, hm⟩ := h
      filter_upwards [eventually_gt_atTop m] with n hn hzn
      exact hzK' (hCC hn.ne ⟨hm, hzn⟩)
    · push Not at h
      exact Eventually.of_forall h
  classical
  let E (n : ℕ) : Set X := if z ∈ C n then K' else C n ∪ K'
  have hEc (n) : IsClosed (E n) := by
    by_cases h : z ∈ C n
    · simp only [E, h, ite_true]; exact hK'c
    · simp only [E, h, ite_false]; exact (hC n).isClosed.union hK'c
  have hEcon (n) : IsConnected (E n) := by
    by_cases h : z ∈ C n
    · simp only [E, h, ite_true]; exact hK'con
    · simp only [E, h, ite_false]; exact (hCc n).union (hCK n) hK'con
  have hKE (n) : K' ⊆ E n := by
    by_cases h : z ∈ C n
    · simp only [E, h, ite_true]; exact Subset.rfl
    · simp only [E, h, ite_false]; exact subset_union_right
  have hEC (n) : E n ⊆ C n ∪ K' := by
    by_cases h : z ∈ C n
    · simp only [E, h, ite_true]; exact subset_union_right
    · simp only [E, h, ite_false]; exact Subset.rfl
  have hzE (n) : z ∉ E n := by
    by_cases h : z ∈ C n
    · simp only [E, h, ite_true]; exact hzK'
    · simp only [E, h, ite_false]; exact fun h' ↦ h'.elim h hzK'
  have hT : Semi (⋃ n, E n) := by
    intro a ha b hb
    obtain ⟨m, hm⟩ := mem_iUnion.1 ha
    obtain ⟨n, hn⟩ := mem_iUnion.1 hb
    exact ⟨E m ∪ E n, union_subset (subset_iUnion _ _) (subset_iUnion _ _),
      ((hEc m).union (hEc n)).isCompact, (hEcon m).union ⟨p, hKE m hpK', hKE n hpK'⟩ (hEcon n),
      Or.inl hm, Or.inr hn⟩
  have hzT : z ∈ closure (⋃ n, E n) := by
    refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨n, hn, hn'⟩ := ((hz.frequently hU).and_eventually hev).exists
    refine ⟨q n, hn, mem_iUnion.2 ⟨n, ?_⟩⟩
    simp only [E, hn', ite_false]
    exact Or.inl (hqC n)
  obtain ⟨D, hDT, hD, hDc, hpD, hzD⟩ := join H hT ⟨E, hEc, rfl⟩
    (mem_iUnion.2 ⟨0, hKE 0 hpK'⟩) hzT
  obtain ⟨W, hW, hzW, hWK⟩ := normal_exists_closure_subset (isClosed_singleton (x := z))
    hK'c.isOpen_compl (singleton_subset_iff.2 hzK')
  obtain ⟨B, hBW, hB, hBc, hzB, w, hwB, hw⟩ := bump hD hDc hW
    (fun h ↦ hWK (subset_closure (h hpD)) hpK') hzD (hzW rfl)
  let F : Option ℕ → Set X := fun o ↦ o.elim {z} fun n ↦ E n ∩ closure W
  have hF (o) : IsClosed (F o) := by
    cases o with
    | none => exact isClosed_singleton
    | some n => exact (hEc n).inter isClosed_closure
  have hFd : Pairwise (Function.onFun Disjoint F) := by
    rintro (_ | m) (_ | n) h
    · exact absurd rfl h
    · exact disjoint_singleton_left.2 fun h ↦ hzE n h.1
    · exact disjoint_singleton_right.2 fun h ↦ hzE m h.1
    · refine disjoint_left.2 fun y hy hy' ↦ hWK hy.2 (hCC (fun e ↦ h (congrArg some e)) ⟨?_, ?_⟩)
      · exact (hEC m hy.1).resolve_right fun h ↦ hWK hy.2 h
      · exact (hEC n hy'.1).resolve_right fun h ↦ hWK hy.2 h
  have hcov : B ⊆ ⋃ o, F o := by
    intro y hy
    rcases hDT (hBW hy).2 with rfl | h
    · exact mem_iUnion.2 ⟨none, rfl⟩
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h
      exact mem_iUnion.2 ⟨some n, hn, (hBW hy).1⟩
  obtain ⟨o, ho⟩ := mem_iUnion.1 (hcov hwB)
  have h1 := hBc.isPreconnected.subsingleton_setOf_inter_nonempty hF hFd hB hcov
    (⟨z, hzB, rfl⟩ : (B ∩ F none).Nonempty) ⟨w, hwB, ho⟩
  rw [← h1] at ho
  exact hw ((ho : w = z) ▸ hzW rfl)

private theorem main (hX : IsMetricContinuum X) (H : Hyp X) : LocallyConnectedSpace X := by
  obtain ⟨⟨-, _, _, _⟩, _⟩ := hX
  refine locallyConnectedSpace_of_connected_bases (ι := Set X)
    (fun p N ↦ connectedComponentIn N p) (fun p N ↦ N ∈ 𝓝 p ∧ IsClosed N) (fun p ↦ ?_)
    fun p N _ ↦ isPreconnected_connectedComponentIn
  refine hasBasis_iff.2 fun U ↦ ⟨fun hU ↦ ?_, fun ⟨N, hN, hNU⟩ ↦
    mem_of_superset (component_mem_nhds H hN.1) hNU⟩
  obtain ⟨N, hN, hNc, hNU⟩ := exists_mem_nhds_isClosed_subset hU
  exact ⟨N, ⟨hN, hNc⟩, (connectedComponentIn_subset _ _).trans hNU⟩

/-- A metric continuum whose `σ`-connected subsets are semi-continua is locally connected. -/
public theorem op3993 : GrispolakisSigmaConnectedSemiContinuumLocallyConnected :=
  fun _ _ hX H ↦ main hX fun S _ hS ↦ H S hS

/-- A metric continuum whose `σ`-connected `F_σ` subsets are semi-continua is semi-aposyndetic. -/
public theorem op4440 : GrispolakisSigmaConnectedFSigmaSemiContinuumSemiAposyndetic := by
  intro X _ hX H
  have _ : LocallyConnectedSpace X := main hX H
  obtain ⟨hX', _⟩ := hX
  have _ : CompactSpace X := hX'.2.1
  have _ : T2Space X := hX'.2.2.2
  refine ⟨hX', fun x y hxy ↦ Or.inl ?_⟩
  obtain ⟨N, hN, hNc, hNy⟩ := exists_mem_nhds_isClosed_subset
    (isOpen_compl_singleton.mem_nhds hxy : ({y}ᶜ : Set X) ∈ 𝓝 x)
  obtain ⟨U, hUN, hU, hxU, hUc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
    ‹_› x N hN
  exact ⟨closure U, isClosed_closure.isCompact, hUc.closure,
    fun h ↦ hNy (closure_minimal hUN hNc h) rfl,
    interior_mono subset_closure (hU.interior_eq.symm ▸ hxU)⟩

end TopologyByExample.OpenProblems.Resolved.SigmaConnectedSemiContinua
