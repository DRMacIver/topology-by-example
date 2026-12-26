/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37
import TopologyByExample.Theorems.DendriteFixed
import TopologyByExample.Theorems.SparseTwin017
import TopologyByExample.OpenProblems.Resolved.CoherentContinua
import Mathlib.Tactic
import Mathlib.Topology.PartitionOfUnity

/-!
# Absolute retracts for hereditarily unicoherent continua

Let `X` be a metric continuum which is a retract of every hereditarily unicoherent metric continuum
containing it. We show that `X` is tree-like and has the fixed point property. This answers two
questions of Charatonik, Charatonik and Prajs.

For the fixed point property let `T` be a finite tree with maps from `X` to `T` and from `T` to a
neighbourhood of `X` whose composition is close to the identity. As `X` is an absolute retract, the
second map is close to a map to `X`. A map from `X` to itself gives a map from `T` to itself, and
the fixed point of the latter gives a point of `X` which is moved only a little.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TreeFamilies

open Labels TreeLike

/-- Realizations of finite trees are dendrites. -/
private theorem dendriteSpace_realization {V : Type} [Fintype V] {G : SimpleGraph V}
    (hG : G.IsTree) : DendriteSpace (Realization G) := by
  classical
  have : CompactSpace (Realization G) := isCompact_iff_compactSpace.1 isCompact_realization
  have hconn : ConnectedSpace (Realization G) := connectedSpace_realization hG.connected
  let P : Type := {b : V × V // b.1 = b.2 ∨ G.Adj b.1 b.2}
  let _ : TopologicalSpace P := ⊥
  have : DiscreteTopology P := ⟨rfl⟩
  have hmem : ∀ (b : P) (t : unitInterval), segPoint b.val.1 b.val.2 t ∈ realization G :=
    fun b t ↦ by
      rcases b.property with h | h
      · have h1 : segPoint b.val.1 b.val.2 (t : ℝ) = Pi.single b.val.2 1 := by
          rw [h, segPoint, ← add_smul, sub_add_cancel, one_smul]
        rw [h1]
        exact single_mem_realization _
      · exact segPoint_mem_realization h t.property.1 t.property.2
  let g : P × unitInterval → Realization G := fun b ↦ ⟨segPoint b.1.val.1 b.1.val.2 b.2, hmem _ _⟩
  have hg : Continuous g := by
    refine Continuous.subtype_mk (continuous_prod_of_discrete_left.2 fun b ↦ ?_) _
    simp only [segPoint]
    fun_prop
  have hs : Surjective g := fun x ↦ by
    rcases eq_single_or_segPoint x.property with ⟨v, hv⟩ | ⟨a, b, hab, h0, h1, h⟩
    · exact ⟨(⟨(v, v), .inl rfl⟩, 0), Subtype.ext (by simp [g, segPoint, hv])⟩
    · exact ⟨(⟨(a, b), .inr hab⟩, ⟨_, h0, h1⟩), Subtype.ext h.symm⟩
  have : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  have hl : LocallyConnectedSpace (Realization G) :=
    (hg.isClosedMap.isQuotientMap hg hs).isCoinducing.locallyConnectedSpace
  refine ⟨inferInstance, inferInstance, hconn, hl, ?_⟩
  rcases subsingleton_or_nontrivial (Realization G) with h | h
  · intro f hf
    exact (Circle.neg_ne_self 1).symm (hf (Subsingleton.elim _ _))
  · have h1 : Opit2Ch18To37.IsTreeLikeContinuum (Realization G) :=
      ⟨⟨⟨h, inferInstance, hconn, inferInstance⟩, inferInstance⟩,
        hasTreeRefinements_of_treeCovers (hasTreeCovers_realization hG)⟩
    have h2 := Solutions.TbeOp0250.hereditary h1
    refine HereditarilyUnicoherentSpace.noSimpleClosedCurve fun A B hA hA' hB hB' ↦ ?_
    rcases A.eq_empty_or_nonempty with rfl | hAn
    · simp [isPreconnected_empty]
    rcases B.eq_empty_or_nonempty with rfl | hBn
    · simp [isPreconnected_empty]
    exact h2.2 A B ⟨hA, hAn, hA'⟩ ⟨hB, hBn, hB'⟩

/-- Approximation of a tree-like continuum by trees. -/
private theorem exists_tree {X E : Type} [MetricSpace X] [CompactSpace X]
    [NormedAddCommGroup E] [NormedSpace ℝ E] (hX : HasTreeCovers X) {e : X → E}
    (he : Isometry e) {ε : ℝ} (hε : 0 < ε) :
    ∃ (T : Type) (_ : MetricSpace T) (_ : CompactSpace T) (_ : ConnectedSpace T)
      (φ : C(T, E)) (p : C(X, T)), Unicoherent T ∧ FixedPointProperty T ∧
        (∀ t, ∃ x, dist (φ t) (e x) < ε) ∧ ∀ x, dist (φ (p x)) (e x) < ε := by
  classical
  obtain ⟨s, -, hs, hsc⟩ := isCompact_univ.finite_cover_balls (X := X) (by positivity : 0 < ε / 5)
  have : Finite s := hs.to_subtype
  obtain ⟨k, ⟨f⟩⟩ := Finite.exists_equiv_fin s
  obtain ⟨V, _, G, U, hU, hsmall⟩ := hX k (fun i ↦ Metric.ball (f.symm i : X) (ε / 5))
    (fun _ ↦ Metric.isOpen_ball) (eq_univ_of_forall fun x ↦ by
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hsc (mem_univ x))
      exact mem_iUnion.2 ⟨f ⟨y, hy⟩, by simpa using hxy⟩)
  have hdiam : ∀ v, ∀ x ∈ U v, ∀ y ∈ U v, dist x y < 2 * (ε / 5) := fun v x hx y hy ↦ by
    obtain ⟨i, hi⟩ := hsmall v
    have h1 := Metric.mem_ball.1 (hi hx)
    have h2 := Metric.mem_ball'.1 (hi hy)
    linarith [dist_triangle x (f.symm i : X) y]
  choose c hc using hU.nonempty
  have hT := dendriteSpace_realization hU.isTree
  have := hT.1
  have := hT.2.2.1
  -- the map from the tree
  let φ : C(Realization G, E) := ⟨fun t ↦ ∑ v, t.val v • e (c v),
    continuous_finsetSum _ fun v _ ↦
      ((continuous_apply v).comp continuous_subtypeVal).smul continuous_const⟩
  have hφ : ∀ (t : Realization G) (z : E) (r : ℝ), (∀ v, t.val v ≠ 0 → dist (e (c v)) z ≤ r) →
      dist (φ t) z ≤ r := fun t z r h ↦ by
    obtain ⟨h0, h1, -⟩ := t.property
    have h2 : φ t - z = ∑ v, t.val v • (e (c v) - z) := by
      simp only [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul, h1, one_smul]
      rfl
    rw [dist_eq_norm, h2]
    calc ‖∑ v, t.val v • (e (c v) - z)‖ ≤ ∑ v, t.val v * r := by
          refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun v _ ↦ ?_)
          rw [norm_smul, Real.norm_of_nonneg (h0 v), ← dist_eq_norm]
          by_cases hv : t.val v = 0
          · simp [hv]
          · exact mul_le_mul_of_nonneg_left (h v hv) (h0 v)
      _ = r := by rw [← Finset.sum_mul, h1, one_mul]
  -- the map to the tree
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ U hU.isOpen hU.iUnion_eq.ge
  have hρU : ∀ v x, ρ v x ≠ 0 → x ∈ U v := fun v x h ↦ hρ v (subset_closure h)
  have hmem : ∀ x, (fun v ↦ ρ v x) ∈ realization G := fun x ↦ by
    have hsum : ∑ v, ρ v x = 1 := by
      rw [← finsum_eq_sum_of_fintype]
      exact ρ.sum_eq_one (mem_univ x)
    refine ⟨fun v ↦ ρ.nonneg v x, hsum, ?_⟩
    obtain ⟨a, ha⟩ : ∃ a, ρ a x ≠ 0 := by
      by_contra! h
      simp [h] at hsum
    by_cases hb : ∃ b, b ≠ a ∧ ρ b x ≠ 0
    · obtain ⟨b, hba, hb⟩ := hb
      refine ⟨a, b, .inr ((hU.adj_iff a b hba.symm).2 ⟨x, hρU a x ha, hρU b x hb⟩),
        fun u hua hub ↦ ?_⟩
      by_contra hu
      exact (hU.inter_inter_eq_empty a b u hba.symm hub.symm hua.symm).le
        ⟨⟨hρU a x ha, hρU b x hb⟩, hρU u x hu⟩
    · push Not at hb
      exact ⟨a, a, .inl rfl, fun u hu _ ↦ hb u hu⟩
  let p : C(X, Realization G) := ⟨fun x ↦ ⟨fun v ↦ ρ v x, hmem x⟩, by fun_prop⟩
  refine ⟨Realization G, inferInstance, inferInstance, inferInstance, φ, p, ?_,
    hT.fixedPointProperty, fun t ↦ ?_, fun x ↦ ?_⟩
  · have := hT.2.2.2.1
    exact fun A B hA hA' hB hB' ↦
      hereditarilyUnicoherentSpace_iff_noSimpleClosedCurve.2 hT.2.2.2.2 A B hA hA' hB hB'
  · obtain ⟨-, -, a, b, hab, hsupp⟩ := t.property
    obtain ⟨y, hya, hyb⟩ : (U a ∩ U b).Nonempty := by
      rcases hab with rfl | hab
      · exact ⟨c a, hc a, hc a⟩
      · exact (hU.adj_iff a b hab.ne).1 hab
    refine ⟨y, (hφ t (e y) (2 * (ε / 5)) fun v hv ↦ ?_).trans_lt (by linarith)⟩
    rw [he.dist_eq]
    by_cases h1 : v = a
    · exact (hdiam a _ (h1 ▸ hc v) _ hya).le
    by_cases h2 : v = b
    · exact (hdiam b _ (h2 ▸ hc v) _ hyb).le
    · exact (hv (hsupp v h1 h2)).elim
  · refine (hφ (p x) (e x) (2 * (ε / 5)) fun v hv ↦ ?_).trans_lt (by linarith)
    rw [he.dist_eq]
    exact (hdiam v _ (hc v) _ (hρU v x hv)).le

