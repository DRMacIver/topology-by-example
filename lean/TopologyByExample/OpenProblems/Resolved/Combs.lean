/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.Theorems.SparseTwin017
import TopologyByExample.Theorems.TinyBundle043
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Tactic

/-!
# Combs in the plane

Let `φ` be a function on the line with values in `[0,1]`, such that only finitely many values are
greater than any given positive number. The *comb* `Comb a b φ` is the union of the segment
`[a,b] × {0}` and the teeth `{x} × [0, φ x]`. It is a locally connected continuum, and each point
has arbitrarily small connected neighbourhoods with at most three boundary points. The feet of the
teeth are ramification points if they are not end points of the segment, and there are no others.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology unitInterval TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Combs

open Opit2Ch18To37

/-- The segment `[a,b]` with a tooth of height `φ x` at each point `x`. -/
@[expose] public def Comb (a b : ℝ) (φ : ℝ → ℝ) : Set (ℝ × ℝ) :=
  {p | p.1 ∈ Icc a b ∧ 0 ≤ p.2 ∧ p.2 ≤ φ p.1}

/-- Admissible heights of teeth. -/
public structure Null (φ : ℝ → ℝ) : Prop where
  nonneg : ∀ x, 0 ≤ φ x
  le_one : ∀ x, φ x ≤ 1
  finite : ∀ ε, 0 < ε → {x | ε ≤ φ x}.Finite

variable {a b : ℝ} {φ : ℝ → ℝ}

