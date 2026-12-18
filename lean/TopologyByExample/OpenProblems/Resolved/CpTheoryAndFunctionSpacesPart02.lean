/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.Interval.Set.IsoIoo
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ContinuousMap.StoneWeierstrass
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Resolved.Helpers.CpPointwiseDimension
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.Theorems.Consolidated.CpPointwiseDimension
public import TopologyByExample.Theorems.Consolidated.Dimension
public import TopologyByExample.Theorems.Consolidated.GeneralLayer011

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.CpTheoryAndFunctionSpacesPart02`

Consolidated from 27 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp4382.lean
section _Consolidated_001

/-!
# Resolution of TBE-OP-4382

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4382

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-- Jump lemma: in a compact linear order, a continuous `g` with values in `I0 ∪ I1` on `[c,d]`,
`g c ∈ I0`, `g d ∈ I1`, has a jump `a ⋖ b` in `[c,d]` with `g a ∈ I0`, `g b ∈ I1`. -/
theorem exists_jump {α : Type*} [LinearOrder α] [TopologicalSpace α] [OrderClosedTopology α]
    [CompactSpace α] {g : α → ℝ} (hg : Continuous g) {I0 I1 : Set ℝ} (hI0 : IsClosed I0)
    (hI1 : IsClosed I1) (hdisj : Disjoint I0 I1) {c d : α} (hcd : c ≤ d) (hc : g c ∈ I0)
    (hd : g d ∈ I1) (hcov : ∀ e ∈ Icc c d, g e ∈ I0 ∪ I1) :
    ∃ a b, c ≤ a ∧ a ⋖ b ∧ b ≤ d ∧ g a ∈ I0 ∧ g b ∈ I1 := by
  have hS1 : IsCompact (Icc c d ∩ g ⁻¹' I1) :=
    (isClosed_Icc.inter (hI1.preimage hg)).isCompact
  obtain ⟨b, ⟨⟨hcb, hbd⟩, hb1⟩, hbleast⟩ := hS1.exists_isLeast ⟨d, ⟨hcd, le_rfl⟩, hd⟩
  have hS0 : IsCompact (Icc c b ∩ g ⁻¹' I0) :=
    (isClosed_Icc.inter (hI0.preimage hg)).isCompact
  obtain ⟨a, ⟨⟨hca, hab⟩, ha0⟩, hagreat⟩ := hS0.exists_isGreatest ⟨c, ⟨le_rfl, hcb⟩, hc⟩
  have hab' : a < b := by
    refine lt_of_le_of_ne hab ?_
    rintro rfl
    exact hdisj.ne_of_mem ha0 hb1 rfl
  refine ⟨a, b, hca, ⟨hab', fun e hae heb ↦ ?_⟩, hbd, ha0, hb1⟩
  have he : e ∈ Icc c d := ⟨hca.trans hae.le, heb.le.trans hbd⟩
  rcases hcov e he with h0 | h1
  · exact absurd (hagreat ⟨⟨hca.trans hae.le, heb.le⟩, h0⟩) (not_le.2 hae)
  · exact absurd (hbleast ⟨he, h1⟩) (not_le.2 heb)

theorem countablyTight_of_firstCountable {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] : CountablyTightSpace Y := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hx
  refine ⟨range u, range_subset_iff.2 hu, countable_range u, ?_⟩
  exact mem_closure_of_tendsto hlim (Eventually.of_forall fun n ↦ mem_range_self n)

open DoubleArrow

/-- The countable set of points of the double arrow with rational projection. -/
def Q : Set DoubleArrow := proj ⁻¹' {x : unitInterval | (x : ℝ) ∈ range ((↑) : ℚ → ℝ)}

theorem Q_countable : Q.Countable := by
  apply countable_proj_preimage
  exact (countable_range _).preimage Subtype.val_injective

theorem exists_left (t : unitInterval) (ht : 0 < t) {U : Set DoubleArrow}
    (hU : U ∈ 𝓝 (lower t ht)) : ∃ c ∈ Q, c < lower t ht ∧ Icc c (lower t ht) ⊆ U := by
  obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨upper 0 zero_lt_one, by simpa using ht⟩
  have hpl : proj l < t := by
    induction l using DoubleArrow.induction with
    | lower s hs => simpa only [proj_lower, lower_lt_lower] using hl
    | upper s hs => simpa only [proj_upper, upper_lt_lower] using hl
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show ((proj l : ℝ)) < (t : ℝ) from hpl)
  have hr0 : (0 : ℝ) ≤ r := (proj l).property.1.trans hr1.le
  have hr1' : (r : ℝ) ≤ 1 := hr2.le.trans t.property.2
  set z : unitInterval := ⟨r, hr0, hr1'⟩
  have hz0 : 0 < z := by
    change (0 : ℝ) < r
    exact (proj l).property.1.trans_lt hr1
  have hzt : z < t := hr2
  refine ⟨lower z hz0, ⟨r, rfl⟩, by simpa using hzt, fun e he ↦ hlU ⟨?_, he.2⟩⟩
  exact (lt_of_proj_lt (show proj l < z from hr1)).trans_le he.1

theorem exists_right (t : unitInterval) (ht : t < 1) {U : Set DoubleArrow}
    (hU : U ∈ 𝓝 (upper t ht)) : ∃ d ∈ Q, upper t ht < d ∧ Icc (upper t ht) d ⊆ U := by
  obtain ⟨u, hu, huU⟩ := exists_Ico_subset_of_mem_nhds hU ⟨lower 1 zero_lt_one, by simpa using ht⟩
  have hpu : t < proj u := by
    induction u using DoubleArrow.induction with
    | lower s hs => simpa only [proj_lower, upper_lt_lower] using hu
    | upper s hs => simpa only [proj_upper, upper_lt_upper] using hu
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show (t : ℝ) < (proj u : ℝ) from hpu)
  have hr0 : (0 : ℝ) ≤ r := t.property.1.trans hr1.le
  have hr1' : (r : ℝ) ≤ 1 := hr2.le.trans (proj u).property.2
  set z : unitInterval := ⟨r, hr0, hr1'⟩
  have hz0 : 0 < z := by
    change (0 : ℝ) < r
    exact t.property.1.trans_lt hr1
  have htz : t < z := hr1
  refine ⟨lower z hz0, ⟨r, rfl⟩, by simpa using htz, fun e he ↦ huU ⟨he.1, ?_⟩⟩
  exact he.2.trans_lt (lt_of_proj_lt (show z < proj u from hr2))

/-- Pairs of disjoint closed rational rays. -/
def K : Set (Set ℝ × Set ℝ) :=
  {P | ∃ p q : ℚ, (p : ℝ) < q ∧
    (P = (Iic (p : ℝ), Ici (q : ℝ)) ∨ P = (Ici (q : ℝ), Iic (p : ℝ)))}

theorem K_countable : K.Countable := by
  refine (countable_range (fun x : ℚ × ℚ × Bool ↦
    if x.2.2 then ((Ici (x.2.1 : ℝ), Iic (x.1 : ℝ)) : Set ℝ × Set ℝ)
    else (Iic (x.1 : ℝ), Ici (x.2.1 : ℝ)))).mono ?_
  rintro P ⟨p, q, -, rfl | rfl⟩
  · exact ⟨(p, q, false), by simp only [Bool.false_eq_true, ↓reduceIte]⟩
  · exact ⟨(p, q, true), by simp only [↓reduceIte]⟩

theorem K_props {P : Set ℝ × Set ℝ} (hP : P ∈ K) :
    IsClosed P.1 ∧ IsClosed P.2 ∧ Disjoint P.1 P.2 := by
  obtain ⟨p, q, hpq, rfl | rfl⟩ := hP
  · refine ⟨isClosed_Iic, isClosed_Ici, Set.disjoint_left.2 fun x hx hx' ↦ ?_⟩
    exact absurd (hpq.trans_le hx') (not_lt.2 hx)
  · refine ⟨isClosed_Ici, isClosed_Iic, Set.disjoint_left.2 fun x hx hx' ↦ ?_⟩
    exact absurd (hpq.trans_le hx) (not_lt.2 hx')

theorem exists_K {α β : ℝ} (h : α ≠ β) : ∃ P ∈ K, P.1 ∈ 𝓝 α ∧ P.2 ∈ 𝓝 β := by
  rcases h.lt_or_gt with h | h
  · obtain ⟨p, hαp, hpβ⟩ := exists_rat_btwn h
    obtain ⟨q, hpq, hqβ⟩ := exists_rat_btwn hpβ
    exact ⟨_, ⟨p, q, hpq, Or.inl rfl⟩, Iic_mem_nhds hαp, Ici_mem_nhds hqβ⟩
  · obtain ⟨p, hβp, hpα⟩ := exists_rat_btwn h
    obtain ⟨q, hpq, hqα⟩ := exists_rat_btwn hpα
    exact ⟨_, ⟨p, q, hpq, Or.inr rfl⟩, Ici_mem_nhds hqα, Iic_mem_nhds hβp⟩

/-- The index type of the jumps of the double arrow. -/
abbrev J : Type := {t : unitInterval // 0 < t ∧ t < 1}

theorem J_uncountable : Uncountable J := by
  by_contra h
  rw [not_uncountable_iff] at h
  let f : Ioo (0 : ℝ) 1 → J :=
    fun x ↦ ⟨⟨x.val, x.property.1.le, x.property.2.le⟩, x.property.1, x.property.2⟩
  have hf : Function.Injective f := fun x y hxy ↦
    Subtype.ext (congrArg (fun t : J ↦ ((t.val : unitInterval) : ℝ)) hxy)
  have hc : Countable (Ioo (0 : ℝ) 1) := hf.countable
  have := Cardinal.mk_le_aleph0_iff.2 hc
  rw [Cardinal.mk_Ioo_real zero_lt_one] at this
  exact absurd this (not_le.2 Cardinal.aleph0_lt_continuum)

/-- The double arrow does not embed in `C_p(X)` for any Lindelöf `X` (Sakai). -/
theorem no_embedding (X : Type) [TopologicalSpace X] [LindelofSpace X]
    (j : DoubleArrow → CpSpace X) (hj : IsEmbedding j) : False := by
  let φ : X → DoubleArrow → ℝ := fun x e ↦ (j e).val x
  have hφe : ∀ x, Continuous (φ x) := fun x ↦
    (continuous_apply x).comp (continuous_subtypeVal.comp hj.continuous)
  have hφx : ∀ e, Continuous fun x ↦ φ x e := fun e ↦ (j e).property
  let a : J → DoubleArrow := fun t ↦ lower t.val t.property.1
  let b : J → DoubleArrow := fun t ↦ upper t.val t.property.2
  have hsep : ∀ t : J, ∃ x, φ x (a t) ≠ φ x (b t) := by
    intro t
    by_contra h
    push Not at h
    have : j (a t) = j (b t) := Subtype.ext (funext h)
    exact lower_ne_upper (hj.injective this)
  choose xs hxs using hsep
  have hkey : ∀ t : J, ∃ k : (Set ℝ × Set ℝ) × DoubleArrow × DoubleArrow,
      k.1 ∈ K ∧ k.2.1 ∈ Q ∧ k.2.2 ∈ Q ∧ k.2.1 < a t ∧ b t < k.2.2 ∧
      (∀ e ∈ Icc k.2.1 (a t), φ (xs t) e ∈ k.1.1) ∧
      (∀ e ∈ Icc (b t) k.2.2, φ (xs t) e ∈ k.1.2) := by
    intro t
    obtain ⟨P, hP, h1, h2⟩ := exists_K (hxs t)
    obtain ⟨c, hcQ, hca, hcU⟩ :=
      exists_left t.val t.property.1 ((hφe (xs t)).continuousAt.preimage_mem_nhds h1)
    obtain ⟨d, hdQ, hbd, hdU⟩ :=
      exists_right t.val t.property.2 ((hφe (xs t)).continuousAt.preimage_mem_nhds h2)
    exact ⟨(P, c, d), hP, hcQ, hdQ, hca, hbd, hcU, hdU⟩
  choose κ hκ using hkey
  have hJ := J_uncountable
  have hrange : (range κ).Countable := by
    refine (K_countable.prod (Q_countable.prod Q_countable)).mono ?_
    rintro _ ⟨t, rfl⟩
    exact ⟨(hκ t).1, (hκ t).2.1, (hκ t).2.2.1⟩
  obtain ⟨k, hk⟩ : ∃ k, ¬ (κ ⁻¹' {k}).Countable := by
    by_contra h
    push Not at h
    have hu : (univ : Set J).Countable :=
      (hrange.biUnion fun k _ ↦ h k).mono fun t _ ↦ mem_iUnion₂.2 ⟨κ t, mem_range_self t, rfl⟩
    exact not_countable_univ hu
  obtain ⟨⟨I0, I1⟩, c, d⟩ := k
  set S := κ ⁻¹' {((I0, I1), c, d)} with hSdef
  have hS : ∀ t ∈ S, c < a t ∧ b t < d ∧ (∀ e ∈ Icc c (a t), φ (xs t) e ∈ I0) ∧
      (∀ e ∈ Icc (b t) d, φ (xs t) e ∈ I1) := by
    intro t ht
    have h := hκ t
    rw [show κ t = ((I0, I1), c, d) from ht] at h
    exact ⟨h.2.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩
  obtain ⟨t0, ht0⟩ : S.Nonempty := by
    by_contra hne
    exact hk (Set.not_nonempty_iff_eq_empty.1 hne ▸ countable_empty)
  have hKI : (I0, I1) ∈ K := by
    have h := hκ t0
    rw [show κ t0 = ((I0, I1), c, d) from ht0] at h
    exact h.1
  obtain ⟨hI0, hI1, hdisj⟩ := K_props hKI
  have hcd : c ≤ d :=
    ((hS t0 ht0).1.trans (lower_covBy_upper.lt)).le.trans (hS t0 ht0).2.1.le
  have hcover : ∀ t ∈ S, ∀ e ∈ Icc c d, φ (xs t) e ∈ I0 ∪ I1 := by
    intro t ht e he
    rcases le_or_gt e (a t) with h | h
    · exact Or.inl ((hS t ht).2.2.1 e ⟨he.1, h⟩)
    · exact Or.inr ((hS t ht).2.2.2 e ⟨lower_covBy_upper.ge_of_gt h, he.2⟩)
  have hloc : ∀ x : X, ∃ U ∈ 𝓝 x, ∀ s ∈ S, ∀ t ∈ S, xs s ∈ U → xs t ∈ U → s = t := by
    intro x
    by_cases h1 : ∃ e ∈ Icc c d, φ x e ∉ I0 ∪ I1
    · obtain ⟨e, he, hx⟩ := h1
      exact ⟨{y | φ y e ∉ I0 ∪ I1},
        ((hI0.union hI1).isOpen_compl.preimage (hφx e)).mem_nhds hx,
        fun s hs t ht hs' _ ↦ (hs' (hcover s hs e he)).elim⟩
    push Not at h1
    by_cases h2 : φ x c ∉ I0
    · exact ⟨{y | φ y c ∉ I0}, (hI0.isOpen_compl.preimage (hφx c)).mem_nhds h2,
        fun s hs t ht hs' _ ↦ (hs' ((hS s hs).2.2.1 c ⟨le_rfl, (hS s hs).1.le⟩)).elim⟩
    by_cases h3 : φ x d ∉ I1
    · exact ⟨{y | φ y d ∉ I1}, (hI1.isOpen_compl.preimage (hφx d)).mem_nhds h3,
        fun s hs t ht hs' _ ↦ (hs' ((hS s hs).2.2.2 d ⟨(hS s hs).2.1.le, le_rfl⟩)).elim⟩
    push Not at h2 h3
    obtain ⟨p, q, hcp, hpq, hqd, hp0, hq1⟩ :=
      exists_jump (hφe x) hI0 hI1 hdisj hcd h2 h3 h1
    have key : ∀ s ∈ S, φ (xs s) p ∉ I1 → φ (xs s) q ∉ I0 → a s = p := by
      intro s hs hp hq
      have hpa : p ≤ a s := by
        by_contra hlt
        push Not at hlt
        exact hp ((hS s hs).2.2.2 p ⟨lower_covBy_upper.ge_of_gt hlt, hpq.lt.le.trans hqd⟩)
      have hqa : a s < q := by
        by_contra hle
        push Not at hle
        exact hq ((hS s hs).2.2.1 q ⟨hcp.trans hpq.lt.le, hle⟩)
      exact le_antisymm (hpq.le_of_lt hqa) hpa
    refine ⟨{y | φ y p ∉ I1} ∩ {y | φ y q ∉ I0},
      ((hI1.isOpen_compl.preimage (hφx p)).inter (hI0.isOpen_compl.preimage (hφx q))).mem_nhds
        ⟨fun h ↦ hdisj.ne_of_mem hp0 h rfl, fun h ↦ hdisj.ne_of_mem h hq1 rfl⟩, ?_⟩
    intro s hs t ht hs' ht'
    have h1 := key s hs hs'.1 hs'.2
    have h2 := key t ht ht'.1 ht'.2
    have : a s = a t := h1.trans h2.symm
    exact Subtype.ext (lower_inj.1 this)
  choose U hU hUsub using hloc
  obtain ⟨F, hFc, -, hcovF⟩ := isLindelof_univ.elim_nhds_subcover U (fun x _ ↦ hU x)
  apply hk
  have hsub : S ⊆ ⋃ x ∈ F, {t | t ∈ S ∧ xs t ∈ U x} := by
    intro t ht
    obtain ⟨x, hx, hxt⟩ := mem_iUnion₂.1 (hcovF (mem_univ (xs t)))
    exact mem_biUnion hx ⟨ht, hxt⟩
  refine (hFc.biUnion fun x _ ↦ ?_).mono hsub
  exact Set.Subsingleton.countable fun s hs t ht ↦ hUsub x s hs.1 t ht.1 hs.2 ht.2

/-- Verified resolution of TBE-OP-4382. -/
public theorem disproved : ¬ CountableTightnessClosedInCpOfLindelof := by
  intro h
  obtain ⟨X, _, f, _, _, hf⟩ := h DoubleArrow inferInstance countablyTight_of_firstCountable
  exact no_embedding X f hf.isEmbedding

end TopologyByExample.OpenProblems.Solutions.TbeOp4382

end _Consolidated_001

-- Source: TbeOp1418.lean
section _Consolidated_002

/-!
# TBE-OP-1418: Isbell topology on `C(Y, Z)` need not be regular

We disprove `CpTheoryAndFunctionSpaces.IsbellTopologyRegular`
(Open Problems in Topology II, Ch. 3, Problem 7, regular case, p. 17).

Using the Arens–Fort space `ArensFort` and the discrete regular space `Bool` from `TbeOp3110`,
the Isbell topology `isbellTop` on `C(ArensFort, Bool)` is splitting and contains the subbasic
open set `openGH`, so by `TbeOp3110.not_regular_of_isSplitting_of_isOpen_openGH` it is not regular.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1418

open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open TopologyByExample.OpenProblems.Solutions.TbeOp3110

/-- Disproof of `CpTheoryAndFunctionSpaces.IsbellTopologyRegular` (TBE-OP-1418). -/
theorem disproved : ¬ IsbellTopologyRegular := by
  intro h
  exact not_regular_of_isSplitting_of_isOpen_openGH isbellTop
    isSplitting_isbellTop isOpen_openGH_isbellTop (h TbeOp3110.ArensFort Bool inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp1418

end
end _Consolidated_002

-- Source: TbeOp2721.lean
section _Consolidated_003

/-!
# TBE-OP-2721: Greatest splitting topology on `C(Y, Z)` need not be Tychonoff

We disprove `CpTheoryAndFunctionSpaces.GreatestSplittingTopologyTychonoff`
(Open Problems in Topology II, Ch. 3, Problem 2, Tychonoff case, p. 16).

Using the Arens–Fort space `ArensFort` and the discrete Tychonoff space `Bool` from `TbeOp3110`,
the greatest splitting topology on `C(ArensFort, Bool)` is not regular, hence not Tychonoff.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2721

open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open TopologyByExample.OpenProblems.Solutions.TbeOp3110

/-- Disproof of `CpTheoryAndFunctionSpaces.GreatestSplittingTopologyTychonoff` (TBE-OP-2721). -/
theorem disproved : ¬ GreatestSplittingTopologyTychonoff := by
  intro h
  have hT35 : @T35Space C(TbeOp3110.ArensFort, Bool) greatestSplittingTop :=
    h TbeOp3110.ArensFort Bool inferInstance
  let _ : TopologicalSpace C(TbeOp3110.ArensFort, Bool) := greatestSplittingTop
  exact not_regular_of_isSplitting_of_isOpen_openGH greatestSplittingTop
    isSplitting_greatestSplittingTop isOpen_openGH_greatestSplittingTop inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp2721

end
end _Consolidated_003

-- Source: CpDimensionQuotients/CoordinateAlgebra.lean
section _Consolidated_004

/-!
# Pointwise closure of a family of coordinates

Suppose a coordinate family contains the rational constants and is closed under sums
and products. Stone–Weierstrass and continuity of evaluation identify its pointwise
closure with the full pullback from the coordinate image.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients
variable {X : Type} [TopologicalSpace X]

/-- The constant real function as a point of the pointwise function space. -/
def cpConst (a : ℝ) : CpSpace X := ⟨fun _ ↦ a, continuous_const⟩
/-- Pointwise addition of two continuous real functions. -/
def cpAdd (f g : CpSpace X) : CpSpace X := ⟨fun x ↦ f.val x + g.val x, f.prop.add g.prop⟩
/-- Pointwise multiplication of two continuous real functions. -/
def cpMul (f g : CpSpace X) : CpSpace X := ⟨fun x ↦ f.val x * g.val x, f.prop.mul g.prop⟩

private theorem ev (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

/-- The pointwise closure of a coordinate algebra is the full pullback from its image. -/
theorem closed_hull_eq [CompactSpace X] (A : Set (CpSpace X))
    (hr : ∀ q : ℚ, cpConst (q : ℝ) ∈ A)
    (ha : ∀ f ∈ A, ∀ g ∈ A, cpAdd f g ∈ A)
    (hm : ∀ f ∈ A, ∀ g ∈ A, cpMul f g ∈ A) :
    closure A = range (pull (project A)) := by
  refine Subset.antisymm (closure_minimal (fun f hf ↦ coord_factors A hf)
    (closed_pull _ (quotient_project A))) ?_
  have cc (a : ℝ) : cpConst a ∈ closure A :=
    map_mem_closure (f := cpConst) ((continuous_pi fun _ ↦ continuous_id).subtype_mk _)
      (Rat.denseRange_cast a) (by rintro _ ⟨q, rfl⟩; exact hr q)
  have ca : Continuous (uncurry (cpAdd (X := X))) :=
    (continuous_pi fun x ↦ ((ev x).comp continuous_fst).add
      ((ev x).comp continuous_snd)).subtype_mk _
  have cm : Continuous (uncurry (cpMul (X := X))) :=
    (continuous_pi fun x ↦ ((ev x).comp continuous_fst).mul
      ((ev x).comp continuous_snd)).subtype_mk _
  let P (f : C(Image A, ℝ)) : CpSpace X := pull (project A) ⟨f, f.continuous⟩
  have hp : Continuous P := (continuous_pi fun x ↦ continuous_eval_const (project A x)).subtype_mk _
  let alg : Subalgebra ℝ C(Image A, ℝ) :=
    { carrier := P ⁻¹' closure A
      zero_mem' := cc 0
      one_mem' := cc 1
      add_mem' := fun hf hg ↦ map_mem_closure₂ ca hf hg ha
      mul_mem' := fun hf hg ↦ map_mem_closure₂ cm hf hg hm
      algebraMap_mem' := fun a ↦ cc a }
  have sep : alg.SeparatesPoints := by
    intro x y hxy
    have h : ∃ f : A, x.val f ≠ y.val f := by
      by_contra! hn; exact hxy (Subtype.ext (funext hn))
    obtain ⟨f, hf⟩ := h
    let t : C(Image A, ℝ) := ⟨fun p ↦ p.val f, (continuous_apply f).comp continuous_subtypeVal⟩
    exact ⟨t, ⟨t, subset_closure f.prop, rfl⟩, hf⟩
  rintro _ ⟨g, rfl⟩
  let t : C(Image A, ℝ) := ⟨g.val, g.prop⟩
  have h := ContinuousMap.continuousMap_mem_subalgebra_closure_of_separatesPoints alg sep t
  change t ∈ closure (P ⁻¹' closure A) at h
  rw [(isClosed_closure.preimage hp).closure_eq] at h
  exact h

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

end
end _Consolidated_004

-- Source: CpDimensionQuotients/StageCover.lean
section _Consolidated_005

/-!
# Open covers at finite stages of a sequence of coordinate sets

Every open set about a point in a coordinate image contains a basic neighborhood that
uses finitely many coordinates. Compactness allows a finite cover at the limit to be
refined by a cover pulled back from a single earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

variable {X : Type} [TopologicalSpace X]

private def restriction {S T : Set (CpSpace X)} (hs : S ⊆ T) : C(Image T, Image S) := by
  let f (p : Image T) : S → ℝ := fun s ↦ p.val ⟨s.val, hs s.prop⟩
  have h (p : Image T) : f p ∈ Image S := by
    obtain ⟨x, hx⟩ := p.prop
    exact ⟨x, funext fun s ↦ congrFun hx ⟨s.val, hs s.prop⟩⟩
  exact ⟨fun p ↦ ⟨f p, h p⟩,
    (continuous_pi fun i : S ↦ (continuous_apply (⟨i.val, hs i.prop⟩ : T)).comp
      (continuous_subtypeVal (p := (· ∈ Image T)))).subtype_mk _⟩

private theorem local_stage (A : ℕ → Set (CpSpace X)) (mono : Monotone A)
    (U : Set (Image (⋃ j, A j))) (uo : IsOpen U) (y : Image (⋃ j, A j)) (hy : y ∈ U) :
    ∃ j, ∃ V : Set (Image (A j)), IsOpen V ∧
      restriction (subset_iUnion A j) y ∈ V ∧ restriction (subset_iUnion A j) ⁻¹' V ⊆ U := by
  classical
  let S := ⋃ j, A j
  have basis := isTopologicalBasis_subtype
    (isTopologicalBasis_pi fun _ : S ↦ isTopologicalBasis_opens (α := ℝ)) (· ∈ Image S)
  obtain ⟨W, ⟨B, ⟨t, F, ht, rfl⟩, rfl⟩, hyW, inc⟩ := basis.exists_subset_of_mem_open hy uo
  choose l hl using fun f : S ↦ mem_iUnion.mp f.prop
  let j := F.sup l
  have inA (i : F) : i.val.val ∈ A j := mono (Finset.le_sup i.prop) (hl i.val)
  let V : Set (Image (A j)) := ⋂ i : F, {z | z.val ⟨i.val.val, inA i⟩ ∈ t i.val}
  have vo : IsOpen V := isOpen_iInter_of_finite fun i ↦
    (show IsOpen (t i.val) from ht i.val i.prop).preimage
      ((continuous_apply _).comp continuous_subtypeVal)
  refine ⟨j, V, vo, mem_iInter.mpr (fun i ↦ hyW i.val i.prop), ?_⟩
  intro z hz
  exact inc (fun i hi ↦ mem_iInter.mp hz ⟨i, hi⟩)

variable [CompactSpace X]

/-- Each finite open cover of an increasing countable coordinate image admits a refinement
pulled back from one of its coordinate stages. -/
theorem finite_stage_cover (A : ℕ → Set (CpSpace X)) (mono : Monotone A)
    {k : ℕ} (U : Fin k → Set (Image (⋃ j, A j)))
    (uo : ∀ i, IsOpen (U i)) (uc : ⋃ i, U i = univ) :
    ∃ j l, ∃ V : Fin l → Set (Image (A j)), (∀ i, IsOpen (V i)) ∧ (⋃ i, V i = univ) ∧
      ∀ i, ∃ b, (project (A j)) ⁻¹' V i ⊆ (project (⋃ j, A j)) ⁻¹' U b := by
  classical
  let S := ⋃ j, A j
  have stage (y : Image S) : ∃ j, ∃ V : Set (Image (A j)), ∃ i,
      IsOpen V ∧ restriction (subset_iUnion A j) y ∈ V ∧
      restriction (subset_iUnion A j) ⁻¹' V ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (uc ▸ mem_univ y)
    obtain ⟨j, V, vo, hy, inc⟩ := local_stage A mono _ (uo i) y hi
    exact ⟨j, V, i, vo, hy, inc⟩
  choose j V i vo hy sub using stage
  let O (y : Image S) := restriction (subset_iUnion A (j y)) ⁻¹' V y
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover O
    (fun y ↦ (vo y).preimage (restriction _).continuous) (fun y _ ↦ mem_iUnion.mpr ⟨y, hy y⟩)
  let N := F.sup j
  let inc (y : F) : A (j y.val) ⊆ A N := mono (Finset.le_sup y.prop)
  let W (b : Fin F.card) := (restriction (inc (F.equivFin.symm b))) ⁻¹' V (F.equivFin.symm b).val
  refine ⟨N, F.card, W, fun b ↦ (vo _).preimage (restriction _).continuous, ?_, ?_⟩
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨x, rfl⟩ := onto_project (A N) z
    obtain ⟨y, hyF, hx⟩ := mem_iUnion₂.mp (hF (mem_univ (project S x)))
    refine mem_iUnion.mpr ⟨F.equivFin ⟨y, hyF⟩, ?_⟩
    dsimp only [W]
    rw [Equiv.symm_apply_apply]
    exact hx
  · intro b
    let y := (F.equivFin.symm b).val
    exact ⟨i y, fun x hx ↦ sub y (show project S x ∈ O y from hx)⟩

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

end
end _Consolidated_005

-- Source: CpDimensionQuotients/Tower.lean
section _Consolidated_006

/-!
# Simultaneous closure of paired countable families

A recursion alternates algebra operations, forward and inverse images, and the addition
of countably many prescribed coordinates. The unions of the two sequences are
carried to one another by the given equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

/-- One step in closing a family under countably many constants and two binary operations. -/
def nextSet {α : Type} (c : ℚ → α) (s t : α → α → α) (A : Set α) : Set α :=
  A ∪ range c ∪ image2 s A A ∪ image2 t A A

private theorem next_count {α : Type} (c : ℚ → α) (s t : α → α → α) {A : Set α}
    (h : A.Countable) : (nextSet c s t A).Countable :=
  ((h.union (countable_range c)).union (h.image2 h s)).union (h.image2 h t)

private theorem le_next {α : Type} (c : ℚ → α) (s t : α → α → α) (A : Set α) :
    A ⊆ nextSet c s t A := fun _ ha ↦ Or.inl (Or.inl (Or.inl ha))

/-- From the one-step algebra inclusions of an increasing sequence one gets
closure of its union under the constants and both binary operations. -/
theorem union_algebra {α : Type} (c : ℚ → α) (s t : α → α → α)
    (A : ℕ → Set α) (up : Monotone A) (ha : ∀ i, nextSet c s t (A i) ⊆ A (i + 1)) :
    (∀ q, c q ∈ ⋃ i, A i) ∧ (∀ x ∈ ⋃ i, A i, ∀ y ∈ ⋃ i, A i, s x y ∈ ⋃ i, A i) ∧
      (∀ x ∈ ⋃ i, A i, ∀ y ∈ ⋃ i, A i, t x y ∈ ⋃ i, A i) := by
  refine ⟨fun q ↦ mem_iUnion.mpr ⟨1, ha 0 (Or.inl (Or.inl (Or.inr (mem_range_self q))))⟩,
    ?_, ?_⟩
  · intro x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max i j + 1, ha _ (Or.inl (Or.inr
      ⟨x, up (le_max_left i j) hi, y, up (le_max_right i j) hj, rfl⟩))⟩
  · intro x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max i j + 1, ha _ (Or.inr
      ⟨x, up (le_max_left i j) hi, y, up (le_max_right i j) hj, rfl⟩)⟩

/-- Simultaneously close two countable families under their algebra operations,
the forward and inverse images of an equivalence, and the dimension witnesses on the input. -/
theorem paired_tower {α β : Type} (e : α ≃ β) (S : Set β) (hS : S.Countable)
    (ac : ℚ → α) (as am : α → α → α) (bc : ℚ → β) (bs bm : β → β → β)
    (extra : (A : Set α) → A.Countable → Set α) (he : ∀ A hA, (extra A hA).Countable) :
    ∃ (A : ℕ → Set α) (B : ℕ → Set β) (hA : ∀ i, (A i).Countable),
      (∀ i, (B i).Countable) ∧ Monotone A ∧ Monotone B ∧ S ⊆ B 0 ∧
      (∀ i, nextSet ac as am (A i) ⊆ A (i + 1)) ∧ (∀ i, nextSet bc bs bm (B i) ⊆ B (i + 1)) ∧
      (∀ i, extra (A i) (hA i) ⊆ A (i + 1)) ∧ e '' (⋃ i, A i) = ⋃ i, B i := by
  let stage : ℕ → {A : Set α // A.Countable} × {B : Set β // B.Countable} :=
    Nat.rec (⟨∅, countable_empty⟩, ⟨S, hS⟩) (fun _ z ↦
      (⟨nextSet ac as am z.1.val ∪ extra z.1.val z.1.prop ∪ e.symm '' z.2.val,
        ((next_count _ _ _ z.1.prop).union (he _ _)).union (z.2.prop.image _)⟩,
       ⟨nextSet bc bs bm z.2.val ∪ e '' z.1.val,
        (next_count _ _ _ z.2.prop).union (z.1.prop.image _)⟩))
  let A (i : ℕ) := (stage i).1.val
  let B (i : ℕ) := (stage i).2.val
  have h₁ (i : ℕ) : nextSet ac as am (A i) ⊆ A (i + 1) := fun _ hx ↦ Or.inl (Or.inl hx)
  have h₂ (i : ℕ) : nextSet bc bs bm (B i) ⊆ B (i + 1) := fun _ hx ↦ Or.inl hx
  refine ⟨A, B, fun i ↦ (stage i).1.prop, fun i ↦ (stage i).2.prop,
    monotone_nat_of_le_succ fun i ↦ (le_next ac as am (A i)).trans (h₁ i),
    monotone_nat_of_le_succ fun i ↦ (le_next bc bs bm (B i)).trans (h₂ i), Subset.rfl,
    h₁, h₂, fun _ _ hx ↦ Or.inl (Or.inr hx), ?_⟩
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i + 1, Or.inr ⟨x, hi, rfl⟩⟩
  · intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    refine ⟨e.symm y, mem_iUnion.mpr ⟨i + 1, Or.inr ⟨y, hi, rfl⟩⟩, e.apply_symm_apply y⟩
end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

end
end _Consolidated_006

-- Source: CpLindelof/RemainderLindelof.lean
section _Consolidated_007

/-!
# Detecting Lindelöfness using compact coordinate images

Extend an open cover to the Stone–Čech compactification and project its uncovered set
away from the original space. In a countable coordinate image the open complement
of the projected set is σ-compact. Its inverse image gives a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients
namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077

/-- If countably many compactified coordinates separate the original space from every
compact part of its remainder, the original space is Lindelöf. -/
theorem lindelof_of_separated_models {Y : Type} [TopologicalSpace Y] [T35Space Y]
    (sep : ∀ P : Set (StoneCech Y), IsClosed P → (∀ y, stoneCechUnit y ∉ P) →
      ∃ D : Set (CpSpace (StoneCech Y)), D.Countable ∧
        ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p) : LindelofSpace Y := by
  classical
  constructor
  apply isLindelof_of_countable_subcover
  intro J U openU covU
  choose V openV pre using fun j ↦ isInducing_stoneCechUnit.isOpen_iff.mp (openU j)
  let P := (⋃ j, V j)ᶜ
  have rem (y : Y) : stoneCechUnit y ∉ P := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (covU (mem_univ y))
    exact fun hn ↦ hn (mem_iUnion.mpr ⟨j, (pre j ▸ hj : y ∈ stoneCechUnit ⁻¹' V j)⟩)
  obtain ⟨D, count, apart⟩ := sep P (isOpen_iUnion openV).isClosed_compl rem
  let W : Set (Image D) := (project D '' P)ᶜ
  have wo : IsOpen W := ((isOpen_iUnion openV).isClosed_compl.isCompact.image
    (project D).continuous).isClosed.isOpen_compl
  have : Countable D := count.to_subtype
  have : SecondCountableTopology (Image D) := modelSecond D
  have : LocallyCompactSpace W := wo.locallyCompactSpace
  have ws : IsSigmaCompact W := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  obtain ⟨K, kc, un⟩ := ws
  have pull : IsLindelof (project D ⁻¹' W) := by
    rw [← un, preimage_iUnion]
    exact isLindelof_iUnion fun i ↦
      ((kc i).isClosed.preimage (project D).continuous).isCompact.isLindelof
  have away : project D ⁻¹' W ⊆ ⋃ j, V j := by
    intro p hp
    by_contra h
    exact hp ⟨p, h, rfl⟩
  obtain ⟨F, cnt, cf⟩ := pull.elim_countable_subcover V openV away
  refine ⟨F, cnt, fun y _ ↦ ?_⟩
  have hy : project D (stoneCechUnit y) ∈ W := by
    rintro ⟨p, hp, he⟩
    exact apart y p hp he.symm
  obtain ⟨j, hF, hj⟩ := mem_iUnion₂.mp (cf (show stoneCechUnit y ∈ project D ⁻¹' W from hy))
  exact mem_iUnion₂.mpr ⟨j, hF, pre j ▸ (show y ∈ stoneCechUnit ⁻¹' V j from hj)⟩

end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077

end
end _Consolidated_007

-- Source: CpPointwiseDimension/PartialModels.lean
section _Consolidated_008

/-!
# Extending finite refinements to the Stone–Čech compactification

For a prescribed finite open cover of the compactification, shrink the cover and choose
bounded coordinates subordinate to it. Suppose that the image of the original space in a
coordinate model lies in a normal subspace of covering dimension at most the desired bound.
A refinement there gives finitely many interval-valued functions on the original space.
Their extensions still cover the compactification because the loci where they equal one
are closed. The multiplicity bound passes to these extensions by density and openness.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions
open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems CpDimensionQuotients
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CoordinateDim0015

variable {Y : Type} [TopologicalSpace Y]

omit [TopologicalSpace Y] in
/-- For a finite open family, multiplicity cannot rise at a point of the closure
of a dense image if it is bounded everywhere on that image. -/
private theorem multiplicity {Z : Type} [TopologicalSpace Z] {q : Y → Z} (dense : DenseRange q)
    {m n : ℕ} (W : Fin m → Set Z) (wo : ∀ i, IsOpen (W i))
    (ord : ∀ x, {i | q x ∈ W i}.ncard ≤ n) (z : Z) : {i | z ∈ W i}.ncard ≤ n := by
  classical
  let F := {i | z ∈ W i}
  let V : Set Z := ⋂ i : F, W i.val
  have vo : IsOpen V := isOpen_iInter_of_finite fun i ↦ wo i.val
  obtain ⟨y, hy⟩ := dense.exists_mem_open vo ⟨z, mem_iInter.mpr fun i ↦ i.prop⟩
  exact (ncard_le_ncard (s := F) (t := {i | q y ∈ W i}) (fun i hi ↦
    mem_iInter.mp hy ⟨i, hi⟩)).trans (ord y)

/-- A finite cover of a normal space can be encoded by finitely many unit-interval
coordinates. Every point has a coordinate equal to one, and each nonzero locus
belongs to its prescribed open set. -/
private theorem units {Z : Type} [TopologicalSpace Z] [NormalSpace Z]
    {m : ℕ} (W : Fin m → Set Z) (wo : ∀ i, IsOpen (W i)) (wc : ⋃ i, W i = univ) :
    ∃ f : Fin m → C(Z, I), (∀ z, ∃ j, f j z = 1) ∧ (∀ j z, f j z ≠ 0 → z ∈ W j) := by
  obtain ⟨C, cc, cl, sub⟩ := exists_iUnion_eq_closed_subset wo (fun _ ↦ toFinite _) wc
  choose h h0 h1 hr using fun i ↦ exists_continuous_zero_one_of_isClosed (wo i).isClosed_compl
    (cl i) (disjoint_compl_left_iff_subset.mpr (sub i))
  let f (i : Fin m) : C(Z, I) := ⟨fun z ↦ ⟨h i z, hr i z⟩, (h i).continuous.subtype_mk _⟩
  refine ⟨f, fun z ↦ ?_, fun i z hn ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (cc ▸ mem_univ z)
    exact ⟨i, Subtype.ext (h1 i hi)⟩
  · by_contra miss
    exact hn (Subtype.ext (h0 i miss))

/-- Finite-dimensional intermediate spaces suffice if they contain the image of the
original space and remember any prescribed finite set of compactified coordinates. -/
theorem cozeroDim_of_partial_models {n : ℕ}
    (low : ∀ S : Set (CpSpace (StoneCech Y)), S.Finite →
      ∃ (B : Set (CpSpace (StoneCech Y))) (D : Set (Image B)), S ⊆ B ∧
        (∀ y, project B (stoneCechUnit y) ∈ D) ∧ NormalSpace D ∧ CoveringDimLe n D) :
    CozeroCoveringDimLe n Y := by
  classical
  intro k U uo uc
  obtain ⟨O, oc, oo, ou⟩ := exists_iUnion_eq_closure_subset uo (fun _ ↦ toFinite _) uc
  obtain ⟨f, f1, fpos⟩ := units O oo oc
  let g (i : Fin k) : CpSpace (StoneCech Y) :=
    ⟨fun z ↦ (f i z).val, continuous_subtypeVal.comp (f i).continuous⟩
  obtain ⟨B, D, sub, here, norm, hd⟩ := low (range g) (finite_range _)
  let a (i : Fin k) : B := ⟨g i, sub (mem_range_self i)⟩
  let unitD : Y → D := fun y ↦ ⟨project B (stoneCechUnit y), here y⟩
  have continuousD : Continuous unitD :=
    ((project B).continuous.comp continuous_stoneCechUnit).subtype_mk _
  let S (i : Fin k) : Set D := {z | z.val.val (a i) ≠ 0}
  have so (i) : IsOpen (S i) :=
    isOpen_ne_fun (((continuous_apply _).comp continuous_subtypeVal).comp continuous_subtypeVal)
      continuous_const
  have sc : ⋃ i, S i = univ := eq_univ_of_forall fun z ↦ by
    obtain ⟨w, hw⟩ := onto_project B z.val
    obtain ⟨i, hi⟩ := f1 w
    refine mem_iUnion.mpr ⟨i, ?_⟩
    change z.val.val (a i) ≠ 0
    rw [← hw]
    change (f i w).val ≠ 0
    simp only [hi, Icc.coe_one, ne_eq, one_ne_zero, not_false_eq_true]
  obtain ⟨m, P, ps, pc, po⟩ := hd k S so sc
  obtain ⟨h, h1, hpos⟩ := units P (fun i ↦ (ps i).1) pc
  let F (j : Fin m) := stoneCechExtend ((h j).continuous.comp continuousD)
  have cont (j) : Continuous (F j) := continuous_stoneCechExtend _
  have ext (j x) : F j (stoneCechUnit x) = h j (unitD x) := stoneCechExtend_stoneCechUnit _ _
  let V (j : Fin m) : Set (StoneCech Y) := {z | F j z ≠ 0}
  have vo (j) : IsOpen (V j) := isOpen_ne_fun (cont j) continuous_const
  have vc : ⋃ j, V j = univ := eq_univ_of_forall fun z ↦ by
    by_contra miss
    let E : Set (StoneCech Y) := ⋂ j, {w | F j w ≠ 1}
    have eo : IsOpen E := isOpen_iInter_of_finite fun j ↦ isOpen_ne_fun (cont j) continuous_const
    have hz : z ∈ E := mem_iInter.mpr fun j hEq ↦ miss (mem_iUnion.mpr
      ⟨j, (show F j z ≠ 0 by rw [hEq]; exact one_ne_zero)⟩)
    obtain ⟨y, hy⟩ := denseRange_stoneCechUnit.exists_mem_open eo ⟨z, hz⟩
    obtain ⟨j, hj⟩ := h1 (unitD y)
    exact mem_iInter.mp hy j ((ext j y).trans hj)
  refine ⟨m, V, fun j ↦ ⟨vo j, ?_⟩, vc, multiplicity denseRange_stoneCechUnit V vo ?_⟩
  · obtain ⟨i, incl⟩ := (ps j).2
    refine ⟨i, fun z hz ↦ ou i ?_⟩
    by_contra miss
    obtain ⟨y, hy, hy'⟩ := denseRange_stoneCechUnit.exists_mem_open
      ((vo j).inter (isClosed_closure (s := O i)).isOpen_compl) ⟨z, hz, miss⟩
    have hne : h j (unitD y) ≠ 0 := (ext j y) ▸ hy
    have hi := incl (hpos j _ hne)
    have hi' : f i (stoneCechUnit y) ≠ 0 := fun e ↦ hi (congrArg Subtype.val e)
    exact hy' (subset_closure (fpos i _ hi'))
  · intro x
    apply (ncard_le_ncard (t := {i | unitD x ∈ P i}) ?_).trans (po (unitD x))
    exact fun i hi ↦ hpos i _ ((ext i x) ▸ hi)

end TopologyByExample.OpenProblems.Solutions.CoordinateDim0015

end
end _Consolidated_008

-- Source: TbeOp0007.lean
section _Consolidated_009

/-!
# The interval and the square have nonhomeomorphic pointwise function spaces

A continuous section would give a countable family of compact matchings between the square
and the interval. By Baire's theorem one matching projects onto a relatively open subset
containing a smaller square. The matching would embed that square in the interval. To see
why this fails, consider the disjoint horizontal intervals in the square. Under an injection
each image would contain a different rational in its interior.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0007

open CpIntervalSquare CpTheoryAndFunctionSpaces

private abbrev Y := I × I

private theorem uncountable_interval : ¬ Countable I := fun h ↦
  (by norm_num : ¬ (1 : ℝ) ≤ 0) (Cardinal.Real.Icc_countable_iff.mp (Set.countable_coe_iff.mp h))

/-- Each horizontal interval is either contained in a fiber, or hits a rational in
the interior of its image. Countably many rationals cannot accommodate uncountably
many slices with countable fibers. -/
private theorem exists_uncountable_fiber (q : I × I → ℝ) (hq : Continuous q) :
    ∃ z : ℝ, ¬ (q ⁻¹' {z}).Countable := by
  classical
  by_contra! hc
  have slice (t : I) : ∃ a b : I, q (a, t) < q (b, t) := by
    by_contra! he
    have hmap : Set.MapsTo (fun x : I ↦ (x, t)) univ (q ⁻¹' {q (0, t)}) :=
      fun x _ ↦ le_antisymm (he 0 x) (he x 0)
    have hcount := hmap.countable_of_injOn (fun _ _ _ _ h ↦ congrArg Prod.fst h) (hc _)
    exact uncountable_interval (Set.countable_univ_iff.mp hcount)
  have hr (t : I) : ∃ r : ℚ, ∃ x : I, q (x, t) = (r : ℝ) := by
    obtain ⟨a, b, hab⟩ := slice t
    obtain ⟨r, har, hrb⟩ := exists_rat_btwn hab
    refine ⟨r, ?_⟩
    exact intermediate_value_univ a b (hq.comp (continuous_id.prodMk continuous_const))
      ⟨har.le, hrb.le⟩
  choose r x h using hr
  apply uncountable_interval
  apply Set.Countable.of_preimage_singleton (f := r)
  intro a
  apply Set.MapsTo.countable_of_injOn (f := fun t : I ↦ (x t, t)) (t := q ⁻¹' {(a : ℝ)})
  · intro t ht
    change r t = a at ht
    exact (h t).trans (congrArg Rat.cast ht)
  · exact fun _ _ _ _ he ↦ congrArg Prod.snd he
  · exact hc _

/-- Any nonempty relatively open set in the unit square contains a closed embedded square. -/
private theorem square_in_open (U : Set (I × I)) (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ q : C(I × I, I × I), IsClosedEmbedding q ∧ range q ⊆ U := by
  obtain ⟨c, hc⟩ := hne
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hU c hc
  let s : I := ⟨min (δ / 2) (1 / 2), (lt_min (half_pos hδ) (by norm_num)).le,
    (min_le_right ..).trans (by norm_num)⟩
  have hs : 0 < s.val := lt_min (half_pos hδ) (by norm_num)
  have hd : s.val < δ := (min_le_left ..).trans_lt (half_lt_self hδ)
  let v (b z : I) := Set.Icc.convexComb b z s
  have cv (b : I) : Continuous (v b) := by
    apply Continuous.subtype_mk
    exact continuous_const.add (continuous_const.mul continuous_subtypeVal)
  let q : C(I × I, I × I) := ⟨fun z ↦ (v c.1 z.1, v c.2 z.2),
    ((cv _).comp continuous_fst).prodMk ((cv _).comp continuous_snd)⟩
  have inj (b : I) : Injective (v b) := by
    intro z w h
    have H := congrArg Subtype.val h
    change (1 - s.val) * b.val + s.val * z.val = (1 - s.val) * b.val + s.val * w.val at H
    exact Subtype.ext ((mul_left_cancel₀ hs.ne') (add_left_cancel H))
  refine ⟨q, q.continuous.isClosedEmbedding (fun _ _ h ↦
    Prod.ext (inj _ (congrArg Prod.fst h)) (inj _ (congrArg Prod.snd h))), ?_⟩
  have bound (b z : I) : dist (v b z) b < δ := by
    change |(1 - s.val) * b.val + s.val * z.val - b.val| < δ
    rw [show (1 - s.val) * b.val + s.val * z.val - b.val = s.val * (z.val - b.val) by ring,
      abs_mul, abs_of_pos hs]
    exact (mul_le_of_le_one_right hs.le (abs_le.mpr
      ⟨by linarith [b.prop.2, z.prop.1], by linarith [z.prop.2, b.prop.1]⟩)).trans_lt hd
  rintro _ ⟨z, rfl⟩
  exact hball (show max (dist (v c.1 z.1) c.1) (dist (v c.2 z.2) c.2) < δ from
    max_lt (bound _ _) (bound _ _))

/-- A countable collection of compact correspondences from the square to the
interval, single-valued in both directions, misses a point. -/
private theorem not_cover {J : Type} [Countable J] (R : J → Set (Y × I)) (cl : ∀ j, IsClosed (R j))
    (one : ∀ j y x z, (y, x) ∈ R j → (y, z) ∈ R j → x = z)
    (back : ∀ j x y z, (y, x) ∈ R j → (z, x) ∈ R j → y = z)
    (cover : ∀ y, ∃ j x, (y, x) ∈ R j) : False := by
  let K (j) := Prod.fst '' R j
  have hK (j) : IsClosed (K j) := isClosedMap_fst_of_compactSpace _ (cl j)
  have all : ⋃ j, K j = univ := eq_univ_of_forall (fun y ↦ by
    obtain ⟨j, x, h⟩ := cover y
    exact mem_iUnion.mpr ⟨j, ⟨y, x⟩, h, rfl⟩)
  obtain ⟨j, hi⟩ := nonempty_interior_of_iUnion_of_closed hK all
  obtain ⟨e, he, sub⟩ := square_in_open _ isOpen_interior hi
  have choose_x (y : Y) : ∃ x, (e y, x) ∈ R j := by
    obtain ⟨⟨u, x⟩, hx, hu⟩ := interior_subset (sub (mem_range_self y))
    exact ⟨x, hu ▸ hx⟩
  choose f hf using choose_x
  have cont : Continuous f := by
    apply continuous_of_isClosed_graph
    convert (cl j).preimage
      ((e.continuous.comp (continuous_fst (X := Y) (Y := I))).prodMk continuous_snd) using 1
    ext z
    change f z.1 = z.2 ↔ (e z.1, z.2) ∈ R j
    exact ⟨fun h ↦ h ▸ hf _, one _ _ _ _ (hf _)⟩
  obtain ⟨r, hr⟩ := exists_uncountable_fiber (fun y ↦ (f y).val) (continuous_subtypeVal.comp cont)
  have inj : Injective f := by
    intro y z h
    apply he.injective
    exact back j (f z) _ _ (h ▸ hf y) (hf z)
  exact hr ((countable_singleton r).preimage (Subtype.val_injective.comp inj))

/-- The pointwise function space of the square cannot be the image of a continuous map
from the interval function space admitting a continuous right inverse. -/
theorem no_continuous_section (H : CpSpace I → CpSpace (I × I)) (hH : Continuous H)
    (G : CpSpace (I × I) → CpSpace I) (hG : Continuous G) (hs : RightInverse G H) : False := by
  obtain ⟨R, cl, one, back, cover⟩ := closed_matching_cover H hH G hG hs
  exact not_cover R cl one back cover

/-- The pointwise function spaces of the interval and the square are not homeomorphic. -/
theorem disproved : ¬ CpIntervalHomeoCpSquare := by
  rintro ⟨e⟩
  exact no_continuous_section e e.continuous e.symm e.symm.continuous e.apply_symm_apply

end TopologyByExample.OpenProblems.Solutions.TbeOp0007

end
end _Consolidated_009

-- Source: TbeOp0026.lean
section _Consolidated_010

/-!
# The Cantor set and the interval have nonhomeomorphic pointwise function spaces

The question appears on p. 134 of the *Encyclopedia of General Topology* in
Section C-14, on spaces of functions in pointwise convergence. A homeomorphism would
give a countable family of closed matchings between the interval and Cantor space.
Each matching projects homeomorphically onto a closed, totally disconnected subset of
the interval. Baire's theorem rules out such a cover of the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0026

/-- An interval cannot be covered by the domains of countably many closed partial
matchings to a compact Hausdorff totally disconnected space. Each domain is itself
compact and totally disconnected. Baire's theorem would give it a nonempty open
interval, contradicting connectedness. -/
theorem no_matching_cover {X J : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TotallyDisconnectedSpace X] [Countable J] (R : J → Set (unitInterval × X))
    (hc : ∀ j, IsClosed (R j))
    (hfirst : ∀ j y x x', (y, x) ∈ R j → (y, x') ∈ R j → x = x')
    (hsecond : ∀ j x y y', (y, x) ∈ R j → (y', x) ∈ R j → y = y')
    (hcover : ∀ y, ∃ j x, (y, x) ∈ R j) : False := by
  let p (j : J) (z : R j) := z.val.1
  let q (j : J) (z : R j) := z.val.2
  have compact (j : J) : CompactSpace (R j) := isCompact_iff_compactSpace.mp (hc j).isCompact
  have hp (j : J) : IsClosedEmbedding (p j) := by
    apply (continuous_fst.comp continuous_subtypeVal).isClosedEmbedding
    rintro ⟨⟨y, x⟩, hz⟩ ⟨⟨y', x'⟩, hz'⟩ hy
    change y = y' at hy
    subst y'
    exact Subtype.ext (Prod.ext rfl (hfirst j y x x' hz hz'))
  have hq (j : J) : IsClosedEmbedding (q j) := by
    apply (continuous_snd.comp continuous_subtypeVal).isClosedEmbedding
    rintro ⟨⟨y, x⟩, hz⟩ ⟨⟨y', x'⟩, hz'⟩ hx
    change x = x' at hx
    subst x'
    exact Subtype.ext (Prod.ext (hsecond j x y y' hz hz') rfl)
  have htd (j : J) : IsTotallyDisconnected (range (p j)) :=
    (hp j).isEmbedding.isTotallyDisconnected_range.mpr <|
      (hq j).isEmbedding.isTotallyDisconnected_range.mp
        (isTotallyDisconnected_of_totallyDisconnectedSpace _)
  have hun : (⋃ j, range (p j)) = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨j, x, h⟩ := hcover y
    exact mem_iUnion.mpr ⟨j, ⟨⟨(y, x), h⟩, rfl⟩⟩
  obtain ⟨j, h⟩ := nonempty_interior_of_iUnion_of_closed (fun j ↦ (hp j).isClosed_range) hun
  obtain ⟨a, b, hab, hs⟩ := isOpen_interior.exists_Ioo_subset h
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨d, hcd, hdb⟩ := exists_between hcb
  exact hcd.ne ((htd j _ (hs.trans interior_subset) isPreconnected_Ioo)
    (show c ∈ Ioo a b from ⟨hac, hcb⟩) (show d ∈ Ioo a b from ⟨hac.trans hcd, hdb⟩))

/-- The pointwise function spaces of Cantor space and the unit interval are not homeomorphic. -/
theorem disproved : ¬ CpTheoryAndFunctionSpaces.CpCantorHomeoCpInterval := by
  rintro ⟨h⟩
  obtain ⟨R, hc, hfirst, hsecond, hcover⟩ := CpIntervalSquare.closed_matching_cover
    h h.continuous h.symm h.symm.continuous h.apply_symm_apply
  exact no_matching_cover R hc hfirst hsecond hcover

end TopologyByExample.OpenProblems.Solutions.TbeOp0026

end
end _Consolidated_010

-- Source: TbeOp1859.lean
section _Consolidated_011

/-!
# TBE-OP-1859: Isbell topology on `C(Y, Z)` need not be Tychonoff

We disprove `CpTheoryAndFunctionSpaces.IsbellTopologyTychonoff`
(Open Problems in Topology II, Ch. 3, Problem 7, Tychonoff case, p. 17).

Immediate corollary of `TbeOp1418` / `TbeOp3110`: `Bool` is discrete (hence Tychonoff), while
`(C(ArensFort, Bool), isbellTop)` is not regular and hence not Tychonoff.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1859

open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
open TopologyByExample.OpenProblems.Solutions.TbeOp3110

/-- Disproof of `CpTheoryAndFunctionSpaces.IsbellTopologyTychonoff` (TBE-OP-1859). -/
theorem disproved : ¬ IsbellTopologyTychonoff := by
  intro h
  have hT35 : @T35Space C(TbeOp3110.ArensFort, Bool) isbellTop :=
    h TbeOp3110.ArensFort Bool inferInstance
  let _ : TopologicalSpace C(TbeOp3110.ArensFort, Bool) := isbellTop
  exact not_regular_of_isSplitting_of_isOpen_openGH isbellTop
    isSplitting_isbellTop isOpen_openGH_isbellTop inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp1859

end
end _Consolidated_011

-- Source: CpDimensionQuotients/StageDimension.lean
section _Consolidated_012

/-!
# Preserving a covering dimension bound on the coordinate image

For a countable coordinate family, select refinements for finite basic covers and encode
them by new real coordinates. Repeating this step along an increasing sequence makes
the limit image satisfy the dimension bound of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

variable {X Q : Type} [TopologicalSpace X] [TopologicalSpace Q]

private def cozero (f : CpSpace X) : Set X := {x | f.val x ≠ 0}

private structure Witness {k : ℕ} (P : Fin k → Set X) (n : ℕ) where
  m : ℕ
  f : Fin m → CpSpace X
  refines : ∀ j, ∃ i, cozero (f j) ⊆ P i
  covers : ⋃ j, cozero (f j) = univ
  order : ∀ x, {j | x ∈ cozero (f j)}.ncard ≤ n + 1

private noncomputable def makeWitness [NormalSpace X] {k n : ℕ}
    (hd : CoveringDimLe n X) (P : Fin k → Set X)
    (po : ∀ i, IsOpen (P i)) (pc : ⋃ i, P i = univ) : Witness P n := Classical.choice <| by
  classical
  let ⟨m, V, vj, vc, vo⟩ := hd k P po pc
  let ⟨W, wc, _, wv⟩ := exists_iUnion_eq_closure_subset (fun i ↦ (vj i).1) (fun _ ↦ toFinite _) vc
  have ex (i) := exists_continuous_zero_one_of_isClosed (vj i).1.isClosed_compl
    (isClosed_closure (s := W i)) (disjoint_compl_left_iff_subset.mpr (wv i))
  choose f f0 f1 _ using ex
  let g (i : Fin m) : CpSpace X := ⟨f i, (f i).continuous⟩
  have sub (i) : cozero (g i) ⊆ V i := fun x h ↦ by
    by_contra miss
    exact h (f0 i miss)
  refine Nonempty.intro ?_
  exact ⟨m, g, fun j ↦ (vj j).2.imp (fun _ h ↦ (sub _).trans h),
    eq_univ_of_forall (fun x ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (wc ▸ mem_univ x)
      exact mem_iUnion.mpr ⟨i, (show (f i x) ≠ 0 by
        rw [f1 i (subset_closure hi)]
        exact one_ne_zero)⟩),
    fun x ↦ (ncard_le_ncard (t := {i | x ∈ V i}) (fun i hi ↦ sub i hi)).trans (vo x)⟩

private abbrev Code (Q : Type) [TopologicalSpace Q] [SecondCountableTopology Q] :=
  Σ k : ℕ, {P : Fin k → countableBasis Q // ⋃ i, (P i).val = univ}

private noncomputable def picked [NormalSpace X] [SecondCountableTopology Q]
    {n : ℕ} (hd : CoveringDimLe n X) (q : C(X, Q)) (c : Code Q) :=
  makeWitness hd (fun i ↦ q ⁻¹' (c.2.val i).val)
    (fun i ↦ (isOpen_of_mem_countableBasis (c.2.val i).prop).preimage q.continuous)
    (by rw [← preimage_iUnion, c.2.prop, preimage_univ])

private noncomputable def extra [NormalSpace X] [SecondCountableTopology Q]
    {n : ℕ} (hd : CoveringDimLe n X) (q : C(X, Q)) : Set (CpSpace X) :=
  ⋃ c : Code Q, range (picked hd q c).f

private theorem extra_countable [NormalSpace X] [SecondCountableTopology Q]
    {n : ℕ} (hd : CoveringDimLe n X) (q : C(X, Q)) : (extra hd q).Countable := by
  have : Countable (countableBasis Q) := (countable_countableBasis Q).to_subtype
  exact countable_iUnion fun c ↦ countable_range _

private theorem extra_refines [NormalSpace X] [SecondCountableTopology Q] [CompactSpace Q]
    {k n : ℕ} (hd : CoveringDimLe n X) (q : C(X, Q)) (U : Fin k → Set Q)
    (uo : ∀ i, IsOpen (U i)) (uc : ⋃ i, U i = univ) :
    ∃ m, ∃ f : Fin m → CpSpace X, (∀ j, f j ∈ extra hd q) ∧
      (∀ j, ∃ i, cozero (f j) ⊆ q ⁻¹' U i) ∧ (⋃ j, cozero (f j) = univ) ∧
      ∀ x, {j | x ∈ cozero (f j)}.ncard ≤ n + 1 := by
  classical
  have localCover (x : Q) : ∃ (b : countableBasis Q) (i : Fin k), x ∈ b.val ∧ b.val ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (uc ▸ mem_univ x)
    obtain ⟨V, hV, hx, inc⟩ := (isBasis_countableBasis Q).exists_subset_of_mem_open hi (uo i)
    exact ⟨⟨V, hV⟩, i, hx, inc⟩
  choose b idx mem sub using localCover
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ (b x).val)
    (fun x ↦ isOpen_of_mem_countableBasis (b x).prop) (fun x _ ↦ mem_iUnion.mpr ⟨x, mem x⟩)
  let bs (i : Fin F.card) := b (F.equivFin.symm i).val
  have all : ⋃ i, (bs i).val = univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hF (mem_univ x))
    exact mem_iUnion.mpr ⟨F.equivFin ⟨y, hy⟩, by simpa only [bs, Equiv.symm_apply_apply] using hx⟩
  let c : Code Q := ⟨F.card, bs, all⟩
  let w := picked hd q c
  refine ⟨w.m, w.f, fun j ↦ mem_iUnion.mpr ⟨c, mem_range_self j⟩, ?_, w.covers, w.order⟩
  intro j
  obtain ⟨i, hi⟩ := w.refines j
  exact ⟨idx _, hi.trans (preimage_mono (sub (F.equivFin.symm i).val))⟩

variable [CompactSpace X] [T2Space X]

/-- The coordinates needed for all finite open covers of a given countable model. -/
noncomputable def enlarge {n : ℕ} (hd : CoveringDimLe n X) (A : Set (CpSpace X))
    (hA : A.Countable) : Set (CpSpace X) :=
  letI := hA.to_subtype
  letI := modelSecond A
  extra hd (project A)

/-- The additional coordinates chosen for all stage-cover refinements form a countable set. -/
theorem enlarge_countable {n : ℕ} (hd : CoveringDimLe n X) (A : Set (CpSpace X))
    (hA : A.Countable) : (enlarge hd A hA).Countable := by
  let := hA.to_subtype
  let := modelSecond A
  exact extra_countable hd (project A)

/-- Closing every level under the refinement coordinates preserves the dimension bound
at the union, even if arbitrary additional coordinates enter at each successor step. -/
theorem dim_limit {n : ℕ} (hd : CoveringDimLe n X) (A : ℕ → Set (CpSpace X))
    (h : ∀ i, (A i).Countable) (increasing : Monotone A)
    (good : ∀ i, enlarge hd (A i) (h i) ⊆ A (i + 1)) : CoveringDimLe n (Image (⋃ i, A i)) := by
  classical
  intro k U uo uc
  obtain ⟨j, l, V, vo, vc, vu⟩ := finite_stage_cover A increasing U uo uc
  have : Countable (A j) := (h j).to_subtype
  have : SecondCountableTopology (Image (A j)) := modelSecond _
  obtain ⟨m, f, mem, fV, fc, fo⟩ := extra_refines hd (project (A j)) V vo vc
  let S := ⋃ i, A i
  have hf (i) : f i ∈ S := mem_iUnion.mpr ⟨j + 1, good j (mem i)⟩
  let W (i : Fin m) : Set (Image S) := {z | z.val ⟨f i, hf i⟩ ≠ 0}
  have wo (i) : IsOpen (W i) :=
    isOpen_ne_fun ((continuous_apply _).comp continuous_subtypeVal) continuous_const
  have eqv (i : Fin m) (x : X) : project S x ∈ W i ↔ x ∈ cozero (f i) := Iff.rfl
  refine ⟨m, W, fun i ↦ ⟨wo i, ?_⟩, ?_, ?_⟩
  · obtain ⟨b, hb⟩ := fV i
    obtain ⟨a, ha⟩ := vu b
    refine ⟨a, fun y hy ↦ ?_⟩
    obtain ⟨x, rfl⟩ := onto_project S y
    exact ha (hb ((eqv _ _).mp hy))
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, rfl⟩ := onto_project S y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (fc ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨i, (eqv _ _).mpr hi⟩
  · intro y
    obtain ⟨x, rfl⟩ := onto_project S y
    exact fo x

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

end
end _Consolidated_012

-- Source: CpPointwiseDimension/MatchDimension.lean
section _Consolidated_013

/-!
# Covering dimension of a union of compact matchings

A closed matching between compact Hausdorff spaces is homeomorphic to each of its
coordinate projections. In a metrizable output model, the countable union of these
projections inherits the dimension bound of the input model by the closed sum theorem.
This suffices for the Stone–Čech refinement argument when the union contains the images
of all points of the original output space.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions
open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions Solutions.TbeOp1242 CpDimensionQuotients
namespace TopologyByExample.OpenProblems.Solutions.CoordinateDim0015

/-- The union of the images of countably many closed matchings into a compact space of
covering dimension at most `n` has covering dimension at most `n`, provided the target
is compact metrizable. Points outside the union play no role. -/
theorem realization_dim {K L J : Type} [TopologicalSpace K] [TopologicalSpace L]
    [CompactSpace K] [T2Space K] [CompactSpace L] [MetrizableSpace L]
    [Countable J] [Nonempty J] {n : ℕ} (hd : CoveringDimLe n K)
    (R : J → Set (L × K)) (cl : ∀ j, IsClosed (R j))
    (left : ∀ j l x y, (l, x) ∈ R j → (l, y) ∈ R j → x = y)
    (right : ∀ j x s t, (s, x) ∈ R j → (t, x) ∈ R j → s = t) :
    CoveringDimLe n (⋃ j, Prod.fst '' R j : Set L) := by
  classical
  let D := ⋃ j, Prod.fst '' R j
  obtain ⟨a, onto⟩ := exists_surjective_nat J
  have compact (i : ℕ) : CompactSpace (R (a i)) := isCompact_iff_compactSpace.mp (cl _).isCompact
  let p (i : ℕ) (z : R (a i)) : D := ⟨z.val.1, mem_iUnion.mpr ⟨a i, z.val, z.prop, rfl⟩⟩
  let q (i : ℕ) (z : R (a i)) := z.val.2
  have hp (i) : IsClosedEmbedding (p i) := by
    apply ((continuous_fst.comp continuous_subtypeVal).subtype_mk _).isClosedEmbedding
    rintro ⟨⟨l, x⟩, hx⟩ ⟨⟨l', x'⟩, hx'⟩ h
    obtain rfl : l = l' := congrArg Subtype.val h
    exact Subtype.ext (Prod.ext rfl (left _ _ _ _ hx hx'))
  have hq (i) : IsClosedEmbedding (q i) := by
    apply (continuous_snd.comp continuous_subtypeVal).isClosedEmbedding
    rintro ⟨⟨l, x⟩, hx⟩ ⟨⟨l', x'⟩, hx'⟩ h
    change x = x' at h
    subst x'
    exact Subtype.ext (Prod.ext (right _ _ _ _ hx hx') rfl)
  apply DimensionSum.coveringDimLe_of_closed_cover (fun i ↦ range (p i))
    (fun i ↦ (hp i).isClosed_range)
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨j, ⟨l, x⟩, hx, hl⟩ := mem_iUnion.mp z.prop
    obtain ⟨i, rfl⟩ := onto j
    exact mem_iUnion.mpr ⟨i, ⟨(l, x), hx⟩, Subtype.ext hl⟩
  · intro i
    exact coveringDimLe_of_homeomorph
      ((hq i).isEmbedding.toHomeomorph.symm.trans (hp i).isEmbedding.toHomeomorph)
      (coveringDimLe_subspace_of_isClosed hd (hq i).isClosed_range)

/-- Countable compact matchings covering all actual output points imply the cozero
dimension bound. -/
theorem sufficient_matchings {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}
    (M : ∀ S : Set (CpSpace (StoneCech Y)), S.Finite →
      ∃ (A : Set (CpSpace (StoneCech X))) (B : Set (CpSpace (StoneCech Y))),
        B.Countable ∧ S ⊆ B ∧ CoveringDimLe n (Image A) ∧
        ∃ R : ℕ → Set (Image B × Image A), (∀ j, IsClosed (R j)) ∧
          (∀ j l x y, (l, x) ∈ R j → (l, y) ∈ R j → x = y) ∧
          (∀ j x s t, (s, x) ∈ R j → (t, x) ∈ R j → s = t) ∧
          (∀ y : Y, ∃ j x, (project B (stoneCechUnit y), x) ∈ R j)) : CozeroCoveringDimLe n Y := by
  apply cozeroDim_of_partial_models
  intro S hS
  obtain ⟨A, B, hb, sub, hd, R, cl, left, right, covered⟩ := M S hS
  have : Countable B := hb.to_subtype
  have : MetrizableSpace (Image B) := modelMetric B
  refine ⟨B, ⋃ j, Prod.fst '' R j, sub, fun y ↦ ?_, inferInstance,
    realization_dim hd R cl left right⟩
  obtain ⟨j, x, h⟩ := covered y
  exact mem_iUnion.mpr ⟨j, (_, x), h, rfl⟩

end TopologyByExample.OpenProblems.Solutions.CoordinateDim0015

end
end _Consolidated_013

-- Source: CpPointwiseDimension/BoundedCoord.lean
section _Consolidated_014

/-!
# Reading real-valued functions on compact coordinate images

Compose a real-valued function with an order embedding into a bounded interval before
extending it to the Stone–Čech compactification. Its original values can be distinguished
at actual points. A second kind of coordinate extends a continuous threshold test with
values in the closed unit interval, including at points of the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions
open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.BoundedCoord0015

/-- An increasing embedding of the real line into the open interval from minus one to one. -/
noncomputable def compress (r : ℝ) : ℝ := ((orderIsoIooNegOneOne ℝ r).val)

/-- Compression preserves strict order. -/
theorem strictMono_compress : StrictMono compress :=
  fun _ _ h ↦ (orderIsoIooNegOneOne ℝ).strictMono h

/-- Compression is an open embedding. -/
theorem openEmbedding_compress : IsOpenEmbedding compress :=
  isOpen_Ioo.isOpenEmbedding_subtypeVal.comp (orderIsoIooNegOneOne ℝ).toHomeomorph.isOpenEmbedding

/-- Compression is continuous. -/
theorem continuous_compress : Continuous compress := openEmbedding_compress.continuous

variable {X : Type} [TopologicalSpace X]

/-- The real-valued extension of a compressed function to the Stone–Čech compactification. -/
noncomputable def lift (f : CpSpace X) : CpSpace (StoneCech X) := by
  let g (x : X) : Icc (-1 : ℝ) 1 := ⟨compress (f.val x),
    Ioo_subset_Icc_self ((orderIsoIooNegOneOne ℝ (f.val x)).prop)⟩
  have cg : Continuous g := (continuous_compress.comp f.prop).subtype_mk _
  exact ⟨fun z ↦ (stoneCechExtend cg z).val,
    continuous_subtypeVal.comp (continuous_stoneCechExtend _)⟩

/-- The extended coordinate agrees with the compressed value on the original space. -/
@[simp] theorem lift_unit (f : CpSpace X) (x : X) :
    (lift f).val (stoneCechUnit x) = compress (f.val x) := by simp only [lift,
        stoneCechExtend_stoneCechUnit]

/-- Pointwise absolute value of a real-valued function. -/
def modulus (f : CpSpace X) : CpSpace X := ⟨fun x ↦ |f.val x|, f.prop.abs⟩

/-- Extend a bounded interval-valued continuous function to a real coordinate. -/
noncomputable def unitLift (g : C(X, I)) : CpSpace (StoneCech X) :=
  ⟨fun z ↦ (stoneCechExtend g.continuous z).val,
    continuous_subtypeVal.comp (continuous_stoneCechExtend _)⟩

/-- An interval-valued coordinate keeps its original values under extension. -/
@[simp] theorem unitLift_unit (g : C(X, I)) (x : X) :
    (unitLift g).val (stoneCechUnit x) = (g x).val := by simp only [unitLift,
        stoneCechExtend_stoneCechUnit]

/-- The extended values lie in the closed unit interval. -/
theorem unitLift_mem (g : C(X, I)) (z : StoneCech X) :
    (unitLift g).val z ∈ Icc 0 1 := (stoneCechExtend g.continuous z).prop

/-- A bounded continuous coordinate testing a function against two rational thresholds. -/
noncomputable def threshold (f : CpSpace X) (a b : ℚ) : CpSpace (StoneCech X) :=
  unitLift ⟨CompactLabels0015.clip a b ∘ f.val, (CompactLabels0015.cclip a b).comp f.prop⟩

/-- On original points the compactified threshold agrees with ordinary clipping. -/
@[simp] theorem threshold_unit (f : CpSpace X) (a b : ℚ) (x : X) :
    (threshold f a b).val (stoneCechUnit x) = (CompactLabels0015.clip a b (f.val x)).val :=
  unitLift_unit _ _

/-- A compactified threshold takes values in the closed unit interval. -/
theorem threshold_mem (f : CpSpace X) (a b : ℚ) (z : StoneCech X) :
    (threshold f a b).val z ∈ Icc 0 1 := unitLift_mem _ _

/-- A compactified coordinate in the generating family descends to its model. -/
def read {Z : Type} [TopologicalSpace Z] (A : Set (CpSpace Z)) (f : CpSpace Z) (hf : f ∈ A) :
    C(CpDimensionQuotients.Image A, ℝ) :=
  ⟨fun z ↦ z.val ⟨f, hf⟩, (continuous_apply _).comp continuous_subtypeVal⟩

/-- The normalized output of a test, read as a continuous switch on its compact coordinate image. -/
noncomputable def readThreshold (B : Set (CpSpace (StoneCech X))) (f : CpSpace X) (a b : ℚ)
    (h : threshold f a b ∈ B) : C(CpDimensionQuotients.Image B, I) := by
  let r := read B (threshold f a b) h
  have hr (p) : r p ∈ Icc 0 1 := by
    obtain ⟨z, rfl⟩ := CpDimensionQuotients.onto_project B p
    exact threshold_mem _ _ _ _
  exact ⟨fun p ↦ ⟨r p, hr p⟩, r.continuous.subtype_mk _⟩

/-- The readout agrees with its clipped value on actual points. -/
@[simp] theorem readThreshold_unit (B : Set (CpSpace (StoneCech X))) (f : CpSpace X)
    (a b : ℚ) (h : threshold f a b ∈ B) (x : X) :
    readThreshold B f a b h (CpDimensionQuotients.project B (stoneCechUnit x)) =
      CompactLabels0015.clip a b (f.val x) :=
  Subtype.ext (threshold_unit _ _ _ _)

/-- A compactified generating set containing the compressed input function separates
different values of that function at actual points. -/
theorem eq_of_projection_eq (B : Set (CpSpace (StoneCech X))) (f : CpSpace X) (h : lift f ∈ B)
    {x y : X} (he : CpDimensionQuotients.project B (stoneCechUnit x) =
      CpDimensionQuotients.project B (stoneCechUnit y)) : f.val x = f.val y := by
  apply strictMono_compress.injective
  rw [← lift_unit f x, ← lift_unit f y]
  exact congrFun (congrArg Subtype.val he) (⟨lift f, h⟩ : B)

end TopologyByExample.OpenProblems.Solutions.BoundedCoord0015

end
end _Consolidated_014

-- Source: CpPointwiseDimension/CoordinateFamilies.lean
section _Consolidated_015

/-!
# Choosing the original and compactified coordinates

The construction is applied to the algebra and lattice operations on real-valued
functions, restrictions along the Stone–Čech unit, and bounded threshold extensions.
All coordinate families remain countable.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions
open CpDimensionQuotients BoundedCoord0015 PairedFamilies0015
namespace TopologyByExample.OpenProblems.Solutions.OriginalCoord0015
noncomputable section
variable {X : Type} [TopologicalSpace X]

/-- Pointwise additive inverse. -/
def cpNeg (f : CpSpace X) : CpSpace X := ⟨fun x ↦ -f.val x, f.prop.neg⟩
/-- Pointwise minimum. -/
def cpMin (f g : CpSpace X) : CpSpace X := ⟨fun x ↦ min (f.val x) (g.val x), f.prop.min g.prop⟩
/-- Pointwise maximum. -/
def cpMax (f g : CpSpace X) : CpSpace X := ⟨fun x ↦ max (f.val x) (g.val x), f.prop.max g.prop⟩
/-- The real-valued function given by clipping between two rational thresholds. -/
def cpClip (a b : ℚ) (f : CpSpace X) : CpSpace X :=
  ⟨fun x ↦ (CompactLabels0015.clip a b (f.val x)).val,
    continuous_subtypeVal.comp ((CompactLabels0015.cclip a b).comp f.prop)⟩
/-- Restriction of a real-valued function along the Stone–Čech unit. -/
def restrict (f : CpSpace (StoneCech X)) : CpSpace X :=
  ⟨fun x ↦ f.val (stoneCechUnit x), f.prop.comp continuous_stoneCechUnit⟩

private def ops (X : Type) [TopologicalSpace X] : Operations (CpSpace X) where
  c := ⟨range (fun q : ℚ ↦ cpConst (X := X) (q : ℝ)), countable_range _⟩
  u := ⟨{cpNeg, modulus} ∪ range (fun q : ℚ × ℚ ↦ cpClip (X := X) q.1 q.2),
    (toFinite _).countable.union (countable_range _)⟩
  b := ⟨{cpAdd, cpMul, cpMin, cpMax}, (toFinite _).countable⟩

private def rules (X : Type) [TopologicalSpace X] : Rules (CpSpace X) (CpSpace (StoneCech X)) where
  base := ops X
  comp := ops (StoneCech X)
  restrict := restrict
  lifts := ⟨{lift} ∪ range (fun q : ℚ × ℚ ↦ fun f : CpSpace X ↦ threshold f q.1 q.2),
    (countable_singleton _).union (countable_range _)⟩

/-- All pointwise operations used to form rational separators, finite maxima, and blends. -/
structure Algebra (A : Set (CpSpace X)) : Prop where
  const : ∀ q : ℚ, cpConst (q : ℝ) ∈ A
  add : ∀ f ∈ A, ∀ g ∈ A, cpAdd f g ∈ A
  mul : ∀ f ∈ A, ∀ g ∈ A, cpMul f g ∈ A
  min : ∀ f ∈ A, ∀ g ∈ A, cpMin f g ∈ A
  max : ∀ f ∈ A, ∀ g ∈ A, cpMax f g ∈ A
  neg : ∀ f ∈ A, cpNeg f ∈ A
  abs : ∀ f ∈ A, modulus f ∈ A
  clip : ∀ a b : ℚ, ∀ f ∈ A, cpClip a b f ∈ A

private lemma stable_algebra (A : Set (CpSpace X)) (h : Stable (ops X) A) : Algebra A := by
  refine ⟨fun q ↦ h.1 (mem_range_self q), h.2.2 _ ?_, h.2.2 _ ?_, h.2.2 _ ?_,
    h.2.2 _ ?_, h.2.1 _ ?_, h.2.1 _ ?_, fun a b ↦ h.2.1 _ (Or.inr (mem_range_self (a, b)))⟩
  all_goals simp [ops]

/-- Original and compact coordinate sets closed under the operations and maps
used to interpret the compactified matching predicates on actual points. -/
structure Compatible (A : Set (CpSpace X)) (C : Set (CpSpace (StoneCech X))) : Prop where
  base : Algebra A
  comp : Algebra C
  restrict_mem : ∀ f ∈ C, restrict f ∈ A
  lift_mem : ∀ f ∈ A, lift f ∈ C
  threshold_mem : ∀ f ∈ A, ∀ a b : ℚ, threshold f a b ∈ C

private theorem compatible (s : Side (CpSpace X) (CpSpace (StoneCech X)))
    (h : ClosedSide (rules X) s) : Compatible s.base.val s.comp.val :=
  ⟨stable_algebra _ h.base, stable_algebra _ h.comp, h.restrict,
   h.lift _ (Or.inl (mem_singleton _)), fun f hf a b ↦
     h.lift _ (Or.inr (mem_range_self (a, b))) f hf⟩

/-- Build compatible original and compactified coordinates on both sides. At each
stage one may prescribe additional compactified coordinates on the input side. -/
theorem compatible_extra {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : CpSpace X ≃ₜ CpSpace Y) (seed : Family (CpSpace (StoneCech Y)))
    (extra : Family (CpSpace (StoneCech X)) → Family (CpSpace (StoneCech X)))
    (P : Set (CpSpace (StoneCech X)) → Prop)
    (enforce : ∀ K : ℕ → Family (CpSpace (StoneCech X)), Monotone (fun i ↦ (K i).val) →
      (∀ i, (extra (K i)).val ⊆ (K (i + 1)).val) → P (⋃ i, (K i).val)) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      A.Countable ∧ B.Countable ∧ C.Countable ∧ D.Countable ∧ Compatible A C ∧ Compatible B D ∧
      seed.val ⊆ D ∧ e '' A = B ∧ P C := by
  obtain ⟨s, u, ls, lu, hin, he, hp⟩ :=
    four_families (rules X) (rules Y) e.toEquiv seed extra P enforce
  exact ⟨_, _, _, _, s.base.prop, u.base.prop, s.comp.prop, u.comp.prop, compatible _ ls,
    compatible _ lu, hin, he, hp⟩

/-- For every finite output seed, a homeomorphism of pointwise function spaces
gives compatible countable original and compactified coordinate families on both
sides. The input compactified image inherits the prescribed dimension bound. -/
theorem coordinate_families {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}
    (e : CpSpace X ≃ₜ CpSpace Y) (hd : CoveringDimLe n (StoneCech X))
    (S : Set (CpSpace (StoneCech Y))) (hs : S.Countable) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      A.Countable ∧ B.Countable ∧ C.Countable ∧ D.Countable ∧ Compatible A C ∧ Compatible B D ∧
      S ⊆ D ∧ e '' A = B ∧ CoveringDimLe n (Image C) := by
  let extra (K : Family (CpSpace (StoneCech X))) : Family (CpSpace (StoneCech X)) :=
    ⟨enlarge hd K.val K.prop, enlarge_countable hd K.val K.prop⟩
  exact compatible_extra e ⟨S, hs⟩ extra (fun C ↦ CoveringDimLe n (Image C))
    (fun K hK inc ↦ dim_limit hd (fun i ↦ (K i).val) (fun i ↦ (K i).prop) hK inc)
end
end TopologyByExample.OpenProblems.Solutions.OriginalCoord0015

end
end _Consolidated_015

-- Source: CpPointwiseDimension/Realized.lean
section _Consolidated_016

/-!
# Finite pointwise controls on realized coordinates

A coordinate projection of the Stone–Čech compactification may have points outside the
image of the original space. On the realized points, members of the chosen function family
can still be read as real-valued functions. Finite controls for the original topology
descend to these coordinates. Iterated blends permit a prescribed change at a single
point of any finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems.Solutions
open Set Function Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems CpDimensionQuotients
namespace TopologyByExample.OpenProblems.Solutions.CoordinateDim0015

variable {X P : Type} [TopologicalSpace X]

/-- A continuous reading of a pointwise space has finite control sets in any representation
of a chosen family by functions on the realized coordinates. -/
theorem tubes_on_family {Z : Type} (f : Z → CpSpace X) (q : X → P) (read : Z → P → ℝ)
    (values : ∀ z x, read z (q x) = (f z).val x)
    (o : CpSpace X → ℝ) (ho : Continuous o) : CompactLabels0015.Tubes read (o ∘ f) := by
  classical
  intro w ε he
  let U := o ⁻¹' Metric.ball (o (f w)) ε
  have hu : U ∈ 𝓝 (f w) := ho.continuousAt (Metric.ball_mem_nhds _ he)
  rw [show 𝓝 (f w) = comap (fun g : CpSpace X ↦ g.val) (𝓝 (f w).val) from
    nhds_subtype {g : X → ℝ | Continuous g} (f w)] at hu
  obtain ⟨V, hV, sub⟩ := mem_comap.mp hu
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨T, s, hs, cover⟩ := hV
  choose r hr hsub using fun x ↦ Metric.mem_nhds_iff.mp (hs x)
  let D := insert (1 : ℝ) (T.image r)
  have ne : D.Nonempty := Finset.insert_nonempty ..
  have pos : 0 < D.min' ne := by
    rcases Finset.mem_insert.mp (D.min'_mem ne) with h | h
    · rw [h]; norm_num
    · obtain ⟨x, _, h⟩ := Finset.mem_image.mp h
      rw [← h]; exact hr x
  refine ⟨T.image q, D.min' ne, pos, fun z hz ↦ ?_⟩
  apply sub
  apply cover
  intro x hx
  apply hsub x
  have near := hz (q x) (Finset.mem_image_of_mem _ hx)
  rw [values, values] at near
  exact near.trans_le (D.min'_le _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hx)))

/-- The points of the compact coordinate image represented by points of the original space. -/
abbrev realized (B : Set (CpSpace (StoneCech X))) :=
  range (fun x : X ↦ project B (stoneCechUnit x))

/-- Project an original point into the realized coordinate image. -/
def point (B : Set (CpSpace (StoneCech X))) (x : X) : realized B :=
  ⟨project B (stoneCechUnit x), mem_range_self x⟩

/-- Read a function at a representative of a realized point. -/
noncomputable def reading (B : Set (CpSpace (StoneCech X))) (f : CpSpace X) (p : realized B) : ℝ :=
  f.val p.prop.choose

/-- A compressed coordinate determines the value at every actual representative. -/
theorem reading_point (B : Set (CpSpace (StoneCech X))) (f : CpSpace X)
    (h : BoundedCoord0015.lift f ∈ B) (x : X) : reading B f (point B x) = f.val x :=
  BoundedCoord0015.eq_of_projection_eq B f h (point B x).prop.choose_spec

/-- Every realized coordinate point has an original representative. -/
theorem point_rep (B : Set (CpSpace (StoneCech X))) (p : realized B) :
    ∃ x, point B x = p := ⟨p.prop.choose, Subtype.ext p.prop.choose_spec⟩

/-- A continuous scalar reading on a chosen family has finite controls on the realized points. -/
theorem tubes_realized (A : Set (CpSpace X)) (B : Set (CpSpace (StoneCech X)))
    (closed : ∀ f ∈ A, BoundedCoord0015.lift f ∈ B) (o : CpSpace X → ℝ) (ho : Continuous o) :
    CompactLabels0015.Tubes (fun f : A ↦ reading B f.val) (fun f : A ↦ o f.val) :=
  tubes_on_family Subtype.val (point B) _ (fun z x ↦ reading_point B z.val (closed _ z.prop) x) o ho

/-- Iterated blends can independently replace a value at one point of a finite set.
A switch need only separate two points at a time. A value already made equal to the target
persists through every subsequent blend. -/
theorem edit_of_blends {P K Z J : Type} [TopologicalSpace K]
    (p : Z → P → ℝ) (ι : P → K) (inj : Injective ι) (s : J → C(K, unitInterval))
    (sep : ∀ x y : K, x ≠ y → ∃ j, s j x = 0 ∧ s j y = 1)
    (mix : Z → Z → J → Z) (hm : ∀ u v j x, p (mix u v j) x =
      (1 - (s j (ι x)).val) * p u x + (s j (ι x)).val * p v x) :
    CompactLabels0015.Edit p := by
  classical
  intro z w x T
  induction T using Finset.induction_on with
  | empty => exact ⟨z, rfl, by simp⟩
  | @insert t T _ ih =>
    obtain ⟨u, ux, hu⟩ := ih
    by_cases eq : t = x
    · exact ⟨u, ux, fun a ha hax ↦ hu a ((Finset.mem_insert.mp ha).resolve_left
        (fun h ↦ hax (h.trans eq))) hax⟩
    obtain ⟨j, jx, jt⟩ := sep (ι x) (ι t) (fun h ↦ eq (inj h).symm)
    refine ⟨mix u w j, by rw [hm, jx]; simp [ux], fun a ha hax ↦ ?_⟩
    rcases Finset.mem_insert.mp ha with rfl | ha
    · rw [hm, jt]; simp only [Icc.coe_one, sub_self, zero_mul, one_mul, zero_add]
    · rw [hm, hu a ha hax]; ring

end TopologyByExample.OpenProblems.Solutions.CoordinateDim0015

end
end _Consolidated_016

-- Source: CpLindelofDegree/BigFamilies.lean
section _Consolidated_017

/-!
# Paired families of coordinates of bounded cardinality

Each stage adds constants, images under unary and binary operations, the counterparts
of original functions under a homeomorphism, and prescribed compact coordinates. The
union of the countably many stages preserves any infinite cardinal bound.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
/-- A set equipped with its cardinal bound. -/
abbrev Family (κ : Bound) (V : Type) := {s : Set V // Small κ s}
variable {κ : Bound}

private def join {V : Type} (a b : Family κ V) : Family κ V :=
  ⟨a.val ∪ b.val, Small.union κ a.prop b.prop⟩
private def mapped {V W : Type} (f : V → W) (a : Family κ V) : Family κ W :=
  ⟨f '' a.val, Small.image κ a.prop f⟩

private structure Operations (κ : Bound) (V : Type) where
  c : Family κ V
  u : Family κ (V → V)
  b : Family κ (V → V → V)

private def Stable {V : Type} (o : Operations κ V) (A : Set V) : Prop :=
  o.c.val ⊆ A ∧ (∀ f ∈ o.u.val, ∀ x ∈ A, f x ∈ A) ∧
    (∀ f ∈ o.b.val, ∀ x ∈ A, ∀ y ∈ A, f x y ∈ A)

private def maps {V W : Type} (ops : Family κ (V → W)) (A : Family κ V) : Family κ W := by
  exact ⟨⋃ f : ops.val, f.val '' A.val,
    Small.iUnion κ _ ops.prop fun f ↦ Small.image κ A.prop f.val⟩

private def grow {V : Type} (o : Operations κ V) (A : Family κ V) : Family κ V := by
  exact join (join (join A o.c) (maps o.u A))
    ⟨⋃ f : o.b.val, image2 f.val A.val A.val,
    Small.iUnion κ _ o.b.prop fun f ↦ Small.image2 κ A.prop A.prop f.val⟩

private lemma grow_le {V : Type} (o : Operations κ V) (A : Family κ V) : A.val ⊆ (grow o A).val :=
  fun _ h ↦ Or.inl (Or.inl (Or.inl h))

private lemma stable_limit {V : Type} (o : Operations κ V) (A : ℕ → Family κ V)
    (up : ∀ i, (grow o (A i)).val ⊆ (A (i + 1)).val) :
    Stable o (⋃ i, (A i).val) := by
  have mono : Monotone (fun i ↦ (A i).val) :=
    monotone_nat_of_le_succ fun i ↦ (grow_le _ _).trans (up i)
  refine ⟨fun _ h ↦ mem_iUnion.mpr ⟨1, up 0 (Or.inl (Or.inl (Or.inr h)))⟩, ?_, ?_⟩
  · intro f hf x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i + 1, up i (Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨f, hf⟩, x, hi, rfl⟩)))⟩
  · intro f hf x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max i j + 1, up _ (Or.inr (mem_iUnion.mpr
      ⟨⟨f, hf⟩, x, mono (le_max_left i j) hi, y, mono (le_max_right i j) hj, rfl⟩))⟩

private structure Side (κ : Bound) (V K : Type) where
  base : Family κ V
  comp : Family κ K

private structure Rules (κ : Bound) (V K : Type) where
  base : Operations κ V
  comp : Operations κ K
  restrict : K → V
  lifts : Family κ (V → K)

private structure ClosedSide {κ : Bound} {V K : Type} (r : Rules κ V K)
    (s : Side κ V K) : Prop where
  base : Stable r.base s.base.val
  comp : Stable r.comp s.comp.val
  restrict : ∀ z ∈ s.comp.val, r.restrict z ∈ s.base.val
  lift : ∀ f ∈ r.lifts.val, ∀ x ∈ s.base.val, f x ∈ s.comp.val

private def step {V K : Type} (rules : Rules κ V K) (s : Side κ V K) (base : Family κ V)
    (comp : Family κ K) : Side κ V K where
  base := join (join (grow rules.base s.base) (mapped rules.restrict s.comp)) base
  comp := join (join (grow rules.comp s.comp) (maps rules.lifts s.base)) comp

private def limitSide {V K : Type} (s : ℕ → Side κ V K) : Side κ V K where
  base := ⟨⋃ i, (s i).base.val,
    Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun i ↦ (s i).base.prop⟩
  comp := ⟨⋃ i, (s i).comp.val,
    Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun i ↦ (s i).comp.prop⟩

private theorem limit_closed {V K : Type} (r : Rules κ V K) (s : ℕ → Side κ V K)
    (b : ℕ → Family κ V) (c : ℕ → Family κ K) (hs : ∀ i, s (i + 1) = step r (s i) (b i) (c i)) :
    ClosedSide r (limitSide s) := by
  constructor
  · apply stable_limit r.base (fun i ↦ (s i).base)
    intro i x hx
    exact hs i ▸ Or.inl (Or.inl hx)
  · apply stable_limit r.comp (fun i ↦ (s i).comp)
    intro i x hx
    exact hs i ▸ Or.inl (Or.inl hx)
  · intro z hz
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨i + 1, hs i ▸ Or.inl (Or.inr ⟨z, hi, rfl⟩)⟩
  · intro f hf x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨i + 1, hs i ▸ Or.inl (Or.inr (mem_iUnion.mpr ⟨⟨f, hf⟩, x, hi, rfl⟩))⟩

private theorem four_families {V W K L : Type} (r : Rules κ V K) (t : Rules κ W L) (e : V ≃ W)
    (seed : Family κ L) (extra : Family κ K → Family κ K) (P : Set K → Prop)
    (enforce : ∀ A : ℕ → Family κ K, Monotone (fun i ↦ (A i).val) →
      (∀ i, (extra (A i)).val ⊆ (A (i + 1)).val) → P (⋃ i, (A i).val)) :
    ∃ (s : Side κ V K) (u : Side κ W L), ClosedSide r s ∧ ClosedSide t u ∧
      seed.val ⊆ u.comp.val ∧ e '' s.base.val = u.base.val ∧ P s.comp.val := by
  let empty (Z : Type) : Family κ Z := ⟨∅, Small.of_countable κ countable_empty⟩
  let stage : ℕ → Side κ V K × Side κ W L := Nat.rec
    (⟨empty V, empty K⟩, ⟨empty W, seed⟩) fun _ z ↦
      (step r z.1 (mapped e.symm z.2.base) (extra z.1.comp),
       step t z.2 (mapped e z.1.base) (empty L))
  let S (i : ℕ) := (stage i).1
  let U (i : ℕ) := (stage i).2
  refine ⟨limitSide S, limitSide U,
    limit_closed r S (fun i ↦ mapped e.symm (U i).base) (fun i ↦ extra (S i).comp) (fun _ ↦ rfl),
    limit_closed t U (fun i ↦ mapped e (S i).base) (fun _ ↦ empty L) (fun _ ↦ rfl),
    fun _ hx ↦ mem_iUnion.mpr ⟨0, hx⟩, ?_, ?_⟩
  · apply Subset.antisymm
    · rintro _ ⟨x, hx, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨i + 1, Or.inr ⟨x, hi, rfl⟩⟩
    · intro y hy
      obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      exact ⟨e.symm y, mem_iUnion.mpr ⟨i + 1, Or.inr ⟨y, hi, rfl⟩⟩, e.apply_symm_apply y⟩
  · apply enforce (fun i ↦ (S i).comp)
    · apply monotone_nat_of_le_succ
      intro i x hx
      exact Or.inl (Or.inl (grow_le r.comp (S i).comp hx))
    · exact fun _ _ hx ↦ Or.inr hx

open TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.OriginalCoord0015
variable {X : Type} [TopologicalSpace X]
private noncomputable def ops (κ : Bound) (X : Type) [TopologicalSpace X] :
    Operations κ (CpSpace X) where
  c := ⟨range (fun q : ℚ ↦ cpConst (X := X) (q : ℝ)), Small.of_countable κ (countable_range _)⟩
  u := ⟨{cpNeg, modulus} ∪ range (fun q : ℚ × ℚ ↦ cpClip (X := X) q.1 q.2),
    Small.of_countable κ ((toFinite _).countable.union (countable_range _))⟩
  b := ⟨{cpAdd, cpMul, cpMin, cpMax}, Small.of_countable κ (toFinite _).countable⟩

private noncomputable def rules (κ : Bound) (X : Type) [TopologicalSpace X] :
    Rules κ (CpSpace X) (CpSpace (StoneCech X)) where
  base := ops κ X
  comp := ops κ (StoneCech X)
  restrict := restrict
  lifts := ⟨{lift} ∪ range (fun q : ℚ × ℚ ↦ fun f : CpSpace X ↦ threshold f q.1 q.2),
    Small.of_countable κ ((countable_singleton _).union (countable_range _))⟩

private lemma stable_algebra (A : Set (CpSpace X)) (h : Stable (ops κ X) A) : Algebra A := by
  refine ⟨fun q ↦ h.1 (mem_range_self q), h.2.2 _ ?_, h.2.2 _ ?_, h.2.2 _ ?_,
    h.2.2 _ ?_, h.2.1 _ ?_, h.2.1 _ ?_, fun a b ↦ h.2.1 _ (Or.inr (mem_range_self (a, b)))⟩
  all_goals simp [ops]

private theorem compatible (s : Side κ (CpSpace X) (CpSpace (StoneCech X)))
    (h : ClosedSide (rules κ X) s) : Compatible s.base.val s.comp.val :=
  ⟨stable_algebra _ h.base, stable_algebra _ h.comp, h.restrict,
   h.lift _ (Or.inl (mem_singleton _)), fun f hf a b ↦
     h.lift _ (Or.inr (mem_range_self (a, b))) f hf⟩

/-- Build two pairs of compatible coordinate sets. Extra compact coordinates may be added at
each stage. -/
theorem compatible_extra {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : CpSpace X ≃ₜ CpSpace Y) (seed : Family κ (CpSpace (StoneCech Y)))
    (extra : Family κ (CpSpace (StoneCech X)) → Family κ (CpSpace (StoneCech X)))
    (P : Set (CpSpace (StoneCech X)) → Prop)
    (enforce : ∀ K : ℕ → Family κ (CpSpace (StoneCech X)), Monotone (fun i ↦ (K i).val) →
      (∀ i, (extra (K i)).val ⊆ (K (i + 1)).val) → P (⋃ i, (K i).val)) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      Small κ A ∧ Small κ B ∧ Small κ C ∧ Small κ D ∧ Compatible A C ∧ Compatible B D ∧
      seed.val ⊆ D ∧ e '' A = B ∧ P C := by
  obtain ⟨s, u, ls, lu, hin, he, hp⟩ :=
    four_families (rules κ X) (rules κ Y) e.toEquiv seed extra P enforce
  exact ⟨_, _, _, _, s.base.prop, u.base.prop, s.comp.prop, u.comp.prop, compatible _ ls,
    compatible _ lu, hin, he, hp⟩

end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

end
end _Consolidated_017

-- Source: CpLindelof/SelectSwitches.lean
section _Consolidated_018

/-!
# Countably many switches detect a compact remainder

For a fixed pair of test functions and a fixed reading, each point of the input paired
with a point of the compact remainder fails some switch test. Failure is open on the
product. Lindelöfness of the input and compactness of the remainder therefore reduce
the switches to a countable family.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CoordinateDim0015
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Blend two functions on the original space using a switch on its compactification. -/
def rawBlend (u v : CpSpace Y) (s : C(StoneCech Y, I)) : CpSpace Y :=
  let t (y : Y) := (s (stoneCechUnit y)).val
  have ct : Continuous t := continuous_subtypeVal.comp (s.continuous.comp continuous_stoneCechUnit)
  ⟨fun y ↦ (1 - t y) * u.val y + t y * v.val y,
    ((continuous_const.sub ct).mul u.prop).add (ct.mul v.prop)⟩

private theorem point_bad (P : Set (StoneCech Y)) (disj : ∀ y, stoneCechUnit y ∉ P)
    (u v : CpSpace Y) (δ : ℚ) (pos : 0 < δ) (o : CpSpace Y → I) (cont : Continuous o)
    (p : StoneCech Y) (hp : p ∈ P) : ∃ s : C(StoneCech Y, I),
    ¬ (((s p).val < δ → o (rawBlend u v s) = 0) ∧
      (1 - (s p).val < δ → o (rawBlend u v s) = 1)) := by
  classical
  have hd : (0 : ℝ) < δ := by exact_mod_cast pos
  by_cases low : o u = 0
  · let T := fun f : CpSpace Y ↦ (o f).val
    have tube := tubes_on_family id id (fun f : CpSpace Y ↦ f.val) (fun _ _ ↦ rfl)
      T (continuous_subtypeVal.comp cont)
    obtain ⟨F, d, hpos, force⟩ := tube u 1 zero_lt_one
    let W := stoneCechUnit '' (F : Set Y)
    have cw : IsClosed W := (F.finite_toSet.image _).isClosed
    have sep : Disjoint W {p} := disjoint_singleton_right.mpr fun h ↦ by
      obtain ⟨y, _, he⟩ := h
      exact disj y (he ▸ hp)
    obtain ⟨s, s0, s1, sr⟩ := exists_continuous_zero_one_of_isClosed cw isClosed_singleton sep
    let t : C(StoneCech Y, I) := ⟨fun z ↦ ⟨s z, sr z⟩, s.continuous.subtype_mk _⟩
    have t1 : t p = 1 := Subtype.ext (s1 (mem_singleton p))
    refine ⟨t, fun h ↦ ?_⟩
    have h1 := h.2 (by simpa only [t1, Icc.coe_one, sub_self, Rat.cast_pos] using hd)
    have short := force (rawBlend u v t) (fun y hy ↦ by
      have h0 : t (stoneCechUnit y) = 0 := Subtype.ext (s0 ⟨y, hy, rfl⟩)
      simpa [rawBlend, h0] using hpos)
    change dist (o (rawBlend u v t)).val (o u).val < 1 at short
    norm_num [h1, low, Real.dist_eq] at short
  · refine ⟨ContinuousMap.const _ 0, fun h ↦ low ?_⟩
    have z : rawBlend u v (ContinuousMap.const _ 0) = u := by
      apply Subtype.ext; funext y; simp only [rawBlend, ContinuousMap.const_zero,
          ContinuousMap.zero_apply, Icc.coe_zero, sub_zero, one_mul, zero_mul, add_zero]
    simpa only [z] using h.1 (by simpa using hd)

/-- Countably many switches exclude every pair consisting of an actual input point and a
point of a compact part of the output remainder. The switch family may depend on the label. -/
theorem select_switches [LindelofSpace X] (P : Set (StoneCech Y)) (hc : IsClosed P)
    (disj : ∀ y, stoneCechUnit y ∉ P) (u v : CpSpace Y) (δ : ℚ) (pos : 0 < δ)
    (o : CpSpace Y → X → I) (cf : ∀ x, Continuous (fun f ↦ o f x)) (cx : ∀ f, Continuous (o f)) :
    ∃ S : Set C(StoneCech Y, I), S.Countable ∧ ∀ (x : X) (p : StoneCech Y), p ∈ P →
      ∃ s ∈ S, ¬ (((s p).val < δ → o (rawBlend u v s) x = 0) ∧
        (1 - (s p).val < δ → o (rawBlend u v s) x = 1)) := by
  let Bad (s : C(StoneCech Y, I)) : Set (X × StoneCech Y) :=
    {z | (s z.2).val < δ ∧ o (rawBlend u v s) z.1 ≠ 0} ∪
    {z | 1 - (s z.2).val < δ ∧ o (rawBlend u v s) z.1 ≠ 1}
  have op (s) : IsOpen (Bad s) := by
    have c := (continuous_subtypeVal.comp (s.continuous.comp (continuous_snd (X := X))))
    have d := (cx (rawBlend u v s)).comp (continuous_fst (Y := StoneCech Y))
    exact ((isOpen_lt c continuous_const).inter (isOpen_ne_fun d continuous_const)).union
      ((isOpen_lt (continuous_const.sub c) continuous_const).inter
        (isOpen_ne_fun d continuous_const))
  have cov : (univ : Set X) ×ˢ P ⊆ ⋃ s, Bad s := by
    rintro ⟨x, p⟩ ⟨_, hp⟩
    obtain ⟨s, hs⟩ := point_bad P disj u v δ pos (fun f ↦ o f x) (cf x) p hp
    refine mem_iUnion.mpr ⟨s, ?_⟩
    change (_ ∧ _) ∨ (_ ∧ _)
    tauto
  obtain ⟨S, count, hits⟩ := (TopologyByExample.Dimension.IsLindelof.prod_isCompact
    (isLindelof_univ (X := X)) hc.isCompact).elim_countable_subcover Bad op cov
  refine ⟨S, count, fun x p hp ↦ ?_⟩
  obtain ⟨s, hs, bad⟩ := mem_iUnion₂.mp (hits (show (x, p) ∈ (univ : Set X) ×ˢ P from
    ⟨mem_univ x, hp⟩))
  refine ⟨s, hs, ?_⟩
  change (_ ∧ _) ∨ (_ ∧ _) at bad
  tauto

end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077

end
end _Consolidated_018

-- Source: CpPointwiseDimension/MakeFrame.lean
section _Consolidated_019

/-!
# Compactified labels from countable families of functions

A coordinate separates two distinct points of the compact model. Choosing two rational
thresholds gives a continuous switch with prescribed endpoint values. The original
algebra is closed under the blends defined by these switches.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions
open CpDimensionQuotients BoundedCoord0015 CoordinateDim0015 CompactLabels0015
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.OriginalCoord0015
noncomputable section
variable {X : Type} [TopologicalSpace X]
variable (A : Set (CpSpace X)) (C : Set (CpSpace (StoneCech X)))

/-- The separating switches on the compact coordinate image. -/
def switches (j : C × Bool × ℚ × ℚ) : C(Image C, I) :=
  switch (fun f : C ↦ read C f.val f.prop) j

/-- The original-space function obtained by restricting the compact switch. -/
def originalSwitch (j : C × Bool × ℚ × ℚ) : CpSpace X :=
  restrict (cpClip j.2.2.1 j.2.2.2 (if j.2.1 then cpNeg j.1.val else j.1.val))

/-- The restricted separating switch belongs to the original family. -/
lemma originalSwitch_mem (h : Compatible A C) (j : C × Bool × ℚ × ℚ) :
    originalSwitch C j ∈ A := by
  apply h.restrict_mem
  apply h.comp.clip
  split
  · exact h.comp.neg _ j.1.prop
  · exact j.1.prop

/-- The original and compactified switch have the same value at actual points. -/
lemma originalSwitch_val (j : C × Bool × ℚ × ℚ) (x : X) :
    (originalSwitch C j).val x = ((switches C j) (project C (stoneCechUnit x))).val := by
  rcases j with ⟨f, b, a, c⟩
  cases b <;> rfl

/-- A coordinate switch separates any two ordered distinct points of the compact model. -/
lemma switches_separate_image :
    ∀ x y : Image C, x ≠ y → ∃ j, switches C j x = 0 ∧ switches C j y = 1 := by
  apply switches_separate
  intro x y hn
  by_contra! he
  exact hn (Subtype.ext (funext he))

/-- Interpolate between two functions using a separating switch. -/
def blendFn (u v : CpSpace X) (j : C × Bool × ℚ × ℚ) : CpSpace X :=
  cpAdd (cpMul (cpAdd (cpConst 1) (cpNeg (originalSwitch C j))) u)
    (cpMul (originalSwitch C j) v)

/-- The pointwise algebra contains every switch interpolation between its members. -/
lemma blend_mem (h : Compatible A C) (u v : A) (j : C × Bool × ℚ × ℚ) :
    blendFn C u.val v.val j ∈ A := by
  have h1 : cpConst (X := X) 1 ∈ A := by simpa only [Rat.cast_one] using h.base.const 1
  have hj := originalSwitch_mem A C h j
  exact h.base.add _ (h.base.mul _ (h.base.add _ h1 _ (h.base.neg _ hj)) _ u.prop)
    _ (h.base.mul _ hj _ v.prop)

/-- Evaluation of a blend is the corresponding interpolation of the readings. -/
lemma blend_reading (h : Compatible A C) (u v : A) (j : C × Bool × ℚ × ℚ) (x : realized C) :
    reading C (blendFn C u.val v.val j) x =
    (1 - (switches C j x.val).val) * reading C u.val x +
    (switches C j x.val).val * reading C v.val x := by
  obtain ⟨x, rfl⟩ := point_rep C x
  rw [reading_point C _ (h.lift_mem _ (blend_mem A C h u v j)),
    reading_point C _ (h.lift_mem _ u.prop),
    reading_point C _ (h.lift_mem _ v.prop)]
  change ((1 + -(originalSwitch C j).val x) * u.val.val x +
    (originalSwitch C j).val x * v.val.val x) = _
  rw [originalSwitch_val]
  rfl

/-- The compatible coordinate families yield all data for the compact matching
lemma, with the original points identified when their compact coordinates coincide. -/
def makeFrame (h : Compatible A C) : Frame A (realized C) (Image C) (C × Bool × ℚ × ℚ) where
  p f := reading C f.val
  ι := Subtype.val
  s := switches C
  sep := switches_separate_image C
  valI f b := readThreshold C (modulus f.val) 1 b (h.threshold_mem _ (h.base.abs _ f.prop) 1 b)
  readI f b x := by
    obtain ⟨x, rfl⟩ := point_rep C x
    rw [reading_point C _ (h.lift_mem _ f.prop)]
    exact readThreshold_unit ..
  blend u v j := ⟨blendFn C u.val v.val j, blend_mem A C h u v j⟩
  valBlend := blend_reading A C h
  edit := edit_of_blends (fun f : A ↦ reading C f.val) Subtype.val Subtype.val_injective
    (switches C) (switches_separate_image C)
    (fun u v j ↦ ⟨blendFn C u.val v.val j, blend_mem A C h u v j⟩) (blend_reading A C h)

/-- The evaluation in the compactified frame is the reading on realized points. -/
@[simp] lemma makeFrame_p (h : Compatible A C) (f : A) (x : realized C) :
    (makeFrame A C h).p f x = reading C f.val x := rfl

/-- The frame embeds the realized points by subtype inclusion. -/
@[simp] lemma makeFrame_ι (h : Compatible A C) (x : realized C) :
    (makeFrame A C h).ι x = x.val := rfl
end
end TopologyByExample.OpenProblems.Solutions.OriginalCoord0015

end
end _Consolidated_019

-- Source: CpPointwiseDimension/Transfer.lean
section _Consolidated_020

/-!
# Applying the coordinate matching on the original spaces

Restrict the homeomorphism to the two countable test families. At actual points its continuity
gives finite cylinders for both the original map and the rescaled inverse. Matched coordinates
then cover the image of the original output space inside its compact model.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.CoordinateDim0015
open Solutions.CompactLabels0015 Solutions.OriginalCoord0015
namespace TopologyByExample.OpenProblems.Solutions.NoncompactTransfer0015
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem ev (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

/-- The restricted homeomorphism and its rescaled inverse give paired labels on
realized sites. The inverse reading is evaluated at the original input point. -/
theorem actual_matching_frames {A : Set (CpSpace X)} {B : Set (CpSpace Y)}
    {C : Set (CpSpace (StoneCech X))} {D : Set (CpSpace (StoneCech Y))}
    (ac : Compatible A C) (bd : Compatible B D)
    (e : CpSpace X ≃ₜ CpSpace Y) (he : e '' A = B)
    {J M : Type}
    (P : Frame A (realized C) (Image C) J) (Q : Frame B (realized D) (Image D) M)
    (pv : P.p = fun f ↦ reading C f.val) (qv : Q.p = fun f ↦ reading D f.val) :
    ∃ (H : A → B) (F : ℕ → B → A),
      (∀ (k : ℕ) (b : B) (x : X), P.p (F k b) (point C x) =
        ((k : ℝ) + 2) * ((e.symm b.val).val x - (e.symm (cpConst 0)).val x)) ∧
      ∀ y : realized D, ∃ c x, (Q.ι y, P.ι x) ∈ paired P Q H F c := by
  classical
  let H (a : A) : B := ⟨_, he ▸ mem_image_of_mem e a.prop⟩
  have inv (b : B) : e.symm b.val ∈ A := by
    obtain ⟨a, ha, hb⟩ := (he.symm ▸ b.prop : b.val ∈ e '' A)
    rwa [← hb, e.symm_apply_apply]
  let G (b : B) : A := ⟨_, inv b⟩
  have sec : RightInverse G H := fun b ↦ Subtype.ext (e.apply_symm_apply b.val)
  let z : B := ⟨cpConst 0, by simpa only [Rat.cast_zero] using bd.base.const 0⟩
  let two : B := ⟨cpConst 2, by simpa only [Rat.cast_ofNat] using bd.base.const 2⟩
  let m (k : ℕ) : CpSpace X := cpConst ((k : ℝ) + 2)
  have mA (k : ℕ) : m k ∈ A := by simpa only [Rat.cast_add, Rat.cast_natCast,
      Rat.cast_ofNat] using ac.base.const ((k : ℚ) + 2)
  let base := cpNeg (G z).val
  let F (k : ℕ) (b : B) : A := ⟨cpMul (m k) (cpAdd (G b).val base),
    ac.base.mul _ (mA k) _ (ac.base.add _ (G b).prop _ (ac.base.neg _ (G z).prop))⟩
  have pAt (a : A) (x : X) : P.p a (point C x) = a.val.val x := by
    rw [pv]; exact reading_point C _ (ac.lift_mem _ a.prop) x
  have qAt (b : B) (y : Y) : Q.p b (point D y) = b.val.val y := by
    rw [qv]; exact reading_point D _ (bd.lift_mem _ b.prop) y
  have zero (x : realized D) : Q.p z x = 0 := by
    obtain ⟨y, rfl⟩ := point_rep D x; rw [qAt]; rfl
  have scale (k : ℕ) (b : B) (x : realized C) : P.p (F k b) x =
      ((k : ℝ) + 2) * (P.p (G b) x - P.p (G z) x) := by
    obtain ⟨t, rfl⟩ := point_rep C x
    simp only [pAt, sub_eq_add_neg]; rfl
  have th (x : realized D) : Tubes P.p (fun f ↦ Q.p (H f) x) := by
    obtain ⟨y, rfl⟩ := point_rep D x
    simp only [qAt, pv]
    exact tubes_realized A C ac.lift_mem (fun f ↦ (e f).val y) ((ev y).comp e.continuous)
  have tf (k : ℕ) (x : realized C) : Tubes Q.p (fun b ↦ P.p (F k b) x) := by
    obtain ⟨t, rfl⟩ := point_rep C x
    simp only [scale, pAt, qv]
    exact tubes_realized B D bd.lift_mem
      (fun f ↦ ((k : ℝ) + 2) * ((e.symm f).val t - (G z).val.val t))
      (continuous_const.mul (((ev t).comp e.symm.continuous).sub continuous_const))
  have bump (x : realized D) (T : Finset (realized D)) (miss : x ∉ T) :
      ∃ b : B, Q.p b x = 2 ∧ ∀ t ∈ T, Q.p b t = 0 := by
    obtain ⟨b, hx, hT⟩ := Q.edit two z x T
    refine ⟨b, ?_, fun t ht ↦ (hT t ht (fun h ↦ miss (h ▸ ht))).trans (zero t)⟩
    obtain ⟨y, rfl⟩ := point_rep D x
    rw [hx, qAt]; rfl
  refine ⟨H, F, ?_, matching_point P Q H G sec z zero F scale th tf bump⟩
  intro k b x
  rw [scale, pAt, pAt]

/-- Realize the paired label theorem for compatible coordinate families. -/
theorem from_frames {A : Set (CpSpace X)} {B : Set (CpSpace Y)}
    {C : Set (CpSpace (StoneCech X))} {D : Set (CpSpace (StoneCech Y))}
    (ca : A.Countable) (cb : B.Countable) (ac : Compatible A C) (bd : Compatible B D)
    (e : CpSpace X ≃ₜ CpSpace Y) (he : e '' A = B)
    {J M : Type}
    (P : Frame A (realized C) (Image C) J) (Q : Frame B (realized D) (Image D) M)
    (pv : P.p = fun f ↦ reading C f.val) (qv : Q.p = fun f ↦ reading D f.val)
    (qi : Q.ι = Subtype.val) :
    ∃ R : ℕ → Set (Image D × Image C), (∀ j, IsClosed (R j)) ∧
      (∀ j l x y, (l, x) ∈ R j → (l, y) ∈ R j → x = y) ∧
      (∀ j x s t, (s, x) ∈ R j → (t, x) ∈ R j → s = t) ∧
      (∀ y : Y, ∃ j x, (project D (stoneCechUnit y), x) ∈ R j) := by
  classical
  obtain ⟨H, F, _, hits⟩ := actual_matching_frames ac bd e he P Q pv qv
  obtain ⟨R, cl, one, rev, cov⟩ := matching_of_points P Q H F hits
  have : Countable A := ca.to_subtype
  have : Countable B := cb.to_subtype
  have : Nonempty B := ⟨⟨cpConst 0, by simpa only [Rat.cast_zero] using bd.base.const 0⟩⟩
  have : Nonempty A := ⟨⟨cpConst 0, by simpa only [Rat.cast_zero] using ac.base.const 0⟩⟩
  obtain ⟨f, sur⟩ := exists_surjective_nat (LCode A × ℕ × LCode B)
  refine ⟨R ∘ f, fun j ↦ cl (f j), fun j ↦ one (f j), fun j ↦ rev (f j), fun y ↦ ?_⟩
  obtain ⟨j, x, hx⟩ := cov (point D y)
  obtain ⟨i, rfl⟩ := sur j
  rw [qi] at hx
  exact ⟨i, x, hx⟩

end TopologyByExample.OpenProblems.Solutions.NoncompactTransfer0015

end
end _Consolidated_020

-- Source: CpLindelof/SelectReverse.lean
section _Consolidated_021

/-!
# Switches for the inverse function map

Read a bounded normalization of the inverse at each input point. The selected switches
can themselves be taken as coordinates. A label passing all switches at an actual
output point cannot pass at a point of the prescribed compact remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.CompactLabels0015 Solutions.OriginalCoord0015
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Read the clipped absolute value of the rescaled inverse at an actual point. -/
noncomputable def scaledTest (G : CpSpace Y → CpSpace X) (k : ℕ) (b : ℚ)
    (f : CpSpace Y) (x : X) : I :=
  clip 1 b |((k : ℝ) + 2) * ((G f).val x - (G (cpConst 0)).val x)|

/-- The normalized inverse reading is continuous in the function argument. -/
theorem scaledTest_f (G : CpSpace Y → CpSpace X) (hG : Continuous G)
    (k : ℕ) (b : ℚ) (x : X) : Continuous (fun f ↦ scaledTest G k b f x) :=
  (cclip 1 b).comp ((continuous_const.mul
    ((((continuous_apply x).comp continuous_subtypeVal).comp hG).sub continuous_const)).abs)

/-- The normalized inverse reading is continuous in the point argument. -/
theorem scaledTest_x (G : CpSpace Y → CpSpace X) (k : ℕ) (b : ℚ) (f : CpSpace Y) :
    Continuous (scaledTest G k b f) :=
  (cclip 1 b).comp ((continuous_const.mul ((G f).prop.sub (G (cpConst 0)).prop))).abs

/-- The pair of functions, rescaling index, switch margin, and upper threshold for a label. -/
abbrev selectionCode (Y : Type) [TopologicalSpace Y] := CpSpace Y × CpSpace Y × ℕ × ℚ × ℚ

variable [LindelofSpace X] (P : Set (StoneCech Y)) (hc : IsClosed P)
  (disj : ∀ y, stoneCechUnit y ∉ P) (G : CpSpace Y → CpSpace X) (hG : Continuous G)

/-- A countable family of switches detecting this label throughout the remainder. -/
noncomputable def witnessSet (c : selectionCode Y) : Set C(StoneCech Y, I) :=
  if h : 0 < c.2.2.2.1 then
    (select_switches P hc disj c.1 c.2.1 c.2.2.2.1 h (scaledTest G c.2.2.1 c.2.2.2.2)
      (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose else ∅

/-- The family of selected switches for a given label is countable. -/
theorem witness_count (c : selectionCode Y) : (witnessSet P hc disj G hG c).Countable := by
  unfold witnessSet
  split
  · rename_i h
    exact (select_switches P hc disj c.1 c.2.1 c.2.2.2.1 h (scaledTest G c.2.2.1 c.2.2.2.2)
      (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose_spec.1
  · exact countable_empty

/-- A compactified coordinate recording a switch as a real number. -/
def switchCoord (s : C(StoneCech Y, I)) : CpSpace (StoneCech Y) :=
  ⟨fun p ↦ (s p).val, continuous_subtypeVal.comp s.continuous⟩

/-- The compactified coordinates selected to rule out a label on the remainder. -/
noncomputable def extras (c : selectionCode Y) : Set (CpSpace (StoneCech Y)) :=
  switchCoord '' witnessSet P hc disj G hG c

/-- For a fixed label, countably many additional coordinates suffice. -/
theorem extras_countable (c : selectionCode Y) : (extras P hc disj G hG c).Countable :=
  (witness_count P hc disj G hG c).image _

private theorem clip_unit (x : I) : clip 0 1 x.val = x := by
  apply Subtype.ext
  change max 0 (min 1 _) = _
  norm_num [min_eq_right x.prop.2]
  exact x.prop.1

variable {P hc disj G hG}

/-- A selected switch contradicts the label at an actual input point paired with a remainder
point. -/
theorem exclude_label (D : Set (CpSpace (StoneCech Y))) (u v : CpSpace Y) (k : ℕ)
    (δ b : ℚ) (pos : 0 < δ) (inc : extras P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (x : X) (p : StoneCech Y) (hp : p ∈ P) :
    ∃ j : D × Bool × ℚ × ℚ, ¬ (
      (((switches D j (project D p)).val < δ) → scaledTest G k b (blendFn D u v j) x = 0) ∧
      ((1 - (switches D j (project D p)).val < δ) → scaledTest G k b (blendFn D u v j) x = 1)) := by
  let c : selectionCode Y := (u, v, k, δ, b)
  have H := (select_switches P hc disj u v δ pos (scaledTest G k b)
    (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose_spec.2 x p hp
  obtain ⟨s, hs, bad⟩ := H
  have hm : s ∈ witnessSet P hc disj G hG c := by
    simpa only [witnessSet, c, dite_eq_left pos] using hs
  let a : D := ⟨switchCoord s, inc (mem_image_of_mem _ hm)⟩
  let j : D × Bool × ℚ × ℚ := (a, false, 0, 1)
  have val (q : StoneCech Y) : switches D j (project D q) = s q := clip_unit (s q)
  have same : blendFn D u v j = rawBlend u v s := by
    apply Subtype.ext; funext t
    change (1 + -(originalSwitch D j).val t) * u.val t +
      (originalSwitch D j).val t * v.val t = _
    rw [originalSwitch_val, val]
    rfl
  exact ⟨j, by simpa only [val, same] using bad⟩

/-- A compactified output coordinate model containing the selected switches for each hit
separates the realized output points from the entire prescribed remainder set. -/
theorem separates_of_hits (B : Set (CpSpace Y)) (D : Set (CpSpace (StoneCech Y)))
    (stable : ∀ u ∈ B, ∀ v ∈ B, ∀ k δ b, extras P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (hits : ∀ y : Y, ∃ x : X, ∃ u ∈ B, ∃ v ∈ B, ∃ (k : ℕ) (δ b : ℚ), 0 < δ ∧
      ∀ j : D × Bool × ℚ × ℚ,
        (((switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u v j) x = 0) ∧
        ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u v j) x = 1)) :
    ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p := by
  intro y p hp he
  obtain ⟨x, u, hu, v, hv, k, δ, b, pos, hit⟩ := hits y
  obtain ⟨j, bad⟩ := exclude_label D u v k δ b pos (stable u hu v hv k δ b) x p hp
  apply bad
  rw [← he]
  exact hit j

/-- Actual reverse labels separate the original output from the prescribed compact remainder. -/
theorem separates_of_reverse_hit (B : Set (CpSpace Y)) (D : Set (CpSpace (StoneCech Y)))
    (stable : ∀ u ∈ B, ∀ v ∈ B, ∀ k δ b, extras P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (hits : ∀ y : Y, ∃ (u v : B) (k : ℕ) (δ b : ℚ) (x : X), 0 < δ ∧
      ∀ j : D × Bool × ℚ × ℚ,
        (((switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u.val v.val j) x = 0) ∧
        ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u.val v.val j) x = 1)) :
    ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p := by
  apply separates_of_hits B D stable
  intro y
  obtain ⟨u, v, k, δ, b, x, h, test⟩ := hits y
  exact ⟨x, u.val, u.prop, v.val, v.prop, k, δ, b, h, test⟩

end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077

end
end _Consolidated_021

-- Source: TbeOp0015.lean
section _Consolidated_022

/-!
# Covering dimension of t - equivalent Tychonoff spaces

This resolves Arhangel’skii’s Problem 20 in Chapter 31 of Open Problems in Topology (1990), p.
608. For every finite cover of the output Stone–Čech compactification, choose paired countable
coordinates detecting that cover while preserving the input dimension bound. Compact matchings
cover all actual output points. A finite shrinking on their union extends to the
compactification with its multiplicity bound unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.CoordinateDim0015
open Solutions.CompactLabels0015 Solutions.OriginalCoord0015
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0015

/-- A homeomorphism of pointwise function spaces preserves each bound on cozero covering
dimension. -/
theorem proved : CpTheoryAndFunctionSpaces.TEquivPreservesCoveringDim := by
  rintro X Y _ _ n _ _ ⟨e⟩ hd
  apply sufficient_matchings (X := X)
  intro S hS
  obtain ⟨A, B, C, D, ca, cb, _, cd, ac, bd, sub, img, dc⟩ :=
    coordinate_families e hd S hS.countable
  exact ⟨C, D, cd, sub, dc, Solutions.NoncompactTransfer0015.from_frames ca cb ac bd e img
      (makeFrame A C ac) (makeFrame B D bd)
    rfl rfl rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0015

end
end _Consolidated_022

-- Source: CpLindelof/ReverseHit.lean
section _Consolidated_023

/-!
# Reverse labels at actual points

The finite control sets for the inverse must contain the given output point for
some actual input point. Reading its label on the coordinate images gives the two
switch implications at this pair of original points.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.CoordinateDim0015
open Solutions.CompactLabels0015 Solutions.OriginalCoord0015
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
open TopologyByExample.OpenProblems.Solutions.NoncompactTransfer0015

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Each actual y has an actual x passing every selected reverse switch test,
using two members of the original output test family. -/
theorem reverse_hit (A : Set (CpSpace X)) (B : Set (CpSpace Y))
    (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y)))
    (ac : Compatible A C) (bd : Compatible B D)
    (e : CpSpace X ≃ₜ CpSpace Y) (he : e '' A = B) (y : Y) :
    ∃ (u v : B) (k : ℕ) (δ b : ℚ) (x : X), 0 < δ ∧ ∀ j : D × Bool × ℚ × ℚ,
      (((switches D j (project D (stoneCechUnit y))).val < δ) →
        scaledTest e.symm k b (blendFn D u.val v.val j) x = 0) ∧
      ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
        scaledTest e.symm k b (blendFn D u.val v.val j) x = 1) := by
  classical
  let P := makeFrame A C ac
  let Q := makeFrame B D bd
  obtain ⟨H, F, scale, hits⟩ := actual_matching_frames ac bd e he P Q rfl rfl
  obtain ⟨⟨c, k, u, v, δ, b⟩, r, hm⟩ := hits (point D y)
  have h : (P.ι r, Q.ι (point D y)) ∈ labelled Q P (F k) (u, v, δ, b) := hm.2
  obtain ⟨x, rfl⟩ := point_rep C r
  unfold labelled at h
  split at h
  · rename_i hδ
    refine ⟨u, v, k, δ, b, x, hδ, ?_⟩
    intro j
    have hj := h j
    change ((_ → P.valI (F k (Q.blend u v j)) b (P.ι (point C x)) = 0) ∧
      (_ → P.valI (F k (Q.blend u v j)) b (P.ι (point C x)) = 1)) at hj
    rw [P.readI, scale] at hj
    exact hj
  · exact h.elim

end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077

end
end _Consolidated_023

-- Source: CpLindelof/WitnessTower.lean
section _Consolidated_024

/-!
# Closing the coordinate families under the selected switches

At every stage, include switches for all pairs of original functions whose compressed
extensions have already appeared. Every pair in the limit is present at a common finite
stage, so all of its switches belong to the limiting compactified coordinate family.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.PairedFamilies0015
open Solutions.OriginalCoord0015
namespace TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem lift_inj : Injective (lift (X := Y)) := by
  intro f g h
  apply Subtype.ext
  funext y
  apply strictMono_compress.injective
  simpa only [lift_unit] using congrArg (fun a : CpSpace (StoneCech Y) ↦ a.val (stoneCechUnit y)) h

private noncomputable def growWitness
    (W : CpSpace Y → CpSpace Y → Family (CpSpace (StoneCech Y)))
    (K : Family (CpSpace (StoneCech Y))) : Family (CpSpace (StoneCech Y)) := by
  let U := lift ⁻¹' K.val
  have hU : U.Countable := K.prop.preimage lift_inj
  letI : Countable U := hU.to_subtype
  exact ⟨⋃ u : U, ⋃ v : U, (W u.val v.val).val,
    countable_iUnion fun u ↦ countable_iUnion fun v ↦ (W u.val v.val).prop⟩

/-- Countably many switches can be chosen simultaneously for every label formed
from the two final original-coordinate families. -/
theorem witness_families [LindelofSpace X] (e : CpSpace X ≃ₜ CpSpace Y)
    (P : Set (StoneCech Y)) (hc : IsClosed P) (disj : ∀ y, stoneCechUnit y ∉ P) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      D.Countable ∧ Compatible A C ∧ Compatible B D ∧ e '' A = B ∧
      ∀ u ∈ B, ∀ v ∈ B, ∀ (k : ℕ) (δ b : ℚ),
        extras P hc disj e.symm e.symm.continuous (u, v, k, δ, b) ⊆ D := by
  classical
  let W (u v : CpSpace Y) : Family (CpSpace (StoneCech Y)) :=
    ⟨⋃ (k : ℕ), ⋃ (δ : ℚ), ⋃ (b : ℚ), extras P hc disj e.symm e.symm.continuous (u, v, k, δ, b),
      countable_iUnion fun k ↦ countable_iUnion fun δ ↦ countable_iUnion fun b ↦
        extras_countable ..⟩
  let closedW (D : Set (CpSpace (StoneCech Y))) := ∀ (u v : CpSpace Y),
    lift u ∈ D → lift v ∈ D → (W u v).val ⊆ D
  have enforce (K : ℕ → Family (CpSpace (StoneCech Y))) (hm : Monotone fun i ↦ (K i).val)
      (hi : ∀ i, (growWitness W (K i)).val ⊆ (K (i + 1)).val) : closedW (⋃ i, (K i).val) := by
    intro u v hu hv w hw
    obtain ⟨i, hui⟩ := mem_iUnion.mp hu
    obtain ⟨j, hvj⟩ := mem_iUnion.mp hv
    let m := max i j
    exact mem_iUnion.mpr ⟨m + 1, hi m (mem_iUnion.mpr
      ⟨⟨u, hm (le_max_left i j) hui⟩, mem_iUnion.mpr ⟨⟨v, hm (le_max_right i j) hvj⟩, hw⟩⟩)⟩
  obtain ⟨B, A, D, C, _, _, cnt, _, bd, ac, _, he, cl⟩ :=
    compatible_extra e.symm ⟨∅, countable_empty⟩ (growWitness W) closedW enforce
  refine ⟨A, B, C, D, cnt, ac, bd, ?_, ?_⟩
  · rw [← he, image_image]
    simp only [Homeomorph.apply_symm_apply, image_id']
  · intro u hu v hv k δ b w hw
    apply cl u v (bd.lift_mem u hu) (bd.lift_mem v hv)
    exact mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨δ, mem_iUnion.mpr ⟨b, hw⟩⟩⟩
end TopologyByExample.OpenProblems.Solutions.LindelofLabels0077

end
end _Consolidated_024

-- Source: CpLindelofDegree/Switches.lean
section _Consolidated_025

/-!
# Switch families bounded by the Lindelöf degree

For a fixed label, the open sets where individual switches fail cover the product of
the input with a compact subset of the output remainder. A subcover bounded by the
input Lindelöf degree suffices. The associated coordinates exclude each such label.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.CompactLabels0015 Solutions.OriginalCoord0015
open Solutions.LindelofLabels0077
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
/-- Choose at most κ switches ruling out every point of a compact remainder for this label. -/
theorem select_switches (κ : Bound) (hd : topLindelofDegree X ≤ κ.val)
    (P : Set (StoneCech Y)) (hc : IsClosed P)
    (disj : ∀ y, stoneCechUnit y ∉ P) (u v : CpSpace Y) (δ : ℚ) (pos : 0 < δ)
    (o : CpSpace Y → X → I) (cf : ∀ x, Continuous (fun f ↦ o f x)) (cx : ∀ f, Continuous (o f)) :
    ∃ S : Set C(StoneCech Y, I), Small κ S ∧ ∀ (x : X) (p : StoneCech Y), p ∈ P →
      ∃ s ∈ S, ¬ (((s p).val < δ → o (rawBlend u v s) x = 0) ∧
        (1 - (s p).val < δ → o (rawBlend u v s) x = 1)) := by
  let Bad (s : C(StoneCech Y, I)) : Set (X × StoneCech Y) :=
    {z | (s z.2).val < δ ∧ o (rawBlend u v s) z.1 ≠ 0} ∪
    {z | 1 - (s z.2).val < δ ∧ o (rawBlend u v s) z.1 ≠ 1}
  have op (s) : IsOpen (Bad s) := by
    have c := (continuous_subtypeVal.comp (s.continuous.comp (continuous_snd (X := X))))
    have d := (cx (rawBlend u v s)).comp (continuous_fst (Y := StoneCech Y))
    exact ((isOpen_lt c continuous_const).inter (isOpen_ne_fun d continuous_const)).union
      ((isOpen_lt (continuous_const.sub c) continuous_const).inter
        (isOpen_ne_fun d continuous_const))
  have cov : (univ : Set X) ×ˢ P ⊆ ⋃ s, Bad s := by
    rintro ⟨x, p⟩ ⟨_, hp⟩
    obtain ⟨S, -, hall⟩ := Solutions.LindelofLabels0077.select_switches (X := Unit)
      P hc disj u v δ pos (fun f _ ↦ o f x) (fun _ ↦ cf x) (fun _ ↦ continuous_const)
    obtain ⟨s, -, hs⟩ := hall () p hp
    refine mem_iUnion.mpr ⟨s, ?_⟩
    change (_ ∧ _) ∨ (_ ∧ _)
    tauto
  obtain ⟨S, count, hits⟩ := product_cover κ hd P hc.isCompact Bad op cov
  refine ⟨S, count, fun x p hp ↦ ?_⟩
  obtain ⟨s, hs, bad⟩ := mem_iUnion₂.mp (hits (show (x, p) ∈ (univ : Set X) ×ˢ P from
    ⟨mem_univ x, hp⟩))
  refine ⟨s, hs, ?_⟩
  change (_ ∧ _) ∨ (_ ∧ _) at bad
  tauto

variable (κ : Bound) (hd : topLindelofDegree X ≤ κ.val)
    (P : Set (StoneCech Y)) (hc : IsClosed P)
  (disj : ∀ y, stoneCechUnit y ∉ P) (G : CpSpace Y → CpSpace X) (hG : Continuous G)

/-- A family of switches detecting this label throughout the remainder. -/
noncomputable def witnessSet (c : selectionCode Y) : Set C(StoneCech Y, I) :=
  if h : 0 < c.2.2.2.1 then
    (CpLindelofDegree.select_switches κ hd P hc disj c.1 c.2.1 c.2.2.2.1 h
      (scaledTest G c.2.2.1 c.2.2.2.2)
      (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose else ∅

/-- The cardinality of the selected switches is at most κ. -/
theorem witness_small (c : selectionCode Y) : Small κ (witnessSet κ hd P hc disj G hG c) := by
  unfold witnessSet
  split
  · rename_i h
    exact (CpLindelofDegree.select_switches κ hd P hc disj c.1 c.2.1 c.2.2.2.1 h
      (scaledTest G c.2.2.1 c.2.2.2.2)
      (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose_spec.1
  · exact Small.of_countable κ countable_empty

/-- The compactified coordinates selected to rule out a label on the remainder. -/
noncomputable def extras (c : selectionCode Y) : Set (CpSpace (StoneCech Y)) :=
  switchCoord '' witnessSet κ hd P hc disj G hG c

/-- For a fixed label, at most κ additional coordinates suffice. -/
theorem extras_small (c : selectionCode Y) : Small κ (extras κ hd P hc disj G hG c) :=
  Small.image κ (witness_small κ hd P hc disj G hG c) _

private theorem clip_unit (x : I) : clip 0 1 x.val = x := by
  apply Subtype.ext
  change max 0 (min 1 _) = _
  norm_num [min_eq_right x.prop.2]
  exact x.prop.1

variable {κ hd P hc disj G hG}

/-- A selected switch contradicts the label at an actual input point paired with a remainder
point. -/
theorem exclude_label (D : Set (CpSpace (StoneCech Y))) (u v : CpSpace Y) (k : ℕ)
    (δ b : ℚ) (pos : 0 < δ) (inc : extras κ hd P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (x : X) (p : StoneCech Y) (hp : p ∈ P) :
    ∃ j : D × Bool × ℚ × ℚ, ¬ (
      (((switches D j (project D p)).val < δ) → scaledTest G k b (blendFn D u v j) x = 0) ∧
      ((1 - (switches D j (project D p)).val < δ) → scaledTest G k b (blendFn D u v j) x = 1)) := by
  let c : selectionCode Y := (u, v, k, δ, b)
  have H := (CpLindelofDegree.select_switches κ hd P hc disj u v δ pos (scaledTest G k b)
    (fun x ↦ scaledTest_f G hG _ _ x) (fun f ↦ scaledTest_x G _ _ f)).choose_spec.2 x p hp
  obtain ⟨s, hs, bad⟩ := H
  have hm : s ∈ witnessSet κ hd P hc disj G hG c := by
    simpa only [witnessSet, c, dite_eq_left pos] using hs
  let a : D := ⟨switchCoord s, inc (mem_image_of_mem _ hm)⟩
  let j : D × Bool × ℚ × ℚ := (a, false, 0, 1)
  have val (q : StoneCech Y) : switches D j (project D q) = s q := clip_unit (s q)
  have same : blendFn D u v j = rawBlend u v s := by
    apply Subtype.ext; funext t
    change (1 + -(originalSwitch D j).val t) * u.val t +
      (originalSwitch D j).val t * v.val t = _
    rw [originalSwitch_val, val]
    rfl
  exact ⟨j, by simpa only [val, same] using bad⟩

/-- A compactified output coordinate model containing the selected switches for each hit
separates the realized output points from the entire prescribed remainder set. -/
theorem separates_of_hits (B : Set (CpSpace Y)) (D : Set (CpSpace (StoneCech Y)))
    (stable : ∀ u ∈ B, ∀ v ∈ B, ∀ k δ b, extras κ hd P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (hits : ∀ y : Y, ∃ x : X, ∃ u ∈ B, ∃ v ∈ B, ∃ (k : ℕ) (δ b : ℚ), 0 < δ ∧
      ∀ j : D × Bool × ℚ × ℚ,
        (((switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u v j) x = 0) ∧
        ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u v j) x = 1)) :
    ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p := by
  intro y p hp he
  obtain ⟨x, u, hu, v, hv, k, δ, b, pos, hit⟩ := hits y
  obtain ⟨j, bad⟩ := exclude_label D u v k δ b pos (stable u hu v hv k δ b) x p hp
  apply bad
  rw [← he]
  exact hit j

/-- Actual reverse labels separate the original output from the prescribed compact remainder. -/
theorem separates_of_reverse_hit (B : Set (CpSpace Y)) (D : Set (CpSpace (StoneCech Y)))
    (stable : ∀ u ∈ B, ∀ v ∈ B, ∀ k δ b, extras κ hd P hc disj G hG (u, v, k, δ, b) ⊆ D)
    (hits : ∀ y : Y, ∃ (u v : B) (k : ℕ) (δ b : ℚ) (x : X), 0 < δ ∧
      ∀ j : D × Bool × ℚ × ℚ,
        (((switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u.val v.val j) x = 0) ∧
        ((1 - (switches D j (project D (stoneCechUnit y))).val < δ) →
          scaledTest G k b (blendFn D u.val v.val j) x = 1)) :
    ∀ y p, p ∈ P → project D (stoneCechUnit y) ≠ project D p := by
  apply separates_of_hits B D stable
  intro y
  obtain ⟨u, v, k, δ, b, x, h, test⟩ := hits y
  exact ⟨x, u.val, u.prop, v.val, v.prop, k, δ, b, h, test⟩

end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

end
end _Consolidated_025

-- Source: TbeOp0077.lean
section _Consolidated_026

/-!
# Lindelöfness is invariant under t-equivalence

This answers the question in Spaces of Functions in Pointwise Topology in the
Encyclopedia of General Topology, p. 134. For each compact part of the output
remainder, select countably many coordinates excluding every possible reverse
label there. Every actual output point has a reverse label at an actual input point.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.LindelofLabels0077
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0077
/-- A homeomorphism of pointwise function spaces preserves Lindelöfness of the underlying spaces. -/
theorem proved : CpTheoryAndFunctionSpaces.TEquivPreservesLindelof := by
  rintro X Y _ _ _ _ ⟨e⟩ _
  apply lindelof_of_separated_models
  intro P hc disj
  obtain ⟨A, B, C, D, cd, ac, bd, he, stable⟩ := witness_families e P hc disj
  exact ⟨D, cd, separates_of_reverse_hit B D stable (reverse_hit A B C D ac bd e he)⟩
end TopologyByExample.OpenProblems.Solutions.TbeOp0077

end
end _Consolidated_026

-- Source: CpLindelofDegree/Witness.lean
section _Consolidated_027

/-!
# Simultaneous choice of switches for all labels

At each stage include the switches for each pair of tests seen so far. Every pair
in the final coordinate family occurs together at a finite stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems
open Solutions.CpDimensionQuotients Solutions.BoundedCoord0015 Solutions.OriginalCoord0015
namespace TopologyByExample.OpenProblems.Solutions.CpLindelofDegree
variable {κ : Bound}
variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem lift_inj : Injective (lift (X := Y)) := by
  intro f g h
  apply Subtype.ext
  funext y
  apply strictMono_compress.injective
  simpa only [lift_unit] using congrArg (fun a : CpSpace (StoneCech Y) ↦ a.val (stoneCechUnit y)) h

private noncomputable def growWitness
    (W : CpSpace Y → CpSpace Y → Family κ (CpSpace (StoneCech Y)))
    (K : Family κ (CpSpace (StoneCech Y))) : Family κ (CpSpace (StoneCech Y)) := by
  let U := lift ⁻¹' K.val
  have hU : Small κ U := Small.preimage_inj κ K.prop _ lift_inj
  exact ⟨⋃ u : U, ⋃ v : U, (W u.val v.val).val,
    Small.iUnion κ _ hU fun u ↦ Small.iUnion κ _ hU fun v ↦ (W u.val v.val).prop⟩

/-- Choose switches simultaneously for every final label within the same cardinal bound. -/
theorem witness_families (κ : Bound) (hd : topLindelofDegree X ≤ κ.val) (e : CpSpace X ≃ₜ CpSpace Y)
    (P : Set (StoneCech Y)) (hc : IsClosed P) (disj : ∀ y, stoneCechUnit y ∉ P) :
    ∃ (A : Set (CpSpace X)) (B : Set (CpSpace Y))
      (C : Set (CpSpace (StoneCech X))) (D : Set (CpSpace (StoneCech Y))),
      Small κ D ∧ Compatible A C ∧ Compatible B D ∧ e '' A = B ∧
      ∀ u ∈ B, ∀ v ∈ B, ∀ (k : ℕ) (δ b : ℚ),
        extras κ hd P hc disj e.symm e.symm.continuous (u, v, k, δ, b) ⊆ D := by
  classical
  let W (u v : CpSpace Y) : Family κ (CpSpace (StoneCech Y)) :=
    ⟨⋃ (k : ℕ), ⋃ (δ : ℚ), ⋃ (b : ℚ),
      extras κ hd P hc disj e.symm e.symm.continuous (u, v, k, δ, b),
      Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun k ↦
        Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun δ ↦
        Small.iUnion κ _ (Cardinal.mk_le_aleph0.trans κ.prop) fun b ↦
        extras_small ..⟩
  let closedW (D : Set (CpSpace (StoneCech Y))) := ∀ (u v : CpSpace Y),
    lift u ∈ D → lift v ∈ D → (W u v).val ⊆ D
  have enforce (K : ℕ → Family κ (CpSpace (StoneCech Y))) (hm : Monotone fun i ↦ (K i).val)
      (hi : ∀ i, (growWitness W (K i)).val ⊆ (K (i + 1)).val) : closedW (⋃ i, (K i).val) := by
    intro u v hu hv w hw
    obtain ⟨i, hui⟩ := mem_iUnion.mp hu
    obtain ⟨j, hvj⟩ := mem_iUnion.mp hv
    let m := max i j
    exact mem_iUnion.mpr ⟨m + 1, hi m (mem_iUnion.mpr
      ⟨⟨u, hm (le_max_left i j) hui⟩, mem_iUnion.mpr ⟨⟨v, hm (le_max_right i j) hvj⟩, hw⟩⟩)⟩
  obtain ⟨B, A, D, C, _, _, cnt, _, bd, ac, _, he, cl⟩ :=
    compatible_extra e.symm ⟨∅, Small.of_countable κ countable_empty⟩ (growWitness W)
      closedW enforce
  refine ⟨A, B, C, D, cnt, ac, bd, ?_, ?_⟩
  · rw [← he, image_image]
    simp only [Homeomorph.apply_symm_apply, image_id']
  · intro u hu v hv k δ b w hw
    apply cl u v (bd.lift_mem u hu) (bd.lift_mem v hv)
    exact mem_iUnion.mpr ⟨k, mem_iUnion.mpr ⟨δ, mem_iUnion.mpr ⟨b, hw⟩⟩⟩
end TopologyByExample.OpenProblems.Solutions.CpLindelofDegree

end
end _Consolidated_027