/-- Tree-like absolute retracts have the fixed point property. -/
private theorem IsRetractHU.exists_fixed {X : Type} [MetricSpace X] [CompactSpace X]
    [ConnectedSpace X] (hX : IsRetractHU X) (uX : Unicoherent X) (hT : HasTreeCovers X)
    {g : X → X} (hg : Continuous g) : ∃ x, g x = x := by
  obtain ⟨e, he⟩ := exists_isometry X
  choose T _ _ _ φ p uT fT h1 h2 using fun n : ℕ ↦
    exists_tree hT he (by positivity : (0 : ℝ) < 1 / (n + 1))
  have hlim : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, 1 / ((n : ℝ) + 1) < ε := fun ε hε ↦
    tendsto_one_div_add_atTop_nhds_zero_nat.eventually_lt_const hε
  obtain ⟨ψ, hψ⟩ := hX.exists_close uX uT he.continuous he.injective φ fun ε hε ↦ by
    filter_upwards [hlim ε hε] with n hn t
    obtain ⟨x, hx⟩ := h1 n t
    exact ⟨x, hx.trans hn⟩
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isMinOn (univ_nonempty (α := X))
    (f := fun x ↦ dist (g x) x) (by fun_prop)
  refine ⟨x, ?_⟩
  by_contra hne
  have hpos : 0 < dist (g x) x := dist_pos.2 hne
  obtain ⟨n, hn, hn'⟩ := ((hlim _ (half_pos hpos)).and (hψ _ (half_pos hpos))).exists
  obtain ⟨t, ht⟩ := (fT n).out (fun t ↦ p n (g (ψ n t))) (by fun_prop)
  have h3 := h2 n (g (ψ n t))
  rw [ht] at h3
  have h4 := hn' t
  have h5 : dist (g x) x ≤ dist (g (ψ n t)) (ψ n t) := hx (mem_univ (ψ n t))
  rw [← he.dist_eq (g (ψ n t))] at h5
  rw [dist_comm] at h3
  linarith [dist_triangle (e (g (ψ n t))) (φ n t) (e (ψ n t))]