/-- The teeth near a point are short. -/
public theorem Null.isolate (h : Null φ) (x : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x', x' ≠ x → |x' - x| < δ → φ x' < ε := by
  have h1 : IsClosed ({x' | ε ≤ φ x'} \ {x}) := (h.finite ε hε).sdiff.isClosed
  obtain ⟨δ, hδ, h2⟩ := Metric.isOpen_iff.1 h1.isOpen_compl x fun hx ↦ hx.2 rfl
  refine ⟨δ, hδ, fun x' hne hx' ↦ ?_⟩
  by_contra hcon
  exact h2 (by rwa [Metric.mem_ball, Real.dist_eq]) ⟨not_lt.1 hcon, hne⟩

/-- A set that contains with each point the vertical segment below it is connected if its base
is connected. -/
public theorem isPreconnected_of_down {B : Set (ℝ × ℝ)} (h0 : ∀ p ∈ B, 0 ≤ p.2)
    (hd : ∀ p ∈ B, ∀ y, 0 ≤ y → y ≤ p.2 → (p.1, y) ∈ B)
    (hB : IsPreconnected {x | (x, (0 : ℝ)) ∈ B}) : IsPreconnected B := by
  have h1 (p : ℝ × ℝ) (hp : p ∈ B) : IsPreconnected
      ((fun x ↦ (x, (0 : ℝ))) '' {x | (x, (0 : ℝ)) ∈ B} ∪ (fun y ↦ (p.1, y)) '' Icc 0 p.2) := by
    refine IsPreconnected.union (p.1, 0) ⟨p.1, hd p hp 0 le_rfl (h0 p hp), rfl⟩
      ⟨0, left_mem_Icc.2 (h0 p hp), rfl⟩ (hB.image _ (by fun_prop))
      (isPreconnected_Icc.image _ (by fun_prop))
  refine isPreconnected_of_forall_pair fun p hp q hq ↦ ⟨_, ?_, Or.inl (Or.inr
    ⟨p.2, right_mem_Icc.2 (h0 p hp), rfl⟩), Or.inr (Or.inr ⟨q.2, right_mem_Icc.2 (h0 q hq), rfl⟩),
    (h1 p hp).union (p.1, 0) (Or.inl ⟨p.1, hd p hp 0 le_rfl (h0 p hp), rfl⟩)
      (Or.inl ⟨p.1, hd p hp 0 le_rfl (h0 p hp), rfl⟩) (h1 q hq)⟩
  rintro _ ((⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩) | (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩))
  · exact hx
  · exact hd p hp y hy.1 hy.2
  · exact hx
  · exact hd q hq y hy.1 hy.2

public theorem isCompact_comb (h : Null φ) : IsCompact (Comb a b φ) := by
  have h1 : IsClosed {p : ℝ × ℝ | 0 ≤ p.2 ∧ p.2 ≤ φ p.1} := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro p hp
    by_cases h0 : p.2 < 0
    · filter_upwards [(isOpen_lt continuous_snd continuous_const).mem_nhds h0] with q hq
      exact fun h ↦ absurd h.1 (not_le.2 hq)
    · have h2 : φ p.1 < p.2 := by
        by_contra hcon; exact hp ⟨not_lt.1 h0, not_lt.1 hcon⟩
      have h3 : 0 < p.2 := (h.nonneg _).trans_lt h2
      obtain ⟨δ, hδ, hiso⟩ := h.isolate p.1 (half_pos h3)
      have h4 : ∀ᶠ q : ℝ × ℝ in 𝓝 p, |q.1 - p.1| < δ :=
        (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simpa using hδ)
      have h5 : ∀ᶠ q : ℝ × ℝ in 𝓝 p, max (φ p.1) (p.2 / 2) < q.2 :=
        (isOpen_lt continuous_const continuous_snd).mem_nhds (max_lt h2 (half_lt_self h3))
      filter_upwards [h4, h5] with q hq hq' hcon
      have h6 := max_lt_iff.1 hq'
      by_cases hx : q.1 = p.1
      · have := hcon.2; rw [hx] at this; linarith
      · have := hiso q.1 hx hq; linarith [hcon.2]
  refine (isCompact_Icc.prod (isCompact_Icc (a := (0 : ℝ)) (b := 1))).of_isClosed_subset
    ((isClosed_Icc.preimage continuous_fst).inter h1) fun p hp ↦
      mk_mem_prod hp.1 ⟨hp.2.1, hp.2.2.trans (h.le_one _)⟩

public theorem base_mem (h : Null φ) {x : ℝ} (hx : x ∈ Icc a b) : (x, (0 : ℝ)) ∈ Comb a b φ :=
  ⟨hx, le_rfl, h.nonneg x⟩

public theorem isMetricContinuum (h : Null φ) (hab : a < b) : IsMetricContinuum ↥(Comb a b φ) := by
  refine ⟨⟨⟨⟨_, base_mem h (left_mem_Icc.2 hab.le)⟩, ⟨_, base_mem h (right_mem_Icc.2 hab.le)⟩,
    fun he ↦ hab.ne (congrArg (fun z : ↥(Comb a b φ) ↦ z.val.1) he)⟩,
    isCompact_iff_compactSpace.1 (isCompact_comb h), isConnected_iff_connectedSpace.1
    ⟨⟨_, base_mem h (left_mem_Icc.2 hab.le)⟩, isPreconnected_of_down (fun p hp ↦ hp.2.1)
      (fun p hp y hy hy' ↦ ⟨hp.1, hy, hy'.trans hp.2.2⟩) ?_⟩, inferInstance⟩, inferInstance⟩
  convert! isPreconnected_Icc (a := a) (b := b) using 1
  ext x
  exact ⟨fun hx ↦ hx.1, fun hx ↦ base_mem h hx⟩

private theorem ncard_pair_le {α : Type*} (x y : α) : ({x, y} : Set α).ncard ≤ 2 :=
  (ncard_insert_le _ _).trans (by rw [ncard_singleton])

/-- Small neighbourhoods with at most three boundary points. -/
private theorem nbhd (h : Null φ) {p : ℝ × ℝ} (hp : p ∈ Comb a b φ) {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set (ℝ × ℝ), IsOpen V ∧ p ∈ V ∧
      (∀ q ∈ V ∩ Comb a b φ, |q.1 - p.1| < ε ∧ |q.2 - p.2| < ε) ∧
      IsPreconnected (V ∩ Comb a b φ) ∧
      ∃ S : Set (ℝ × ℝ), S.Finite ∧ S.ncard ≤ 3 ∧ (φ p.1 = 0 → S.ncard ≤ 2) ∧
        (closure (V ∩ Comb a b φ) ∩ Comb a b φ) \ V ⊆ S := by
  rcases hp.2.1.eq_or_lt with h0 | h0
  · -- a point of the base
    obtain ⟨δ₁, hδ₁, hiso⟩ := h.isolate p.1 hε
    have hcount : {x | φ x ≠ 0}.Countable := by
      have : {x | φ x ≠ 0} ⊆ ⋃ n : ℕ, {x | 1 / ((n : ℝ) + 1) ≤ φ x} := fun x hx ↦ by
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_of_le_of_ne (h.nonneg x) (Ne.symm hx))
        exact mem_iUnion.2 ⟨n, hn.le⟩
      exact (countable_iUnion fun n ↦ (h.finite _ (by positivity)).countable).mono this
    have hcount' : ((fun x ↦ x - p.1) '' {x | φ x ≠ 0} ∪ (fun x ↦ p.1 - x) '' {x | φ x ≠ 0}
      : Set ℝ).Countable := (hcount.image _).union (hcount.image _)
    obtain ⟨δ, hδ, hδ'⟩ := (hcount'.dense_compl ℝ).exists_mem_open isOpen_Ioo
      (nonempty_Ioo.2 (lt_min hδ₁ hε))
    have hr : φ (p.1 + δ) = 0 := by
      by_contra hcon; exact hδ (Or.inl ⟨p.1 + δ, hcon, by ring⟩)
    have hl : φ (p.1 - δ) = 0 := by
      by_contra hcon; exact hδ (Or.inr ⟨p.1 - δ, hcon, by ring⟩)
    have hδ1 : δ < δ₁ := hδ'.2.trans_le (min_le_left _ _)
    have hδ2 : δ < ε := hδ'.2.trans_le (min_le_right _ _)
    have hO : IsOpen {q : ℝ × ℝ | |q.1 - p.1| < δ ∧ q.2 < ε} := by
      have h1 : IsOpen {q : ℝ × ℝ | |q.1 - p.1| < δ} := isOpen_lt (by fun_prop) continuous_const
      exact h1.inter (isOpen_lt continuous_snd continuous_const)
    refine ⟨{q | |q.1 - p.1| < δ ∧ q.2 < ε}, hO, ?_, ?_, ?_,
      {(p.1 + δ, 0), (p.1 - δ, 0)} ∪ {q | q = (p.1, ε) ∧ φ p.1 ≠ 0}, ?_, ?_, fun h0 ↦ ?_, ?_⟩
    · exact ⟨by simpa using hδ'.1, by rw [← h0]; exact hε⟩
    · rintro q ⟨⟨h1, h2⟩, h3⟩
      refine ⟨h1.trans hδ2, ?_⟩
      rw [← h0, sub_zero, abs_of_nonneg h3.2.1]; exact h2
    · refine isPreconnected_of_down (fun q hq ↦ hq.2.2.1) (fun q hq y hy hy' ↦
        ⟨⟨hq.1.1, hy'.trans_lt hq.1.2⟩, hq.2.1, hy, hy'.trans hq.2.2.2⟩) ?_
      have : {x | (x, (0 : ℝ)) ∈ {q : ℝ × ℝ | |q.1 - p.1| < δ ∧ q.2 < ε} ∩ Comb a b φ} =
          Ioo (p.1 - δ) (p.1 + δ) ∩ Icc a b := by
        ext x
        constructor
        · rintro ⟨⟨h1, -⟩, h2⟩
          have := abs_lt.1 h1
          exact ⟨⟨by linarith [this.1], by linarith [this.2]⟩, h2.1⟩
        · rintro ⟨⟨h1, h2⟩, h3⟩
          exact ⟨⟨abs_lt.2 ⟨by linarith, by linarith⟩, hε⟩, base_mem h h3⟩
      rw [this]
      exact (ordConnected_Ioo.inter ordConnected_Icc).isPreconnected
    · exact (toFinite _).union ((finite_singleton _).subset fun q hq ↦ hq.1)
    · refine (ncard_union_le _ _).trans (Nat.add_le_add (ncard_pair_le _ _) (?_ : _ ≤ 1))
      have hsub : {q : ℝ × ℝ | q = (p.1, ε) ∧ φ p.1 ≠ 0} ⊆ {(p.1, ε)} := fun q hq ↦ hq.1
      exact (ncard_le_ncard hsub (finite_singleton _)).trans (ncard_singleton _).le
    · rw [show {q : ℝ × ℝ | q = (p.1, ε) ∧ φ p.1 ≠ 0} = ∅ from
        eq_empty_of_forall_notMem fun q hq ↦ hq.2 h0, union_empty]
      exact ncard_pair_le _ _
    · rintro q ⟨⟨h1, h2⟩, h3⟩
      have h4 : |q.1 - p.1| ≤ δ ∧ q.2 ≤ ε := by
        have hc : IsClosed {q : ℝ × ℝ | |q.1 - p.1| ≤ δ ∧ q.2 ≤ ε} := by
          have h1 : IsClosed {q : ℝ × ℝ | |q.1 - p.1| ≤ δ} :=
            isClosed_le (by fun_prop) continuous_const
          exact h1.inter (isClosed_le continuous_snd continuous_const)
        exact closure_minimal (show {q : ℝ × ℝ | |q.1 - p.1| < δ ∧ q.2 < ε} ∩ Comb a b φ ⊆
          {q : ℝ × ℝ | |q.1 - p.1| ≤ δ ∧ q.2 ≤ ε} from
          fun q hq ↦ ⟨hq.1.1.le, hq.1.2.le⟩) hc h1
      rcases h4.1.lt_or_eq with h5 | h5
      · have h6 : q.2 = ε := h4.2.antisymm (not_lt.1 fun hlt ↦ h3 ⟨h5, hlt⟩)
        have h7 : q.1 = p.1 := by
          by_contra hne
          have := hiso q.1 hne (h5.trans hδ1)
          linarith [h2.2.2]
        refine Or.inr ⟨Prod.ext h7 h6, fun h8 ↦ ?_⟩
        have h9 := h2.2.2
        rw [h7, h8, h6] at h9
        exact absurd h9 (not_le.2 hε)
      · rcases abs_eq hδ'.1.le |>.1 h5 with h6 | h6
        · have h7 : q.1 = p.1 + δ := by linarith
          have h8 := h2.2.2
          rw [h7, hr] at h8
          exact Or.inl (Or.inl (Prod.ext h7 (h8.antisymm h2.2.1)))
        · have h7 : q.1 = p.1 - δ := by linarith
          have h8 := h2.2.2
          rw [h7, hl] at h8
          exact Or.inl (Or.inr (Prod.ext h7 (h8.antisymm h2.2.1)))
  · -- a point of a tooth
    obtain ⟨δ₁, hδ₁, hiso⟩ := h.isolate p.1 (half_pos h0)
    obtain ⟨δ, hδ, hδ1, hδ2⟩ : ∃ δ > 0, δ ≤ δ₁ ∧ δ < ε :=
      ⟨min δ₁ (ε / 2), lt_min hδ₁ (half_pos hε), min_le_left _ _,
        (min_le_right _ _).trans_lt (half_lt_self hε)⟩
    obtain ⟨η, hη, hη1, hη2⟩ : ∃ η > 0, η ≤ p.2 / 2 ∧ η < ε :=
      ⟨min (p.2 / 2) (ε / 2), lt_min (half_pos h0) (half_pos hε), min_le_left _ _,
        (min_le_right _ _).trans_lt (half_lt_self hε)⟩
    have hO : IsOpen {q : ℝ × ℝ | |q.1 - p.1| < δ ∧ |q.2 - p.2| < η} := by
      have h1 : IsOpen {q : ℝ × ℝ | |q.1 - p.1| < δ} := isOpen_lt (by fun_prop) continuous_const
      have h2 : IsOpen {q : ℝ × ℝ | |q.2 - p.2| < η} := isOpen_lt (by fun_prop) continuous_const
      exact h1.inter h2
    have hx (q : ℝ × ℝ) (hq : q ∈ {q : ℝ × ℝ | |q.1 - p.1| < δ ∧ |q.2 - p.2| < η} ∩ Comb a b φ) :
        q.1 = p.1 := by
      by_contra hne
      have h1 := hiso q.1 hne (hq.1.1.trans_le hδ1)
      have h2 := (abs_lt.1 hq.1.2).1
      linarith [hq.2.2.2]
    refine ⟨{q | |q.1 - p.1| < δ ∧ |q.2 - p.2| < η}, hO, ?_, ?_, ?_,
      {(p.1, p.2 + η), (p.1, p.2 - η)}, toFinite _, (ncard_pair_le _ _).trans (by norm_num),
      fun _ ↦ ncard_pair_le _ _, ?_⟩
    · exact ⟨by simpa using hδ, by simpa using hη⟩
    · exact fun q hq ↦ ⟨hq.1.1.trans hδ2, hq.1.2.trans hη2⟩
    · have : {q : ℝ × ℝ | |q.1 - p.1| < δ ∧ |q.2 - p.2| < η} ∩ Comb a b φ =
          (fun y ↦ (p.1, y)) '' (Ioo (p.2 - η) (p.2 + η) ∩ Icc 0 (φ p.1)) := by
        ext q
        constructor
        · intro hq
          have h1 := hx q hq
          have h2 := abs_lt.1 hq.1.2
          exact ⟨q.2, ⟨⟨by linarith [h2.1], by linarith [h2.2]⟩, hq.2.2.1, h1 ▸ hq.2.2.2⟩,
            Prod.ext h1.symm rfl⟩
        · rintro ⟨y, ⟨⟨h1, h2⟩, h3⟩, rfl⟩
          exact ⟨⟨by simpa using hδ, abs_lt.2 ⟨by linarith, by linarith⟩⟩, hp.1, h3⟩
      rw [this]
      exact (ordConnected_Ioo.inter ordConnected_Icc).isPreconnected.image _ (by fun_prop)
    · rintro q ⟨⟨h1, h2⟩, h3⟩
      have hc : IsClosed {q : ℝ × ℝ | q.1 = p.1 ∧ |q.2 - p.2| ≤ η} := by
        have h1 : IsClosed {q : ℝ × ℝ | |q.2 - p.2| ≤ η} :=
          isClosed_le (by fun_prop) continuous_const
        exact (isClosed_eq continuous_fst continuous_const).inter h1
      have h4 := closure_minimal (show {q : ℝ × ℝ | |q.1 - p.1| < δ ∧ |q.2 - p.2| < η} ∩
        Comb a b φ ⊆ {q : ℝ × ℝ | q.1 = p.1 ∧ |q.2 - p.2| ≤ η} from
        fun q hq ↦ ⟨hx q hq, hq.1.2.le⟩) hc h1
      have h5 : |q.2 - p.2| = η := h4.2.antisymm (not_lt.1 fun hlt ↦
        h3 ⟨by rw [h4.1]; simpa using hδ, hlt⟩)
      rcases abs_eq hη.le |>.1 h5 with h6 | h6
      · exact Or.inl (Prod.ext h4.1 (by linarith))
      · exact Or.inr (Prod.ext h4.1 (by linarith))

