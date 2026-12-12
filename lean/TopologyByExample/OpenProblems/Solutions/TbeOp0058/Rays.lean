/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Cuts

/-!
# Excluding infinite rays in the compact contact graph

The cluster set of a ray must contain a tail of the ray. Indeed a finite
connection to one cluster vertex, together with any closed tail, contains
every root path to the tail. On the other hand, countably many closed sets
cover the vertex space, each meeting the ray only finitely often. These are
obtained by taking connected components away from a member of the ray.
Baire category gives the contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Metric
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {V : Type} [TopologicalSpace V] {G : RootedGraph V}

/-- From any infinite chain of strict descendants, extract a ray that takes
one step at each level. -/
theorem RootedGraph.Paths.ray (t : G.Paths)
    (hn : ¬ WellFounded fun q p ↦ G.ancestor p q ∧ ¬ G.ancestor q p) :
    ∃ a : ℕ → V, Function.Injective a ∧ (∀ n, G.adj (a n) (a (n+1))) ∧
      ∀ i j, i ≤ j → G.ancestor (a i) (a j) := by
  rw [wellFounded_iff_isEmpty_descending_chain, not_isEmpty_iff] at hn
  obtain ⟨⟨b, hb⟩⟩ := hn
  have lt (n : ℕ) : t.height (b n) < t.height (b (n + 1)) :=
    t.lower (hb n).1 (fun e ↦ (hb n).2 (e ▸ t.refl (b n)))
  have hn (n : ℕ) : n ≤ t.height (b n) := by
    induction n with
    | zero => omega
    | succ n ih => exact ih.trans_lt (lt n)
  choose p hp he using fun n ↦ t.shortest (b n)
  let a (n : ℕ) := p n n
  have ha (n : ℕ) : t.height (a n) = n :=
    t.exact_height (hp n) (by rw [he]) n (hn n)
  have hac (n : ℕ) : G.ancestor (a n) (b n) := by
    have e := t.along (hp n) (by rw [he]) n _ (hn n) le_rfl
    rwa [he] at e
  have eq (n : ℕ) : a n = p (n+1) n := by
    have h₁ := t.trans _ _ _ (hac n) (hb n).1
    have h₂ := t.along (hp (n+1)) (by rw [he]) n _ (Nat.le_of_succ_le (hn (n+1))) le_rfl
    rw [he] at h₂
    have h₃ := t.exact_height (hp (n+1)) (by rw [he]) n (Nat.le_of_succ_le (hn (n+1)))
    by_contra hne
    rcases t.chain _ _ _ h₁ h₂ with h | h
    · have h' := t.lower h hne
      rw [h₃, ha] at h'
      exact h'.false
    · have h' := t.lower h (Ne.symm hne)
      rw [h₃, ha] at h'
      exact h'.false
  refine ⟨a, fun i j e ↦ (ha i).symm.trans ((congrArg t.height e).trans (ha j)), ?_, ?_⟩
  · intro n
    rw [eq n]
    exact (hp (n+1)).2 n (hn (n+1))
  · intro i j h
    induction j, h using Nat.le_induction with
    | base => exact t.refl _
    | succ j _ ih =>
      apply t.trans _ _ _ ih
      rw [eq j]
      exact t.along (hp (j+1)) (by rw [he]) j (j+1) (Nat.le_succ j) (hn (j+1))

namespace Family

variable {X : Type} [MetricSpace X] [CompactSpace X] [CompactSpace V] [T2Space V]
    [TotallySeparatedSpace V] (d : Family X V)

omit [TotallySeparatedSpace V] in
/-- Taking the closure of a family with connected union preserves connectedness. -/
theorem connected_closure {A : Set V} (hc : IsConnected (d.body A)) :
    IsConnected (d.body (closure A)) := by
  have hs : closure (d.body A) ⊆ d.body (closure A) :=
    closure_minimal (mono subset_closure) (d.compact isClosed_closure).isClosed
  have he : d.hits (closure A) (closure (d.body A)) = closure A := by
    refine Subset.antisymm (fun _ hx ↦ hx.1) (closure_minimal ?_
      (d.closed_hits isClosed_closure isClosed_closure))
    intro v hv
    obtain ⟨x, hx⟩ := (d.conn v).nonempty
    exact ⟨subset_closure hv, x, hx, subset_closure (subset hv hx)⟩
  have h := d.connected_hits hc.closure hs
  rwa [he] at h