section

variable {X : Type} [TopologicalSpace X]

private theorem unicoherent (h : IsHereditarilyUnicoherent X) : Unicoherent X := by
  intro A B hA hA' hB hB'
  rcases A.eq_empty_or_nonempty with rfl | hAn
  · simp [isPreconnected_empty]
  rcases B.eq_empty_or_nonempty with rfl | hBn
  · simp [isPreconnected_empty]
  exact h.2 A B ⟨hA, hAn, hA'⟩ ⟨hB, hBn, hB'⟩

private theorem isRetractHU (hX : IsMetricContinuum X)
    (h : ∀ (Y : Type) [TopologicalSpace Y] (e : X → Y),
      IsMetricContinuum Y → IsHereditarilyUnicoherent Y → IsEmbedding e →
      ∃ r : Y → X, Continuous r ∧ ∀ x : X, r (e x) = x) : IsRetractHU X := by
  intro Y _ _ _ _ i uY hi
  have := hX.1.1
  have hY : IsContinuum Y := ⟨hi.injective.nontrivial, inferInstance, inferInstance, inferInstance⟩
  exact h Y i ⟨hY, inferInstance⟩ ⟨hY, fun A B hA hB ↦
    uY A B hA.1 hA.2.isPreconnected hB.1 hB.2.isPreconnected⟩ hi

end

/-- Every absolute retract for the class of hereditarily unicoherent metric continua is
tree-like. -/
public theorem op2080 : PearlTopologyProceedings2.PrajsArForHereditarilyUnicoherentIsTreeLike := by
  intro X _ hX hU h
  have := hX.1.2.1
  have := hX.1.2.2.1
  have := hX.2
  let := metrizableSpaceMetric X
  have hr := isRetractHU hX h
  exact ⟨hX, hasTreeRefinements_of_treeCovers
    (hasTreeCovers (unicoherent hU) (hr.coherent (unicoherent hU)))⟩

/-- Every absolute retract for the class of hereditarily unicoherent metric continua has the fixed
point property. -/
public theorem op2899 : Opit2Ch18To37.CharatonikPrajsArForHereditarilyUnicoherentFpp := by
  intro X _ hX hU h g hg
  have := hX.1.2.1
  have := hX.1.2.2.1
  have := hX.2
  let := metrizableSpaceMetric X
  have hr := isRetractHU hX h
  exact hr.exists_fixed (unicoherent hU)
    (hasTreeCovers (unicoherent hU) (hr.coherent (unicoherent hU))) hg

end TopologyByExample.OpenProblems.Resolved.TreeFamilies
