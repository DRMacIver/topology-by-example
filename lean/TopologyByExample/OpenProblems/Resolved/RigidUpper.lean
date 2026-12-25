/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Resolved.RigidSubset
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.DomainTheoryProperties
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Order
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# A rigid injectively path connected space that is not a `d`-space

There is a strictly increasing left-continuous unbounded function `g` on the real line that jumps
at every rational number. Let `L` be a rigid dense subspace of the real line that contains the
rational numbers and the range of `g`. The open sets of the space are
the final segments of `L` without a least element. A homeomorphism is an order automorphism of `L`,
hence the identity. Two points are joined by an injective path that runs through the range of
`g` above both points. The set `L` is directed and has no upper bound.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.RigidSubset

open FrontierMined

/-! ### A function with dense jumps -/

private def coef (k : ℕ) : ℝ := (1 / 2) ^ k

private theorem coef_pos (k : ℕ) : 0 < coef k := by
  unfold coef
  positivity

open Classical in
private def term (e : ℕ → ℚ) (s : ℝ) (k : ℕ) : ℝ := if (e k : ℝ) < s then coef k else 0

private theorem term_nonneg (e : ℕ → ℚ) (s : ℝ) (k : ℕ) : 0 ≤ term e s k := by
  unfold term
  split
  · exact (coef_pos k).le
  · exact le_rfl

private theorem term_le (e : ℕ → ℚ) (s : ℝ) (k : ℕ) : term e s k ≤ coef k := by
  unfold term
  split
  · exact le_rfl
  · exact (coef_pos k).le

private theorem summable_term (e : ℕ → ℚ) (s : ℝ) : Summable (term e s) :=
  Summable.of_nonneg_of_le (term_nonneg e s) (term_le e s) summable_geometric_two

private theorem term_mono (e : ℕ → ℚ) {s t : ℝ} (h : s ≤ t) (k : ℕ) : term e s k ≤ term e t k := by
  by_cases hs : (e k : ℝ) < s
  · rw [term, term, ite_eq_left hs, ite_eq_left (hs.trans_le h)]
  · rw [term, ite_eq_right hs]
    exact term_nonneg _ _ _

private def jump (e : ℕ → ℚ) (s : ℝ) : ℝ := ∑' k, term e s k

private theorem jump_mono (e : ℕ → ℚ) : Monotone (jump e) := fun s t h ↦
  (summable_term e s).tsum_le_tsum (term_mono e h) (summable_term e t)

private theorem jump_nonneg (e : ℕ → ℚ) (s : ℝ) : 0 ≤ jump e s := tsum_nonneg (term_nonneg e s)

/-- The jump at the rational number `e k`. -/
private theorem jump_add_le (e : ℕ → ℚ) (k : ℕ) {t : ℝ} (h : (e k : ℝ) < t) :
    jump e (e k) + coef k ≤ jump e t := by
  have h1 : Summable fun j ↦ term e (e k) j + if j = k then coef k else 0 :=
    (summable_term e _).add (hasSum_ite_eq k _).summable
  have h2 : jump e (e k) + coef k = ∑' j, (term e (e k) j + if j = k then coef k else 0) := by
    rw [(summable_term e _).tsum_add (hasSum_ite_eq k _).summable, tsum_ite_eq]
    rfl
  rw [h2]
  refine h1.tsum_le_tsum (fun j ↦ ?_) (summable_term e t)
  by_cases hj : j = k
  · subst hj
    simp [term, h]
  · rw [ite_eq_right hj, add_zero]
    exact term_mono e h.le j

/-- A strictly increasing unbounded function that jumps at every rational number. -/
private def rise (e : ℕ → ℚ) (s : ℝ) : ℝ := s + jump e s

private theorem rise_strictMono (e : ℕ → ℚ) : StrictMono (rise e) := fun _ _ h ↦
  add_lt_add_of_lt_of_le h (jump_mono e h.le)

private theorem le_rise (e : ℕ → ℚ) (s : ℝ) : s ≤ rise e s :=
  le_add_of_nonneg_right (jump_nonneg e s)

