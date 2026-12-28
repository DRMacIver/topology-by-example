/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.OpenProblems.Resolved.Attach
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp3216
import TopologyByExample.OpenProblems.Resolved.EberleinThin

/-!
# An Eberlein compactum built from a set of reals with countable nowhere dense subsets

Let `X` be a subset of the unit interval. Attach to the interval one isolated point over each point
of `X`; the result is a subspace of the Alexandroff duplicate of the interval, and an Eberlein
compactum of weight at least the cardinality of `X`. If `X` meets every nowhere dense set in a
countable set, then all closed zero-dimensional subspaces of this compactum are metrizable: if such
a subspace contained uncountably many isolated points, it would contain an interval.

The example is Example 4.7 of W. Marciszewski, *On two problems concerning Eberlein compacta*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.EberleinLuzin

open Attach

variable (X : Set unitInterval)

/-- The attaching maps: the isolated point with index `x` lies over `x`. -/
def att (x : X) (_ : Unit) : unitInterval := x

theorem continuous_att (x : X) : Continuous (att X x) := continuous_const

/-- The unit interval with an isolated point over each point of `X`. -/
abbrev Dup : Type := Space (att X)

instance : CompactSpace (Dup X) := compactSpace (continuous_att X)

variable {X}

/-- The coordinates of the embedding into a cube. -/
noncomputable def emb (z : Dup X) : Option X → unitInterval
  | none => proj (att X) z
  | some x => (range (block (att X) x)).indicator (fun _ ↦ 1) z

theorem emb_base (b : unitInterval) (x : X) : emb (base (att X) b) (some x) = 0 := by
  have h : base (att X) b ∉ range (block (att X) x) := by
    rintro ⟨p, hp⟩
    exact block_ne_base _ _ _ _ hp
  exact indicator_of_notMem h (fun _ ↦ (1 : unitInterval))

theorem emb_block (x : X) : emb (block (att X) x ()) (some x) = 1 :=
  indicator_of_mem (mem_range_self ()) (fun _ : Dup X ↦ (1 : unitInterval))

theorem emb_block_of_ne {x y : X} (h : x ≠ y) : emb (block (att X) x ()) (some y) = 0 := by
  have h : block (att X) x () ∉ range (block (att X) y) := by
    rintro ⟨p, hp⟩
    exact h (block_index _ hp).symm
  exact indicator_of_notMem h (fun _ ↦ (1 : unitInterval))

theorem continuous_emb : Continuous (emb (X := X)) := by
  refine continuous_pi fun c ↦ ?_
  cases c with
  | none => exact continuous_proj _
  | some x =>
    exact continuous_const.indicator fun a ha ↦ by
      rw [(isClopen_range_block (continuous_att X) x).frontier_eq] at ha
      exact ha.elim

