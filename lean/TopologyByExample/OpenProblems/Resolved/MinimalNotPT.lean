/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.HahnSeriesField
import TopologyByExample.OpenProblems.Resolved.RecentProgress2
import Mathlib.Analysis.Real.Hyperreal

/-!
# A minimal group that is not a PT-group

Let `L` be a complete ordered field in which each sequence of positive elements has a positive
lower bound, and let `K` be a dense subfield with `p ∈ L \\ K`. The affine group of `K` is minimal,
and the affine group of `L` is its Raĭkov completion. All `G_δ` sets of the completion are open.
The function that tells for a pair `(b, a)` over `K` whether `b > p` is continuous, but it has no
continuous extension to `(p, 1)`. This answers TBE-OP-3963, a question of Arhangel'skii in *Recent
Progress in General Topology II*, for strong PT-groups, that is, groups that are `C`-embedded in
their `G_δ`-closure in the Raĭkov completion.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.MinimalNotPT

open AffineOrdered HahnSeriesField RecentProgress2

section General

variable {L : Type} [Field L] [LinearOrder L] [IsStrictOrderedRing L] [TopologicalSpace L]
  [OrderTopology L] (K : Subfield L)

/-- The inclusion of affine groups. -/
private def incl : Aff K →* Aff L where
  toFun x := (x.1.val, ⟨x.2.val.val, fun h ↦ x.2.property (Subtype.ext h)⟩)
  map_one' := rfl
  map_mul' _ _ := rfl

