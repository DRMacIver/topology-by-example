/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Infinite families of balls in the Hilbert cube

In a strongly infinite-dimensional compact metric space we construct balls
of nonincreasing radii whose closures have a common point but whose centres
miss each other's closed balls. This refutes TBE-OP-4309.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Metric
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Resolved.MetricConditionC

variable {X : Type} [MetricSpace X]

/-- The partitions are taken in the ambient space, even for proper subsets. -/
private def Small (K : Set X) : Prop :=
  ∀ (A B : ℕ → Set X),
    (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
    ∃ L : ℕ → Set X, (∀ n, IsPartitionBetween (L n) (A n) (B n)) ∧
      ∀ x ∈ K, ¬ ∀ n, x ∈ L n

private theorem small_empty : Small (∅ : Set X) := by
  intro A B h
  choose U V hU hV hAU hBV hUV using fun n ↦
    normal_separation (h n).1 (h n).2.1 (h n).2.2
  exact ⟨fun n ↦ (U n ∪ V n)ᶜ, fun n ↦ ⟨((hU n).union (hV n)).isClosed_compl, U n, V n,
    hU n, hV n, hUV n, hAU n, hBV n, (compl_compl _).symm⟩, fun _ h ↦ h.elim⟩

private theorem Small.mono {K D : Set X} (h : Small K) (hD : D ⊆ K) : Small D := by
  intro A B hAB
  obtain ⟨L, hL, hx⟩ := h A B hAB
  exact ⟨L, hL, fun x hd ↦ hx x (hD hd)⟩

private theorem Small.union {C D : Set X} (hc : Small C) (hd : Small D) : Small (C ∪ D) := by
  intro A B hAB
  let e := Equiv.natSumNatEquivNat
  obtain ⟨L, hL, hC⟩ := hc (fun n ↦ A (e (.inl n))) (fun n ↦ B (e (.inl n)))
    (fun n ↦ hAB _)
  obtain ⟨P, hP, hD⟩ := hd (fun n ↦ A (e (.inr n))) (fun n ↦ B (e (.inr n)))
    (fun n ↦ hAB _)
  refine ⟨fun n ↦ Sum.elim L P (e.symm n), ?_, ?_⟩
  · intro n
    obtain ⟨i, rfl⟩ := e.surjective n
    simp only [e.symm_apply_apply]
    cases i with
    | inl n => exact hL n
    | inr n => exact hP n
  · rintro x (hx | hx) hall
    · exact hC _ hx fun n ↦ by simpa using hall (e (.inl n))
    · exact hD _ hx fun n ↦ by simpa using hall (e (.inr n))

private theorem small_finite_union {ι : Type} (K : ι → Set X) (h : ∀ i, Small (K i))
    (s : Finset ι) : Small (⋃ i ∈ s, K i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (small_empty (X := X))
  | @insert i s _ ih => simpa using (h i).union ih

private theorem large_pair {K : Set X} (h : ¬ Small K) :
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      ∀ L, IsPartitionBetween L A B → ¬ Small (K ∩ L) := by
  by_contra! hn
  apply h
  intro A B hAB
  obtain ⟨P, hP, hp⟩ := hn _ _ (hAB 0).1 (hAB 0).2.1 (hAB 0).2.2
  obtain ⟨L, hL, hx⟩ := hp (fun n ↦ A (n + 1)) (fun n ↦ B (n + 1)) (fun _ ↦ hAB _)
  refine ⟨fun n ↦ Nat.casesOn n P L, ?_, ?_⟩
  · rintro (_ | n)
    · exact hP
    · exact hL n
  · exact fun x hK hall ↦ hx x ⟨hK, hall 0⟩ (fun n ↦ hall (n + 1))

/-- Cut the compactum along the boundary of a closed set, without enlarging
the trace of the partition there. -/
private theorem cut {A B K D : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hab : Disjoint A B) (hk : IsClosed K) (hd : IsClosed D)
    (hA : A ∩ K ⊆ interior D) (hB : D ⊆ Bᶜ) :
    ∃ L, IsPartitionBetween L A B ∧ K ∩ L ⊆ K ∩ D ∩ closure (K \ D) := by
  let S := A ∪ ((K ∩ D) \ closure (K \ D))
  let T := B ∪ (K \ D)
  have hST : Disjoint (closure S) T := by
    have hs : closure S ⊆ A ∪ D := closure_minimal
      (union_subset_union_right _ (sdiff_subset.trans inter_subset_right)) (ha.union hd)
    apply disjoint_left.mpr
    intro x hx h
    rcases hs hx with hx | hx <;> rcases h with h | h
    · exact disjoint_left.mp hab hx h
    · exact h.2 (interior_subset (hA ⟨hx, h.1⟩))
    · exact hB hx h
    · exact h.2 hx
  have hTS : Disjoint S (closure T) := by
    unfold T
    rw [closure_union, hb.closure_eq]
    apply disjoint_left.mpr
    rintro x (hx | hx) (h | h)
    · exact disjoint_left.mp hab hx h
    · have hxk : x ∈ K := closure_minimal sdiff_subset hk h
      obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h (interior D) isOpen_interior (hA ⟨hx, hxk⟩)
      exact hz'.2 (interior_subset hz)
    · exact hB hx.1.2 h
    · exact hx.2 h
  obtain ⟨U, V, hu, hv, hs, ht, huv⟩ :=
    separatedNhds_iff_disjoint.mpr (completely_normal hST hTS)
  refine ⟨(U ∪ V)ᶜ, ⟨(hu.union hv).isClosed_compl, U, V, hu, hv, huv,
    fun _ h ↦ hs (Or.inl h), fun _ h ↦ ht (Or.inl h), (compl_compl _).symm⟩, ?_⟩
  rintro x ⟨hx, hn⟩
  have hxd : x ∈ D := by
    by_contra hh
    exact hn (Or.inr (ht (Or.inr ⟨hx, hh⟩)))
  exact ⟨⟨hx, hxd⟩, by
    by_contra hh
    exact hn (Or.inl (hs (Or.inr ⟨⟨hx, hxd⟩, hh⟩)))⟩

private theorem near_ball {x : X} {O B : Set X} {R : ℝ} (hR : 0 < R)
    (hx : x ∈ closure O) (hb : IsClosed B) (h : x ∉ B) :
    ∃ y ∈ O, ∃ r, 0 < r ∧ r ≤ R ∧ x ∈ ball y r ∧ closedBall y r ⊆ Bᶜ := by
  obtain ⟨d, hd, hsub⟩ := isOpen_iff.mp hb.isOpen_compl x h
  let r := min (d / 3) R
  have hr : 0 < r := lt_min (by positivity) hR
  obtain ⟨y, hy, hxy⟩ := Metric.mem_closure_iff.mp hx r hr
  refine ⟨y, hy, r, hr, min_le_right _ _, hxy, (closedBall_subset_ball' ?_).trans hsub⟩
  rw [dist_comm]
  linarith [show r ≤ d / 3 from min_le_left _ _]

private theorem step {K O : Set X} (hc : IsCompact K) (hn : ¬Small K)
    (hko : K ⊆ closure O) {R : ℝ} (hR : 0 < R) :
    ∃ y ∈ O, ∃ r, 0 < r ∧ r ≤ R ∧
      ∃ K' : Set X, IsCompact K' ∧ ¬Small K' ∧ K' ⊆ K ∧
        K' ⊆ closedBall y r ∧ K' ⊆ closure (O \ closedBall y r) := by
  classical
  obtain ⟨A, B, ha, hb, hab, hL⟩ := large_pair hn
  by_contra H
  choose y hy r hr hu hx hd using fun x : ↥(A ∩ K) ↦
    near_ball hR (hko x.property.2) hb (disjoint_left.mp hab x.property.1)
  obtain ⟨s, hs⟩ := (hc.inter_left ha).elim_finite_subcover (fun i ↦ ball (y i) (r i))
    (fun _ ↦ isOpen_ball) (fun x h ↦ mem_iUnion.mpr ⟨⟨x, h⟩, hx ⟨x, h⟩⟩)
  let D := ⋃ i ∈ s, closedBall (y i) (r i)
  have hA : A ∩ K ⊆ interior D := by
    intro x h
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs h)
    exact mem_interior_iff_mem_nhds.mpr (mem_of_superset (isOpen_ball.mem_nhds hxi)
      fun _ hz ↦ mem_iUnion₂.mpr ⟨i, hi, ball_subset_closedBall hz⟩)
  have hB : D ⊆ Bᶜ := iUnion₂_subset fun i _ ↦ hd i
  obtain ⟨L, hl, hsub⟩ := cut ha hb hab hc.isClosed
    (isClosed_biUnion_finset fun _ _ ↦ isClosed_closedBall) hA hB
  let C (i : ↥(A ∩ K)) := K ∩ closedBall (y i) (r i) ∩ closure (O \ closedBall (y i) (r i))
  have hC (i : ↥(A ∩ K)) : Small (C i) := by
    by_contra hh
    exact H ⟨y i, hy i, r i, hr i, hu i, C i,
      (hc.inter_right isClosed_closedBall).inter_right isClosed_closure, hh,
      fun _ h ↦ h.1.1, fun _ h ↦ h.1.2, fun _ h ↦ h.2⟩
  apply hL L hl
  apply (small_finite_union C hC s).mono
  intro x h
  obtain ⟨⟨hxK, hxD⟩, hcl⟩ := hsub h
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxD
  refine mem_iUnion₂.mpr ⟨i, hi, ⟨hxK, hxi⟩, closure_minimal ?_ isClosed_closure hcl⟩
  rintro z ⟨hz, hnz⟩
  have hz' : z ∈ (closedBall (y i) (r i))ᶜ := fun e ↦ hnz (mem_iUnion₂.mpr ⟨i, hi, e⟩)
  rw [sdiff_eq, inter_comm]
  exact isClosed_closedBall.isOpen_compl.inter_closure ⟨hz', hko hz⟩


private structure Stage (X : Type) [MetricSpace X] where
  K : Set X
  O : Set X
  r : ℝ
  compact : IsCompact K
  large : ¬Small K
  near : K ⊆ closure O
  pos : 0 < r

/-- A strongly infinite-dimensional compact metric space admits infinitely many
closed balls through a common point, each omitting all the other centres. -/
public theorem bad_sequence [CompactSpace X] (hn : ¬WeaklyInfiniteDimensionalSpace X) :
    ∃ (x : X) (y : ℕ → X), ∀ i j, i ≠ j → dist x (y i) < dist (y i) (y j) := by
  classical
  have h : ¬Small (univ : Set X) := by
    intro hh
    refine hn ⟨fun A B hAB ↦ ?_⟩
    obtain ⟨L, hL, hx⟩ := hh A B hAB
    exact ⟨L, hL, eq_empty_of_forall_notMem fun x h ↦ hx x trivial (mem_iInter.mp h)⟩
  let z : Stage X := ⟨univ, univ, 1, isCompact_univ, h, subset_closure, one_pos⟩
  have hex (s : Stage X) : ∃ (y : X) (t : Stage X), y ∈ s.O ∧ t.r ≤ s.r ∧ t.K ⊆ s.K ∧
      t.K ⊆ closedBall y t.r ∧ t.O = s.O \ closedBall y t.r := by
    obtain ⟨y, hy, r, hr, hle, K, hc, hh, hk, hu, ho⟩ := step s.compact s.large s.near s.pos
    exact ⟨y, ⟨K, _, r, hc, hh, ho, hr⟩, hy, hle, hk, hu, rfl⟩
  choose f g hg using hex
  let S (n : ℕ) := g^[n] z
  have hnext (n : ℕ) : S (n + 1) = g (S n) := Function.iterate_succ_apply' g n z
  have hd (n : ℕ) : (S (n + 1)).K ⊆ (S n).K := by
    rw [hnext]
    exact (hg _).2.2.1
  have hr : Antitone fun n ↦ (S n).r := antitone_nat_of_succ_le fun n ↦ by
    simp only [hnext]
    exact (hg _).2.1
  have ho (n : ℕ) : (S (n + 1)).O = (S n).O \ closedBall (f (S n)) (S (n + 1)).r := by
    rw [hnext]
    exact (hg _).2.2.2.2
  have hO : Antitone fun n ↦ (S n).O := antitone_nat_of_succ_le fun n ↦ by
    simp only [ho]
    exact sdiff_subset
  have hne (n : ℕ) : (S n).K.Nonempty := by
    by_contra! he
    exact (S n).large (he.symm ▸ small_empty)
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    _ hd hne (S 0).compact (fun n ↦ (S n).compact.isClosed)
  let y (n : ℕ) := f (S n)
  have hxy (n : ℕ) : dist x (y n) ≤ (S (n + 1)).r := by
    have hK := mem_iInter.mp hx (n + 1)
    rw [hnext] at hK ⊢
    exact (hg _).2.2.2.1 hK
  have hdist (i j : ℕ) (hij : i < j) : (S (i + 1)).r < dist (y j) (y i) := by
    have hjo : y j ∈ (S (i + 1)).O := hO hij (hg _).1
    rw [ho] at hjo
    exact lt_of_not_ge hjo.2
  refine ⟨x, y, fun i j hij ↦ ?_⟩
  rcases lt_or_gt_of_ne hij with hlt | hgt
  · rw [dist_comm (y i)]
    exact (hxy _).trans_lt (hdist _ _ hlt)
  · exact ((hxy _).trans (hr (Nat.succ_le_succ hgt.le))).trans_lt (hdist _ _ hgt)

/-- The Hilbert cube admits no compatible metric satisfying the unconditional
sequence condition (c). -/
public theorem op4309 : ¬ EveryMetrizableAdmitsUnconditionalMetricC := by
  intro h
  let Q := ℕ → unitInterval
  obtain ⟨m, hm, hc⟩ := h Q inferInstance
  have hK : @CompactSpace Q m.toUniformSpace.toTopologicalSpace := by
    rw [hm]
    infer_instance
  have hQ : ¬ @WeaklyInfiniteDimensionalSpace Q m.toUniformSpace.toTopologicalSpace := by
    rw [hm]
    exact PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
  obtain ⟨x, y, hxy⟩ := @bad_sequence Q m hK hQ
  obtain ⟨i, j, hne, hle⟩ := hc x y
  exact (hxy i j hne).not_ge hle

end TopologyByExample.OpenProblems.Resolved.MetricConditionC
