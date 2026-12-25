/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ExpandableNetwork
public import TopologyByExample.Spaces.DoubleArrow
import all TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblems

/-!
# The function space of the double arrow has an expandable network

Let `K` be the double arrow space. A cell of `C_p(K)` is given by two points `p`, `s` from a
countable set and rational data. It consists either of the functions with values in one small
closed interval on `[p, s]`, or, for each jump `b ⋖ c` of `K` in `[p, s]`, of the functions
with values in one small closed interval on `[p, b]` and in another one, far from it, on
`[c, s]`. For fixed data the second kind is a discrete family indexed by the jumps: a
continuous function which does not itself jump in this way has a neighbourhood missing all
members, and otherwise its own jump determines the index. The family has a point-finite open
expansion because a continuous function has only finitely many jumps of a given size. Finite
intersections of cells form a network.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.OpenProblems.Resolved.DoubleArrowNetwork

open ExpandableNetwork TkachukCpOpenProblems DoubleArrow
open Solutions.TbeOp1450 (exists_jump jump_unique)
open Solutions.TbeOp1450.DA (exists_between_lower exists_between_upper)

/-- The double arrow space. -/
local notation "K" => DoubleArrow

theorem continuous_eval (x : K) : Continuous fun f : CpSpace K ↦ f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-! ### Jumps of a continuous function -/

