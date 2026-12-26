/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.UnitInterval
import TopologyByExample.OpenProblems.Resolved.LeavingComponents
import Mathlib.Order.Preorder.Chain
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Real
import Mathlib.Tactic

/-!
# Order arcs in hyperspaces of continua

Let `X` be a compact metric space. We work in the space of nonempty compact subsets of `X` with the
Hausdorff metric, ordered by inclusion. We show that the connected sets form a closed subset, that
there is a continuous strictly increasing real function on the hyperspace, and that there are order
arcs: let `F` be a closed set of compact sets such that between any two members `A < B` there is a
third one. Then any two members `A ≤ B` are joined by a continuous increasing path in `F`. The set
of all subcontinua is such a set `F`.

The order arc is a maximal chain, which is mapped onto an interval by the strictly increasing
function.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SemiKelley

/-! ### Order arcs in partially ordered spaces -/

section Order

variable {T : Type*} [PartialOrder T] [TopologicalSpace T] [CompactSpace T] [OrderClosedTopology T]

/-- A compact ordered space with a least and a greatest element in which there are elements between
any two elements contains an increasing path which is parametrized by a given function. -/
private theorem exists_path {μ : T → ℝ} (hμ : Continuous μ) (hm : StrictMono μ)
    (hd : ∀ a b : T, a < b → ∃ c, a < c ∧ c < b) {A B : T} (hA : ∀ x, A ≤ x) (hB : ∀ x, x ≤ B) :
    ∃ φ : I → T, Monotone φ ∧ φ 0 = A ∧ φ 1 = B ∧
      ∀ s : I, μ (φ s) = (1 - (s : ℝ)) * μ A + s * μ B := by
  obtain ⟨M⟩ : Nonempty (Flag T) := inferInstance
  have hT : T2Space T := OrderClosedTopology.to_t2Space
  have hmem {x : T} (h : ∀ y ∈ M, x ≤ y ∨ y ≤ x) : x ∈ M := by
    have h1 := M.maxChain.2 (M.chain_le.insert fun b hb _ ↦ h b hb) (subset_insert x _)
    change x ∈ (M : Set T)
    rw [h1]
    exact mem_insert x _
  have hAM : A ∈ M := hmem fun y _ ↦ Or.inl (hA y)
  have hBM : B ∈ M := hmem fun y _ ↦ Or.inr (hB y)
  have hcl : IsClosed (M : Set T) := by
    have h1 : (M : Set T) = ⋂ y ∈ (M : Set T), {x | x ≤ y ∨ y ≤ x} := by
      refine subset_antisymm (fun x hx ↦ mem_iInter₂.2 fun y hy ↦ M.le_or_le hx hy) fun x hx ↦ ?_
      exact hmem fun y hy ↦ mem_iInter₂.1 hx y hy
    rw [h1]
    exact isClosed_biInter fun y _ ↦ isClosed_Iic.union isClosed_Ici
  have hle {x y : T} (hx : x ∈ M) (hy : y ∈ M) (h : μ x ≤ μ y) : x ≤ y := by
    rcases M.le_or_le hx hy with h1 | h1
    · exact h1
    · rcases h1.eq_or_lt with rfl | h2
      · exact h1
      · exact ((hm h2).not_ge h).elim
  -- the function maps the chain onto an interval
  have hsurj (t : ℝ) (h0 : μ A ≤ t) (h1 : t ≤ μ B) : ∃ x ∈ M, μ x = t := by
    by_contra! hne
    obtain ⟨a, ⟨haM, hat⟩, ha⟩ := (hcl.inter (isClosed_le hμ continuous_const :
      IsClosed {x | μ x ≤ t})).isCompact.exists_isMaxOn ⟨A, hAM, h0⟩ hμ.continuousOn
    obtain ⟨b, ⟨hbM, hbt⟩, hb⟩ := (hcl.inter (isClosed_le continuous_const hμ :
      IsClosed {x | t ≤ μ x})).isCompact.exists_isMinOn ⟨B, hBM, h1⟩ hμ.continuousOn
    have hat : μ a < t := lt_of_le_of_ne hat (hne a haM)
    have hbt : t < μ b := lt_of_le_of_ne hbt (hne b hbM).symm
    obtain ⟨c, hac, hcb⟩ := hd a b (lt_of_le_of_ne (hle haM hbM (hat.trans hbt).le)
      fun h ↦ (hat.trans hbt).ne (congrArg μ h))
    have hcM : c ∈ M := by
      refine hmem fun y hy ↦ ?_
      rcases le_total (μ y) t with h2 | h2
      · exact Or.inr ((hle hy haM (ha ⟨hy, h2⟩)).trans hac.le)
      · exact Or.inl (hcb.le.trans (hle hbM hy (hb ⟨hy, h2⟩)))
    rcases le_total (μ c) t with h2 | h2
    · exact (hm hac).not_ge (ha ⟨hcM, h2⟩)
    · exact (hm hcb).not_ge (hb ⟨hcM, h2⟩)
  have hAB : μ A ≤ μ B := hm.monotone (hA B)
  choose φ hφ hφμ using fun s : I ↦ hsurj ((1 - (s : ℝ)) * μ A + s * μ B)
    (by nlinarith [s.property.1, mul_le_mul_of_nonneg_left hAB s.property.1])
    (by nlinarith [s.property.2, mul_le_mul_of_nonneg_left hAB (sub_nonneg.2 s.property.2)])
  refine ⟨φ, fun s t hst ↦ hle (hφ s) (hφ t) ?_, ?_, ?_, hφμ⟩
  · rw [hφμ, hφμ]
    have h1 : (s : ℝ) ≤ t := hst
    nlinarith [mul_le_mul_of_nonneg_left hAB (sub_nonneg.2 h1)]
  · refine ((hA _).antisymm (hle (hφ 0) hAM ?_)).symm
    rw [hφμ]
    simp
  · refine (hB _).antisymm (hle hBM (hφ 1) ?_)
    rw [hφμ]
    simp