theorem emb_injective : Function.Injective (emb (X := X)) := by
  intro z z' h
  rcases cases (att X) z with ⟨b, rfl⟩ | ⟨x, ⟨⟩, rfl⟩ <;>
    rcases cases (att X) z' with ⟨b', rfl⟩ | ⟨x', ⟨⟩, rfl⟩
  · exact congrArg _ (congrFun h none)
  · have := congrFun h (some x')
    rw [emb_base, emb_block] at this
    exact (zero_ne_one this).elim
  · have := congrFun h (some x)
    rw [emb_base, emb_block] at this
    exact (one_ne_zero this).elim
  · by_cases hx : x = x'
    · rw [hx]
    · have := congrFun h (some x)
      rw [emb_block, emb_block_of_ne (Ne.symm hx)] at this
      exact (one_ne_zero this).elim

theorem isEmbedding_emb : IsEmbedding (emb (X := X)) :=
  (continuous_emb.isClosedEmbedding emb_injective).isEmbedding

/-- The embedding with real values. -/
noncomputable def remb (z : Dup X) (c : Option X) : ℝ := emb z c

theorem isEmbedding_remb : IsEmbedding (remb (X := X)) :=
  (IsEmbedding.piMap fun _ : Option X ↦ IsEmbedding.subtypeVal).comp isEmbedding_emb

theorem eberlein : EberleinCompactSpace (Dup X) := by
  refine ⟨inferInstance, t2Space, Option X, remb, isEmbedding_remb, fun z ε hε ↦ ?_⟩
  rcases cases (att X) z with ⟨b, rfl⟩ | ⟨x, ⟨⟩, rfl⟩
  · refine (finite_singleton none).subset fun c hc ↦ ?_
    cases c with
    | none => rfl
    | some y =>
      have hc' : ε ≤ |((emb (base (att X) b) (some y) : unitInterval) : ℝ)| := hc
      rw [emb_base] at hc'
      simp only [Icc.coe_zero, abs_zero] at hc'
      exact absurd hc' (not_le.2 hε)
  · refine ((finite_singleton (some x)).insert none).subset fun c hc ↦ ?_
    cases c with
    | none => exact mem_insert _ _
    | some y =>
      by_cases hy : x = y
      · exact mem_insert_of_mem _ (congrArg some hy.symm)
      · have hc' : ε ≤ |((emb (block (att X) x ()) (some y) : unitInterval) : ℝ)| := hc
        rw [emb_block_of_ne hy] at hc'
        simp only [Icc.coe_zero, abs_zero] at hc'
        exact absurd hc' (not_le.2 hε)

/-- The weight is at least the number of isolated points. -/
theorem mk_le_topWeight : #X ≤ topWeight (Dup X) := by
  obtain ⟨B, hB, hc⟩ :=
    Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight (Dup X)
  rw [← hc]
  have hmem (x : X) : {block (att X) x ()} ∈ B := by
    have ho : IsOpen {block (att X) x ()} := by
      have := isOpenMap_block (g := att X) x univ isOpen_univ
      rwa [image_univ, range_unique] at this
    obtain ⟨V, hV, hxV, hVs⟩ := hB.exists_subset_of_mem_open (mem_singleton _) ho
    rwa [← hVs.antisymm (singleton_subset_iff.2 hxV)]
  refine mk_le_of_injective (f := fun x ↦ (⟨_, hmem x⟩ : B)) fun x y hxy ↦ ?_
  exact block_index _ (singleton_injective (congrArg Subtype.val hxy))

/-- The weight is at most any infinite bound for the number of isolated points. -/
theorem topWeight_le {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) (hX : #X ≤ κ) : topWeight (Dup X) ≤ κ := by
  obtain ⟨B, hB, hc⟩ :=
    Solutions.TbeOp3216.exists_isTopologicalBasis_mk_eq_topWeight (Option X → unitInterval)
  refine (Solutions.TbeOp3216.topWeight_le_of_isTopologicalBasis
    (isEmbedding_emb.isInducing.isTopologicalBasis hB)).trans (mk_image_le.trans ?_)
  rw [hc]
  refine Solutions.TbeOp3216.topWeight_pi_unitInterval_le hκ ?_
  rw [mk_option]
  exact add_le_of_le hκ hX (one_le_aleph0.trans hκ)

/-- If `X` meets all nowhere dense sets in countable sets, then every closed zero-dimensional
subspace is metrizable. -/
theorem metrizable_of_zeroDimensional (hX : ∀ M : Set unitInterval, IsNowhereDense M →
    (X ∩ M).Countable) {L : Set (Dup X)} (hL : IsClosed L) (hz : ZeroDimensionalSpace L) :
    MetrizableSpace L := by
  classical
  let Y : Set X := {x | block (att X) x () ∈ L}
  by_cases hY : Y.Countable
  · refine EberleinMartin.metrizableSpace_of_vanish (A := insert none (some '' Y))
      isEmbedding_remb hL ((hY.image _).insert _) fun z hz c hc ↦ ?_
    cases c with
    | none => exact (hc (mem_insert _ _)).elim
    | some y =>
      have hy : y ∉ Y := fun hy ↦ hc (mem_insert_of_mem _ (mem_image_of_mem _ hy))
      have h0 : emb z (some y) = 0 := by
        rcases cases (att X) z with ⟨b, rfl⟩ | ⟨x, ⟨⟩, rfl⟩
        · exact emb_base b y
        · exact emb_block_of_ne fun h ↦ hy (h ▸ hz)
      change ((emb z (some y) : unitInterval) : ℝ) = 0
      rw [h0, Icc.coe_zero]
  -- otherwise the subspace contains an interval
  exfalso
  let C : Set unitInterval := closure (Subtype.val '' Y)
  have hC : (interior C).Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty] at hne
    have hc := hX C ((isClosed_closure.isNowhereDense_iff).2 hne)
    refine hY (((hc.preimage_of_injOn Subtype.val_injective.injOn)).mono fun x hx ↦ ?_)
    exact ⟨x.property, subset_closure (mem_image_of_mem _ hx)⟩
  have hsub : ∀ b ∈ interior C, base (att X) b ∈ L := by
    intro b hb
    by_contra hbL
    obtain ⟨O, E, hO, hbO, -, hE⟩ := exists_nhds hL.isOpen_compl hbL
    have hinf : (O ∩ interior C ∩ Subtype.val '' Y).Infinite := by
      have ho : IsOpen (O ∩ interior C) := hO.inter isOpen_interior
      intro hfin
      have hne : ((O ∩ interior C) \ (O ∩ interior C ∩ Subtype.val '' Y)).Nonempty :=
        ((infinite_of_mem_nhds b (ho.mem_nhds ⟨hbO, hb⟩)).sdiff hfin).nonempty
      obtain ⟨y, hy1, hy2⟩ := hne
      obtain ⟨w, hw, hw'⟩ := mem_closure_iff.1 (interior_subset hy1.2) _
        (ho.sdiff hfin.isClosed) ⟨hy1, hy2⟩
      exact hw.2 ⟨hw.1, hw'⟩
    obtain ⟨y, ⟨⟨hyO, -⟩, ⟨x, hx, rfl⟩⟩, hyE⟩ :=
      (hinf.sdiff (E.image Subtype.val).finite_toSet).nonempty
    refine hE x (fun h ↦ hyE ?_) () hyO hx
    exact Finset.mem_coe.2 (Finset.mem_image_of_mem _ h)
  -- a nondegenerate interval inside the interior
  obtain ⟨c, d, hcd, hI⟩ : ∃ c d : unitInterval, c < d ∧ Icc c d ⊆ interior C := by
    obtain ⟨a, d, had, hs⟩ := isOpen_interior.exists_Ioo_subset hC
    obtain ⟨m, ham, hmd⟩ := exists_between had
    obtain ⟨c, hac, hcm⟩ := exists_between ham
    exact ⟨c, m, hcm, (Icc_subset_Ioo hac hmd).trans hs⟩
  have hT : TotallyDisconnectedSpace L := by
    have : T2Space (Dup X) := t2Space
    infer_instance
  let φ : Icc c d → L := fun t ↦ ⟨base (att X) t, hsub _ (hI t.property)⟩
  have hφ : Continuous φ := ((continuous_base _).comp continuous_subtypeVal).subtype_mk _
  have hcon : IsPreconnected (range φ) := by
    have : PreconnectedSpace (Icc c d) := isPreconnected_iff_preconnectedSpace.1 isPreconnected_Icc
    exact isPreconnected_range hφ
  have hs := hT.isTotallyDisconnected_univ _ (subset_univ _) hcon
    (mem_range_self ⟨c, left_mem_Icc.2 hcd.le⟩) (mem_range_self ⟨d, right_mem_Icc.2 hcd.le⟩)
  exact hcd.ne (base_injective _ (congrArg Subtype.val hs))

end TopologyByExample.OpenProblems.Resolved.EberleinLuzin
