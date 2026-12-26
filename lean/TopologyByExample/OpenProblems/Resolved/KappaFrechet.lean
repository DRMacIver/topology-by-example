/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.TietzeExtension

/-!
# `C_p([0, 1])` is not an open image of a product of metrizable spaces

Say that a space is `κ`-Fréchet–Urysohn if every point in the closure of an open set is the limit
of a sequence of points of the open set. Products of metrizable spaces have this property, and it is
preserved by continuous open surjections. The space `C_p([0, 1])` does not have it: let `F n` be
finite sets which are pairwise disjoint and more and more dense. The zero function is in the
closure of the open set of all functions which are larger than one on some `F n`, and by Baire's
theorem it is not the limit of a sequence in this set.

This answers a question of Tkachuk. That `C_p(X)` is not `κ`-Fréchet–Urysohn for compact `X`
which are not scattered is known.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.KappaFrechet

open TkachukCpOpenProblems

/-- Points in the closure of an open set are limits of sequences in the open set. -/
private def KappaFrechet (E : Type*) [TopologicalSpace E] : Prop :=
  ∀ U : Set E, IsOpen U → ∀ p ∈ closure U, ∃ y : ℕ → E, (∀ n, y n ∈ U) ∧ Tendsto y atTop (𝓝 p)

private theorem kappaFrechet_pi {T : Type*} {M : T → Type*} [∀ t, TopologicalSpace (M t)]
    [∀ t, MetrizableSpace (M t)] : KappaFrechet (∀ t, M t) := by
  classical
  let (t : T) := metrizableSpaceMetric (M t)
  intro U hU p hp
  have hstep (n : ℕ) (S : Finset T) : ∃ (S' : Finset T) (y : ∀ t, M t), S ⊆ S' ∧ y ∈ U ∧
      (∀ t ∉ S', y t = p t) ∧ ∀ t ∈ S, dist (y t) (p t) < 1 / ((n : ℝ) + 1) := by
    have hn : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    have hW : IsOpen {z : ∀ t, M t | ∀ t ∈ S, dist (z t) (p t) < 1 / ((n : ℝ) + 1)} := by
      simp only [ofPred_forall]
      exact isOpen_biInter_finset fun t _ ↦
        isOpen_lt ((continuous_apply t).dist continuous_const) continuous_const
    obtain ⟨z, hz, hzU⟩ := mem_closure_iff.1 hp _ hW fun t _ ↦ by rwa [dist_self]
    obtain ⟨I, u, hu, huU⟩ := isOpen_pi_iff.1 hU z hzU
    refine ⟨S ∪ I, fun t ↦ if t ∈ S ∪ I then z t else p t, Finset.subset_union_left,
      huU fun t ht ↦ ?_, fun t ht ↦ ite_eq_right ht, fun t ht ↦ ?_⟩
    · rw [ite_eq_left (Finset.mem_union_right S ht)]
      exact (hu t ht).2
    · change dist (if t ∈ S ∪ I then z t else p t) (p t) < _
      rw [ite_eq_left (Finset.mem_union_left I ht)]
      exact hz t ht
  choose S' y hS hyU hyp hyd using hstep
  let S : ℕ → Finset T := fun n ↦ Nat.rec ∅ (fun n S ↦ S' n S) n
  have hSm : Monotone S := monotone_nat_of_le_succ fun n ↦ hS n (S n)
  refine ⟨fun n ↦ y n (S n), fun n ↦ hyU n (S n), tendsto_pi_nhds.2 fun t ↦ ?_⟩
  rcases em (∃ m, t ∈ S m) with ⟨m, hm⟩ | h
  · refine tendsto_iff_dist_tendsto_zero.2 (squeeze_zero' (.of_forall fun _ ↦ dist_nonneg)
      ?_ tendsto_one_div_add_atTop_nhds_zero_nat)
    filter_upwards [eventually_ge_atTop m] with n hn
    exact (hyd n (S n) t (hSm hn hm)).le
  · exact tendsto_const_nhds.congr fun n ↦ (hyp n (S n) t fun ht ↦ h ⟨n + 1, ht⟩).symm

private theorem KappaFrechet.of_isOpenMap {E E' : Type*} [TopologicalSpace E] [TopologicalSpace E']
    (h : KappaFrechet E) {g : E → E'} (hg : Continuous g) (ho : IsOpenMap g)
    (hs : Function.Surjective g) : KappaFrechet E' := by
  intro U hU p' hp'
  obtain ⟨p, rfl⟩ := hs p'
  have hp : p ∈ closure (g ⁻¹' U) := by
    rw [← ho.preimage_closure_eq_closure_preimage hg]
    exact hp'
  obtain ⟨y, hyU, hy⟩ := h _ (hU.preimage hg) p hp
  exact ⟨g ∘ y, hyU, (hg.tendsto p).comp hy⟩

/-- Pairwise disjoint finite sets which meet all intervals of a given length. -/
private theorem exists_finite_sets : ∃ F : ℕ → Finset unitInterval,
    (∀ x, ∀ m n, x ∈ F m → x ∈ F n → m = n) ∧ (∀ n, (F n).Nonempty) ∧
      ∀ U : Set unitInterval, IsOpen U → U.Nonempty → ∃ N, ∀ n ≥ N, ∃ x ∈ F n, x ∈ U := by
  classical
  obtain ⟨u, hu⟩ := exists_dense_seq unitInterval
  -- infinitely many points in each ball
  have h (S : Finset unitInterval) (n : ℕ) : ∃ G : Finset unitInterval, Disjoint S G ∧
      ∀ i ≤ n, ∃ x ∈ G, dist x (u i) < 1 / ((n : ℝ) + 1) := by
    have hx (i : ℕ) : ∃ x, x ∉ S ∧ dist x (u i) < 1 / ((n : ℝ) + 1) := by
      have hd : Dense (univ \ (S : Set unitInterval)) := dense_univ.sdiff_finset S
      obtain ⟨x, hx, hxS⟩ := hd.inter_open_nonempty (Metric.ball (u i) (1 / ((n : ℝ) + 1)))
        Metric.isOpen_ball ⟨u i, Metric.mem_ball_self (by positivity)⟩
      exact ⟨x, hxS.2, hx⟩
    choose x hxS hx using hx
    refine ⟨(Finset.range (n + 1)).image x, Finset.disjoint_right.2 fun y hy ↦ ?_, fun i hi ↦
      ⟨x i, Finset.mem_image_of_mem x (Finset.mem_range.2 (by omega)), hx i⟩⟩
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.1 hy
    exact hxS i
  choose G hSG hG using h
  let S : ℕ → Finset unitInterval := fun n ↦ Nat.rec ∅ (fun n S ↦ S ∪ G S n) n
  have hSm : Monotone S := monotone_nat_of_le_succ fun n ↦ Finset.subset_union_left
  have hlt {x : unitInterval} {m n : ℕ} (hm : x ∈ G (S m) m) (hn : x ∈ G (S n) n) : ¬ m < n :=
    fun hmn ↦ Finset.disjoint_left.1 (hSG (S n) n)
      (hSm hmn (Finset.mem_union_right (S m) hm)) hn
  refine ⟨fun n ↦ G (S n) n, fun x m n hm hn ↦
    le_antisymm (not_lt.1 (hlt hn hm)) (not_lt.1 (hlt hm hn)),
    fun n ↦ (hG (S n) n 0 n.zero_le).imp fun _ h ↦ h.1, fun U hU hne ↦ ?_⟩
  obtain ⟨_, hy, i, rfl⟩ := hu.inter_open_nonempty U hU hne
  obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU _ hy
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  refine ⟨max N (i + 1), fun n hn ↦ ?_⟩
  obtain ⟨x, hx, hxu⟩ := hG (S n) n i (by omega)
  refine ⟨x, hx, hεU (hxu.trans_le (le_trans ?_ hN.le))⟩
  have : (N : ℝ) ≤ n := by exact_mod_cast (le_max_left _ _).trans hn
  gcongr

private theorem not_kappaFrechet : ¬ KappaFrechet (CpSpace unitInterval) := by
  classical
  intro h
  obtain ⟨F, hF, hFne, hFU⟩ := exists_finite_sets
  let z : CpSpace unitInterval := ⟨fun _ ↦ 0, continuous_const⟩
  let W : ℕ → Set (CpSpace unitInterval) := fun n ↦ {f | ∀ x ∈ F n, 1 < f.val x}
  have heval (x : unitInterval) : Continuous fun f : CpSpace unitInterval ↦ f.val x :=
    (continuous_apply x).comp continuous_subtypeVal
  have hW (n : ℕ) : IsOpen (W n) := by
    simp only [W, ofPred_forall]
    exact isOpen_biInter_finset fun x _ ↦ isOpen_lt continuous_const (heval x)
  have hz : z ∈ closure (⋃ n, W n) := by
    rw [mem_closure_iff]
    intro O hO hzO
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hO
    obtain ⟨H, u, hu, huV⟩ := isOpen_pi_iff.1 hV _ hzO
    -- some `F n` is disjoint from `H`
    obtain ⟨n, hn⟩ : ∃ n, Disjoint (H : Set unitInterval) (F n) := by
      by_contra hc
      push Not at hc
      choose x hxH hxF using fun n ↦ not_disjoint_iff.1 (hc n)
      have hinj : Function.Injective x := fun m n hmn ↦ hF (x m) m n (hxF m) (hmn ▸ hxF n)
      exact Set.infinite_range_of_injective hinj (H.finite_toSet.subset (range_subset_iff.2 hxH))
    obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed
      H.finite_toSet.isClosed (F n).finite_toSet.isClosed hn
    refine ⟨⟨fun x ↦ 2 * g x, continuous_const.mul g.continuous⟩, huV fun x hx ↦ ?_,
      mem_iUnion.2 ⟨n, fun x hx ↦ ?_⟩⟩
    · have h1 : g x = 0 := hg0 hx
      change 2 * g x ∈ u x
      rw [h1, mul_zero]
      exact (hu x hx).2
    · have h1 : g x = 1 := hg1 hx
      change 1 < 2 * g x
      rw [h1]
      norm_num
  obtain ⟨f, hfW, hf⟩ := h _ (isOpen_iUnion hW) z hz
  have hf' (x : unitInterval) : ∀ᶠ k in atTop, (f k).val x < 1 :=
    (((heval x).tendsto z).comp hf).eventually (gt_mem_nhds one_pos)
  choose n hn using fun k ↦ mem_iUnion.1 (hfW k)
  -- each index occurs only finitely often
  have hlarge (N : ℕ) : ∀ᶠ k in atTop, N ≤ n k := by
    have h1 : ∀ᶠ k in atTop, ∀ m ∈ {m | m < N}, n k ≠ m := by
      refine (eventually_all_finite (finite_lt_nat N)).2 fun m _ ↦ ?_
      obtain ⟨x, hx⟩ := hFne m
      filter_upwards [hf' x] with k hk hnk
      exact hk.not_gt (hn k x (hnk ▸ hx))
    filter_upwards [h1] with k hk
    exact not_lt.1 fun hlt ↦ hk _ hlt rfl
  have ho (m : ℕ) : IsOpen (⋃ k ≥ m, {x | 1 < (f k).val x}) :=
    isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ isOpen_lt continuous_const (f k).property
  have hd (m : ℕ) : Dense (⋃ k ≥ m, {x | 1 < (f k).val x}) := by
    refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
    obtain ⟨N, hN⟩ := hFU U hU hne
    obtain ⟨k, hk, hkm⟩ := ((hlarge N).and (eventually_ge_atTop m)).exists
    obtain ⟨x, hx, hxU⟩ := hN (n k) hk
    exact ⟨x, hxU, mem_iUnion₂.2 ⟨k, hkm, hn k x hx⟩⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  obtain ⟨K, hK⟩ := eventually_atTop.1 (hf' x)
  obtain ⟨k, hk, hkx⟩ := mem_iUnion₂.1 (mem_iInter.1 hx K)
  exact (hK k hk).not_gt hkx

/-- **TBE-OP-2312**, negative answer. -/
theorem op2312 : ¬ EveryCpOpenImageOfMetricProduct := fun h ↦ by
  obtain ⟨T, M, _, f, hM, hf, ho, hs⟩ := h unitInterval inferInstance
  exact not_kappaFrechet (kappaFrechet_pi.of_isOpenMap hf ho hs)

end TopologyByExample.OpenProblems.Resolved.KappaFrechet

end