private theorem rise_add_le (e : ℕ → ℚ) (k : ℕ) {t : ℝ} (h : (e k : ℝ) < t) :
    rise e (e k) + coef k ≤ rise e t := by
  have := jump_add_le e k h
  unfold rise
  linarith

/-- Lower semicontinuity. -/
private theorem isOpen_lt_jump (e : ℕ → ℚ) (a : ℝ) : IsOpen {s | a < jump e s} := by
  refine isOpen_iff_mem_nhds.mpr fun s hs ↦ ?_
  have h1 : Tendsto (fun F : Finset ℕ ↦ ∑ k ∈ F, term e s k) atTop (𝓝 (jump e s)) :=
    (summable_term e s).hasSum
  obtain ⟨F, hF⟩ := (h1.eventually_const_lt hs).exists
  have h2 : ∀ᶠ t in 𝓝 s, ∀ k ∈ F, (e k : ℝ) < s → (e k : ℝ) < t := by
    refine (Filter.eventually_all_finset F).mpr fun k _ ↦ ?_
    by_cases h : (e k : ℝ) < s
    · exact (lt_mem_nhds h).mono fun t ht _ ↦ ht
    · exact Eventually.of_forall fun t h' ↦ absurd h' h
  filter_upwards [h2] with t ht
  refine hF.trans_le ((Finset.sum_le_sum fun k hk ↦ ?_).trans
    ((summable_term e t).sum_le_tsum F fun k _ ↦ term_nonneg _ _ _))
  by_cases h : (e k : ℝ) < s
  · rw [term, term, ite_eq_left h, ite_eq_left (ht k hk h)]
  · rw [term, ite_eq_right h]
    exact term_nonneg _ _ _

private theorem isOpen_lt_rise (e : ℕ → ℚ) (a : ℝ) : IsOpen {s | a < rise e s} := by
  refine isOpen_iff_mem_nhds.mpr fun s hs ↦ ?_
  have hs' : a < s + jump e s := hs
  have h1 := (isOpen_lt_jump e (jump e s - (s + jump e s - a) / 2)).mem_nhds
    (show jump e s - (s + jump e s - a) / 2 < jump e s by linarith)
  filter_upwards [h1, lt_mem_nhds (show s - (s + jump e s - a) / 2 < s by linarith)] with t ht ht'
  have ht1 : jump e s - (s + jump e s - a) / 2 < jump e t := ht
  change a < t + jump e t
  linarith

