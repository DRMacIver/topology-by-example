/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.RecentProgress2
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
import TopologyByExample.OpenProblems.Resolved.MidsetBoundary
import TopologyByExample.OpenProblems.Resolved.MidsetSets
import TopologyByExample.OpenProblems.Resolved.Transfinite

/-!
# A totally disconnected space with unique midsets that is not zero-dimensional

There is a subset `X` of the real Hilbert space `ℓ²` such that any two points of `X` have exactly
one equidistant point in `X`, a coordinate maps `X` injectively to the irrational numbers, and `X`
meets the boundary of each open subset of a ball that contains a certain point of `X`. The set is
built by a recursion of length `𝔠`. So `X` is totally disconnected and not zero-dimensional, and it
has no embedding in the real line.

This answers questions of Y. Hattori and H. Ohta and of S. B. Nadler on the unique midset property
(Problems BB1 and E12 in *Problems from Topology Proceedings*).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped InnerProductSpace

namespace TopologyByExample.OpenProblems.Resolved.UniqueMidsets

private theorem separableSpace_E : SeparableSpace E := by
  let b : HilbertBasis ℕ ℝ E := default
  have h1 : IsSeparable (Submodule.span ℝ (range b) : Set E) := (countable_range b).isSeparable.span
  have h2 := h1.closure
  rw [← Submodule.topologicalClosure_coe, b.dense_span] at h2
  exact isSeparable_univ_iff.mp h2

