/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAttachmentMaps
public import TopologyByExample.Theorems.DendriteBranchExtensions
public import TopologyByExample.Theorems.DendritePrefixAttachments
public import TopologyByExample.Theorems.SparseTwin018

/-!
# `TopologyByExample.Theorems.DendriteUniversality`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.MarkedDendriteExtensions
section _Consolidated_001

/-!
# Small marked extensions of finite-tree embeddings

An embedding of a compact finite union of arcs can be extended over one actual
interval attachment at an infinitely branching image point. The new interval
can have arbitrarily small image. Any countable set of its interior parameters,
and its new endpoint, can be sent into a prescribed countable set meeting all
nondegenerate subcontinua. The old embedding is preserved exactly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval Metric

namespace TopologyByExample.DendriteTheory

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]
variable [MetricSpace Y] [LocallyPathConnectedSpace Y] [InjectivelyPathConnectedSpace Y]

/-- Extend a finite-tree embedding over one new arc, preserving countably many marks. -/
theorem exists_marked_attachment_extension (hY : NoSimpleClosedCurve Y)
    (hX : HasFiniteArcCover X) {P : Set Y} (hP : MeetsSubcontinua P) (hPc : P.Countable)
    (f : C(X, Y)) (hf : Function.Injective f) (p : X)
    [Infinite (ConnectedComponents ({f p}ᶜ : Set Y))]
    {D : Set I} (hD : D.Countable) (hDint : D ⊆ Ioo 0 1) {ε : ℝ} (hε : 0 < ε) :
    ∃ F : C(ArcAttachment.Space p, Y), Function.Injective F ∧
      (∀ x, F (ArcAttachment.base p x) = f x) ∧
      (∀ t ∈ D, F (ArcAttachment.arm p t) ∈ P) ∧ F (ArcAttachment.arm p 1) ∈ P ∧
      ∀ z, dist (F z) (f (ArcAttachment.projection p z)) < ε := by
  obtain ⟨q, hqP, _, g, hg, havoid, hsmall⟩ := exists_short_arc_avoiding hY hP (f p)
    (hX.finite_componentTrace_image f hf (f p)) hε
  obtain ⟨e, he0, he1, heD⟩ := hP.exists_arc_reparametrization hPc g.toContinuousMap hg
    hD hDint
  let a : C(I, Y) := g.toContinuousMap.comp e.toContinuousMap
  have ha0 : a 0 = f p := by
    change g (e 0) = f p
    rw [he0]
    exact g.source
  let F := ArcAttachment.extend p f a ha0
  refine ⟨F, ?_, ?_, ?_, ?_, ?_⟩
  · apply ArcAttachment.injective_extend p f a ha0 hf (hg.comp e.injective)
    rintro z ⟨hzf, t, rfl⟩
    exact havoid ⟨mem_range_self (e t), hzf⟩
  · intro x
    exact ArcAttachment.extend_base p f a ha0 x
  · intro t ht
    change ArcAttachment.extend p f a ha0 (ArcAttachment.arm p t) ∈ P
    rw [ArcAttachment.extend_arm]
    exact heD t ht
  · change ArcAttachment.extend p f a ha0 (ArcAttachment.arm p 1) ∈ P
    rw [ArcAttachment.extend_arm]
    change g (e 1) ∈ P
    rw [he1, g.target]
    exact hqP
  · intro z
    have hz : z ∈ range (ArcAttachment.base p) ∪ range (ArcAttachment.arm p) :=
      ArcAttachment.range_base_union_range_arm p ▸ mem_univ z
    rcases hz with ⟨x, rfl⟩ | ⟨t, rfl⟩
    · change dist (ArcAttachment.extend p f a ha0 (ArcAttachment.base p x)) (f x) < ε
      rw [ArcAttachment.extend_base, dist_self]
      exact hε
    · change dist (ArcAttachment.extend p f a ha0 (ArcAttachment.arm p t)) (f p) < ε
      rw [ArcAttachment.extend_arm]
      exact hsmall (e t)

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.DendritePrefixEmbeddings
section _Consolidated_002

/-!
# Compatible marked embeddings of source prefix trees