/-- Points of a comb have arbitrarily small connected neighbourhoods with at most three boundary
points. -/
public theorem exists_nbhd (h : Null φ) (z : ↥(Comb a b φ)) {W : Set ↥(Comb a b φ)}
    (hW : IsOpen W) (hz : z ∈ W) : ∃ U : Set ↥(Comb a b φ), IsOpen U ∧ z ∈ U ∧ U ⊆ W ∧
      IsPreconnected U ∧ (frontier U).Finite ∧ (frontier U).ncard ≤ 3 ∧
      (φ z.val.1 = 0 → (frontier U).ncard ≤ 2) := by
  obtain ⟨ε, hε, hεW⟩ := Metric.isOpen_iff.1 hW z hz
  obtain ⟨V, hV, hzV, hVε, hVc, S, hS, hS3, hS2, hVS⟩ := nbhd h z.property hε
  have himg : Subtype.val '' (Subtype.val ⁻¹' V : Set ↥(Comb a b φ)) = V ∩ Comb a b φ := by
    rw [Subtype.image_preimage_coe, inter_comm]
  have hfr : Subtype.val '' frontier (Subtype.val ⁻¹' V : Set ↥(Comb a b φ)) ⊆ S := by
    rintro _ ⟨w, hw, rfl⟩
    rw [(hV.preimage continuous_subtypeVal).frontier_eq] at hw
    refine hVS ⟨⟨?_, w.property⟩, hw.2⟩
    have := hw.1
    rwa [closure_subtype, himg] at this
  refine ⟨Subtype.val ⁻¹' V, hV.preimage continuous_subtypeVal, hzV, fun w hw ↦ hεW ?_, ?_, ?_, ?_,
    fun h0 ↦ ?_⟩
  · have := hVε w ⟨hw, w.property⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    exact max_lt this.1 this.2
  · rw [← IsInducing.subtypeVal.isPreconnected_image, himg]; exact hVc
  · exact (hS.subset hfr).of_finite_image Subtype.val_injective.injOn
  · rw [← ncard_image_of_injective _ Subtype.val_injective]
    exact (ncard_le_ncard hfr hS).trans hS3
  · rw [← ncard_image_of_injective _ Subtype.val_injective]
    exact (ncard_le_ncard hfr hS).trans (hS2 h0)

public theorem locallyConnectedSpace (h : Null φ) : LocallyConnectedSpace ↥(Comb a b φ) := by
  refine locallyConnectedSpace_of_connected_bases (fun z U ↦ U)
    (fun z U ↦ IsOpen U ∧ z ∈ U ∧ IsPreconnected U) (fun z ↦ ⟨fun W ↦ ⟨fun hW ↦ ?_, ?_⟩⟩)
    fun z U hU ↦ hU.2.2
  · obtain ⟨W', hW'W, hW', hz⟩ := mem_nhds_iff.1 hW
    obtain ⟨U, hU, hzU, hUW, hUc, -⟩ := exists_nbhd h z hW' hz
    exact ⟨U, ⟨hU, hzU, hUc⟩, hUW.trans hW'W⟩
  · rintro ⟨U, ⟨hU, hzU, -⟩, hUW⟩
    exact mem_of_superset (hU.mem_nhds hzU) hUW

/-- A point which has a neighbourhood that is mapped injectively into the line is not a
ramification point. -/
public theorem not_isRamificationPoint {Z : Type*} [TopologicalSpace Z] {w : Z} {V : Set Z}
    (hV : IsOpen V) (hw : w ∈ V) {f : Z → ℝ} (hf : Continuous f) (hinj : InjOn f V) :
    ¬ IsRamificationPoint w := by
  rintro ⟨e, he, hee⟩
  -- a parameter up to which the arcs stay in the neighbourhood
  have h1 (i : Fin 3) : ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧ ∀ t : I, (t : ℝ) ≤ δ → e i t ∈ V := by
    have h2 : IsOpen (e i ⁻¹' V) := hV.preimage (he i).1.continuous
    obtain ⟨δ, hδ, h3⟩ := Metric.isOpen_iff.1 h2 0 (by change e i 0 ∈ V; rwa [(he i).2])
    refine ⟨min (δ / 2) 1, lt_min (half_pos hδ) one_pos, min_le_right _ _, fun t ht ↦ h3 ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    have h4 := ht.trans (min_le_left _ _)
    change |(t : ℝ) - 0| < δ
    rw [sub_zero, abs_of_nonneg t.property.1]; linarith
  choose δ hδ hδ1 hδV using h1
  let T (i : Fin 3) : I := ⟨δ i, (hδ i).le, hδ1 i⟩
  have hne (i : Fin 3) (t : I) (ht : (t : ℝ) ≤ δ i) (ht0 : 0 < (t : ℝ)) : f (e i t) ≠ f w := by
    intro h2
    have h3 := hinj (hδV i t ht) hw h2
    rw [← (he i).2] at h3
    exact ht0.ne' (congrArg Subtype.val ((he i).1.injective h3))
  have hT (i : Fin 3) := hne i (T i) le_rfl (hδ i)
  -- the values of an arc between its ends
  have hIVT (i : Fin 3) (c : ℝ) (hc : c ∈ uIcc (f w) (f (e i (T i)))) :
      ∃ t : I, (t : ℝ) ≤ δ i ∧ f (e i t) = c := by
    have h2 : ContinuousOn (fun t ↦ f (e i t)) (uIcc 0 (T i)) :=
      (hf.comp (he i).1.continuous).continuousOn
    have h3 := intermediate_value_uIcc h2
    simp only [(he i).2] at h3
    obtain ⟨t, ht, htc⟩ := h3 hc
    rw [uIcc_of_le (show (0 : I) ≤ T i from (hδ i).le)] at ht
    exact ⟨t, ht.2, htc⟩
  have hdisj (i j : Fin 3) (hij : i ≠ j) :
      f (e i (T i)) ∉ uIcc (f w) (f (e j (T j))) := by
    intro h2
    obtain ⟨t, ht, htc⟩ := hIVT j _ h2
    have h3 := hinj (hδV j t ht) (hδV i (T i) le_rfl) htc
    have h4 : e i (T i) ∈ range (e i) ∩ range (e j) := ⟨⟨_, rfl⟩, ⟨t, h3⟩⟩
    rw [hee i j hij] at h4
    exact hT i (congrArg f h4)
  have hside (i j : Fin 3) (hij : i ≠ j) :
      (f w < f (e i (T i)) ↔ ¬ f w < f (e j (T j))) := by
    have h2 := hdisj i j hij
    have h3 := hdisj j i hij.symm
    rw [mem_uIcc] at h2 h3
    push Not at h2 h3
    constructor
    · intro h4 h5
      exact lt_asymm (h2.1 h4.le) (h3.1 h5.le)
    · intro h4
      by_contra h5
      have h6 := lt_of_le_of_ne (not_lt.1 h4) (hT j)
      have h7 := lt_of_le_of_ne (not_lt.1 h5) (hT i)
      have h8 := h2.2
      have h9 := h3.2
      rcases le_total (f (e i (T i))) (f (e j (T j))) with h | h
      · exact absurd (h9 h) (not_lt.2 h6.le)
      · exact absurd (h8 h) (not_lt.2 h7.le)
  have h01 := hside 0 1 (by decide)
  have h02 := hside 0 2 (by decide)
  have h12 := hside 1 2 (by decide)
  tauto

/-- The feet of the teeth are ramification points. -/
public theorem isRamificationPoint (h : Null φ) {z : ↥(Comb a b φ)} (hz : z.val.2 = 0)
    (ha : a < z.val.1) (hb : z.val.1 < b) (hφ : 0 < φ z.val.1) : IsRamificationPoint z := by
  obtain ⟨⟨s, y⟩, hs⟩ := z
  obtain rfl : y = 0 := hz
  replace ha : a < s := ha
  replace hb : s < b := hb
  replace hφ : 0 < φ s := hφ
  have : CompactSpace I := inferInstance
  have hemb {e : I → ↥(Comb a b φ)} (h1 : Continuous e) (h2 : Injective e) : IsEmbedding e :=
    (h1.isClosedEmbedding h2).isEmbedding
  let e₀ : I → ↥(Comb a b φ) := fun t ↦ ⟨(s + t * (b - s), 0), base_mem h ⟨by
    nlinarith [t.property.1], by nlinarith [t.property.2]⟩⟩
  let e₁ : I → ↥(Comb a b φ) := fun t ↦ ⟨(s - t * (s - a), 0), base_mem h ⟨by
    nlinarith [t.property.2], by nlinarith [t.property.1]⟩⟩
  let e₂ : I → ↥(Comb a b φ) := fun t ↦ ⟨(s, t * φ s), hs.1, mul_nonneg t.property.1 hφ.le,
    mul_le_of_le_one_left hφ.le t.property.2⟩
  have h0 : IsEmbedding e₀ ∧ e₀ 0 = ⟨(s, 0), hs⟩ := by
    refine ⟨hemb (by fun_prop) fun t t' ht ↦ Subtype.ext ?_, Subtype.ext (by simp [e₀])⟩
    have h1 : s + t * (b - s) = s + t' * (b - s) := congrArg (fun z ↦ z.val.1) ht
    exact mul_right_cancel₀ (sub_pos.2 hb).ne' (by linarith)
  have h1 : IsEmbedding e₁ ∧ e₁ 0 = ⟨(s, 0), hs⟩ := by
    refine ⟨hemb (by fun_prop) fun t t' ht ↦ Subtype.ext ?_, Subtype.ext (by simp [e₁])⟩
    have h1 : s - t * (s - a) = s - t' * (s - a) := congrArg (fun z ↦ z.val.1) ht
    exact mul_right_cancel₀ (sub_pos.2 ha).ne' (by linarith)
  have h2 : IsEmbedding e₂ ∧ e₂ 0 = ⟨(s, 0), hs⟩ := by
    refine ⟨hemb (by fun_prop) fun t t' ht ↦ Subtype.ext ?_, Subtype.ext (by simp [e₂])⟩
    have h1 : t * φ s = t' * φ s := congrArg (fun z ↦ z.val.2) ht
    exact mul_right_cancel₀ hφ.ne' h1
  have hmeet {e e' : I → ↥(Comb a b φ)} (h1 : e 0 = ⟨(s, 0), hs⟩) (h2 : e' 0 = ⟨(s, 0), hs⟩)
      (h3 : ∀ t t', e t = e' t' → (e t).val.1 = s ∧ (e t).val.2 = 0) :
      range e ∩ range e' = {⟨(s, 0), hs⟩} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.2 ⟨⟨0, h1⟩, ⟨0, h2⟩⟩)
    rintro _ ⟨⟨t, rfl⟩, ⟨t', ht'⟩⟩
    exact Subtype.ext (Prod.ext (h3 t t' ht'.symm).1 (h3 t t' ht'.symm).2)
  have m01 : range e₀ ∩ range e₁ = {⟨(s, 0), hs⟩} := by
    refine hmeet h0.2 h1.2 fun t t' ht ↦ ⟨?_, rfl⟩
    have h3 : s + t * (b - s) = s - t' * (s - a) := congrArg (fun z ↦ z.val.1) ht
    change s + t * (b - s) = s
    nlinarith [mul_nonneg t.property.1 (sub_pos.2 hb).le,
      mul_nonneg t'.property.1 (sub_pos.2 ha).le]
  have m02 : range e₀ ∩ range e₂ = {⟨(s, 0), hs⟩} :=
    hmeet h0.2 h2.2 fun t t' ht ↦ ⟨congrArg (fun z ↦ z.val.1) ht, rfl⟩
  have m12 : range e₁ ∩ range e₂ = {⟨(s, 0), hs⟩} :=
    hmeet h1.2 h2.2 fun t t' ht ↦ ⟨congrArg (fun z ↦ z.val.1) ht, rfl⟩
  refine ⟨![e₀, e₁, e₂], fun i ↦ ?_, fun i j hij ↦ ?_⟩
  · fin_cases i
    · exact h0
    · exact h1
    · exact h2
  · fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact m01
    · exact m02
    · exact (inter_comm _ _).trans m01
    · exact absurd rfl hij
    · exact m12
    · exact (inter_comm _ _).trans m02
    · exact (inter_comm _ _).trans m12
    · exact absurd rfl hij

/-- Points of the teeth other than the feet are not ramification points. -/
public theorem not_isRamificationPoint_tooth (h : Null φ) {z : ↥(Comb a b φ)} (hz : 0 < z.val.2) :
    ¬ IsRamificationPoint z := by
  obtain ⟨δ, hδ, hiso⟩ := h.isolate z.val.1 (half_pos hz)
  have hO : IsOpen {w : ↥(Comb a b φ) | |w.val.1 - z.val.1| < δ ∧ z.val.2 / 2 < w.val.2} := by
    have h1 : IsOpen {w : ↥(Comb a b φ) | |w.val.1 - z.val.1| < δ} :=
      isOpen_lt (by fun_prop) continuous_const
    have h2 : IsOpen {w : ↥(Comb a b φ) | z.val.2 / 2 < w.val.2} :=
      isOpen_lt continuous_const (by fun_prop)
    exact h1.inter h2
  have hx (w : ↥(Comb a b φ)) (hw : |w.val.1 - z.val.1| < δ ∧ z.val.2 / 2 < w.val.2) :
      w.val.1 = z.val.1 := by
    by_contra hne
    linarith [hiso _ hne hw.1, w.property.2.2, hw.2]
  exact not_isRamificationPoint hO ⟨by simpa using hδ, half_lt_self hz⟩
    (f := fun w ↦ w.val.2) (by fun_prop) fun w hw w' hw' he ↦
      Subtype.ext (Prod.ext ((hx w hw).trans (hx w' hw').symm) he)

/-- If a point has arbitrarily small neighbourhoods with at most `n` boundary points, then there
are no `n + 1` arcs that meet pairwise only in this point. -/
public theorem no_arcs {Z : Type*} [TopologicalSpace Z] [T1Space Z] {p : Z} {n : ℕ}
    (h : ∀ W : Set Z, IsOpen W → p ∈ W → ∃ U : Set Z, IsOpen U ∧ p ∈ U ∧ U ⊆ W ∧
      (frontier U).Finite ∧ (frontier U).ncard ≤ n) :
    ¬ ∃ e : Fin (n + 1) → I → Z, (∀ i, IsEmbedding (e i) ∧ e i 0 = p) ∧
      ∀ i j, i ≠ j → range (e i) ∩ range (e j) = {p} := by
  rintro ⟨e, he, hee⟩
  have hW : IsOpen (range fun i ↦ e i 1)ᶜ := (finite_range _).isClosed.isOpen_compl
  obtain ⟨U, hU, hpU, hUW, hf, hc⟩ := h _ hW (by
    rintro ⟨i, hi⟩
    exact one_ne_zero ((he i).1.injective (hi.trans (he i).2.symm)))
  have hex (i : Fin (n + 1)) : ∃ t, e i t ∈ frontier U := by
    by_contra hcon
    push Not at hcon
    have h1 : IsClopen (e i ⁻¹' U) := by
      refine ⟨⟨?_⟩, hU.preimage (he i).1.continuous⟩
      have h2 : (e i ⁻¹' U)ᶜ = e i ⁻¹' (closure U)ᶜ := by
        ext t
        refine ⟨fun ht hcl ↦ hcon t ?_, fun ht hU' ↦ ht (subset_closure hU')⟩
        rw [hU.frontier_eq]; exact ⟨hcl, ht⟩
      rw [h2]
      exact isClosed_closure.isOpen_compl.preimage (he i).1.continuous
    have h3 := h1.eq_univ ⟨0, by change e i 0 ∈ U; rwa [(he i).2]⟩
    have h4 : (1 : I) ∈ e i ⁻¹' U := h3 ▸ mem_univ _
    exact hUW h4 ⟨i, rfl⟩
  choose t ht using hex
  have hinj : Injective fun i ↦ e i (t i) := fun i j hij ↦ by
    by_contra hne
    have h1 : e i (t i) ∈ range (e i) ∩ range (e j) := ⟨⟨_, rfl⟩, ⟨t j, hij.symm⟩⟩
    rw [hee i j hne] at h1
    have h2 := ht i
    rw [hU.frontier_eq, show e i (t i) = p from h1] at h2
    exact h2.2 hpU
  have h1 : (range fun i ↦ e i (t i)).ncard ≤ n :=
    (ncard_le_ncard (range_subset_iff.2 ht) hf).trans hc
  rw [← image_univ, ncard_image_of_injective _ hinj, ncard_univ, Nat.card_eq_fintype_card,
    Fintype.card_fin] at h1
  omega

/-- There are no four arcs that meet pairwise only in one point. -/
public theorem no_four_arcs (h : Null φ) (z : ↥(Comb a b φ)) :
    ¬ ∃ e : Fin 4 → I → ↥(Comb a b φ), (∀ i, IsEmbedding (e i) ∧ e i 0 = z) ∧
      ∀ i j, i ≠ j → range (e i) ∩ range (e j) = {z} :=
  no_arcs fun W hW hz ↦ by
    obtain ⟨U, hU, hzU, hUW, -, hf, hc, -⟩ := exists_nbhd h z hW hz
    exact ⟨U, hU, hzU, hUW, hf, hc⟩

/-- Ramification points are feet of teeth. -/
public theorem foot_of_isRamificationPoint (h : Null φ) {z : ↥(Comb a b φ)}
    (hz : IsRamificationPoint z) : z.val.2 = 0 ∧ 0 < φ z.val.1 := by
  constructor
  · by_contra hne
    exact not_isRamificationPoint_tooth h (lt_of_le_of_ne z.property.2.1 (Ne.symm hne)) hz
  · refine lt_of_le_of_ne (h.nonneg _) fun h0 ↦ no_arcs (n := 2) (fun W hW hzW ↦ ?_) hz
    obtain ⟨U, hU, hzU, hUW, -, hf, -, hc⟩ := exists_nbhd h z hW hzW
    exact ⟨U, hU, hzU, hUW, hf, hc h0.symm⟩

/-- The part of a tooth above a given height is open. -/
private theorem isOpen_above (h : Null φ) (s : ℝ) {y : ℝ} (hy : 0 ≤ y) :
    IsOpen {w : ↥(Comb a b φ) | w.val.1 = s ∧ y < w.val.2} := by
  rw [isOpen_iff_mem_nhds]
  rintro w ⟨rfl, hw⟩
  have h0 : 0 < w.val.2 := hy.trans_lt hw
  obtain ⟨δ, hδ, hiso⟩ := h.isolate w.val.1 (half_pos h0)
  have h1 : ∀ᶠ v : ↥(Comb a b φ) in 𝓝 w, |v.val.1 - w.val.1| < δ :=
    (isOpen_lt (by fun_prop) continuous_const).mem_nhds (by simpa using hδ)
  have h2 : ∀ᶠ v : ↥(Comb a b φ) in 𝓝 w, max y (w.val.2 / 2) < v.val.2 :=
    (isOpen_lt continuous_const (by fun_prop)).mem_nhds (max_lt hw (half_lt_self h0))
  filter_upwards [h1, h2] with v hv hv'
  have h3 := max_lt_iff.1 hv'
  refine ⟨?_, h3.1⟩
  by_contra hne
  linarith [hiso _ hne hv, v.property.2.2]

/-- A connected set that contains a point of a tooth and a point outside of the part of the tooth
above a given height contains the point of the tooth at this height. -/
private theorem mem_vertical (h : Null φ) {A : Set ↥(Comb a b φ)} (hA : IsPreconnected A)
    {u v w : ↥(Comb a b φ)} (hu : u ∈ A) (hv : v ∈ A) (hwu : w.val.1 = u.val.1)
    (hwu' : w.val.2 ≤ u.val.2) (hvw : v.val.1 = u.val.1 → v.val.2 ≤ w.val.2) : w ∈ A := by
  by_contra hw
  have hne {z : ↥(Comb a b φ)} (hz : z ∈ A) (h1 : z.val.1 = u.val.1) : z.val.2 ≠ w.val.2 :=
    fun h2 ↦ hw (by rwa [← Subtype.ext (Prod.ext (h1.trans hwu.symm) h2 : z.val = w.val)])
  have hO := isOpen_above (a := a) (b := b) h u.val.1 w.property.2.1
  have hC : IsOpen {z : ↥(Comb a b φ) | ¬ (z.val.1 = u.val.1 ∧ w.val.2 ≤ z.val.2)} := by
    have h1 : IsClosed {z : ↥(Comb a b φ) | z.val.1 = u.val.1} :=
      isClosed_eq (by fun_prop) continuous_const
    have h2 : IsClosed {z : ↥(Comb a b φ) | w.val.2 ≤ z.val.2} :=
      isClosed_le continuous_const (by fun_prop)
    exact (h1.inter h2).isOpen_compl
  obtain ⟨z, hz, h1, h2⟩ := hA _ _ hO hC (fun z hz ↦ by
    by_cases h1 : z.val.1 = u.val.1 ∧ w.val.2 ≤ z.val.2
    · exact Or.inl ⟨h1.1, lt_of_le_of_ne h1.2 (hne hz h1.1).symm⟩
    · exact Or.inr h1) ⟨u, hu, rfl, lt_of_le_of_ne hwu' (hne hu rfl).symm⟩
    ⟨v, hv, fun h1 ↦ hne hv h1.1 ((hvw h1.1).antisymm h1.2)⟩
  exact h2 ⟨h1.1, h1.2.le⟩

/-- A connected set contains the points of the base between any two of its points. -/
public theorem mem_base (h : Null φ) {A : Set ↥(Comb a b φ)} (hA : IsPreconnected A)
    {u v w : ↥(Comb a b φ)} (hu : u ∈ A) (hv : v ∈ A) (hw0 : w.val.2 = 0)
    (huw : u.val.1 < w.val.1) (hwv : w.val.1 < v.val.1) : w ∈ A := by
  by_contra hw
  have hO : IsOpen {z : ↥(Comb a b φ) | z.val.1 < w.val.1} :=
    isOpen_lt (by fun_prop) continuous_const
  have hO' : IsOpen {z : ↥(Comb a b φ) | w.val.1 < z.val.1} :=
    isOpen_lt continuous_const (by fun_prop)
  obtain ⟨z, -, h1, h2⟩ := hA _ _ hO (hO'.union (isOpen_above h w.val.1 le_rfl)) (fun z hz ↦ by
    rcases lt_trichotomy z.val.1 w.val.1 with h1 | h1 | h1
    · exact Or.inl h1
    · refine Or.inr (Or.inr ⟨h1, lt_of_le_of_ne z.property.2.1 fun h2 ↦ hw ?_⟩)
      rwa [← Subtype.ext (Prod.ext h1 (h2.symm.trans hw0.symm) : z.val = w.val)]
    · exact Or.inr (Or.inl h1)) ⟨u, hu, huw⟩ ⟨v, hv, Or.inl hwv⟩
  rcases h2 with h2 | h2
  · exact lt_asymm (show z.val.1 < w.val.1 from h1) h2
  · exact (show z.val.1 < w.val.1 from h1).ne h2.1

private theorem hereditarilyUnicoherentSpace (h : Null φ) :
    HereditarilyUnicoherentSpace ↥(Comb a b φ) := by
  intro A B _ hA _ hB
  refine isPreconnected_of_forall_pair ?_
  -- two points on the same vertical line
  have same {u v : ↥(Comb a b φ)} (hx : u.val.1 = v.val.1) (hy : u.val.2 ≤ v.val.2)
      (hu : u ∈ A ∩ B) (hv : v ∈ A ∩ B) : ∃ t ⊆ A ∩ B, v ∈ t ∧ u ∈ t ∧ IsPreconnected t := by
    let t : Set ↥(Comb a b φ) := {w | w.val.1 = v.val.1 ∧ w.val.2 ∈ Icc u.val.2 v.val.2}
    refine ⟨t, fun w hw ↦ ?_, ⟨rfl, hy, le_rfl⟩, ⟨hx, le_rfl, hy⟩, ?_⟩
    · exact ⟨mem_vertical h hA hv.1 hu.1 hw.1 hw.2.2 fun _ ↦ hw.2.1,
        mem_vertical h hB hv.2 hu.2 hw.1 hw.2.2 fun _ ↦ hw.2.1⟩
    · rw [← IsInducing.subtypeVal.isPreconnected_image]
      have : Subtype.val '' t = (fun y ↦ (v.val.1, y)) '' Icc u.val.2 v.val.2 := by
        ext w
        constructor
        · rintro ⟨w, hw, rfl⟩; exact ⟨w.val.2, hw.2, Prod.ext hw.1.symm rfl⟩
        · rintro ⟨y, hy, rfl⟩
          exact ⟨⟨(v.val.1, y), v.property.1, u.property.2.1.trans hy.1,
            hy.2.trans v.property.2.2⟩, ⟨rfl, hy⟩, rfl⟩
      rw [this]
      exact isPreconnected_Icc.image _ (by fun_prop)
  have diff {u v : ↥(Comb a b φ)} (hx : u.val.1 < v.val.1)
      (hu : u ∈ A ∩ B) (hv : v ∈ A ∩ B) : ∃ t ⊆ A ∩ B, u ∈ t ∧ v ∈ t ∧ IsPreconnected t := by
    let t : Set ↥(Comb a b φ) := {w | (w.val.1 = u.val.1 ∧ w.val.2 ≤ u.val.2) ∨
      (w.val.1 = v.val.1 ∧ w.val.2 ≤ v.val.2) ∨ (w.val.1 ∈ Ioo u.val.1 v.val.1 ∧ w.val.2 = 0)}
    have hsub {D : Set ↥(Comb a b φ)} (hD : IsPreconnected D) (hu : u ∈ D) (hv : v ∈ D) :
        t ⊆ D := by
      rintro w (hw | hw | hw)
      · exact mem_vertical h hD hu hv hw.1 hw.2 fun h1 ↦ absurd h1 hx.ne'
      · exact mem_vertical h hD hv hu hw.1 hw.2 fun h1 ↦ absurd h1 hx.ne
      · exact mem_base h hD hu hv hw.2 hw.1.1 hw.1.2
    refine ⟨t, subset_inter (hsub hA hu.1 hv.1) (hsub hB hu.2 hv.2), Or.inl ⟨rfl, le_rfl⟩,
      Or.inr (Or.inl ⟨rfl, le_rfl⟩), ?_⟩
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    refine isPreconnected_of_down ?_ ?_ ?_
    · rintro _ ⟨w, -, rfl⟩; exact w.property.2.1
    · rintro _ ⟨w, hw, rfl⟩ y hy hy'
      refine ⟨⟨(w.val.1, y), w.property.1, hy, hy'.trans w.property.2.2⟩, ?_, rfl⟩
      rcases hw with hw | hw | hw
      · exact Or.inl ⟨hw.1, hy'.trans hw.2⟩
      · exact Or.inr (Or.inl ⟨hw.1, hy'.trans hw.2⟩)
      · exact Or.inr (Or.inr ⟨hw.1, (hy'.trans hw.2.le).antisymm hy⟩)
    · convert! isPreconnected_Icc (a := u.val.1) (b := v.val.1) using 1
      ext x
      constructor
      · rintro ⟨w, hw, hwx⟩
        have hwx' : w.val.1 = x := congrArg Prod.fst hwx
        rw [← hwx']
        rcases hw with hw | hw | hw
        · rw [hw.1]; exact ⟨le_rfl, hx.le⟩
        · rw [hw.1]; exact ⟨hx.le, le_rfl⟩
        · exact Ioo_subset_Icc_self hw.1
      · intro hxI
        refine ⟨⟨(x, 0), base_mem h ⟨u.property.1.1.trans hxI.1, hxI.2.trans v.property.1.2⟩⟩, ?_,
          rfl⟩
        rcases hxI.1.eq_or_lt with h1 | h1
        · exact Or.inl ⟨h1.symm, u.property.2.1⟩
        · rcases hxI.2.eq_or_lt with h2 | h2
          · exact Or.inr (Or.inl ⟨h2, v.property.2.1⟩)
          · exact Or.inr (Or.inr ⟨⟨h1, h2⟩, rfl⟩)
  intro u hu v hv
  rcases lt_trichotomy u.val.1 v.val.1 with hx | hx | hx
  · exact diff hx hu hv
  · rcases le_total u.val.2 v.val.2 with hy | hy
    · obtain ⟨t, h1, h2, h3, h4⟩ := same hx hy hu hv
      exact ⟨t, h1, h3, h2, h4⟩
    · exact same hx.symm hy hv hu
  · obtain ⟨t, h1, h2, h3, h4⟩ := diff hx hv hu
    exact ⟨t, h1, h3, h2, h4⟩

/-- Combs are dendrites. -/
public theorem dendriteSpace (h : Null φ) (hab : a < b) : DendriteSpace ↥(Comb a b φ) := by
  have h1 := isMetricContinuum h hab
  exact ⟨h1.1.2.1, h1.2, h1.1.2.2.1, locallyConnectedSpace h,
    (hereditarilyUnicoherentSpace h).noSimpleClosedCurve⟩

/-- Points of the base away from the teeth are not ramification points. -/
public theorem not_isRamificationPoint_flat {z : ↥(Comb a b φ)} {δ : ℝ} (hδ : 0 < δ)
    (hz : ∀ x, |x - z.val.1| < δ → φ x = 0) : ¬ IsRamificationPoint z := by
  have hO : IsOpen {w : ↥(Comb a b φ) | |w.val.1 - z.val.1| < δ} :=
    isOpen_lt (by fun_prop) continuous_const
  have hy (w : ↥(Comb a b φ)) (hw : |w.val.1 - z.val.1| < δ) : w.val.2 = 0 :=
    (w.property.2.2.trans (hz _ hw).le).antisymm w.property.2.1
  exact not_isRamificationPoint hO (show |z.val.1 - z.val.1| < δ by simpa using hδ)
    (f := fun w ↦ w.val.1) (by fun_prop) fun w hw w' hw' he ↦
      Subtype.ext (Prod.ext he ((hy w hw).trans (hy w' hw').symm))

/-- Embeddings preserve ramification points. -/
public theorem image_isRamificationPoint {Z Z' : Type*} [TopologicalSpace Z] [TopologicalSpace Z']
    {f : Z → Z'} (hf : IsEmbedding f) {z : Z} (hz : IsRamificationPoint z) :
    IsRamificationPoint (f z) := by
  obtain ⟨e, he, hee⟩ := hz
  refine ⟨fun i ↦ f ∘ e i, fun i ↦ ⟨hf.comp (he i).1, congrArg f (he i).2⟩, fun i j hij ↦ ?_⟩
  rw [range_comp, range_comp, ← image_inter hf.injective, hee i j hij, image_singleton]

end TopologyByExample.OpenProblems.Resolved.Combs