private theorem mk_opens : #{U : Set E // IsOpen U} ≤ 𝔠 := by
  have := separableSpace_E
  have : SecondCountableTopology E := UniformSpace.secondCountable_of_separable E
  have h : #{U : Set E // IsOpen U} ≤ #(Set (countableBasis E)) := by
    refine mk_le_of_injective (f := fun U ↦ {b | b.val ⊆ U.val}) fun U V h ↦ Subtype.ext ?_
    have key (U V : {U : Set E // IsOpen U}) (h : {b : countableBasis E | b.val ⊆ U.val} ⊆
        {b | b.val ⊆ V.val}) : U.val ⊆ V.val := by
      intro x hx
      obtain ⟨b, hb, hxb, hbU⟩ := (isBasis_countableBasis E).exists_subset_of_mem_open hx U.property
      exact h (show (⟨b, hb⟩ : countableBasis E).val ⊆ U.val from hbU) hxb
    exact (key U V h.subset).antisymm (key V U h.superset)
  refine h.trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero
    (le_aleph0_iff_set_countable.mpr (countable_countableBasis E))

private theorem mk_E : #E ≤ 𝔠 := by
  refine (mk_le_of_injective (f := fun x : E ↦ (x : ℕ → ℝ)) fun x y h ↦ lp.ext h).trans ?_
  rw [← power_def, mk_real, mk_nat, continuum_power_aleph0]

/-- The set with unique midsets. -/
private theorem exists_set : ∃ (X : Set E) (x₀ : E), x₀ ∈ X ∧ (∀ x ∈ X, Irrational (x 0)) ∧
    (∀ x ∈ X, ∀ y ∈ X, x 0 = y 0 → x = y) ∧ AtMostOne X ∧
    (∀ p ∈ X, ∀ q ∈ X, p ≠ q → ∃ z ∈ X, dist z p = dist z q) ∧
    ∀ U : Set E, IsOpen U → x₀ ∈ U → U ⊆ Metric.ball x₀ 1 → ∃ z ∈ X, z ∈ closure U ∧ z ∉ U := by
  obtain ⟨J, hJ⟩ : ∃ J : Type, #J = 𝔠 := ⟨ℝ, mk_real⟩
  have : Nonempty J := mk_ne_zero_iff.mp (hJ ▸ continuum_ne_zero)
  obtain ⟨A, hA, hAd⟩ := AlmostDisjointnessPrinciples.exists_ad_family_subset hJ.le infinite_univ
  let x₀ : E := v √2 0
  obtain ⟨v0, v1, v2, v3, v4⟩ := v_apply √2 0
  have h0 : Good A {x₀} := by
    refine ⟨⟨?_, ?_, ?_, ?_, ?_⟩, ?_⟩
    · rintro x rfl
      rw [v0]
      exact irrational_sqrt_two
    · rintro x rfl
      rw [v0, v1, v2]
      exact ⟨rfl, rfl⟩
    · rintro x rfl y rfl _
      rfl
    · rintro x rfl y rfl _
      rfl
    · rintro x rfl
      exact ⟨Classical.arbitrary J, fun i hi ↦ (hi (v4 i)).elim⟩
    · rintro p rfl q rfl h
      exact (h rfl).elim
  let R : {U : Set E // IsOpen U} ⊕ E × E → Set E → Set E → Prop
    | .inl U, _, S' => x₀ ∈ U.val → U.val ⊆ Metric.ball x₀ 1 →
        ∃ z ∈ S', z ∈ closure U.val ∧ z ∉ U.val
    | .inr (p, q), S, S' => p ∈ S → q ∈ S → p ≠ q → ∃ z ∈ S', dist z p = dist z q
  have hT : #({U : Set E // IsOpen U} ⊕ E × E) ≤ 𝔠 := by
    simp only [mk_sum, mk_prod, lift_id]
    exact (add_le_add mk_opens ((mul_le_mul' mk_E mk_E).trans continuum_mul_self.le)).trans
      continuum_add_self.le
  obtain ⟨X, hX, hx₀, hR⟩ := exists_transfinite hT h0
      (fun ι _ F hF h ↦ good_iUnion ι F hF h) R <| by
    intro t S hS hx hc
    have hins (z : E) (hz : Good A (insert z S)) : S ⊆ insert z S ∧ (insert z S \ S).Finite ∧
        Good A (insert z S) := by
      refine ⟨subset_insert z S, (finite_singleton z).subset ?_, hz⟩
      rintro w ⟨h | h, hw⟩
      exacts [h, (hw h).elim]
    rcases t with U | ⟨p, q⟩
    · by_cases h : x₀ ∈ U.val ∧ U.val ⊆ Metric.ball x₀ 1
      · obtain ⟨z, hz, hz1, hz2⟩ := exists_boundary_point hS hc hJ (fun j ↦ (hA j).2) hAd
          U.property h.1 h.2
        obtain ⟨h1, h2, h3⟩ := hins z hz
        exact ⟨_, h1, h2, h3, fun _ _ ↦ ⟨z, mem_insert z S, hz1, hz2⟩⟩
      · exact ⟨S, Subset.rfl, by simp, hS, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
    · by_cases h : p ∈ S ∧ q ∈ S ∧ p ≠ q
      · obtain ⟨z, hz, hzd⟩ := exists_midset_point hS hc h.1 h.2.1 h.2.2
        obtain ⟨h1, h2, h3⟩ := hins z hz
        exact ⟨_, h1, h2, h3, fun _ _ _ ↦ ⟨z, mem_insert z S, hzd⟩⟩
      · exact ⟨S, Subset.rfl, by simp, hS, fun h1 h2 h3 ↦ (h ⟨h1, h2, h3⟩).elim⟩
  refine ⟨X, x₀, hx₀, hX.1.irr, hX.1.inj₀, hX.2, fun p hp q hq hpq ↦ ?_, fun U hU h1 h2 ↦ ?_⟩
  · obtain ⟨S, S', hS, hS', h⟩ := hR (.inr (p, q)) {p, q} (toFinite _)
      (insert_subset hp (singleton_subset_iff.mpr hq))
    obtain ⟨z, hz, hd⟩ := h (hS (mem_insert _ _)) (hS (mem_insert_of_mem _ rfl)) hpq
    exact ⟨z, hS' hz, hd⟩
  · obtain ⟨S, S', -, hS', h⟩ := hR (.inl ⟨U, hU⟩) ∅ finite_empty (empty_subset _)
    obtain ⟨z, hz, hd⟩ := h h1 h2
    exact ⟨z, hS' hz, hd⟩

/-! ### The space -/

private theorem continuous_coord : Continuous fun x : E ↦ x 0 :=
  (continuous_apply 0).comp (lp.uniformContinuous_coe (E := fun _ : ℕ ↦ ℝ) (p := 2)).continuous

/-- A set that meets the boundaries of all small open sets around a point is not
zero-dimensional. -/
private theorem not_zeroDimensionalSpace {M : Type} [MetricSpace M] {X : Set M} {x₀ : M}
    (hx₀ : x₀ ∈ X) (hbd : ∀ U : Set M, IsOpen U → x₀ ∈ U → U ⊆ Metric.ball x₀ 1 →
      ∃ z ∈ X, z ∈ closure U ∧ z ∉ U) (hz : ZeroDimensionalSpace X) : False := by
  obtain ⟨K, hK, hxK, hKb⟩ := (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp
    hz).exists_subset_of_mem_open (Metric.mem_ball_self one_pos) (Metric.isOpen_ball (x :=
      (⟨x₀, hx₀⟩ : X)) (ε := 1))
  have hK : IsClopen K := hK
  -- the two parts of the space have disjoint neighbourhoods in the Hilbert space
  have hsep (K : Set X) (hK : IsClosed K) :
      Disjoint (closure (Subtype.val '' K)) (Subtype.val '' Kᶜ) := by
    refine disjoint_left.mpr ?_
    rintro _ hx ⟨x, hxK, rfl⟩
    exact hxK (hK.closure_eq ▸ closure_subtype.mpr hx)
  have h1 := hsep K hK.isClosed
  have h2 := hsep Kᶜ hK.compl.isClosed
  rw [compl_compl] at h2
  obtain ⟨U, V, hU, hV, hKU, hKV, hUV⟩ := separatedNhds_iff_disjoint.mpr
    (completely_normal h1 h2.symm)
  obtain ⟨z, hz, hzc, hzU⟩ := hbd (U ∩ Metric.ball x₀ 1) (hU.inter Metric.isOpen_ball)
    ⟨hKU ⟨_, hxK, rfl⟩, Metric.mem_ball_self one_pos⟩ inter_subset_right
  by_cases hzK : (⟨z, hz⟩ : X) ∈ K
  · exact hzU ⟨hKU ⟨_, hzK, rfl⟩, hKb hzK⟩
  · have hzV : z ∈ V := hKV ⟨_, hzK, rfl⟩
    exact disjoint_left.mp (hUV.closure_left hV) (closure_mono inter_subset_left hzc) hzV

/-- The properties of the example. -/
private theorem exists_space : ∃ (X : Type) (_ : MetricSpace X), SeparableSpace X ∧
    TotallyDisconnectedSpace X ∧ (∀ x y : X, x ≠ y → ∃! p : X, dist x p = dist y p) ∧
    ¬ ZeroDimensionalSpace X := by
  obtain ⟨X, x₀, hx₀, hirr, hinj, hone, hex, hbd⟩ := exists_set
  have := separableSpace_E
  have : SecondCountableTopology E := UniformSpace.secondCountable_of_separable E
  refine ⟨X, inferInstance, inferInstance, ?_, fun x y hxy ↦ ?_, fun hz ↦ ?_⟩
  · refine ⟨fun t _ ht x hx y hy ↦ Subtype.ext (hinj _ x.property _ y.property ?_)⟩
    have hc : IsPreconnected ((fun x : X ↦ x.val 0) '' t) :=
      ht.image _ (continuous_coord.comp continuous_subtypeVal).continuousOn
    have hlt (x y : X) (hx : x ∈ t) (hy : y ∈ t) : ¬ x.val 0 < y.val 0 := by
      intro h
      obtain ⟨q, h1, h2⟩ := exists_rat_btwn h
      obtain ⟨z, -, hz⟩ := hc.ordConnected.out (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
        ⟨h1.le, h2.le⟩
      exact hirr z z.property ⟨q, hz.symm⟩
    exact le_antisymm (not_lt.mp (hlt y x hy hx)) (not_lt.mp (hlt x y hx hy))
  · obtain ⟨z, hz, hd⟩ := hex x x.property y y.property fun h ↦ hxy (Subtype.ext h)
    refine ⟨⟨z, hz⟩, (dist_comm _ _).trans (hd.trans (dist_comm _ _)), fun w hw ↦ Subtype.ext ?_⟩
    exact hone x x.property y y.property (fun h ↦ hxy (Subtype.ext h)) w w.property z hz
      ((dist_comm _ _).trans (hw.trans (dist_comm _ _))) hd
  · exact not_zeroDimensionalSpace hx₀ hbd hz

/-- Totally disconnected subspaces of the real line are zero-dimensional. -/
private theorem zeroDimensionalSpace {X : Type} [TopologicalSpace X] [TotallyDisconnectedSpace X]
    {e : X → ℝ} (he : IsEmbedding e) : ZeroDimensionalSpace X := by
  have hgap (a b : ℝ) (hab : a < b) : ∃ c ∈ Ioo a b, c ∉ range e := by
    by_contra! hall
    have h1 : IsPreconnected (e ⁻¹' Ioo a b) := by
      rw [← he.isInducing.isPreconnected_image, image_preimage_eq_of_subset hall]
      exact isPreconnected_Ioo
    obtain ⟨c, hac, hcb⟩ := exists_between hab
    obtain ⟨d, hcd, hdb⟩ := exists_between hcb
    obtain ⟨x, hx⟩ := hall c ⟨hac, hcb⟩
    obtain ⟨y, hy⟩ := hall d ⟨hac.trans hcd, hdb⟩
    have hxy : x = y := h1.subsingleton (show e x ∈ Ioo a b from hx ▸ ⟨hac, hcb⟩)
      (show e y ∈ Ioo a b from hy ▸ ⟨hac.trans hcd, hdb⟩)
    exact hcd.ne (hx.symm.trans ((congrArg e hxy).trans hy))
  refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ hU.isOpen) fun x U hx hU ↦ ?_)
  obtain ⟨V, hV, rfl⟩ := he.isInducing.isOpen_iff.mp hU
  obtain ⟨ε, hε, hεV⟩ := Metric.isOpen_iff.mp hV _ hx
  obtain ⟨a, ha, hae⟩ := hgap (e x - ε) (e x) (by linarith)
  obtain ⟨b, hb, hbe⟩ := hgap (e x) (e x + ε) (by linarith)
  have hIcc : e ⁻¹' Ioo a b = e ⁻¹' Icc a b := by
    refine (preimage_mono Ioo_subset_Icc_self).antisymm fun y hy ↦ ?_
    exact ⟨hy.1.lt_of_ne fun h ↦ hae ⟨y, h.symm⟩, hy.2.lt_of_ne fun h ↦ hbe ⟨y, h⟩⟩
  refine ⟨e ⁻¹' Ioo a b, ⟨?_, isOpen_Ioo.preimage he.continuous⟩, ⟨ha.2, hb.1⟩, fun y hy ↦ hεV ?_⟩
  · rw [hIcc]
    exact isClosed_Icc.preimage he.continuous
  · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have h1 : a < e y ∧ e y < b := hy
    constructor <;> linarith [ha.1, hb.2]

public section

/-- TBE-OP-1043: a separable metric space in which any two points have exactly one equidistant
point need not embed in the real line. -/
theorem op1043 : ¬ PearlTopologyProceedings1.PearlBB01SeparableMetricUmpEmbedsRealLine := by
  intro h
  obtain ⟨X, _, hs, _, hu, hz⟩ := exists_space
  obtain ⟨e, he⟩ := h X hs hu
  exact hz (zeroDimensionalSpace he)

/-- TBE-OP-3090: a separable metrizable space with the unique midset property need not embed in the
real line. -/
theorem op3090 : ¬ RecentProgress2.HattoriOhtaSeparableMetricUniqueMidsetEmbedsInReal := by
  intro h
  obtain ⟨X, m, hs, _, hu, hz⟩ := exists_space
  obtain ⟨e, he⟩ := h X hs inferInstance ⟨m, rfl, fun x y hxy ↦ by
    simpa only [dist_comm] using hu x y hxy⟩
  exact hz (zeroDimensionalSpace he)

/-- TBE-OP-3836: a totally disconnected separable metric space with the unique midset property need
not be zero-dimensional. -/
theorem op3836 : ¬ PearlTopologyProceedings1.PearlE12TotallyDisconnectedSeparableMetricUmpZd := by
  intro h
  obtain ⟨X, _, hs, ht, hu, hz⟩ := exists_space
  exact hz (h X hs ht hu)

end

end TopologyByExample.OpenProblems.Resolved.UniqueMidsets