/-- Every nonempty open set contains an interval that the function misses. -/
private theorem exists_gap {e : ℕ → ℚ} (he : Function.Surjective e) {O : Set ℝ}
    (hO : IsOpen O) (hne : O.Nonempty) :
    ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ O ∧ Disjoint (Ioo a b) (range (rise e)) := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨a, b, hab, h⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hO.mem_nhds hx)
  by_cases h1 : ∃ s t, s < t ∧ rise e s ∈ Ioo a b ∧ rise e t ∈ Ioo a b
  · obtain ⟨s, t, hst, hs, ht⟩ := h1
    obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hst
    obtain ⟨k, rfl⟩ := he q
    refine ⟨rise e (e k), rise e (e k) + coef k, by linarith [coef_pos k],
      (Ioo_subset_Ioo ?_ ?_).trans h, disjoint_left.mpr ?_⟩
    · linarith [rise_strictMono e hq, hs.1]
    · linarith [rise_add_le e k hq', ht.2]
    · rintro _ hy ⟨r, rfl⟩
      rcases le_or_gt r (e k) with hr | hr
      · linarith [(rise_strictMono e).monotone hr, hy.1]
      · linarith [rise_add_le e k hr, hy.2]
  · push Not at h1
    by_cases h2 : ∃ s, rise e s ∈ Ioo a b
    · obtain ⟨s, hs⟩ := h2
      refine ⟨rise e s, b, hs.2, (Ioo_subset_Ioo hs.1.le le_rfl).trans h,
        disjoint_left.mpr ?_⟩
      rintro _ hy ⟨t, rfl⟩
      exact h1 s t ((rise_strictMono e).lt_iff_lt.mp hy.1) hs ⟨hs.1.trans hy.1, hy.2⟩
    · push Not at h2
      refine ⟨a, b, hab.1.trans hab.2, h, disjoint_left.mpr ?_⟩
      rintro _ hy ⟨s, rfl⟩
      exact h2 s hy

/-! ### The space -/

/-- The set `L` with the final segments without a least element as open sets. -/
private structure Up (L : Set ℝ) : Type where
  pt : L

private instance (L : Set ℝ) : TopologicalSpace (Up L) where
  IsOpen U := ∀ p ∈ U, ∃ a < p.pt.val, ∀ q : Up L, a < q.pt.val → q ∈ U
  isOpen_univ p _ := ⟨p.pt.val - 1, sub_one_lt _, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV p hp := by
    obtain ⟨a, ha, h⟩ := hU p hp.1
    obtain ⟨b, hb, h'⟩ := hV p hp.2
    exact ⟨max a b, max_lt ha hb, fun q hq ↦
      ⟨h q ((le_max_left _ _).trans_lt hq), h' q ((le_max_right _ _).trans_lt hq)⟩⟩
  isOpen_sUnion S hS p := fun ⟨U, hU, hp⟩ ↦ by
    obtain ⟨a, ha, h⟩ := hS U hU p hp
    exact ⟨a, ha, fun q hq ↦ ⟨U, hU, h q hq⟩⟩

variable {L : Set ℝ}

private theorem isOpen_gt (a : ℝ) : IsOpen {p : Up L | a < p.pt.val} := by
  intro p hp
  exact ⟨a, hp, fun _ h ↦ h⟩

private theorem continuous_of {Z : Type} [TopologicalSpace Z] {f : Z → Up L}
    (h : ∀ a : ℝ, IsOpen {z | a < (f z).pt.val}) : Continuous f := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  obtain ⟨a, ha, h'⟩ := hU _ hz
  exact mem_of_superset ((h a).mem_nhds ha) fun w hw ↦ h' _ hw

/-- Continuous maps are monotone. -/
private theorem monotone_of_continuous {f : Up L → Up L} (hf : Continuous f) {p q : Up L}
    (h : p.pt.val ≤ q.pt.val) : (f p).pt.val ≤ (f q).pt.val := by
  by_contra! h1
  obtain ⟨a, ha, h2⟩ := (isOpen_gt (f q).pt.val).preimage hf p h1
  exact lt_irrefl _ (show (f q).pt.val < (f q).pt.val from h2 q (ha.trans_le h))

private theorem rigidSpace [OrderTopology L] (hr : TopologyByExample.RigidSpace L) :
    TopologyByExample.RigidSpace (Up L) where
  out h := by
    let e : L ≃o L :=
      { toFun := fun x ↦ (h ⟨x⟩).pt
        invFun := fun x ↦ (h.symm ⟨x⟩).pt
        left_inv := fun x ↦ congrArg Up.pt (h.symm_apply_apply ⟨x⟩)
        right_inv := fun x ↦ congrArg Up.pt (h.apply_symm_apply ⟨x⟩)
        map_rel_iff' := fun {x y} ↦ by
          refine ⟨fun hxy ↦ ?_, fun hxy ↦ monotone_of_continuous h.continuous hxy⟩
          have h1 := monotone_of_continuous h.symm.continuous (p := h ⟨x⟩) (q := h ⟨y⟩) hxy
          rwa [h.symm_apply_apply, h.symm_apply_apply] at h1 }
    have h1 := hr.out e.toHomeomorph
    refine Homeomorph.ext fun p ↦ ?_
    exact congrArg Up.mk (congrArg (fun k : L ≃ₜ L ↦ k p.pt) h1)

/-- A path from a point to a larger point that stays above both of them in between. -/
private theorem exists_path (e : ℕ → ℚ) (hL : range (rise e) ⊆ L) {p q : Up L}
    (hpq : p.pt.val < q.pt.val) : ∃ γ : Path p q, Function.Injective γ := by
  classical
  let g : unitInterval → Up L := fun s ↦
    if s = 0 then p else if s = 1 then q else ⟨⟨rise e (q.pt.val + s), hL (mem_range_self _)⟩⟩
  have g0 : g 0 = p := ite_eq_left rfl
  have g1 : g 1 = q := (ite_eq_right one_ne_zero).trans (ite_eq_left rfl)
  have gs (s : unitInterval) (h0 : s ≠ 0) (h1 : s ≠ 1) :
      (g s).pt.val = rise e (q.pt.val + s) :=
    congrArg (fun r : Up L ↦ r.pt.val) ((ite_eq_right h0).trans (ite_eq_right h1))
  have hgt (s : unitInterval) (h0 : s ≠ 0) (h1 : s ≠ 1) : q.pt.val < (g s).pt.val := by
    rw [gs s h0 h1]
    exact (lt_add_of_pos_right _ (unitInterval.pos_iff_ne_zero.mpr h0)).trans_le (le_rise e _)
  have hcont : Continuous g := by
    refine continuous_of fun a ↦ ?_
    rcases lt_or_ge a p.pt.val with ha | ha
    · convert isOpen_univ using 1
      refine eq_univ_of_forall fun s ↦ ?_
      change a < (g s).pt.val
      by_cases h0 : s = 0
      · rwa [h0, g0]
      by_cases h1 : s = 1
      · rw [h1, g1]
        exact ha.trans hpq
      · exact (ha.trans hpq).trans (hgt s h0 h1)
    rcases lt_or_ge a q.pt.val with ha' | ha'
    · convert (isClosed_singleton (x := (0 : unitInterval))).isOpen_compl using 1
      ext s
      change a < (g s).pt.val ↔ s ≠ 0
      refine ⟨fun h h0 ↦ ?_, fun h0 ↦ ?_⟩
      · rw [h0, g0] at h
        exact ha.not_gt h
      · by_cases h1 : s = 1
        · rwa [h1, g1]
        · exact ha'.trans (hgt s h0 h1)
    · have h2 : IsOpen {s : unitInterval | a < rise e (q.pt.val + s)} :=
        (isOpen_lt_rise e a).preimage (continuous_const.add continuous_subtypeVal)
      convert ((isClosed_singleton (x := (0 : unitInterval))).isOpen_compl.inter
        (isClosed_singleton (x := (1 : unitInterval))).isOpen_compl).inter h2 using 1
      ext s
      change a < (g s).pt.val ↔ (s ≠ 0 ∧ s ≠ 1) ∧ a < rise e (q.pt.val + s)
      by_cases h0 : s = 0
      · subst h0
        rw [g0]
        exact ⟨fun h ↦ absurd h ha.not_gt, fun h ↦ absurd rfl h.1.1⟩
      by_cases h1 : s = 1
      · subst h1
        rw [g1]
        exact ⟨fun h ↦ absurd h ha'.not_gt, fun h ↦ absurd rfl h.1.2⟩
      · rw [gs s h0 h1]
        exact ⟨fun h ↦ ⟨⟨h0, h1⟩, h⟩, fun h ↦ h.2⟩
  refine ⟨⟨⟨g, hcont⟩, g0, g1⟩, fun s t hst ↦ ?_⟩
  have hst' : g s = g t := hst
  have aux (s t : unitInterval) (hst : g s = g t) (h : s = 0 ∨ s = 1) : s = t := by
    by_contra hne
    by_cases h0 : t = 0
    · rcases h with rfl | rfl
      · exact hne h0.symm
      · rw [h0, g0, g1] at hst
        exact hpq.ne (by rw [hst])
    by_cases h1 : t = 1
    · rcases h with rfl | rfl
      · rw [h1, g0, g1] at hst
        exact hpq.ne (by rw [hst])
      · exact hne h1.symm
    have h2 := hgt t h0 h1
    rcases h with rfl | rfl
    · rw [← hst, g0] at h2
      exact hpq.not_gt h2
    · rw [← hst, g1] at h2
      exact lt_irrefl _ h2
  by_cases hs : s = 0 ∨ s = 1
  · exact aux s t hst' hs
  by_cases ht : t = 0 ∨ t = 1
  · exact (aux t s hst'.symm ht).symm
  rw [not_or] at hs ht
  have h3 : rise e (q.pt.val + s) = rise e (q.pt.val + t) := by
    rw [← gs s hs.1 hs.2, ← gs t ht.1 ht.2, hst']
  exact Subtype.ext (add_left_cancel ((rise_strictMono e).injective h3))

private theorem not_dSpace (hL : Dense L) : ¬ DSpace (Up L) := by
  intro h
  have hle {p q : Up L} (hpq : p.pt.val ≤ q.pt.val) : SpecLE p q := by
    refine mem_closure_iff.mpr fun U hU hp ↦ ⟨q, ?_, rfl⟩
    obtain ⟨a, ha, h'⟩ := hU p hp
    exact h' q (ha.trans_le hpq)
  obtain ⟨x, hx, -⟩ := hL.exists_gt 0
  obtain ⟨s, hs, -⟩ := h.exists_lub_and_mem_closure univ ⟨⟨⟨x, hx⟩⟩, trivial⟩
    fun p _ q _ ↦ by
      rcases le_total p.pt.val q.pt.val with h | h
      · exact ⟨q, trivial, hle h, hle le_rfl⟩
      · exact ⟨p, trivial, hle le_rfl, hle h⟩
  obtain ⟨y, hy, hxy⟩ := hL.exists_gt s.pt.val
  have h1 : (⟨⟨y, hy⟩⟩ : Up L) ∈ closure {s} := hs.1 _ trivial
  obtain ⟨r, hr, hr'⟩ := mem_closure_iff.mp h1 _ (isOpen_gt s.pt.val) hxy
  rw [mem_singleton_iff.mp hr'] at hr
  exact lt_irrefl _ (show s.pt.val < s.pt.val from hr)

/-- A rigid space in which any two points are joined by an injective path, and which is not a
`d`-space. -/
public theorem op10725 : Curated100Frontier10725 := by
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  let d : ℕ → ℝ := fun n ↦ (e n : ℝ)
  have hd : DenseRange d := Rat.isDenseEmbedding_coe_real.dense.comp he.denseRange
    Rat.continuous_coe_real
  have hlarge : ∀ O : Set ℝ, IsOpen O → O.Nonempty →
      𝔠 ≤ #(O \ (range d ∪ range (rise e)) : Set ℝ) := by
    intro O hO hne
    obtain ⟨a, b, hab, hsub, hdis⟩ := exists_gap he hO hne
    have h1 : 𝔠 ≤ #(Ioo a b \ range d : Set ℝ) := by
      by_contra! h
      have h2 := Cardinal.le_mk_sdiff_add_mk (Ioo a b) (range d)
      rw [Cardinal.mk_Ioo_real hab] at h2
      exact h2.not_gt (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum h
        ((countable_range d).le_aleph0.trans_lt Cardinal.aleph0_lt_continuum))
    exact h1.trans (Cardinal.mk_le_mk_of_subset fun x hx ↦
      ⟨hsub hx.1, not_or.mpr ⟨hx.2, disjoint_left.mp hdis hx.1⟩⟩)
  obtain ⟨L, hCL, hr, -, -⟩ := exists_rigid Cardinal.mk_real.le hd subset_union_left hlarge
  have hdense : Dense L := hd.mono (subset_union_left.trans hCL)
  have : OrderTopology L := induced_orderTopology Subtype.val Iff.rfl fun {x y} h ↦ by
    obtain ⟨z, hz, h1⟩ := hdense.exists_between h
    exact ⟨⟨z, hz⟩, h1⟩
  have hR : range (rise e) ⊆ L := subset_union_right.trans hCL
  refine ⟨Up L, inferInstance, ⟨fun p q hpq ↦ ?_⟩, rigidSpace hr, not_dSpace hdense⟩
  have hne : p.pt.val ≠ q.pt.val := fun h ↦ hpq (congrArg Up.mk (Subtype.ext h))
  rcases lt_or_gt_of_ne hne with h | h
  · exact exists_path e hR h
  · obtain ⟨γ, hγ⟩ := exists_path e hR h
    exact ⟨γ.symm, hγ.comp unitInterval.symm_bijective.injective⟩

end TopologyByExample.OpenProblems.Resolved.RigidSubset
