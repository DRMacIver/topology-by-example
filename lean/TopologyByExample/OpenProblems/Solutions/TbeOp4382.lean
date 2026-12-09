/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
import TopologyByExample.Spaces.DoubleArrow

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
    | lower s hs => simpa using hl
    | upper s hs => simpa using hl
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
    | lower s hs => simpa using hu
    | upper s hs => simpa using hu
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
  · exact ⟨(p, q, false), by simp⟩
  · exact ⟨(p, q, true), by simp⟩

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