/-- An increasing path is continuous if a strictly increasing function is continuous on it. -/
public theorem continuous_of_monotone {μ : T → ℝ} (hμ : Continuous μ) (hm : StrictMono μ)
    {φ : I → T} (hφ : Monotone φ) (h : Continuous fun s ↦ μ (φ s)) : Continuous φ := by
  have hT : T2Space T := OrderClosedTopology.to_t2Space
  refine continuous_iff_ultrafilter.2 fun s g hg ↦ ?_
  have h1 : Tendsto φ g (𝓝 (g.map φ).lim) := (g.map φ).le_nhds_lim
  have h2 : μ (g.map φ).lim = μ (φ s) :=
    tendsto_nhds_unique ((hμ.tendsto _).comp h1) ((h.tendsto s).comp hg)
  suffices (g.map φ).lim = φ s by rwa [this] at h1
  have h3 : (∀ᶠ t in g, t ≤ s) ∨ ∀ᶠ t in g, s ≤ t :=
    Ultrafilter.eventually_or.1 (.of_forall fun t ↦ le_total t s)
  rcases h3 with h3 | h3
  · have h4 : (g.map φ).lim ≤ φ s := le_of_tendsto h1 (h3.mono fun t ht ↦ hφ ht)
    exact h4.eq_of_not_lt fun h5 ↦ (hm h5).ne h2
  · have h4 : φ s ≤ (g.map φ).lim := ge_of_tendsto h1 (h3.mono fun t ht ↦ hφ ht)
    exact (h4.eq_of_not_lt fun h5 ↦ (hm h5).ne h2.symm).symm

end Order

variable {X : Type*} [MetricSpace X]

/-! ### The Hausdorff distance -/

/-- Every point of the first set has distance at most `δ` from a point of the second set. -/
@[expose] public def Near (δ : ℝ) (A B : NonemptyCompacts X) : Prop :=
  ∀ a ∈ A, ∃ b ∈ B, dist a b ≤ δ

public theorem dist_le_iff {A B : NonemptyCompacts X} {δ : ℝ} (hδ : 0 ≤ δ) :
    dist A B ≤ δ ↔ Near δ A B ∧ Near δ B A := by
  have key {A B : NonemptyCompacts X} (h : dist A B ≤ δ) : Near δ A B := by
    intro a ha
    obtain ⟨b, hb, hab⟩ := B.isCompact.exists_infDist_eq_dist B.nonempty a
    refine ⟨b, hb, ?_⟩
    rw [← hab]
    exact (Metric.infDist_le_hausdorffDist_of_mem ha
      (Metric.hausdorffEDist_ne_top_of_nonempty_of_bounded A.nonempty B.nonempty
        A.isCompact.isBounded B.isCompact.isBounded)).trans h
  exact ⟨fun h ↦ ⟨key h, key (dist_comm A B ▸ h)⟩, fun h ↦
    Metric.hausdorffDist_le_of_mem_dist hδ h.1 h.2⟩

