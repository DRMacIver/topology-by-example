/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishTreesCuts
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.MetricSpace.Polish

/-!
# Avoiding countably many closed sets by a continuum

In a completely metrizable space, if the endpoints can be joined while
avoiding any one forbidden set in any open neighbourhood in which they
can be joined, there is a compact connected set avoiding all of them.
In locally path connected fixed point spaces it suffices, for forbidden
singletons, to check the avoidance condition globally.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Metric Topology TopologicalSpace

namespace TopologyByExample

private theorem compact_path_tails {X : Type*} [MetricSpace X] [CompleteSpace X]
    (P : ℕ → Set X) (hc : ∀ n, IsCompact (P n))
    (hn : ∀ n : ℕ, ∃ t : Set X, t.Finite ∧ ∀ k > n, P k ⊆ ⋃ y ∈ t, ball y (1 / (n + 1 : ℝ))) :
    IsCompact (closure (⋃ n, P n)) := by
  refine isCompact_iff_totallyBounded_isComplete.mpr ⟨TotallyBounded.closure ?_,
    isClosed_closure.isComplete⟩
  refine Metric.totallyBounded_iff.mpr fun ε hε ↦ ?_
  obtain ⟨n, hnε⟩ := exists_nat_one_div_lt hε
  obtain ⟨t, ht, hcov⟩ := hn n
  have hhead : IsCompact (⋃ i ∈ Iic n, P i) := (finite_Iic n).isCompact_biUnion fun i _ ↦ hc i
  obtain ⟨s, hs, hsc⟩ := Metric.totallyBounded_iff.mp hhead.totallyBounded ε hε
  refine ⟨s ∪ t, hs.union ht, fun x hx ↦ ?_⟩
  obtain ⟨k, hk⟩ := mem_iUnion.mp hx
  rcases le_or_gt k n with h | h
  · obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp (hsc (mem_iUnion₂.mpr ⟨k, h, hk⟩))
    exact mem_iUnion₂.mpr ⟨y, Or.inl hy, hyx⟩
  · obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp (hcov k h hk)
    exact mem_iUnion₂.mpr ⟨y, Or.inr hy, ball_subset_ball hnε.le hyx⟩

variable {X : Type*} [TopologicalSpace X] [IsCompletelyMetrizableSpace X]
  {U : Set X} {a b : X}