The countable set of all future source gates is fixed before the embeddings
are chosen. Each finite prefix can then be embedded with all its marks in
infinitely branching target ports. The actual one-arc extension preserves the
old embedding exactly and changes its retraction approximation by any desired
positive amount.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X Y : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] [MetricSpace Y]
variable (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X) (P : Set Y)

/-- An actual prefix-tree embedding carrying every prescribed source mark to a target port. -/
structure MarkedPrefixEmbedding (n : ℕ) where
  /-- The actual continuous map on the finite prefix hull. -/
  map : C(PrefixStage a d n, Y)
  /-- The map is injective. -/
  injective : Function.Injective map
  /-- Every prescribed mark already in the hull is sent to a port. -/
  marks : ∀ x, x.val ∈ sourceMarks hX a d → map x ∈ P

/-- Compose a finite prefix embedding with its first-point retraction. -/
def MarkedPrefixEmbedding.approximation {n : ℕ} (E : MarkedPrefixEmbedding hX a d P n) :
    C(X, Y) := E.map.comp (prefixCoordinate hX a d n)

omit [CompactSpace X] in
/-- A target port supplies an embedding of the initial singleton prefix. -/
theorem exists_initial_markedPrefix (hP : P.Nonempty) :
    Nonempty (MarkedPrefixEmbedding hX a d P 0) := by
  obtain ⟨p, hp⟩ := hP
  refine ⟨{ map := ContinuousMap.const _ p
            injective := ?_
            marks := fun _ _ ↦ hp }⟩
  intro x y _
  apply Subtype.ext
  have hx := x.property
  have hy := y.property
  change x.val ∈ prefixCarrier a d 0 at hx
  change y.val ∈ prefixCarrier a d 0 at hy
  rw [prefixCarrier_zero] at hx hy
  exact (mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm

variable [LocallyPathConnectedSpace Y] [InjectivelyPathConnectedSpace Y]
variable (hY : NoSimpleClosedCurve Y) (hP : MeetsSubcontinua P) (hPc : P.Countable)
variable (hbranch : ∀ p ∈ P, Infinite (ConnectedComponents ({p}ᶜ : Set Y)))

include hY hP hPc hbranch in
/-- One source prefix step extends the embedding exactly and as little as desired. -/
theorem exists_next_markedPrefix (n : ℕ) (E : MarkedPrefixEmbedding hX a d P n)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : MarkedPrefixEmbedding hX a d P (n + 1),
      (∀ x : PrefixStage a d n,
        Q.map ⟨x.val, monotone_prefixCarrier a d (Nat.le_succ n) x.property⟩ = E.map x) ∧
      dist (E.approximation hX a d P) (Q.approximation hX a d P) < ε := by
  classical
  let : CompactSpace (PrefixStage a d n) := compactSpace_prefixStage hX a d n
  by_cases hn : d n ∈ prefixCarrier a d n
  · have heq := prefixCarrier_succ_eq hX a d n hn
    let r : C(PrefixStage a d (n + 1), PrefixStage a d n) :=
      (prefixCoordinate hX a d n).comp ⟨Subtype.val, continuous_subtypeVal⟩
    have hr (z : PrefixStage a d (n + 1)) : (r z).val = z.val := by
      exact congrArg Subtype.val (prefixCoordinate_apply hX a d n
        ⟨z.val, by
          change z.val ∈ prefixCarrier a d n
          rw [← heq]
          exact z.property⟩)
    let Q : MarkedPrefixEmbedding hX a d P (n + 1) :=
      { map := E.map.comp r
        injective := fun x y he ↦ Subtype.ext
          ((hr x).symm.trans ((congrArg Subtype.val (E.injective he)).trans (hr y)))
        marks := fun z hz ↦ E.marks (r z) (by rw [hr]; exact hz) }
    refine ⟨Q, ?_, ?_⟩
    · intro x
      exact congrArg E.map (prefixCoordinate_apply hX a d n x)
    · have he : E.approximation hX a d P = Q.approximation hX a d P := by
        ext x
        exact congrArg E.map (prefixCoordinate_comp hX a d (Nat.le_succ n) x).symm
      rw [he, dist_self]
      exact hε
  · let p := prefixGate hX a d n
    let H := prefixAttachmentHomeomorph hX a d n hn
    let g := prefixArc hX a d n hn
    let D : Set I := g ⁻¹' sourceMarks hX a d ∩ Ioo 0 1
    have hD : D.Countable := ((countable_sourceMarks hX a d).preimage
      (injective_prefixArc hX a d n hn)).mono inter_subset_left
    let : Infinite (ConnectedComponents ({E.map p}ᶜ : Set Y)) :=
      hbranch (E.map p) (E.marks p (gate_mem_sourceMarks hX a d n))
    obtain ⟨F, hFinj, hFbase, hFD, hFtip, hFsmall⟩ := exists_marked_attachment_extension hY
      (hasFiniteArcCover_prefixCarrier hX a d n) hP hPc E.map E.injective p hD
      inter_subset_right hε
    let Q : MarkedPrefixEmbedding hX a d P (n + 1) :=
      { map := F.comp H.symm.toContinuousMap
        injective := hFinj.comp H.symm.injective
        marks := by
          intro z hz
          let w := H.symm z
          have hw : H w = z := H.apply_symm_apply z
          have hcover : w ∈ range (ArcAttachment.base p) ∪ range (ArcAttachment.arm p) :=
            ArcAttachment.range_base_union_range_arm p ▸ mem_univ w
          change F w ∈ P
          rcases hcover with ⟨x, hx⟩ | ⟨t, ht⟩
          · rw [← hx, hFbase]
            apply E.marks
            have he : x.val = z.val :=
              (prefixAttachmentHomeomorph_base hX a d n hn x).symm.trans
                (congrArg Subtype.val ((congrArg H hx).trans hw))
            rw [he]
            exact hz
          · rw [← ht]
            by_cases ht0 : t = 0
            · rw [ht0, ArcAttachment.arm_zero, hFbase]
              exact E.marks p (gate_mem_sourceMarks hX a d n)
            · by_cases ht1 : t = 1
              · rw [ht1]
                exact hFtip
              · apply hFD t
                refine ⟨?_, ?_⟩
                · have he : g t = z.val :=
                    (prefixAttachmentHomeomorph_arm hX a d n hn t).symm.trans
                      (congrArg Subtype.val ((congrArg H ht).trans hw))
                  change g t ∈ sourceMarks hX a d
                  rw [he]
                  exact hz
                · exact ⟨lt_of_le_of_ne bot_le (Ne.symm ht0),
                    lt_of_le_of_ne le_top ht1⟩ }
    refine ⟨Q, ?_, ?_⟩
    · intro x
      have hx : H (ArcAttachment.base p x) =
          (⟨x.val, monotone_prefixCarrier a d (Nat.le_succ n) x.property⟩ :
            PrefixStage a d (n + 1)) :=
        Subtype.ext (prefixAttachmentHomeomorph_base hX a d n hn x)
      change F (H.symm _) = E.map x
      rw [← hx, H.symm_apply_apply, hFbase]
    · apply (ContinuousMap.dist_lt_iff hε).mpr
      intro x
      let z := prefixCoordinate hX a d (n + 1) x
      let w := H.symm z
      have hw : H w = z := H.apply_symm_apply z
      have hp : ArcAttachment.projection p w = prefixCoordinate hX a d n x := by
        rw [← prefixCoordinate_attachment hX a d n hn w, hw]
        exact prefixCoordinate_comp hX a d (Nat.le_succ n) x
      have hb := hFsmall w
      rw [hp] at hb
      exact (dist_comm _ _).trans_lt hb

end TopologyByExample.DendriteTheory

end
end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.DendriteUniversality
section _Consolidated_003

/-!
# Embeddings into infinitely branching dendrites

Marked finite-hull extensions and retained separation bounds construct actual
closed embeddings into any target with countably many continuumwise-dense
infinitely branching ports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.DendriteTheory

variable {X Y : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]
variable [InjectivelyPathConnectedSpace X] [MetricSpace Y] [LocallyPathConnectedSpace Y]
    [InjectivelyPathConnectedSpace Y]
variable (hX : NoSimpleClosedCurve X) (a : X) (d : ℕ → X) (P : Set Y)
variable (hY : NoSimpleClosedCurve Y) (hP : MeetsSubcontinua P) (hPc : P.Countable)
variable (hbranch : ∀ p ∈ P, Infinite (ConnectedComponents ({p}ᶜ : Set Y)))

include hY hP hPc hbranch in
/-- Any finite number of marked prefix extensions fits within a prescribed total error budget. -/
theorem exists_later_markedPrefix {n m : ℕ} (hnm : n ≤ m)
    (E : MarkedPrefixEmbedding hX a d P n) {ε : ℝ} (hε : 0 < ε) :
    ∃ Q : MarkedPrefixEmbedding hX a d P m,
      dist (E.approximation hX a d P) (Q.approximation hX a d P) < ε := by
  induction m, hnm using Nat.le_induction generalizing ε with
  | base => exact ⟨E, by simpa using hε⟩
  | succ m hnm ih =>
    obtain ⟨Q, hQ⟩ := ih (ε := ε / 2) (by positivity)
    obtain ⟨R, _, hR⟩ := exists_next_markedPrefix hX a d P hY hP hPc hbranch m Q
      (ε := ε / 2) (by positivity)
    exact ⟨R, lt_of_le_of_lt (dist_triangle _ _ _) (by linarith)⟩

/-- The family of retraction approximations of all marked finite-prefix embeddings. -/
def prefixEmbeddingFamily : Set C(X, Y) :=
  {f | ∃ n, ∃ E : MarkedPrefixEmbedding hX a d P n, E.approximation hX a d P = f}

include hX a hY hP hPc hbranch in
/-- A complete target with continuumwise-dense infinite branching contains every source dendrite. -/
theorem exists_embedding_into_branching_target [CompleteSpace Y] (hd : DenseRange d)
    (hne : P.Nonempty) : ∃ e : C(X, Y), IsClosedEmbedding e := by
  apply SmallFiberEmbeddings.exists_embedding (prefixEmbeddingFamily hX a d P)
  · intro f hf ε hε η hη
    obtain ⟨n, E, rfl⟩ := hf
    obtain ⟨N, hN⟩ := prefixCoordinate_eventually_small hX a d hd hη
    obtain ⟨Q, hQ⟩ := exists_later_markedPrefix hX a d P hY hP hPc hbranch
      (show n ≤ max n N from le_max_left _ _) E hε
    refine ⟨Q.approximation hX a d P, ⟨max n N, Q, rfl⟩, hQ, ?_⟩
    intro x y he
    exact hN (max n N) (le_max_right _ _) x y (Q.injective he)
  · obtain ⟨E⟩ := exists_initial_markedPrefix hX a d P hne
    exact ⟨E.approximation hX a d P, 0, E, rfl⟩

end TopologyByExample.DendriteTheory

namespace TopologyByExample

/-- A dendrite with a nonempty countable continuumwise-dense set of infinite branch points
contains an embedded copy of every dendrite. -/
theorem DendriteSpace.exists_embedding_into_branching {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : DendriteSpace X) (hY : DendriteSpace Y)
    (P : Set Y) (hPne : P.Nonempty) (hPc : P.Countable) (hP : DendriteTheory.MeetsSubcontinua P)
    (hbranch : ∀ p ∈ P, Infinite (ConnectedComponents ({p}ᶜ : Set Y))) :
    ∃ e : C(X, Y), IsClosedEmbedding e := by
  let : CompactSpace X := hX.1
  let : MetrizableSpace X := hX.2.1
  let : ConnectedSpace X := hX.2.2.1
  let : LocallyConnectedSpace X := hX.2.2.2.1
  let : CompactSpace Y := hY.1
  let : MetrizableSpace Y := hY.2.1
  let : ConnectedSpace Y := hY.2.2.1
  let : LocallyConnectedSpace Y := hY.2.2.2.1
  let := metrizableSpaceMetric X
  let := metrizableSpaceMetric Y
  let : LocallyPathConnectedSpace X := LocallyConnectedPaths.locallyPathConnectedSpace
  let : InjectivelyPathConnectedSpace X := Peano.injectivelyPathConnectedSpace
  let : LocallyPathConnectedSpace Y := LocallyConnectedPaths.locallyPathConnectedSpace
  let : InjectivelyPathConnectedSpace Y := Peano.injectivelyPathConnectedSpace
  let a : X := Classical.choice inferInstance
  exact DendriteTheory.exists_embedding_into_branching_target hX.2.2.2.2 a (denseSeq X) P
    hY.2.2.2.2 hP hPc hbranch (denseRange_denseSeq X) hPne

end TopologyByExample

end
end
end _Consolidated_003
