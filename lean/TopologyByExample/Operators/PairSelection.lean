/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairGluing
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Pairs of points near an increasing sequence of closed sets

Let `L` be a separable metrizable space with an increasing sequence of closed sets `K n`, and let
`E` be a set disjoint from all of them that meets every nonempty open set in an infinite set.
There is a countable family of disjoint pairs of points of `E` with two properties. Any two points
of `K n` that are close enough are limits of the first points and of the second points of the same
pairs. For every open set `W`, the complement of `W` and the points with a partner outside `W`
together form a countable intersection of open sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric

universe u

namespace TopologyByExample

/-- Countably many infinite sets have pairwise different representatives. -/
theorem exists_injective_mem_of_infinite {J L : Type*} [Countable J] {A : J → Set L}
    (hA : ∀ j, (A j).Infinite) : ∃ f : J → L, Function.Injective f ∧ ∀ j, f j ∈ A j := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat J
  let B : ℕ → Set L := fun n ↦ if h : ∃ j, e j = n then A h.choose else univ
  by_cases hJ : IsEmpty J
  · exact ⟨fun j ↦ hJ.elim j, fun j ↦ hJ.elim j, fun j ↦ hJ.elim j⟩
  rw [not_isEmpty_iff] at hJ
  have hL : Infinite L := (hA hJ.some).to_subtype.of_injective _ Subtype.val_injective
  have hB : ∀ n, (B n).Infinite := fun n ↦ by
    by_cases h : ∃ j, e j = n
    · simpa [B, h] using hA h.choose
    · simpa [B, h] using infinite_univ
  have step : ∀ n (g : ∀ m < n, L), ∃ a ∈ B n, ∀ m, ∀ h : m < n, a ≠ g m h := by
    intro n g
    obtain ⟨a, ha, h⟩ := (hB n).exists_notMem_finite
      (finite_range fun m : Fin n ↦ g m.val m.isLt)
    exact ⟨a, ha, fun m hm h' ↦ h ⟨⟨m, hm⟩, h'.symm⟩⟩
  choose F hF hF' using step
  let g : ℕ → L := fun n ↦ Nat.strongRec (motive := fun _ ↦ L) (fun n g ↦ F n g) n
  have hg : ∀ n, g n = F n fun m _ ↦ g m := fun n ↦ Nat.strongRec_eq ..
  have hne : ∀ m n, m < n → g n ≠ g m := fun m n h ↦ by
    rw [hg n]
    exact hF' n _ m h
  refine ⟨fun j ↦ g (e j), fun i j h ↦ he ?_, fun j ↦ ?_⟩
  · rcases lt_trichotomy (e i) (e j) with h' | h' | h'
    · exact (hne _ _ h' h.symm).elim
    · exact h'
    · exact (hne _ _ h' h).elim
  · have h : ∃ i, e i = e j := ⟨j, rfl⟩
    have h1 : B (e j) = A j := by
      simp only [B, h, dite_true]
      rw [he h.choose_spec]
    rw [← h1]
    change g (e j) ∈ B (e j)
    rw [hg]
    exact hF _ _

namespace PointPairs

/-- The pairs of the module docstring. -/
theorem exists_pairs {L : Type u} [TopologicalSpace L] [MetrizableSpace L]
    [SecondCountableTopology L] {K : ℕ → Set L} (hm : Monotone K) (hK : ∀ n, IsClosed (K n))
    {E : Set L} (hE : ∀ U : Set L, IsOpen U → U.Nonempty → (U ∩ E).Infinite)
    (hEK : ∀ n, Disjoint E (K n)) :
    ∃ (I : Type u) (_ : Countable I) (P : PointPairs I L), P.pts ⊆ E ∧
      (∀ n, ∀ s ∈ K n, ∃ N ∈ 𝓝 s, ∀ t ∈ K n ∩ N, ∀ U V : Set L, IsOpen U → IsOpen V →
        s ∈ U → t ∈ V → ∃ i, P.fst i ∈ U ∧ P.snd i ∈ V) ∧
      ∀ W : Set L, IsOpen W → IsGδ (Wᶜ ∪ Glued.cut P W) := by
  classical
  let := metrizableSpaceMetric L
  -- a countable dense subset of every set `K n`
  have hQ : ∀ n, ∃ Q : Set L, Q ⊆ K n ∧ Q.Countable ∧ K n ⊆ closure Q := fun n ↦ by
    obtain ⟨Q, h1, h2, h3⟩ := (IsSeparable.of_separableSpace (K n)).exists_countable_dense_subset
    exact ⟨Q, h1, h2, h3⟩
  choose Q hQK hQc hQd using hQ
  let r : ℕ → ℝ := fun n ↦ 1 / ((n : ℝ) + 1)
  have hr : ∀ n, 0 < r n := fun n ↦ by positivity
  have hanti : ∀ m n, m ≤ n → r n ≤ r m := fun m n h ↦ by
    have : (m : ℝ) ≤ n := by exact_mod_cast h
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  have hsmall : ∀ ε > 0, ∃ n, r n < ε := fun ε hε ↦ exists_nat_one_div_lt hε
  -- the pairs are indexed by pairs of points of the dense sets, with repetitions
  let J : Type u := {p : (Σ n, Q n × Q n) × ℕ //
    dist (p.1.2.1 : L) (p.1.2.2 : L) < r p.1.1}
  have : ∀ n, Countable (Q n) := fun n ↦ (hQc n).to_subtype
  have hJ : Countable J := Subtype.countable
  obtain ⟨e, he⟩ := exists_injective_nat J
  let ρ : J → ℝ := fun j ↦ r (j.val.1.1 + e j)
  let c : J × Bool → L := fun p ↦ bif p.2 then p.1.val.1.2.2 else p.1.val.1.2.1
  have hc : ∀ p, c p ∈ K p.1.val.1.1 := by
    rintro ⟨j, _ | _⟩
    · exact hQK _ j.val.1.2.1.property
    · exact hQK _ j.val.1.2.2.property
  obtain ⟨f, hf, hfA⟩ := exists_injective_mem_of_infinite
    (A := fun p : J × Bool ↦ ball (c p) (ρ p.1) ∩ E)
    fun p ↦ hE _ isOpen_ball ⟨_, mem_ball_self (hr _)⟩
  have hinj : Function.Injective
      (Sum.elim (fun j ↦ f (j, false)) fun j ↦ f (j, true)) := by
    rintro (i | i) (j | j) h <;> have := hf h <;> simp_all
  let P : PointPairs J L := ⟨fun j ↦ f (j, false), fun j ↦ f (j, true), hinj⟩
  have hpts : ∀ a ∈ P.pts, ∃ p, f p = a := by
    rintro a (⟨j, rfl⟩ | ⟨j, rfl⟩)
    exacts [⟨(j, false), rfl⟩, ⟨(j, true), rfl⟩]
  refine ⟨J, hJ, P, ?_, ?_, ?_⟩
  · intro a ha
    obtain ⟨p, rfl⟩ := hpts a ha
    exact (hfA p).2
  · intro n s hs
    refine ⟨ball s (r n), ball_mem_nhds _ (hr n), fun t ⟨ht, hst⟩ U V hU hV hsU htV ↦ ?_⟩
    obtain ⟨ε, hε, hεU⟩ := isOpen_iff.1 hU s hsU
    obtain ⟨δ, hδ, hδV⟩ := isOpen_iff.1 hV t htV
    have hst' : 0 < r n - dist t s := sub_pos.2 hst
    obtain ⟨M, hM⟩ := hsmall (min (min ε δ) (r n - dist t s) / 2)
      (half_pos (lt_min (lt_min hε hδ) hst'))
    have hM1 : r M < ε / 2 := hM.trans_le
      (div_le_div_of_nonneg_right ((min_le_left _ _).trans (min_le_left _ _)) zero_le_two)
    have hM2 : r M < δ / 2 := hM.trans_le
      (div_le_div_of_nonneg_right ((min_le_left _ _).trans (min_le_right _ _)) zero_le_two)
    have hM3 : r M < (r n - dist t s) / 2 := hM.trans_le
      (div_le_div_of_nonneg_right (min_le_right _ _) zero_le_two)
    obtain ⟨s', hs', hss⟩ := mem_closure_iff.1 (hQd n hs) (r M) (hr M)
    obtain ⟨t', ht', htt⟩ := mem_closure_iff.1 (hQd n ht) (r M) (hr M)
    have hd : dist s' t' < r n := by
      have h1 := dist_triangle4 s' s t t'
      rw [dist_comm s' s, dist_comm s t] at h1
      linarith
    let j : ℕ → J := fun m ↦ ⟨(⟨n, ⟨s', hs'⟩, ⟨t', ht'⟩⟩, m), hd⟩
    have hj : Function.Injective fun m ↦ e (j m) := fun m m' h ↦
      congrArg (fun q : J ↦ q.val.2) (he h)
    obtain ⟨_, ⟨m, rfl⟩, hm'⟩ := (infinite_range_of_injective hj).exists_gt M
    have hρ : ρ (j m) ≤ r M := hanti _ _ (hm'.le.trans (Nat.le_add_left _ _))
    refine ⟨j m, hεU ?_, hδV ?_⟩
    · have h1 : dist (f (j m, false)) s' < ρ (j m) := (hfA (j m, false)).1
      have h2 := dist_triangle (f (j m, false)) s' s
      rw [dist_comm s' s] at h2
      exact mem_ball.2 (h2.trans_lt (by linarith))
    · have h1 : dist (f (j m, true)) t' < ρ (j m) := (hfA (j m, true)).1
      have h2 := dist_triangle (f (j m, true)) t' t
      rw [dist_comm t' t] at h2
      exact mem_ball.2 (h2.trans_lt (by linarith))
  · intro W hW
    rcases eq_empty_or_nonempty Wᶜ with hW0 | hW0
    · have : Glued.cut P W = ∅ := by
        refine eq_empty_of_forall_notMem ?_
        rintro a ⟨i, ⟨-, h⟩ | ⟨-, h⟩⟩ <;> exact (hW0.subset h).elim
      rw [hW0, this, union_empty]
      exact isOpen_empty.isGδ
    let O : ℕ → Set L := fun k ↦ {a | infDist a Wᶜ < r k}
    have hO : ∀ k, IsOpen (O k) := fun k ↦
      isOpen_lt (continuous_infDist_pt _) continuous_const
    have hdist : ∀ j, dist (f (j, false)) (f (j, true)) < 3 * r j.val.1.1 := by
      intro j
      have h1 : dist (f (j, false)) (j.val.1.2.1 : L) < ρ j := (hfA (j, false)).1
      have h2 : dist (f (j, true)) (j.val.1.2.2 : L) < ρ j := (hfA (j, true)).1
      have h3 := j.property
      have h4 : ρ j ≤ r j.val.1.1 := hanti _ _ (Nat.le_add_right _ _)
      have h5 := dist_triangle4 (f (j, false)) (j.val.1.2.1 : L) (j.val.1.2.2 : L) (f (j, true))
      rw [dist_comm (j.val.1.2.2 : L) (f (j, true))] at h5
      linarith
    -- the points of the cut that are far from the complement of `W`
    have hB : ∀ k, IsGδ (Glued.cut P W \ O k) := by
      intro k
      let N := 3 * (k + 1)
      have hcut : ∀ a ∈ Glued.cut P W \ O k, ∃ p, f p = a ∧ p.1.val.1.1 ≤ N := by
        have aux : ∀ j, r k ≤ dist (f (j, false)) (f (j, true)) → j.val.1.1 ≤ N := by
          intro j h
          by_contra hn
          have h1 := h.trans_lt (hdist j)
          have h2 : r j.val.1.1 ≤ r N := hanti _ _ (not_le.1 hn).le
          have h3 : 3 * r N < r k := by
            simp only [r, N]
            push_cast
            rw [mul_one_div, div_lt_div_iff₀ (by positivity) (by positivity)]
            linarith
          linarith
        rintro a ⟨⟨j, ⟨rfl, h⟩ | ⟨rfl, h⟩⟩, hO'⟩
        · exact ⟨(j, false), rfl, aux j ((not_lt.1 hO').trans (infDist_le_dist_of_mem h))⟩
        · refine ⟨(j, true), rfl, aux j ((not_lt.1 hO').trans ?_)⟩
          rw [dist_comm]
          exact infDist_le_dist_of_mem h
      have hcl : IsClosed (Glued.cut P W \ O k ∪ K N) := by
        rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
        intro a ha
        rw [mem_compl_iff, mem_union, not_or] at ha
        obtain ⟨δ, hδ, hδK⟩ := isOpen_iff.1 (hK N).isOpen_compl a ha.2
        obtain ⟨M, hM⟩ := hsmall (δ / 2) (half_pos hδ)
        have hfin : ((f '' {p | e p.1 < M}) \ {a}).Finite := by
          refine Finite.subset (Finite.image f ?_) sdiff_subset
          refine Finite.subset (((finite_lt_nat M).preimage he.injOn).prod finite_univ) ?_
          exact fun p hp ↦ ⟨hp, mem_univ p.2⟩
        filter_upwards [ball_mem_nhds a (half_pos hδ),
          hfin.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2 rfl] with b hb hb'
        rintro (hbT | hbK)
        · obtain ⟨p, rfl, hp⟩ := hcut b hbT
          refine hb' ⟨⟨p, ?_, rfl⟩, fun h ↦ ha.1 (h ▸ hbT)⟩
          by_contra hn
          have h1 : dist (f p) (c p) < ρ p.1 := (hfA p).1
          have h2 : ρ p.1 ≤ r M := hanti _ _ ((not_lt.1 hn).trans (Nat.le_add_left _ _))
          have h3 := dist_triangle_left (c p) a (f p)
          have h4 : dist (f p) a < δ / 2 := hb
          exact hδK (mem_ball.2 (show dist (c p) a < δ by linarith)) (hm hp (hc p))
        · exact hδK (ball_subset_ball (half_le_self hδ.le) hb) hbK
      have : Glued.cut P W \ O k = (Glued.cut P W \ O k ∪ K N) ∩ (K N)ᶜ := by
        refine Subset.antisymm (fun a ha ↦ ⟨.inl ha, fun haK ↦ ?_⟩) ?_
        · obtain ⟨p, rfl, -⟩ := hcut a ha
          exact Set.disjoint_left.1 (hEK N) (hfA p).2 haK
        · rintro a ⟨ha | ha, h⟩
          · exact ha
          · exact (h ha).elim
      rw [this]
      exact hcl.isGδ.inter (hK N).isOpen_compl.isGδ
    have h1 : Wᶜ ∪ Glued.cut P W = ⋂ k, (O k ∪ Glued.cut P W \ O k) := by
      ext a
      rw [mem_iInter]
      constructor
      · rintro (h | h) k
        · refine .inl (show infDist a Wᶜ < r k from ?_)
          rw [infDist_zero_of_mem h]
          exact hr k
        · exact (em (a ∈ O k)).imp id fun h' ↦ ⟨h, h'⟩
      · intro h
        by_cases ha : a ∈ Glued.cut P W
        · exact .inr ha
        · refine .inl ((hW.isClosed_compl.mem_iff_infDist_zero hW0).2 ?_)
          refine le_antisymm (le_of_forall_pos_lt_add fun ε hε ↦ ?_) infDist_nonneg
          obtain ⟨k, hk⟩ := hsmall ε hε
          rw [zero_add]
          exact ((h k).resolve_right fun h' ↦ ha h'.1 : infDist a Wᶜ < r k).trans hk
    rw [h1]
    exact IsGδ.iInter fun k ↦ (hO k).isGδ.union (hB k)

end PointPairs

end TopologyByExample