/-- If two points can be joined in an open set and each of a sequence of closed sets
can be avoided in every smaller open set in which they can be joined, then some
compact connected subset of the original open set joins them avoiding the whole union. -/
public theorem exists_continuum_avoiding (hU : IsOpen U) (h : JoinedIn U a b)
    (F : ℕ → Set X) (hc : ∀ n, IsClosed (F n))
    (hav : ∀ n V, IsOpen V → V ⊆ U → JoinedIn V a b → JoinedIn (V \ F n) a b) :
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ a ∈ K ∧ b ∈ K ∧ K ⊆ U \ ⋃ n, F n := by
  let := upgradeIsCompletelyMetrizable X
  let S := {V : Set X // IsOpen V ∧ V ⊆ U ∧ JoinedIn V a b}
  have step (n : ℕ) (V : S) : ∃ W : S, closure W.val ⊆ V.val \ F n ∧
      ∃ t : Set X, t.Finite ∧ W.val ⊆ ⋃ y ∈ t, ball y (1 / (n + 1 : ℝ)) := by
    obtain ⟨p, hp⟩ := hav n V.val V.property.1 V.property.2.1 V.property.2.2
    have hpc := isCompact_range p.continuous
    obtain ⟨t, ht, hcov⟩ := Metric.totallyBounded_iff.mp hpc.totallyBounded
      (1 / (n + 1 : ℝ)) (by positivity)
    obtain ⟨W, ho, hw, he⟩ := normal_exists_closure_subset hpc.isClosed
      ((V.property.1.sdiff (hc n)).inter (isOpen_biUnion fun _ _ ↦ isOpen_ball))
      (subset_inter (range_subset_iff.mpr hp) hcov)
    have hs : W ⊆ V.val := subset_closure.trans (he.trans (inter_subset_left.trans sdiff_subset))
    refine ⟨⟨W, ho, hs.trans V.property.2.1, p, range_subset_iff.mp hw⟩,
      he.trans inter_subset_left, t, ht, subset_closure.trans (he.trans inter_subset_right)⟩
  choose next hn ht using step
  let V : ℕ → S := Nat.rec ⟨U, hU, Subset.rfl, h⟩ next
  have hs (n : ℕ) : closure (V (n+1)).val ⊆ (V n).val \ F n := hn n (V n)
  have hd : Antitone fun n ↦ (V n).val :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans ((hs n).trans sdiff_subset)
  let P (n : ℕ) := range (V n).property.2.2.somePath
  have hp (n) : P n ⊆ (V n).val := range_subset_iff.mpr (V n).property.2.2.somePath_mem
  have ha (n) : a ∈ P n := (V n).property.2.2.somePath.source_mem_range
  have hb (n) : b ∈ P n := (V n).property.2.2.somePath.target_mem_range
  have hcompact : IsCompact (closure (⋃ n, P n)) := by
    refine compact_path_tails P (fun n ↦ isCompact_range (V n).property.2.2.somePath.continuous)
      (fun n ↦ ?_)
    obtain ⟨t, ht', hcov⟩ := ht n (V n)
    exact ⟨t, ht', fun k hk ↦ (hp k).trans ((hd (Nat.succ_le_of_lt hk)).trans hcov)⟩
  let K (n : ℕ) := closure (⋃ k : Ici n, P k.val)
  have hm : Antitone K := by
    intro i j hij
    apply closure_mono
    exact iUnion_subset fun k ↦ subset_iUnion (fun l : Ici i ↦ P l.val) ⟨k, hij.trans k.property⟩
  have hk (n) : IsCompact (K n) :=
    hcompact.of_isClosed_subset isClosed_closure (closure_mono
      (iUnion_subset fun k ↦ subset_iUnion P k.val))
  have hcl (n) : IsClosed (K n) := isClosed_closure
  have hconn (n) : IsPreconnected (K n) := by
    apply IsPreconnected.closure
    refine isPreconnected_iUnion ⟨a, mem_iInter.mpr fun k ↦ ha k⟩ fun k ↦ ?_
    exact (isConnected_range (V k).property.2.2.somePath.continuous).isPreconnected
  have hka : a ∈ ⋂ n, K n :=
    mem_iInter.mpr fun n ↦ subset_closure (mem_iUnion.mpr ⟨⟨n, mem_Ici.mpr le_rfl⟩, ha n⟩)
  have hkb : b ∈ ⋂ n, K n :=
    mem_iInter.mpr fun n ↦ subset_closure (mem_iUnion.mpr ⟨⟨n, mem_Ici.mpr le_rfl⟩, hb n⟩)
  refine ⟨⋂ n, K n, (hk 0).of_isClosed_subset (isClosed_iInter hcl) (iInter_subset K 0),
    ⟨⟨a, hka⟩, CompactLimits.isPreconnected_iInter K hm hk hcl hconn⟩, hka, hkb, ?_⟩
  intro x hx
  have hx' (n) : x ∈ (V n).val \ F n := by
    refine hs n ((closure_mono ?_) (mem_iInter.mp hx (n+1)))
    exact iUnion_subset fun k ↦ (hp k.val).trans (hd k.property)
  exact ⟨(V 0).property.2.1 (hx' 0).1, fun h' ↦
    (mem_iUnion.mp h').elim fun n h'' ↦ (hx' n).2 h''⟩

/-- In a locally path connected completely metrizable fixed point space, two points
joinable in an open set lie in a continuum there avoiding a given countable set,
provided each of its points can separately be avoided in the ambient space. -/
public theorem FixedPointProperty.exists_continuum_avoiding_countable
    [FixedPointProperty X] [LocallyPathConnectedSpace X]
    (hU : IsOpen U) (h : JoinedIn U a b) {D : Set X} (hd : D.Countable)
    (hav : ∀ z ∈ D, JoinedIn {z}ᶜ a b) :
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ a ∈ K ∧ b ∈ K ∧ K ⊆ U \ D := by
  rcases D.eq_empty_or_nonempty with rfl | hD
  · refine ⟨range h.somePath, isCompact_range h.somePath.continuous,
      isConnected_range h.somePath.continuous, h.somePath.source_mem_range,
      h.somePath.target_mem_range, ?_⟩
    simpa using range_subset_iff.mpr h.somePath_mem
  obtain ⟨f, rfl⟩ := hd.exists_eq_range hD
  have he : (⋃ n, {f n}) = range f := by ext; simp
  rw [← he]
  exact exists_continuum_avoiding hU h (fun n ↦ {f n}) (fun _ ↦ isClosed_singleton)
    fun n _ ho _ hj ↦ FixedPointProperty.joinedIn_sdiff_singleton ho hj
      (hav _ (mem_range_self n))

end TopologyByExample
