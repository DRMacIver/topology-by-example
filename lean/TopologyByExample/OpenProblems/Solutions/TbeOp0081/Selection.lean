/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0081.Tree

/-!
# Selecting trees in reserved subsets of planar compacta

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter Metric
open TopologyByExample.OpenProblems.Solutions.TbeOp1242

namespace TopologyByExample.OpenProblems.TierS.Op0081

private theorem rational_strip {x : ℝ} {W : Set ℝ} (hW : W ∈ 𝓝 x) :
    ∃ U : Set ℝ, IsOpen U ∧ x ∈ U ∧ closure U ⊆ W ∧
      ∀ y, Irrational y → y ∈ closure U → y ∈ U := by
  obtain ⟨δ, hd, hs⟩ := Metric.mem_nhds_iff.mp hW
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (sub_lt_self x hd)
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (lt_add_of_pos_right x hd)
  refine ⟨Ioo a b, isOpen_Ioo, ⟨ha', hb⟩, ?_, ?_⟩
  · rw [closure_Ioo (ha'.trans hb).ne]
    intro y hy
    apply hs
    rw [mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hy.1], by linarith [hy.2]⟩
  · rw [closure_Ioo (ha'.trans hb).ne]
    intro y hi hy
    exact ⟨hy.1.lt_of_ne fun he ↦ hi ⟨a, he⟩, hy.2.lt_of_ne fun he ↦ hi ⟨b, he.symm⟩⟩

namespace Reserves

variable (R : Reserves) (S : Set (ℝ × ℝ)) (i : Obstacles)

private structure Node where
  d : ℝ × ℝ
  k : ℕ
  U : Set ℝ
  B : Set (ℝ × ℝ)
  good : d ∈ S ∩ R.C i
  layer : d.1 ∈ R.L k
  opened : IsOpen U
  clopen : ∀ y, Irrational y → y ∈ closure U → y ∈ U
  closed : IsClosed B
  center : d ∈ interior B
  strip : B ⊆ Prod.fst ⁻¹' U

variable {R S i}

private structure Child (p q : R.Node S i) (a n : ℕ) : Prop where
  nested : q.B ⊆ p.B
  sub : q.U ⊆ p.U
  away : Disjoint (closure q.U) (R.L p.k)
  small : q.B ⊆ ball q.d ((1 / 2 : ℝ) ^ a)
  narrow : q.U ⊆ ball q.d.1 ((1 / 2 : ℝ) ^ a)
  near : q.B ⊆ ball p.d ((1 / 2 : ℝ) ^ n)
  close : closure q.U ⊆ ball p.d.1 ((1 / 2 : ℝ) ^ n)

private theorem newChild (hs : Rich S) (p : R.Node S i) (a n : ℕ) {W : Set ℝ}
    (ho : IsOpen W) (hw : p.d.1 ∈ W) :
    ∃ q, Child p q a n ∧ q.U ⊆ W := by
  let V := interior p.B ∩ ball p.d ((1 / 2 : ℝ) ^ n) ∩ Prod.fst ⁻¹' W
  have hV : IsOpen V := (isOpen_interior.inter isOpen_ball).inter (ho.preimage continuous_fst)
  have hp : p.d ∈ V := ⟨⟨p.center, mem_ball_self (by positivity)⟩, hw⟩
  obtain ⟨z, ⟨hz, hC⟩, hS, hn, m, hm⟩ :=
    R.select S hs i V hV ⟨p.d, hp, p.good.2⟩ p.k
  have h₁ : z.1 ∈ ball p.d.1 ((1 / 2 : ℝ) ^ n) := by
    have hf := mem_ball.mp hz.1.2
    rw [Prod.dist_eq] at hf
    exact (max_lt_iff.mp hf).1
  have h₂ : z.1 ∈ p.U := p.strip (interior_subset hz.1.1)
  have h₃ : z.1 ∈ ball z.1 ((1 / 2 : ℝ) ^ a) := mem_ball_self (by positivity)
  obtain ⟨U, hu, huz, huc, hir⟩ := rational_strip
    (inter_mem (inter_mem (ho.mem_nhds hz.2) (p.opened.mem_nhds h₂))
      (inter_mem (inter_mem (isOpen_ball.mem_nhds h₁) (isOpen_ball.mem_nhds h₃))
        ((R.closed p.k).isOpen_compl.mem_nhds hn)))
  have h₄ : z ∈ ball z ((1 / 2 : ℝ) ^ a) := mem_ball_self (by positivity)
  obtain ⟨δ, hd, hb⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (inter_mem (inter_mem (hV.mem_nhds hz) (isOpen_ball.mem_nhds h₄))
      ((hu.preimage continuous_fst).mem_nhds (show z ∈ Prod.fst ⁻¹' U from huz)))
  refine ⟨⟨z, m, U, closedBall z δ, ⟨hS, hC⟩, hm, hu, hir, isClosed_closedBall,
    mem_interior_iff_mem_nhds.mpr (closedBall_mem_nhds _ hd), fun _ h ↦ (hb h).2⟩,
    ⟨fun _ h ↦ interior_subset (hb h).1.1.1.1, fun _ h ↦ (huc (subset_closure h)).1.2,
      disjoint_left.mpr fun _ h ↦ (huc h).2.2, fun _ h ↦ (hb h).1.2,
      fun _ h ↦ (huc (subset_closure h)).2.1.2, fun _ h ↦ (hb h).1.1.1.2,
      fun _ h ↦ (huc h).2.1.1⟩, fun _ h ↦ (huc (subset_closure h)).1.1⟩

private theorem children (hs : Rich S) (p : R.Node S i) (a : ℕ) :
    ∃ f : ℕ → R.Node S i, (∀ n, Child p (f n) a n) ∧
      Pairwise (Disjoint on fun n ↦ (f n).U) := by
  let P (x : ℕ × R.Node S i) := Child p x.2 a x.1
  let r (x y : ℕ × R.Node S i) := x.1 < y.1 ∧ Disjoint x.2.U y.2.U
  have h (s : Finset (ℕ × R.Node S i)) (h : ∀ x ∈ s, P x) : ∃ y, P y ∧ ∀ x ∈ s, r x y := by
    let W := (⋃ x ∈ s, closure x.2.U)ᶜ
    have ho : IsOpen W := (s.finite_toSet.isClosed_biUnion fun _ _ ↦ isClosed_closure).isOpen_compl
    have hw : p.d.1 ∈ W := by
      intro hm
      obtain ⟨x, hx, hz⟩ := mem_iUnion₂.mp hm
      exact disjoint_left.mp (h x hx).away hz p.layer
    obtain ⟨q, hq, hW⟩ := newChild hs p a (s.sup Prod.fst + 1) ho hw
    refine ⟨⟨_, q⟩, hq, fun x hx ↦ ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hx), ?_⟩⟩
    exact disjoint_left.mpr fun _ hu hv ↦ hW hv (mem_iUnion₂.mpr ⟨x, hx, subset_closure hu⟩)
  obtain ⟨f, hf, hr⟩ := exists_seq_of_forall_finset_exists P r h
  have hi : StrictMono fun n ↦ (f n).1 := fun m n h ↦ (hr m n h).1
  refine ⟨fun n ↦ (f n).2, fun n ↦ ?_, ?_⟩
  · have hle := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num) (hi.id_le n)
    exact { hf n with
      near := (hf n).near.trans (ball_subset_ball hle)
      close := (hf n).close.trans (ball_subset_ball hle) }
  · intro m n hn
    rcases hn.lt_or_gt with h | h
    · exact (hr m n h).2
    · exact (hr n m h).2.symm

private theorem small_sets {X : Type} [MetricSpace X] {x : X} {V : Set X}
    (ho : IsOpen V) (hx : x ∈ V) :
    ∀ᶠ n : ℕ in atTop, ball x ((1 / 2 : ℝ) ^ n) ⊆ V := by
  obtain ⟨δ, hd, hV⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hx)
  filter_upwards [(tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)).eventually_lt_const hd] with n hn
  exact (ball_subset_ball hn.le).trans hV

variable (R i) in
/-- Build a tree inside one reserved set with all nodes in the retained set. -/
theorem tree (hs : Rich S) : ∃ A : StripTree R.L, ∀ t, A.d t ∈ S ∩ R.C i := by
  obtain ⟨z, ⟨_, hc⟩, hz, _, m, hm⟩ := R.select S hs i univ isOpen_univ
    (by simpa using R.nonempty i) 0
  let root : R.Node S i :=
    ⟨z, m, univ, univ, ⟨hz, hc⟩, hm, isOpen_univ, fun _ _ _ ↦ trivial, isClosed_univ,
      by simp, fun _ _ ↦ trivial⟩
  choose f hf hpair using fun (p : R.Node S i) (a : ℕ) ↦ children hs p a
  let N : List ℕ → R.Node S i := List.rec root fun n t p ↦ f p t.length n
  have h (t : List ℕ) (n : ℕ) : Child (N t) (N (n :: t)) t.length n :=
    hf (N t) t.length n
  refine ⟨{
    d := fun t ↦ (N t).d
    k := fun t ↦ (N t).k
    U := fun t ↦ (N t).U
    B := fun t ↦ (N t).B
    belongs := fun t ↦ (N t).layer
    root := rfl
    opened := fun t ↦ (N t).opened
    clopen := fun t ↦ (N t).clopen
    closed := fun t ↦ (N t).closed
    center := fun t ↦ interior_subset (N t).center
    strip := fun t ↦ (N t).strip
    nested := fun t n ↦ (h t n).nested
    sub := fun t n ↦ (h t n).sub
    away := fun t n ↦ (h t n).away.mono_left subset_closure
    siblings := fun t ↦ hpair (N t) t.length
    small := fun t n ↦ (h t n).small
    narrow := fun t n ↦ (h t n).narrow
    accum := ?_
    collects := ?_
  }, fun t ↦ (N t).good⟩
  · intro t V ho hx
    filter_upwards [small_sets ho hx] with n hn
    exact (h t n).near.trans hn
  · intro t V ho hx
    filter_upwards [small_sets ho hx] with n hn
    exact (h t n).close.trans hn

end Reserves

/-- All remaining hypotheses concern only compact sets and selection of points
in the ordinary plane. -/
theorem disproof_of_reserves (R : Reserves) :
    ¬ TopologicalGroups.ArhangelskiiCountableNetworkGroupIndEqDim := by
  refine disproof_of_planar_families fun S hs ↦ ?_
  choose A hA using fun i ↦ R.tree i hs
  exact ⟨Obstacles, R.planarFamily A hA⟩

end TopologyByExample.OpenProblems.TierS.Op0081