public theorem Near.trans {δ ε : ℝ} {A B C : NonemptyCompacts X} (h : Near δ A B)
    (h' : Near ε B C) : Near (δ + ε) A C := by
  intro a ha
  obtain ⟨b, hb, hab⟩ := h a ha
  obtain ⟨c, hc, hbc⟩ := h' b hb
  exact ⟨c, hc, (dist_triangle a b c).trans (add_le_add hab hbc)⟩

public theorem Near.mono {δ ε : ℝ} {A A' B B' : NonemptyCompacts X} (h : Near δ A B) (hA : A' ≤ A)
    (hB : B ≤ B') (hδ : δ ≤ ε) : Near ε A' B' := by
  intro a ha
  obtain ⟨b, hb, hab⟩ := h a (hA ha)
  exact ⟨b, hB hb, hab.trans hδ⟩

public theorem near_of_le {δ : ℝ} (hδ : 0 ≤ δ) {A B : NonemptyCompacts X} (h : A ≤ B) :
    Near δ A B := fun a ha ↦ ⟨a, h ha, by rwa [dist_self]⟩

/-! ### Connected sets -/

/-- The set of nonempty compact connected sets. -/
@[expose] public def Continua (X : Type*) [MetricSpace X] : Set (NonemptyCompacts X) :=
  {K | IsPreconnected (K : Set X)}

public theorem isClosed_continua : IsClosed (Continua X) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro F hF
  have h1 : ¬ IsPreconnected (F : Set X) := hF
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed F.isCompact.isClosed] at h1
  push Not at h1
  obtain ⟨P, Q, hP, hQ, hPQ, hd, hP', hQ'⟩ := h1
  obtain ⟨U, V, hU, hV, hPU, hQV, hUV⟩ := normal_separation hP hQ hd
  refine ⟨{F | (F : Set X) ⊆ U ∪ V} ∩ ({F | ((F : Set X) ∩ U).Nonempty} ∩
    {F | ((F : Set X) ∩ V).Nonempty}), ?_,
    (NonemptyCompacts.isOpen_subsets_of_isOpen (hU.union hV)).inter
      ((NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU).inter
        (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hV)),
    hPQ.trans (union_subset_union hPU hQV), ?_, ?_⟩
  · rintro G ⟨h1, h2, h3⟩ hG
    have hG : IsPreconnected (G : Set X) := hG
    obtain ⟨x, -, hx1, hx2⟩ := hG U V hU hV h1 h2 h3
    exact disjoint_left.1 hUV hx1 hx2
  · obtain ⟨x, hx, hx'⟩ := not_subset.1 hQ'
    exact ⟨x, hx, hPU ((hPQ hx).resolve_right hx')⟩
  · obtain ⟨x, hx, hx'⟩ := not_subset.1 hP'
    exact ⟨x, hx, hQV ((hPQ hx).resolve_left hx')⟩

variable [CompactSpace X]

/-- There is a continuum between two nested continua. -/
public theorem exists_between {A B : NonemptyCompacts X} (hA : A ∈ Continua X)
    (hB : B ∈ Continua X) (h : A < B) : ∃ C ∈ Continua X, A < C ∧ C < B := by
  have hA : IsPreconnected (A : Set X) := hA
  obtain ⟨b, hb, hbA⟩ := exists_mem_notMem_of_lt h
  obtain ⟨O, O', hO, hO', hAO, hbO, hd⟩ := SeparatedNhds.of_isCompact_isCompact A.isCompact
    (isCompact_singleton (x := b)) (disjoint_singleton_right.2 hbA)
  have hbO : b ∉ closure O := fun h ↦ disjoint_left.1 (hd.closure_left hO') h (hbO rfl)
  obtain ⟨a, ha⟩ := A.nonempty
  obtain ⟨C, hC, hCc, hCp, haC, hCO⟩ := LeavingComponents.exists_leaving B.isCompact.isClosed hB hO
    (fun h ↦ hbO (subset_closure (h hb))) ⟨h.le ha, hAO ha⟩
  -- the union with the smaller continuum
  let D : NonemptyCompacts X := A ⊔ ⟨⟨C, hCc⟩, ⟨a, haC⟩⟩
  have hD : (D : Set X) = (A : Set X) ∪ C := rfl
  refine ⟨D, hA.union a ha haC hCp, lt_of_le_not_ge le_sup_left fun h1 ↦ ?_,
    lt_of_le_not_ge (sup_le h.le fun x hx ↦ (hC hx).1) fun h1 ↦ ?_⟩
  · obtain ⟨c, hc, hcO⟩ := not_subset.1 hCO
    exact hcO (hAO (h1 (Or.inr hc)))
  · rcases h1 hb with h2 | h2
    · exact hbA h2
    · exact hbO (hC h2).2

/-! ### A strictly increasing function -/

/-- There is a continuous strictly increasing function on the hyperspace. -/
public theorem exists_strictMono [Nonempty X] :
    ∃ μ : NonemptyCompacts X → ℝ, Continuous μ ∧ StrictMono μ := by
  obtain ⟨D, hD⟩ : ∃ D, ∀ x y : X, dist x y ≤ D :=
    ⟨Metric.diam (univ : Set X), fun x y ↦
      Metric.dist_le_diam_of_mem isCompact_univ.isBounded (mem_univ x) (mem_univ y)⟩
  have hb (x : X) (K : NonemptyCompacts X) : ‖Metric.infDist x K‖ ≤ D := by
    obtain ⟨y, hy⟩ := K.nonempty
    rw [Real.norm_of_nonneg Metric.infDist_nonneg]
    exact (Metric.infDist_le_dist_of_mem hy).trans (hD x y)
  have hs : Summable fun n : ℕ ↦ (1 / 2 : ℝ) ^ n * D := summable_geometric_two.mul_right D
  have hb' (n : ℕ) (K : NonemptyCompacts X) :
      ‖(1 / 2 : ℝ) ^ n * Metric.infDist (denseSeq X n) K‖ ≤ (1 / 2 : ℝ) ^ n * D := by
    rw [norm_mul, Real.norm_of_nonneg (by positivity)]
    exact mul_le_mul_of_nonneg_left (hb _ K) (by positivity)
  refine ⟨fun K ↦ -∑' n : ℕ, (1 / 2 : ℝ) ^ n * Metric.infDist (denseSeq X n) K,
    (continuous_tsum (fun n ↦ continuous_const.mul
      (NonemptyCompacts.lipschitz_infDist_const _).continuous) hs hb').neg, fun A B hAB ↦ ?_⟩
  refine neg_lt_neg ?_
  obtain ⟨b, hb₁, hbA⟩ := exists_mem_notMem_of_lt hAB
  have hpos : 0 < Metric.infDist b A :=
    (A.isCompact.isClosed.notMem_iff_infDist_pos A.nonempty).1 hbA
  obtain ⟨n, hbn⟩ := (denseRange_denseSeq X).exists_dist_lt b (half_pos hpos)
  refine Summable.tsum_lt_tsum (i := n) (fun m ↦ mul_le_mul_of_nonneg_left
    (Metric.infDist_le_infDist_of_subset hAB.le A.nonempty) (by positivity)) ?_
    (hs.of_norm_bounded fun m ↦ hb' m B) (hs.of_norm_bounded fun m ↦ hb' m A)
  refine mul_lt_mul_of_pos_left ?_ (by positivity)
  have h1 : Metric.infDist (denseSeq X n) B ≤ dist (denseSeq X n) b :=
    Metric.infDist_le_dist_of_mem hb₁
  have h2 : Metric.infDist b A ≤ Metric.infDist (denseSeq X n) A + dist b (denseSeq X n) :=
    Metric.infDist_le_infDist_add_dist
  rw [dist_comm] at h1
  linarith

/-! ### Order arcs -/

/-- A closed set of compact sets which contains sets between any two of its members contains an
order arc between any two nested members. -/
public theorem exists_orderArc {μ : NonemptyCompacts X → ℝ} (hμ : Continuous μ)
    (hm : StrictMono μ) {F : Set (NonemptyCompacts X)} (hF : IsClosed F)
    (hd : ∀ A ∈ F, ∀ B ∈ F, A < B → ∃ C ∈ F, A < C ∧ C < B) {A B : NonemptyCompacts X}
    (hA : A ∈ F) (hB : B ∈ F) (hAB : A ≤ B) :
    ∃ φ : I → NonemptyCompacts X, Continuous φ ∧ Monotone φ ∧ (∀ s, φ s ∈ F) ∧ φ 0 = A ∧ φ 1 = B ∧
      ∀ s : I, μ (φ s) = (1 - (s : ℝ)) * μ A + s * μ B := by
  have hc : CompactSpace ↥(F ∩ Icc A B) :=
    isCompact_iff_compactSpace.1 (hF.inter isClosed_Icc).isCompact
  obtain ⟨φ, h1, h2, h3, h4⟩ := exists_path (T := ↥(F ∩ Icc A B)) (μ := fun K ↦ μ K.val)
    (hμ.comp continuous_subtypeVal) (fun _ _ h ↦ hm h) (fun a b hab ↦ by
      obtain ⟨c, hc, hac, hcb⟩ := hd _ a.property.1 _ b.property.1 hab
      exact ⟨⟨c, hc, a.property.2.1.trans hac.le, hcb.le.trans b.property.2.2⟩, hac, hcb⟩)
    (A := ⟨A, hA, le_rfl, hAB⟩) (B := ⟨B, hB, hAB, le_rfl⟩) (fun x ↦ x.property.2.1)
    fun x ↦ x.property.2.2
  have h5 : Monotone fun s ↦ (φ s).val := fun s t h ↦ h1 h
  refine ⟨fun s ↦ (φ s).val, continuous_of_monotone hμ hm h5 ?_, h5, fun s ↦ (φ s).property.1,
    congrArg Subtype.val h2, congrArg Subtype.val h3, h4⟩
  simp only [h4]
  fun_prop

end TopologyByExample.OpenProblems.Resolved.SemiKelley