private theorem recurrent (hX : IsDendroid X) (o : V) (a : ℕ → V)
    (hi : Function.Injective a) (he : ∀ n, (d.graph o).adj (a n) (a (n + 1)))
    (ha : ∀ i j, i ≤ j → d.required o (a i) (a j)) :
    ∃ C : Set V, IsClosed C ∧ C.Nonempty ∧
      (∃ N, ∀ i > N, a i ∈ C) ∧ ∀ n, C ⊆ closure (a '' Ici n) := by
  let E (n : ℕ) := closure (a '' Ici n)
  have hn (n : ℕ) : a n ∈ E n := subset_closure ⟨n, self_mem_Ici, rfl⟩
  have hc (n : ℕ) : IsConnected (d.body (E n)) := by
    apply d.connected_closure
    have h : d.body (a '' Ici n) = ⋃ j ∈ Ici n, d.D (a j) := by
      ext z
      simp [body]
    rw [h]
    exact IsConnected.biUnion_of_chain nonempty_Ici ordConnected_Ici
      (fun _ _ ↦ d.conn _) (fun j _ _ ↦ he j)
  have hne := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed E
    (fun n ↦ closure_mono (image_mono (Ici_subset_Ici.mpr (Nat.le_succ n))))
    (fun n ↦ ⟨a n, hn n⟩) isClosed_closure.isCompact (fun _ ↦ isClosed_closure)
  refine ⟨⋂ n, E n, isClosed_iInter (fun _ ↦ isClosed_closure), hne, ?_, iInter_subset E⟩
  obtain ⟨y, hy⟩ := hne
  obtain ⟨A, hA, hca, ho, hya⟩ := d.finite_connection hX o y
  obtain ⟨N, hN⟩ := (hA.preimage hi.injOn).bddAbove
  refine ⟨N, ?_⟩
  intro i hni
  apply mem_iInter.mpr
  intro n
  have hc' : IsConnected (d.body (A ∪ E n)) := by
    obtain ⟨x, hx⟩ := (d.conn y).nonempty
    rw [union]
    exact IsConnected.union ⟨x, subset hya hx, subset (mem_iInter.mp hy n) hx⟩ hca (hc n)
  let j := max i n
  have hj : a j ∈ E n := subset_closure ⟨j, show n ≤ j from le_max_right _ _, rfl⟩
  have h := d.required_closed hX (hA.isClosed.union (show IsClosed (E n) from isClosed_closure))
    hc' (.inl ho) (.inr hj) (ha i j (le_max_left _ _))
  exact h.resolve_left fun e ↦ hni.not_ge (hN (show i ∈ a ⁻¹' A from e))

/-- Given a compact connected set through the root, all later contacts are
excluded once a single ray vertex is missed. -/
private theorem bounded_hits (hX : IsDendroid X) (o : V) (a : ℕ → V)
    (ha : ∀ i j, i ≤ j → d.required o (a i) (a j))
    {x : X} (hx : x ∈ d.D o) {K : Set X} (hk : IsCompact K) (hc : IsConnected K)
    (hxk : x ∈ K) {j : ℕ} (hj : Disjoint K (d.D (a j))) :
    ∀ i ≥ j, a i ∉ d.hits univ K := by
  intro i hi h
  have hsub : K ⊆ d.body univ := by
    intro z _
    obtain ⟨A, _, he⟩ := d.arcs (fun _ ↦ z) continuous_const
    exact mono (subset_univ A) (he (mem_range_self 0))
  have h' := d.required_closed hX (d.closed_hits isClosed_univ hk.isClosed)
    (d.connected_hits hc hsub) ⟨mem_univ o, x, hx, hxk⟩ h (ha j i hi)
  obtain ⟨z, hz, hzk⟩ := h'.2
  exact disjoint_left.mp hj hzk hz

private theorem exhaustion (hX : IsDendroid X) (o : V) (a : ℕ → V)
    (hi : Function.Injective a) (ha : ∀ i j, i ≤ j → d.required o (a i) (a j)) :
    ∃ B : ℕ × ℕ → Set V, (∀ i, IsClosed (B i)) ∧ (∀ i, ∀ n ≥ i.1, a n ∉ B i) ∧
      (⋃ i, B i) = univ := by
  obtain ⟨x, hx⟩ := (d.conn o).nonempty
  let T (i : ℕ × ℕ) := {z | 1 / ((i.2 : ℝ) + 1) ≤ infDist z (d.D (a i.1))}
  have ht (i) : IsClosed (T i) := isClosed_le continuous_const (continuous_infDist_pt _)
  let K (i) := connectedComponentIn (T i) x
  have hk (i) : IsClosed (K i) := by
    by_cases e : x ∈ T i
    · rw [show K i = _ from connectedComponentIn_eq_image e]
      exact (ht i).isClosedMap_subtypeVal _ isClosed_connectedComponent
    · rw [show K i = ∅ from connectedComponentIn_eq_empty e]
      exact isClosed_empty
  refine ⟨fun i ↦ d.hits univ (K i), fun i ↦ d.closed_hits isClosed_univ (hk i), ?_, ?_⟩
  · intro i n hn
    by_cases e : x ∈ T i
    · refine d.bounded_hits hX o a ha hx (hk i).isCompact
        (isConnected_connectedComponentIn_iff.mpr e) (mem_connectedComponentIn e) ?_ n hn
      apply disjoint_left.mpr
      intro z hz hz'
      have h : 1 / ((i.2 : ℝ) + 1) ≤ infDist z (d.D (a i.1)) :=
        connectedComponentIn_subset (T i) x hz
      rw [infDist_zero_of_mem hz'] at h
      exact (show (0 : ℝ) < 1 / ((i.2 : ℝ) + 1) by positivity).not_ge h
    · intro h
      obtain ⟨z, _, hz⟩ := h.2
      rw [show K i = ∅ from connectedComponentIn_eq_empty e] at hz
      exact hz.elim
  · apply eq_univ_of_forall
    intro v
    obtain ⟨A, hA, hc, ho, hv⟩ := d.finite_connection hX o v
    obtain ⟨N, hN⟩ := (hA.preimage hi.injOn).bddAbove
    let j := N + 2
    have hdis : Disjoint (d.body A) (d.D (a j)) := by
      apply disjoint_left.mpr
      intro z hz hz'
      have hconn : IsConnected (d.body (A ∪ {a j})) := by
        rw [union, singleton]
        exact IsConnected.union ⟨z, hz, hz'⟩ hc (d.conn _)
      have h := ha (N+1) j (by omega) _ (hA.union (finite_singleton _)) hconn
        (.inl ho) (.inr rfl)
      have e : a (N+1) ∈ A := h.resolve_right fun e ↦
        (show N + 1 ≠ j by omega) (hi (mem_singleton_iff.mp e))
      exact (Nat.lt_succ_self N).not_ge (hN (show N+1 ∈ a ⁻¹' A from e))
    obtain ⟨y, hy, hmin⟩ := (d.compact hA.isClosed).exists_isMinOn hc.nonempty
      (continuous_infDist_pt (d.D (a j))).continuousOn
    have hpos : 0 < infDist y (d.D (a j)) := lt_of_le_of_ne infDist_nonneg fun e ↦
      disjoint_left.mp hdis hy (((d.compact_member _).isClosed.mem_iff_infDist_zero
        (d.conn _).nonempty).mpr e.symm)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
    have hsub : d.body A ⊆ T (j, k) := fun _ hz ↦ hk.le.trans (hmin hz)
    obtain ⟨z, hz⟩ := (d.conn v).nonempty
    exact mem_iUnion.mpr ⟨(j, k), mem_univ _, z, hz,
      hc.isPreconnected.subset_connectedComponentIn (subset ho hx) hsub (subset hv hz)⟩

variable [ZeroDimensionalSpace V]

/-- No infinite ray occurs in the contact graph. -/
theorem no_ray (hX : IsDendroid X) (o : V) :
    WellFounded fun q p ↦ d.required o p q ∧ ¬ d.required o q p := by
  by_contra hn
  obtain ⟨a, hi, he, ha⟩ := (d.paths hX o).ray hn
  obtain ⟨C, hc, hne, ⟨N, hN⟩, hsub⟩ := d.recurrent hX o a hi he ha
  obtain ⟨B, hb, hmiss, hall⟩ := d.exhaustion hX o a hi ha
  obtain ⟨M, _, hm, ⟨x, hx, hxm⟩, i, hbi⟩ := RootedGraph.clopen_refinement hc isOpen_univ
    ⟨hne.choose, hne.choose_spec, mem_univ _⟩ B hb (by rw [hall]; exact subset_univ _)
  obtain ⟨_, h', n, hn', rfl⟩ :=
    mem_closure_iff.mp (hsub (max (N + 1) i.1) hx) M hm.isOpen hxm
  exact hmiss i n ((le_max_right _ _).trans hn')
    (hbi ⟨hN n (Nat.lt_of_succ_le ((le_max_left _ _).trans hn')), h'⟩)

end Family
end TopologyByExample.OpenProblems.Solutions.TbeOp0058
