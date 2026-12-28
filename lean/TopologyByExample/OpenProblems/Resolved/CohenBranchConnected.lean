/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenBranchGap
public import TopologyByExample.OpenProblems.Resolved.CohenBranchZero

/-!
# A connected product in the Cohen model

The interval charts have connected images. The gap estimates give
simultaneous reflection of finite tests on their product, which fails
complete normality by the same argument as for binary charts.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CohenProducts

open IntervalSplitting
namespace Segment

private theorem small_tests (D : Colouring) (x : Branch) (i : OmegaOne)
    (F : Finset Obs) (hF : Holds (raw values inside) x F)
    (hle : ∀ q ∈ F, q.1.1 ≤ i) :
    ∃ δ μ : ℝ, 0 < δ ∧ 0 < μ ∧ ∀ y, D.gap y (path x i) < μ →
      dist (D.read y (path x i)) (x.val i) < δ →
        Holds (fun z q ↦ inside (D.read z q.1) q.2) y F := by
  classical
  have hball (q : Obs) (hq : q ∈ F) :
      ∃ δ > 0, Metric.ball (x.val q.1.1) δ ⊆ {a | inside a q.2} :=
    Metric.isOpen_iff.mp (inside_open q.2) _ (hF q hq).2
  choose! ε hε he using hball
  obtain ⟨δ, hδ, hδε⟩ := exists_pos_le_finset F ε hε
  let bound (q : Obs) :=
    if h : q.1.1 < i then D.weight i ⟨q.1.1, h⟩ * δ else 1
  have hpos (q : Obs) : 0 < bound q := by
    unfold bound
    split
    · exact mul_pos (D.weight_pos _ _) hδ
    exact one_pos
  obtain ⟨μ, hμ, hm⟩ := exists_pos_le_finset F bound fun q _ ↦ hpos q
  refine ⟨δ, μ, hδ, hμ, fun y hg hy q hq ↦ he q hq ?_⟩
  change dist (D.read y q.1) (x.val q.1.1) < ε q
  apply lt_of_lt_of_le _ (hδε q hq)
  have hp : path x q.1.1 = q.1 := (hF q hq).1
  have hdist : dist (D.read y (path x q.1.1)) (x.val q.1.1) < δ := by
    rcases (hle q hq).lt_or_eq with hl | hl
    · apply D.dist_lt_of_gap ⟨q.1.1, hl⟩
      have hh := hg.trans_le (hm q hq)
      simpa only [bound, dite_eq_left hl] using hh
    rwa [hl]
  rwa [hp] at hdist

/-- The interval branch chart satisfies the two-factor lifting criterion. -/
def factor (s : Schedule path) (b : Bool) (f : Node → Ink) :
    Factor (tree values s inside) data.plan b f where
  top := (dye f).chart.topology
  test := data.test f
  along x q h := by
    have he := (dye f).along x q.1.1
    rw [show path x q.1.1 = q.1 from h.1] at he
    change inside ((dye f).read x q.1) q.2
    rw [he]
    exact h.2
  op q := by
    let _ := (dye f).chart.topology
    exact (inside_open q.2).preimage
      ((continuous_apply q.1).comp (dye f).chart.embedding.continuous)
  base := basic f
  change := data.alternative s b f
  adequate := enough f
  split Y K hm t ht hbr x hacc F hF hb he := by
    obtain ⟨q, hq, rfl⟩ := he
    let i := q.1.1
    have hp : path x i = q.1 := (hF q hq).1
    have hpre (G : Finset OmegaOne) (hg : ∀ j ∈ G, j < i) (δ : ℝ) (hδ : 0 < δ) :
        {y ∈ Y | Tests (dye f).read x G δ y}.Infinite := by
      obtain ⟨H, hH, hl, he⟩ := refine_tests (dye f) x G hδ
      have hlt (u : Obs) (hu : u ∈ H) : s.time (b, u.1) < s.time (b, q.1) := by
        have h₁ : path x u.1.1 = u.1 := (hH u hu).1
        have h₂ := s.earlier b x _ _ (hg _ (hl u hu))
        rwa [h₁, hp] at h₂
      apply (hacc H hH hlt).mono
      exact fun y hy ↦ ⟨hy.1, he y hy.2⟩
    have hle (u : Obs) (hu : u ∈ F) : u.1.1 ≤ i := by
      have h₁ : path x u.1.1 = u.1 := (hF u hu).1
      have hs : StrictMono (fun j ↦ s.time (b, path x j)) := fun _ _ h ↦ s.earlier b x _ _ h
      apply hs.le_iff_le.mp
      change s.time (b, path x u.1.1) ≤ s.time (b, path x i)
      rw [h₁, hp]
      exact hb u hu
    obtain ⟨δ, μ, hδ, hμ, hsmall⟩ := small_tests (dye f) x i F hF hle
    have hd := directions f hm x i (fun h ↦ ht (hp ▸ h)) hpre
    have hbright : Bright (f (path x i))
        (outputs (data.plan.dir f (path x i)) (raw values inside) Y K) := by
      rw [hp]
      exact hbr
    apply (at_plateau f _ hbright hd (x.val i) hδ hμ).mono
    exact fun y hy ↦ ⟨hy.1, hsmall y hy.2.1 hy.2.2⟩

end Segment

open CompactProfiles Forcing.SmallSplitting

private theorem connected_prod {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PreconnectedSpace X] [PreconnectedSpace Y] : PreconnectedSpace (X × Y) :=
  inferInstance

/-- TBE-OP-5928. A connected hereditarily separable compact product without
nontrivial convergent sequences or complete normality. -/
theorem op5928 (h : CohenHypothesis) : CompactProfile0011011000100000001000000001 := by
  obtain ⟨hc, S, hs⟩ := realHypothesis h
  have hb : #Branch = 𝔠 := card_branch.trans hc
  obtain ⟨s⟩ := scheduled Segment.values hb.le
  obtain ⟨f, hf⟩ := rich (B := tree Segment.values s Segment.inside) s rfl hc
    (stem_size Segment.values hb.le) hb.le (Segment.data.causal s) S hs
  let V (b) := Segment.factor s b (f b)
  have ht (b) : @T2Space Branch (V b).top := by
    let _ := (V b).top
    exact (Segment.dye (f b)).chart.embedding.t2Space
  have hp (b) : @PreconnectedSpace Branch (V b).top := by
    let _ := (V b).top
    let D := (Segment.dye (f b)).chart
    exact D.preconnectedSpace D.embedding
  obtain ⟨cp, tp, hm, hn, hd⟩ := @profile Branch Branch (V false).top (V true).top hb hb
    (Segment.dye (f false)).chart.compact (Segment.dye (f true)).chart.compact
    (ht false) (ht true) (single_noSeq V hf false) (single_noSeq V hf true)
    (single_hs V hf true)
  refine ⟨Branch × Branch, topology V, cp, tp, hm, hn, hd, product_hs V hf ?_,
    @connected_prod Branch Branch (V false).top (V true).top (hp false) (hp true)⟩
  intro b
  let _ := (V b).top
  have := ht b
  infer_instance

end TopologyByExample.OpenProblems.Resolved.CohenProducts
