/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.StationaryGraphQuotients

/-!
# TBE-OP-5760: Stationary graph double-fibre quotient is not countably compact

Using `StationaryGraph.exists_above_height`, build two interleaved strictly increasing sequences
`a, b : ℕ → StationaryGraph.Base` with `idx (a n) < idx (b n) < idx (a (n + 1))`, constant height
`1 / 4` along `a`, and constant height `3 / 4` along `b`. Both sequences stay in closed fibres
disjoint from `fibre 0 ∪ fibre 1`. If `StationaryGraph.SpaceNotTS` were countably compact, then
each sequence would have an accumulation point in `Base`, which must be the least upper bound of
its ordinal indices in `StationaryOrdinal.Index` and have the corresponding height. Interleaving
forces both least upper bounds to coincide, yielding `1 / 4 = 3 / 4`, a contradiction. This is a
short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5760

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.Conj3ScatteredNormalZD

/-- Height `1 / 4` in `unitInterval`. -/
private def q1 : unitInterval := ⟨1 / 4, by norm_num, by norm_num⟩

/-- Height `3 / 4` in `unitInterval`. -/
private def q3 : unitInterval := ⟨3 / 4, by norm_num, by norm_num⟩

/-- Any accumulation point of a strictly increasing constant-height sequence in
`StationaryGraph.Base` (at height `t ∉ {0, 1}`) lifted to `SpaceNotTS` comes from a point `y` of
`Base` at height `t` whose index is the least upper bound of the sequence's indices. -/
private theorem exists_lub_of_seq (hcc : CountablyCompactSpace StationaryGraph.SpaceNotTS)
    {t : unitInterval} (ht0 : t ≠ 0) (ht1 : t ≠ 1)
    {seq : ℕ → StationaryGraph.Base}
    (hmono : StrictMono fun n ↦ StationaryGraph.idx StationaryOrdinal.frame (seq n))
    (hht : ∀ n, StationaryGraph.height StationaryOrdinal.frame (seq n) = t) :
    ∃ y : StationaryGraph.Base,
      StationaryGraph.height StationaryOrdinal.frame y = t ∧
      IsLUB (range fun n ↦ StationaryGraph.idx StationaryOrdinal.frame (seq n))
        (StationaryGraph.idx StationaryOrdinal.frame y) := by
  let idx := StationaryGraph.idx StationaryOrdinal.frame
  let ht := StationaryGraph.height StationaryOrdinal.frame
  let q := collapseTwoMap (StationaryGraph.fibre 0) (StationaryGraph.fibre 1)
  have hdisj01 : Disjoint (StationaryGraph.fibre 0) (StationaryGraph.fibre 1) := by
    rw [disjoint_left]
    intro x h0 h1
    exact zero_ne_one (h0.symm.trans h1)
  have hnot0 : ∀ n, seq n ∉ StationaryGraph.fibre 0 := fun n h0 ↦ ht0 ((hht n).symm.trans h0)
  have hnot1 : ∀ n, seq n ∉ StationaryGraph.fibre 1 := fun n h1 ↦ ht1 ((hht n).symm.trans h1)
  have hseq_inj : Function.Injective seq := fun _ _ h ↦ hmono.injective (congrArg idx h)
  let f (n : ℕ) : StationaryGraph.SpaceNotTS := q (seq n)
  have hfinj : Function.Injective f := fun m n heq ↦ by
    dsimp only [f] at heq
    have h1 : q (seq m) = .of ⟨seq m, hnot0 m, hnot1 m⟩ := collapseTwoMap_eq_of_iff.2 rfl
    have h2 : q (seq n) = .of ⟨seq n, hnot0 n, hnot1 n⟩ := collapseTwoMap_eq_of_iff.2 rfl
    rw [h1, h2] at heq
    exact hseq_inj (congrArg Subtype.val (CollapseTwo.of.inj heq))
  obtain ⟨p, -, hpacc⟩ := hcc.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ (range f)) (Set.infinite_range_of_injective hfinj)
  have hFt_disj0 : Disjoint (StationaryGraph.fibre t) (StationaryGraph.fibre 0) :=
    disjoint_left.2 fun _ h1 h0 ↦ ht0 (h1.symm.trans h0)
  have hFt_disj1 : Disjoint (StationaryGraph.fibre t) (StationaryGraph.fibre 1) :=
    disjoint_left.2 fun _ h1 h0 ↦ ht1 (h1.symm.trans h0)
  have hFt_cl : IsClosed (q '' StationaryGraph.fibre t) := by
    rw [isClosed_collapseTwo_iff,
      preimage_image_collapseTwoMap_of_saturated hdisj01 (Or.inr hFt_disj0) (Or.inr hFt_disj1)]
    exact isClosed_singleton.preimage StationaryGraph.continuous_height
  have hp_mem : p ∈ q '' StationaryGraph.fibre t := by
    rw [← hFt_cl.closure_eq]
    have hsub : range f ⊆ q '' StationaryGraph.fibre t := by
      rintro _ ⟨n, rfl⟩
      exact ⟨seq n, hht n, rfl⟩
    exact closure_mono hsub (mem_closure_iff_clusterPt.2 hpacc.clusterPt)
  obtain ⟨y, hyht, rfl⟩ := hp_mem
  have hacc_base : ∀ U : Set StationaryGraph.Base, IsOpen U → y ∈ U →
      Disjoint U (StationaryGraph.fibre 0) → Disjoint U (StationaryGraph.fibre 1) →
      ∃ n : ℕ, seq n ∈ U ∧ seq n ≠ y := by
    intro U hUo hyU hU0 hU1
    have hqUo : IsOpen (q '' U) :=
      isOpen_image_collapseTwoMap_of_saturated hdisj01 hUo (Or.inr hU0) (Or.inr hU1)
    obtain ⟨z, ⟨hzqU, ⟨n, rfl⟩⟩, hzne⟩ :=
      accPt_iff_nhds.1 hpacc (q '' U) (hqUo.mem_nhds ⟨y, hyU, rfl⟩)
    have hmemU : seq n ∈ U := by
      have : seq n ∈ q ⁻¹' (q '' U) := hzqU
      rwa [preimage_image_collapseTwoMap_of_saturated hdisj01 (Or.inr hU0) (Or.inr hU1)] at this
    exact ⟨n, hmemU, fun heq ↦ hzne (congrArg q heq)⟩
  let V : Set unitInterval := {0, 1}ᶜ
  have hVo : IsOpen V := (isClosed_singleton.union isClosed_singleton).isOpen_compl
  have htV : t ∈ V := fun h ↦ h.elim ht0 ht1
  have hyV : ht y ∈ V := by
    change StationaryGraph.height StationaryOrdinal.frame y ∈ V
    rwa [hyht]
  have hV_disj0 : ∀ U ⊆ ht ⁻¹' V, Disjoint U (StationaryGraph.fibre 0) := fun U hU ↦
    disjoint_left.2 fun _ hx hx0 ↦ hU hx (Or.inl hx0)
  have hV_disj1 : ∀ U ⊆ ht ⁻¹' V, Disjoint U (StationaryGraph.fibre 1) := fun U hU ↦
    disjoint_left.2 fun _ hx hx1 ↦ hU hx (Or.inr hx1)
  refine ⟨y, hyht, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    by_contra hlt
    push Not at hlt
    let init : Set StationaryGraph.Base := { z | idx z ≤ idx y }
    let bad : Set StationaryGraph.Base := (seq '' { k : ℕ | k < n }) \ {y}
    have hbad_cl : IsClosed bad := (((Set.finite_lt_nat n).image seq).sdiff).isClosed
    let U : Set StationaryGraph.Base := (init ∩ ht ⁻¹' V) \ bad
    have hUo : IsOpen U :=
      ((StationaryGraph.isClopen_initial (idx y)).2.inter
        (hVo.preimage StationaryGraph.continuous_height)).sdiff hbad_cl
    have hyU : y ∈ U := ⟨⟨le_rfl (a := idx y), hyV⟩, fun h ↦ h.2 rfl⟩
    obtain ⟨m, ⟨⟨hmy, _⟩, hmnotbad⟩, hmne⟩ := hacc_base U hUo hyU
      (hV_disj0 U (sdiff_subset.trans inter_subset_right))
      (hV_disj1 U (sdiff_subset.trans inter_subset_right))
    have hmn : m < n := hmono.lt_iff_lt.1 (hmy.trans_lt hlt)
    exact hmnotbad ⟨⟨m, hmn, rfl⟩, hmne⟩
  · intro u hu
    by_contra hlt
    push Not at hlt
    let U : Set StationaryGraph.Base := StationaryGraph.box StationaryOrdinal.frame u (idx y) V
    have hUo : IsOpen U := StationaryGraph.isOpen_box u (idx y) hVo
    have hyU : y ∈ U := ⟨hlt, le_rfl (a := idx y), hyV⟩
    obtain ⟨n, ⟨hun, _, _⟩, _⟩ := hacc_base U hUo hyU
      (hV_disj0 U fun _ hz ↦ hz.2.2) (hV_disj1 U fun _ hz ↦ hz.2.2)
    exact hun.not_ge (hu ⟨n, rfl⟩)

/-- TBE-OP-5760: `StationaryGraph.SpaceNotTS` is not countably compact. -/
theorem disproved :
    ¬ FrontierMined.PartialMatchStationaryGraphDoubleQuotientHasCountablyCompact := by
  intro hcc
  let idx := StationaryGraph.idx StationaryOrdinal.frame
  let step1 (b : StationaryOrdinal.Index) : StationaryGraph.Base :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q1 b).choose
  have hstep1_gt (b : StationaryOrdinal.Index) : b < idx (step1 b) :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q1 b).choose_spec.1
  have hstep1_ht (b : StationaryOrdinal.Index) :
      StationaryGraph.height StationaryOrdinal.frame (step1 b) = q1 :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q1 b).choose_spec.2
  let step3 (b : StationaryOrdinal.Index) : StationaryGraph.Base :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q3 b).choose
  have hstep3_gt (b : StationaryOrdinal.Index) : b < idx (step3 b) :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q3 b).choose_spec.1
  have hstep3_ht (b : StationaryOrdinal.Index) :
      StationaryGraph.height StationaryOrdinal.frame (step3 b) = q3 :=
    (StationaryGraph.exists_above_height (F := StationaryOrdinal.frame) q3 b).choose_spec.2
  let b0 : StationaryOrdinal.Index := Classical.arbitrary StationaryOrdinal.Index
  let pair : ℕ → StationaryGraph.Base × StationaryGraph.Base :=
    Nat.rec (step1 b0, step3 (idx (step1 b0))) fun _ prev ↦
      (step1 (idx prev.2), step3 (idx (step1 (idx prev.2))))
  let a (n : ℕ) : StationaryGraph.Base := (pair n).1
  let b (n : ℕ) : StationaryGraph.Base := (pair n).2
  have hab : ∀ n, idx (a n) < idx (b n) := fun n ↦ by
    cases n with
    | zero => exact hstep3_gt (idx (step1 b0))
    | succ n => exact hstep3_gt (idx (step1 (idx (pair n).2)))
  have hba : ∀ n, idx (b n) < idx (a (n + 1)) := fun n ↦ hstep1_gt (idx (pair n).2)
  have ha_mono : StrictMono (fun n ↦ idx (a n)) :=
    strictMono_nat_of_lt_succ fun n ↦ (hab n).trans (hba n)
  have hb_mono : StrictMono (fun n ↦ idx (b n)) :=
    strictMono_nat_of_lt_succ fun n ↦ (hba n).trans (hab (n + 1))
  have ha_ht : ∀ n, StationaryGraph.height StationaryOrdinal.frame (a n) = q1 := fun n ↦ by
    cases n with
    | zero => exact hstep1_ht b0
    | succ n => exact hstep1_ht (idx (pair n).2)
  have hb_ht : ∀ n, StationaryGraph.height StationaryOrdinal.frame (b n) = q3 := fun n ↦ by
    cases n with
    | zero => exact hstep3_ht (idx (step1 b0))
    | succ n => exact hstep3_ht (idx (step1 (idx (pair n).2)))
  have hq1_0 : q1 ≠ 0 := fun heq ↦ by
    have h1 : (1 / 4 : ℝ) = 0 := congrArg Subtype.val heq
    norm_num at h1
  have hq1_1 : q1 ≠ 1 := fun heq ↦ by
    have h1 : (1 / 4 : ℝ) = 1 := congrArg Subtype.val heq
    norm_num at h1
  have hq3_0 : q3 ≠ 0 := fun heq ↦ by
    have h1 : (3 / 4 : ℝ) = 0 := congrArg Subtype.val heq
    norm_num at h1
  have hq3_1 : q3 ≠ 1 := fun heq ↦ by
    have h1 : (3 / 4 : ℝ) = 1 := congrArg Subtype.val heq
    norm_num at h1
  obtain ⟨y1, hy1_ht, hy1_lub⟩ := exists_lub_of_seq hcc hq1_0 hq1_1 ha_mono ha_ht
  obtain ⟨y2, hy2_ht, hy2_lub⟩ := exists_lub_of_seq hcc hq3_0 hq3_1 hb_mono hb_ht
  have hle12 : idx y1 ≤ idx y2 := hy1_lub.2 fun _ ⟨n, hn⟩ ↦
    hn ▸ (hab n).le.trans (hy2_lub.1 ⟨n, rfl⟩)
  have hle21 : idx y2 ≤ idx y1 := hy2_lub.2 fun _ ⟨n, hn⟩ ↦
    hn ▸ (hba n).le.trans (hy1_lub.1 ⟨n + 1, rfl⟩)
  have heq : y1 = y2 := StationaryGraph.Graph.ext (Subtype.ext (le_antisymm hle12 hle21))
  have hq13 : q1 = q3 := hy1_ht.symm.trans (heq ▸ hy2_ht)
  have h13 : (1 / 4 : ℝ) = 3 / 4 := congrArg Subtype.val hq13
  norm_num at h13

end TopologyByExample.OpenProblems.Solutions.TbeOp5760