/-- A continuous function has only finitely many jumps from one closed set to another closed set
disjoint from it. -/
theorem finite_jumps {f : K → ℝ} (hf : Continuous f) {A B : Set ℝ} (hA : IsClosed A)
    (hB : IsClosed B) (hAB : Disjoint A B) :
    {i : K × K | i.1 ⋖ i.2 ∧ f i.1 ∈ A ∧ f i.2 ∈ B}.Finite := by
  set S := {i : K × K | i.1 ⋖ i.2 ∧ f i.1 ∈ A ∧ f i.2 ∈ B}
  have hinj : InjOn Prod.fst S := by
    rintro ⟨b, c⟩ hi ⟨b', c'⟩ hj (rfl : b = b')
    exact Prod.ext rfl (hi.1.unique_right hj.1)
  by_contra hS
  have hinf : (Prod.fst '' S).Infinite := Set.Infinite.image hinj hS
  obtain ⟨z, hz⟩ := hinf.exists_accPt_principal
  rw [accPt_iff_nhds] at hz
  by_cases hzA : f z ∈ A
  · have hzB : f z ∉ B := fun h ↦ hAB.ne_of_mem hzA h rfl
    set O := ordConnectedComponent (f ⁻¹' Bᶜ) z
    have hO : O ∈ 𝓝 z := ordConnectedComponent_mem_nhds.2
      ((hB.isOpen_compl.preimage hf).mem_nhds hzB)
    have hOc : O.OrdConnected := inferInstance
    have hOB : O ⊆ f ⁻¹' Bᶜ := ordConnectedComponent_subset
    obtain ⟨b, ⟨hbO, ⟨⟨_, c⟩, hi, rfl⟩⟩, hbz⟩ := hz O hO
    obtain ⟨b', ⟨⟨hbO', hne⟩, ⟨⟨_, c'⟩, hi', rfl⟩⟩, -⟩ :=
      hz (O \ {_}) (Filter.inter_mem hO (isOpen_compl_singleton.mem_nhds hbz.symm))
    rcases lt_or_gt_of_ne (show _ ≠ _ from hne) with h | h
    · exact hOB (hOc.out hbO' hbO ⟨hi'.1.1.le, hi'.1.ge_of_gt h⟩) hi'.2.2
    · exact hOB (hOc.out hbO hbO' ⟨hi.1.1.le, hi.1.ge_of_gt h⟩) hi.2.2
  · obtain ⟨b, ⟨hb, ⟨i, hi, rfl⟩⟩, -⟩ := hz _ ((hA.isOpen_compl.preimage hf).mem_nhds hzA)
    exact hb hi.2.1

/-! ### The cells -/

/-- Functions with values near `v` on `[p, s]`; the index is a dummy. -/
def flatN (p s : K) (v δ : ℝ) (i : K × K) : Set (CpSpace K) :=
  {f | i = (p, p) ∧ ∀ x ∈ Icc p s, f.val x ∈ closedBall v δ}

/-- The expansion of `flatN`. -/
def flatG (p : K) (i : K × K) : Set (CpSpace K) := {_f | i = (p, p)}

/-- Functions with values near `v` on `[p, b]` and near `w` on `[c, s]`, for a jump
`i = (b, c)`. -/
def jumpN (p s : K) (v w δ : ℝ) (i : K × K) : Set (CpSpace K) :=
  {f | (i.1 ⋖ i.2 ∧ p ≤ i.1 ∧ i.2 ≤ s ∧ 0 < δ ∧ 4 * δ < |v - w|) ∧
    (∀ x ∈ Icc p i.1, f.val x ∈ closedBall v δ) ∧ ∀ x ∈ Icc i.2 s, f.val x ∈ closedBall w δ}

/-- The expansion of `jumpN`. -/
def jumpG (v w δ : ℝ) (i : K × K) : Set (CpSpace K) :=
  {f | (i.1 ⋖ i.2 ∧ 0 < δ ∧ 4 * δ < |v - w|) ∧
    f.val i.1 ∈ ball v (2 * δ) ∧ f.val i.2 ∈ ball w (2 * δ)}

theorem disjoint_closedBall {v w δ ε : ℝ} (hε : ε ≤ 2 * δ) (h : 4 * δ < |v - w|) :
    Disjoint (closedBall v ε) (closedBall w ε) :=
  closedBall_disjoint_closedBall (by rw [Real.dist_eq]; linarith)

theorem isClosed_forall (J : Set K) (v δ : ℝ) :
    IsClosed {f : CpSpace K | ∀ x ∈ J, f.val x ∈ closedBall v δ} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
    isClosed_closedBall.preimage (continuous_eval x)

theorem expandable_flat (p s : K) (v δ : ℝ) : Expandable (flatN p s v δ) (flatG p) where
  closed i := isClosed_const.inter (isClosed_forall _ _ _)
  discrete f := ⟨univ, isOpen_univ, mem_univ _, by
    rintro i j ⟨_, -, hi, -⟩ ⟨_, -, hj, -⟩
    exact hi.trans hj.symm⟩
  isOpen i := isOpen_const
  subset i f hf := hf.1
  finite f := finite_singleton _

theorem expandable_jump (p s : K) (v w δ : ℝ) :
    Expandable (jumpN p s v w δ) (jumpG v w δ) where
  closed i := isClosed_const.inter ((isClosed_forall _ _ _).inter (isClosed_forall _ _ _))
  discrete g := by
    -- an open set disjoint from every member
    have key : ∀ U : Set (CpSpace K), IsOpen U → g ∈ U → (∀ i, ∀ f ∈ jumpN p s v w δ i, f ∉ U) →
        ∃ U, IsOpen U ∧ g ∈ U ∧ ∀ i j, (U ∩ jumpN p s v w δ i).Nonempty →
          (U ∩ jumpN p s v w δ j).Nonempty → i = j := fun U hU hg h ↦
      ⟨U, hU, hg, fun i _ ⟨f, hf, hf'⟩ ↦ (h i f hf' hf).elim⟩
    by_cases hd : p ≤ s ∧ 0 < δ ∧ 4 * δ < |v - w|
    swap
    · refine key univ isOpen_univ (mem_univ _) fun i f hf ↦ (hd ⟨?_, hf.1.2.2.2⟩).elim
      exact hf.1.2.1.trans (hf.1.1.1.le.trans hf.1.2.2.1)
    obtain ⟨hps, hδ, hvw⟩ := hd
    have hdis : Disjoint (closedBall v δ) (closedBall w δ) :=
      disjoint_closedBall (by linarith) hvw
    have hop : ∀ (x : K) (A : Set ℝ), IsClosed A → IsOpen {f : CpSpace K | f.val x ∉ A} :=
      fun x A hA ↦ hA.isOpen_compl.preimage (continuous_eval x)
    by_cases h1 : g.val p ∈ closedBall v δ
    swap
    · exact key _ (hop p _ isClosed_closedBall) h1 fun i f hf hfU ↦
        hfU (hf.2.1 p ⟨le_rfl, hf.1.2.1⟩)
    by_cases h2 : g.val s ∈ closedBall w δ
    swap
    · exact key _ (hop s _ isClosed_closedBall) h2 fun i f hf hfU ↦
        hfU (hf.2.2 s ⟨hf.1.2.2.1, le_rfl⟩)
    by_cases h3 : ∀ x ∈ Icc p s, g.val x ∈ closedBall v δ ∪ closedBall w δ
    swap
    · push Not at h3
      obtain ⟨x, hx, hxg⟩ := h3
      refine key _ (hop x _ (isClosed_closedBall.union isClosed_closedBall)) hxg
        fun i f hf hfU ↦ hfU ?_
      rcases le_or_gt x i.1 with h | h
      · exact .inl (hf.2.1 x ⟨hx.1, h⟩)
      · exact .inr (hf.2.2 x ⟨hf.1.1.ge_of_gt h, hx.2⟩)
    obtain ⟨b, c, hbc, hpb, hcs, hgb, hgc⟩ := exists_jump g.val g.property isClosed_closedBall
      isClosed_closedBall hdis hps h3 h1 h2
    refine ⟨{f | f.val b ∉ closedBall w δ} ∩ {f | f.val c ∉ closedBall v δ},
      (hop b _ isClosed_closedBall).inter (hop c _ isClosed_closedBall),
      ⟨fun h ↦ hdis.ne_of_mem hgb h rfl, fun h ↦ hdis.ne_of_mem h hgc rfl⟩, ?_⟩
    have huniq : ∀ i, ((({f | f.val b ∉ closedBall w δ} ∩ {f | f.val c ∉ closedBall v δ}) :
        Set (CpSpace K)) ∩ jumpN p s v w δ i).Nonempty → i = (b, c) := by
      rintro ⟨b', c'⟩ ⟨f, ⟨hfb, hfc⟩, hf⟩
      have hb : b = b' := jump_unique f.val hbc hf.1.1 hpb hcs hf.2.1 hf.2.2 hfb hfc
      subst hb
      exact Prod.ext rfl (hf.1.1.unique_right hbc)
    exact fun i j hi hj ↦ (huniq i hi).trans (huniq j hj).symm
  isOpen i := isOpen_const.inter ((isOpen_ball.preimage (continuous_eval _)).inter
    (isOpen_ball.preimage (continuous_eval _)))
  subset i f hf := by
    obtain ⟨⟨hi, hp, hs, hδ, hvw⟩, hv, hw⟩ := hf
    have h2 : δ < 2 * δ := by linarith
    exact ⟨⟨hi, hδ, hvw⟩, closedBall_subset_ball h2 (hv _ ⟨hp, le_rfl⟩),
      closedBall_subset_ball h2 (hw _ ⟨le_rfl, hs⟩)⟩
  finite f := by
    by_cases hd : 4 * δ < |v - w|
    · refine (finite_jumps f.property isClosed_closedBall isClosed_closedBall
        (disjoint_closedBall le_rfl hd)).subset fun i hi ↦ ?_
      exact ⟨hi.1.1, ball_subset_closedBall hi.2.1, ball_subset_closedBall hi.2.2⟩
    · exact finite_empty.subset fun i hi ↦ hd hi.1.2.2

/-! ### Cells form a network -/

/-- A countable set of possible end points of cells. -/
theorem exists_endpoints : ∃ P : Set K, P.Countable ∧ upper 0 zero_lt_one ∈ P ∧
    lower 1 zero_lt_one ∈ P ∧
    (∀ (a : unitInterval) (ha : 0 < a), ∀ O ∈ 𝓝 (lower a ha),
      ∃ p ∈ P, p ≤ lower a ha ∧ Icc p (lower a ha) ⊆ O) ∧
    ∀ (a : unitInterval) (ha : a < 1), ∀ O ∈ 𝓝 (upper a ha),
      ∃ s ∈ P, upper a ha ≤ s ∧ Icc (upper a ha) s ⊆ O := by
  obtain ⟨Q, hQc, hQd⟩ := exists_countable_dense K
  refine ⟨insert (upper 0 zero_lt_one) (insert (lower 1 zero_lt_one) Q),
    (hQc.insert _).insert _, mem_insert _ _, mem_insert_of_mem _ (mem_insert _ _),
    fun a ha O hO ↦ ?_, fun a ha O hO ↦ ?_⟩
  · obtain ⟨l, hl, hlO⟩ := exists_Ioc_subset_of_mem_nhds hO
      ⟨upper 0 zero_lt_one, upper_lt_lower.2 ha⟩
    obtain ⟨p, hp, hpQ⟩ := hQd.inter_open_nonempty _ isOpen_Ioo (exists_between_lower ha hl)
    exact ⟨p, mem_insert_of_mem _ (mem_insert_of_mem _ hpQ), hp.2.le,
      fun y hy ↦ hlO ⟨hp.1.trans_le hy.1, hy.2⟩⟩
  · obtain ⟨u, hu, huO⟩ := exists_Ico_subset_of_mem_nhds hO
      ⟨lower 1 zero_lt_one, upper_lt_lower.2 ha⟩
    obtain ⟨s, hs, hsQ⟩ := hQd.inter_open_nonempty _ isOpen_Ioo (exists_between_upper ha hu)
    exact ⟨s, mem_insert_of_mem _ (mem_insert_of_mem _ hsQ), hs.1.le,
      fun y hy ↦ huO ⟨hy.1, hy.2.trans_lt hs.2⟩⟩

/-- Rational centre and radius for a small closed ball around the values near `r`. -/
theorem exists_rat_ball (r : ℝ) {ε : ℝ} (hε : 0 < ε) : ∃ v δ : ℚ, (0 : ℝ) < δ ∧ δ < ε ∧
    |r - v| < δ / 2 := by
  obtain ⟨δ, hδ0, hδ⟩ := exists_rat_btwn hε
  obtain ⟨v, hv1, hv2⟩ := exists_rat_btwn (show r - δ / 2 < r + δ / 2 by linarith)
  exact ⟨v, δ, hδ0, hδ, abs_lt.2 ⟨by linarith, by linarith⟩⟩

/-- The function space of the double arrow has an expandable network. -/
theorem hasExpandableNetwork_cp : HasExpandableNetwork (CpSpace K) := by
  obtain ⟨P, hPc, h0P, h1P, hleft, hright⟩ := exists_endpoints
  have : Countable P := hPc.to_subtype
  let N : (P × P × ℚ × ℚ) ⊕ (P × P × ℚ × ℚ × ℚ) → K × K → Set (CpSpace K) :=
    Sum.elim (fun d ↦ flatN d.1 d.2.1 d.2.2.1 d.2.2.2)
      fun d ↦ jumpN d.1 d.2.1 d.2.2.1 d.2.2.2.1 d.2.2.2.2
  let G : (P × P × ℚ × ℚ) ⊕ (P × P × ℚ × ℚ × ℚ) → K × K → Set (CpSpace K) :=
    Sum.elim (fun d ↦ flatG d.1) fun d ↦ jumpG d.2.2.1 d.2.2.2.1 d.2.2.2.2
  have hNG : ∀ c, Expandable (N c) (G c) := by
    rintro (d | d)
    · exact expandable_flat _ _ _ _
    · exact expandable_jump _ _ _ _ _
  -- one cell controls the value at one point
  have hcell : ∀ (f : CpSpace K) (x : K) (O : Set ℝ), IsOpen O → f.val x ∈ O →
      ∃ c i, f ∈ N c i ∧ ∀ g ∈ N c i, g.val x ∈ O := by
    intro f x O hO hx
    obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.1 hO _ hx
    have hnear : ∀ (y : K) (η : ℝ), 0 < η → f.val ⁻¹' ball (f.val y) η ∈ 𝓝 y := fun y η hη ↦
      (isOpen_ball.preimage f.property).mem_nhds (mem_ball_self hη)
    -- flat cells
    have hflat : (∀ η > 0, ∃ p ∈ P, ∃ s ∈ P, p ≤ x ∧ x ≤ s ∧
        ∀ y ∈ Icc p s, |f.val y - f.val x| < η) →
        ∃ c i, f ∈ N c i ∧ ∀ g ∈ N c i, g.val x ∈ O := fun h ↦ by
      obtain ⟨v, δ, hδ, hδε, hv⟩ := exists_rat_ball (f.val x) (half_pos hε)
      obtain ⟨p, hp, s, hs, hpx, hxs, hps⟩ := h (δ / 2) (by positivity)
      refine ⟨.inl (⟨p, hp⟩, ⟨s, hs⟩, v, δ), (p, p), ⟨rfl, fun y hy ↦ ?_⟩, fun g hg ↦ hεO ?_⟩
      · have h1 := abs_lt.1 (hps y hy)
        have h2 := abs_lt.1 hv
        rw [mem_closedBall, Real.dist_eq]
        exact abs_le.2 ⟨by linarith, by linarith⟩
      · have h1 := hg.2 x ⟨hpx, hxs⟩
        rw [mem_closedBall, Real.dist_eq] at h1
        have h1 := abs_le.1 h1
        have h2 := abs_lt.1 hv
        dsimp only at h1
        rw [mem_ball, Real.dist_eq]
        exact abs_lt.2 ⟨by linarith, by linarith⟩
    -- the neighbourhood of a jump
    have hjump : ∀ (a : unitInterval) (h0 : 0 < a) (h1 : a < 1), x = lower a h0 ∨ x = upper a h1 →
        ∃ c i, f ∈ N c i ∧ ∀ g ∈ N c i, g.val x ∈ O := by
      intro a h0 h1 hxa
      have hcov : lower a h0 ⋖ upper a h1 := lower_covBy_upper
      by_cases heq : f.val (lower a h0) = f.val (upper a h1)
      · have hfx : f.val x = f.val (lower a h0) := by
          rcases hxa with rfl | rfl
          · rfl
          · exact heq.symm
        refine hflat fun η hη ↦ ?_
        obtain ⟨p, hp, hpa, hpO⟩ := hleft a h0 _ (hnear _ η hη)
        obtain ⟨s, hs, has, hsO⟩ := hright a h1 _ (hnear _ η hη)
        refine ⟨p, hp, s, hs, ?_, ?_, fun y hy ↦ ?_⟩
        · rcases hxa with rfl | rfl
          · exact hpa
          · exact hpa.trans hcov.1.le
        · rcases hxa with rfl | rfl
          · exact hcov.1.le.trans has
          · exact has
        · rw [hfx, ← Real.dist_eq]
          rcases le_or_gt y (lower a h0) with h | h
          · exact hpO ⟨hy.1, h⟩
          · rw [heq]
            exact hsO ⟨hcov.ge_of_gt h, hy.2⟩
      · have hgap : 0 < |f.val (lower a h0) - f.val (upper a h1)| := abs_pos.2 (sub_ne_zero.2 heq)
        obtain ⟨δ, hδ0, hδ'⟩ := exists_rat_btwn
          (lt_min (half_pos hε) (show 0 < |f.val (lower a h0) - f.val (upper a h1)| / 8 by
            positivity))
        have hδε := hδ'.trans_le (min_le_left _ _)
        have hδg := hδ'.trans_le (min_le_right _ _)
        obtain ⟨v, hv1, hv2⟩ := exists_rat_btwn
          (show f.val (lower a h0) - δ / 2 < f.val (lower a h0) + δ / 2 by linarith)
        obtain ⟨w, hw1, hw2⟩ := exists_rat_btwn
          (show f.val (upper a h1) - δ / 2 < f.val (upper a h1) + δ / 2 by linarith)
        obtain ⟨p, hp, hpa, hpO⟩ := hleft a h0 _ (hnear _ (δ / 2) (half_pos hδ0))
        obtain ⟨s, hs, has, hsO⟩ := hright a h1 _ (hnear _ (δ / 2) (half_pos hδ0))
        have hvw : 4 * (δ : ℝ) < |(v : ℝ) - w| := by
          have h3 := abs_sub_abs_le_abs_sub (f.val (lower a h0) - f.val (upper a h1)) (v - w)
          have h2 : |f.val (lower a h0) - f.val (upper a h1) - (v - w)| ≤ δ :=
            abs_le.2 ⟨by linarith, by linarith⟩
          linarith
        refine ⟨.inr (⟨p, hp⟩, ⟨s, hs⟩, v, w, δ), (lower a h0, upper a h1),
          ⟨⟨hcov, hpa, has, hδ0, hvw⟩, fun y hy ↦ ?_, fun y hy ↦ ?_⟩, fun g hg ↦ hεO ?_⟩
        · have h1 : |f.val y - f.val (lower a h0)| < δ / 2 := hpO hy
          have h1 := abs_lt.1 h1
          rw [mem_closedBall, Real.dist_eq]
          exact abs_le.2 ⟨by linarith, by linarith⟩
        · have h1 : |f.val y - f.val (upper a h1)| < δ / 2 := hsO hy
          have h1 := abs_lt.1 h1
          rw [mem_closedBall, Real.dist_eq]
          exact abs_le.2 ⟨by linarith, by linarith⟩
        · rw [mem_ball, Real.dist_eq]
          rcases hxa with rfl | rfl
          · have h1 := hg.2.1 (lower a h0) ⟨hpa, le_rfl⟩
            rw [mem_closedBall, Real.dist_eq] at h1
            have h1 := abs_le.1 h1
            dsimp only at h1
            exact abs_lt.2 ⟨by linarith, by linarith⟩
          · have h1 := hg.2.2 (upper a h1) ⟨le_rfl, has⟩
            rw [mem_closedBall, Real.dist_eq] at h1
            have h1 := abs_le.1 h1
            dsimp only at h1
            exact abs_lt.2 ⟨by linarith, by linarith⟩
    induction x using DoubleArrow.induction with
    | lower a ha =>
      rcases (unitInterval.le_one' (t := a)).lt_or_eq with h1 | rfl
      · exact hjump a ha h1 (.inl rfl)
      · refine hflat fun η hη ↦ ?_
        obtain ⟨p, hp, hpa, hpO⟩ := hleft 1 ha _ (hnear _ η hη)
        exact ⟨p, hp, _, h1P, hpa, le_rfl, fun y hy ↦ hpO hy⟩
    | upper a ha =>
      rcases (unitInterval.nonneg' (t := a)).lt_or_eq with h0 | rfl
      · exact hjump a h0 ha (.inr rfl)
      · refine hflat fun η hη ↦ ?_
        obtain ⟨s, hs, has, hsO⟩ := hright 0 ha _ (hnear _ η hη)
        exact ⟨_, h0P, s, hs, le_rfl, has, fun y hy ↦ hsO hy⟩
  refine hasExpandableNetwork_of_subbasic N G hNG fun f U hU hf ↦ ?_
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, huV⟩ := isOpen_pi_iff.1 hV _ hf
  choose c i hfc hcu using fun x : F ↦ hcell f x (u x) (hu x x.property).1 (hu x x.property).2
  refine ⟨F.card, fun k ↦ c (F.equivFin.symm k), fun k ↦ i (F.equivFin.symm k),
    mem_iInter.2 fun k ↦ hfc _, fun g hg ↦ huV fun x hx ↦ ?_⟩
  have h1 := mem_iInter.1 hg (F.equivFin ⟨x, hx⟩)
  simp only [Equiv.symm_apply_apply] at h1
  exact hcu ⟨x, hx⟩ g h1

end TopologyByExample.OpenProblems.Resolved.DoubleArrowNetwork

end