omit [LinearOrder L] [IsStrictOrderedRing L] [OrderTopology L] in
private theorem isEmbedding_incl : IsEmbedding (incl K) := by
  refine ⟨isInducing_iff_nhds.2 fun x ↦ ?_, fun x y h ↦ ?_⟩
  · refine le_antisymm (tendsto_iff_comap.1 (tendsto_iff.2 ⟨?_, ?_⟩)) ?_
    · exact (continuous_subtypeVal.comp continuous_fst').tendsto x
    · exact (continuous_subtypeVal.comp continuous_snd').tendsto x
    · have h1 : Tendsto (incl K) (comap (incl K) (𝓝 (incl K x))) (𝓝 (incl K x)) := tendsto_comap
      obtain ⟨h2, h3⟩ := tendsto_iff.1 h1
      exact (tendsto_iff (u := id)).2 ⟨tendsto_subtype_rng.2 h2, tendsto_subtype_rng.2 h3⟩
  · exact Prod.ext (Subtype.ext (congrArg (fun z : Aff L ↦ z.1) h))
      (Subtype.ext (Subtype.ext (congrArg (fun z : Aff L ↦ z.2.val) h)))

variable {K}

private theorem exists_between' (hK : Dense (K : Set L)) {x y : L} (h : x < y) :
    ∃ k : K, x < k.val ∧ k.val < y := by
  obtain ⟨k, hk, h1⟩ := hK.exists_mem_open isOpen_Ioo (nonempty_Ioo.2 h)
  exact ⟨⟨k, hk⟩, h1⟩

private theorem orderTopology (hK : Dense (K : Set L)) : OrderTopology K :=
  induced_orderTopology' (Subtype.val : K → L) Iff.rfl
    (fun {a x} h ↦ by
      obtain ⟨k, h1, h2⟩ := exists_between' hK h
      exact ⟨k, h2, h1.le⟩)
    (fun {a x} h ↦ by
      obtain ⟨k, h1, h2⟩ := exists_between' hK h
      exact ⟨k, h1, h2.le⟩)

omit [IsStrictOrderedRing L] in
private theorem dense_incl (hK : Dense (K : Set L)) : Dense (range (incl K)) := by
  intro x
  refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1
    (show U ∈ 𝓝 ((x.1, x.2) : L × {x : L // x ≠ 0}) from hU)
  obtain ⟨V, hV, hVB⟩ := (mem_nhds_induced Subtype.val x.2 B).1 hB
  obtain ⟨b, hb, hbA⟩ := mem_closure_iff_nhds.1 (hK x.1) A hA
  obtain ⟨a, ⟨haV, ha0⟩, haK⟩ := mem_closure_iff_nhds.1 (hK x.2.val) (V ∩ {0}ᶜ)
    (inter_mem hV (isClosed_singleton.isOpen_compl.mem_nhds x.2.property))
  refine ⟨incl K (⟨b, hbA⟩, ⟨⟨a, haK⟩, fun h ↦ ha0 (congrArg Subtype.val h)⟩), ?_, ⟨_, rfl⟩⟩
  exact hAB ⟨hb, hVB haV⟩

private theorem not_pt (hK : Dense (K : Set L)) (hL : Complete L) (hc : Uncountable' L) {p : L}
    (hp : p ∉ K) : IsMinimalGroup (Aff K) ∧ ¬ IsPTGroup (Aff K) := by
  classical
  have := orderTopology hK
  refine ⟨isMinimalGroup, fun h ↦ ?_⟩
  let f : Aff K → ℝ := fun x ↦ if p < x.1.val then 1 else 0
  have hf : Continuous f := by
    have h1 : IsClopen {x : Aff K | p < x.1.val} := by
      have hcont : Continuous fun x : Aff K ↦ x.1.val := continuous_subtypeVal.comp continuous_fst'
      refine ⟨?_, isOpen_lt continuous_const hcont⟩
      have : {x : Aff K | p < x.1.val} = {x | p ≤ x.1.val} := by
        ext x
        exact ⟨le_of_lt, fun h ↦ lt_of_le_of_ne h fun h' ↦ hp (h' ▸ x.1.property)⟩
      rw [this]
      exact isClosed_le continuous_const hcont
    refine continuous_const.if (fun a ha ↦ ?_) continuous_const
    rw [h1.frontier_eq] at ha
    exact ha.elim
  obtain ⟨g, hg, hgf⟩ := h.2.2 (Aff L) (incl K)
    ⟨isRaikovCompleteGroup hL, isEmbedding_incl K, dense_incl hK⟩ f hf
  have hall : ∀ x : Aff L, x ∈ gDeltaClosure (range (incl K)) := by
    rintro x _ ⟨T, hT, hTc, rfl⟩ hx
    have ho : IsOpen (⋂₀ T) := by
      rcases T.eq_empty_or_nonempty with rfl | hne
      · simp
      · obtain ⟨u, rfl⟩ := hTc.exists_eq_range hne
        rw [sInter_range]
        exact isPSpace hc u fun n ↦ hT _ ⟨n, rfl⟩
    exact mem_closure_iff_nhds.1 (dense_incl hK x) _ (ho.mem_nhds hx)
  let q : L → ℝ := fun b ↦ g ⟨(b, ⟨1, one_ne_zero⟩), hall _⟩
  have hq : Continuous q :=
    hg.comp (Continuous.subtype_mk (continuous_id.prodMk continuous_const) _)
  have hqK : ∀ b : K, q b.val = if p < b.val then 1 else 0 := fun b ↦
    hgf (b, ⟨1, one_ne_zero⟩)
  have h1 : q p = 1 := by
    have h2 : p ∈ closure {b : L | b ∈ K ∧ p < b} := by
      refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
      obtain ⟨ε, hε, hU⟩ := (nhds_basis_abs_sub_lt p).mem_iff.1 hU
      obtain ⟨k, h1, h2⟩ := exists_between' hK (lt_add_of_pos_right p hε)
      exact ⟨k.val, hU (show |k.val - p| < ε by
        rw [abs_of_pos (sub_pos.2 h1)]
        linarith), k.property, h1⟩
    have h3 : {b : L | b ∈ K ∧ p < b} ⊆ {b | q b = 1} := fun b hb ↦
      (hqK ⟨b, hb.1⟩).trans (ite_eq_left hb.2)
    exact closure_minimal h3 (isClosed_eq hq continuous_const) h2
  have h0 : q p = 0 := by
    have h2 : p ∈ closure {b : L | b ∈ K ∧ b < p} := by
      refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
      obtain ⟨ε, hε, hU⟩ := (nhds_basis_abs_sub_lt p).mem_iff.1 hU
      obtain ⟨k, h1, h2⟩ := exists_between' hK (sub_lt_self p hε)
      exact ⟨k.val, hU (show |k.val - p| < ε by
        rw [abs_of_neg (sub_neg.2 h2)]
        linarith), k.property, h2⟩
    have h3 : {b : L | b ∈ K ∧ b < p} ⊆ {b | q b = 0} := fun b hb ↦
      (hqK ⟨b, hb.1⟩).trans (ite_eq_right hb.2.not_gt)
    exact closure_minimal h3 (isClosed_eq hq continuous_const) h2
  exact one_ne_zero (h1.symm.trans h0)

end General

private theorem bounded : CountablyBounded Hyperreal := by
  intro u
  obtain ⟨δ, hδ, h⟩ := Solutions.TbeOp3286.common_radius (fun n ↦ (|u n| + 1)⁻¹) fun n ↦ by
    positivity
  refine ⟨δ⁻¹, fun n ↦ ?_⟩
  have h1 : |u n| + 1 < δ⁻¹ := (lt_inv_comm₀ hδ (by positivity)).1 (h n)
  exact (le_abs_self _).trans_lt ((lt_add_one _).trans h1)

/-- There is a minimal Hausdorff group that is not a PT-group. -/
public theorem op3963 : ¬ RecentProgress2.ArhangelskiiMinimalGroupIsPT := by
  intro h
  obtain ⟨p, hp⟩ := exists_notMem_K bounded
  obtain ⟨h1, h2⟩ := not_pt (dense_K bounded) (complete bounded) (uncountable bounded) hp
  exact h2 (h _ h1.1 h1.2.1 h1)

end TopologyByExample.OpenProblems.Resolved.MinimalNotPT
