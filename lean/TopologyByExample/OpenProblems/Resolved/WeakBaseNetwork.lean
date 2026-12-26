/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.RankedSpace
import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# A weak base that is not a `k`-network under CH

Under the continuum hypothesis there is a compact Hausdorff space with a weak base that is
countable at each point and whose union is not a `k`-network. The space is the one-point
compactification of a locally compact space of the kind constructed by N. N. Jakovlev. The points
of that space have ranks in `ℕ`. A closed set of points of bounded rank is compact, and each
compact set has bounded rank. So the complements of the sets of points of rank at most `n` are the
members of a weak base at the point at infinity. If we use only those `n` for which uncountably
many points have rank at most `n`, then no finite subfamily of the weak base covers the space,
because the other members are countable. The space is not first countable, since a sequence of
points of bounded rank cannot converge to the point at infinity.

This gives one direction of a question in the survey of C. Liu and Y. Tanaka in *Open Problems in
Topology II*: a negative answer is consistent with ZFC. It also gives one direction of a question
of V. I. Malykhin on weakly first countable compacta that are not first countable; that such
compacta exist under CH is known.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.WeakBaseNetwork

open GeneralAndOrdered RankedSystem

/-- A pointwise countable weak base gives decreasing sequences of weak neighbourhoods. -/
private theorem weaklyFirstCountable {X : Type} [TopologicalSpace X] {ℬ : X → Set (Set X)}
    (hℬ : IsWeakBase ℬ) (hc : ∀ x, (ℬ x).Countable) :
    PearlTopologyProceedings1.IsWeaklyFirstCountable X := by
  have h (x : X) : ∃ W : ℕ → ℬ x, (∀ n, (W (n + 1)).val ⊆ (W n).val) ∧
      ∀ V ∈ ℬ x, ∃ n, (W n).val ⊆ V := by
    obtain ⟨e, he⟩ := (hc x).exists_eq_range (hℬ.1 x).1
    have hstep (V W : ℬ x) : ∃ U : ℬ x, U.val ⊆ V.val ∩ W.val := by
      obtain ⟨U, hU, h1⟩ := (hℬ.1 x).2.2 V V.property W W.property
      exact ⟨⟨U, hU⟩, h1⟩
    choose m hm using hstep
    let e' (n : ℕ) : ℬ x := ⟨e n, he.ge (mem_range_self n)⟩
    let W (n : ℕ) : ℬ x := Nat.rec (e' 0) (fun n V ↦ m V (e' n)) n
    refine ⟨W, fun n ↦ (hm (W n) (e' n)).trans inter_subset_left, fun V hV ↦ ?_⟩
    obtain ⟨n, rfl⟩ := he.le hV
    exact ⟨n + 1, (hm (W n) (e' n)).trans inter_subset_right⟩
  choose W hW hWV using h
  refine ⟨fun x n ↦ (W x n).val, fun x n ↦ ⟨(hℬ.1 x).2.1 _ (W x n).property, hW x n⟩,
    fun U ↦ (hℬ.2 U).trans ⟨fun h x hx ↦ ?_, fun h x hx ↦ ?_⟩⟩
  · obtain ⟨V, hV, hVU⟩ := h x hx
    obtain ⟨n, hn⟩ := hWV x V hV
    exact ⟨n, hn.trans hVU⟩
  · obtain ⟨n, hn⟩ := h x hx
    exact ⟨_, (W x n).property, hn⟩

/-- Under CH some compact Hausdorff space has a pointwise countable weak base whose union is not a
`k`-network, and it is not first countable. -/
private theorem exists_space (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ∃ (X : Type) (_ : TopologicalSpace X) (ℬ : X → Set (Set X)), CompactSpace X ∧ T2Space X ∧
      IsWeakBase ℬ ∧ (∀ x, (ℬ x).Countable) ∧ ¬ IsKNetwork (⋃ x, ℬ x) ∧
      ¬ FirstCountableTopology X := by
  classical
  obtain ⟨I, _, _, S, N, -, hI, huniv, hN, hS⟩ := exists_system hCH
  let _ : TopologicalSpace I := (sys hN).topology
  have : (sys hN).Compatible := ⟨rfl⟩
  have := t2Space hN
  have : WeaklyLocallyCompactSpace I := ⟨fun x ↦
    ⟨_, isCompact_nbhd hN x, (sys hN).mem_nhds 0 x⟩⟩
  -- a rank with uncountably many points below it
  let A (n : ℕ) : Set I := {x | (N x).2 ≤ n}
  obtain ⟨n, hn⟩ : ∃ n, ¬ (A n).Countable := by
    by_contra! h
    exact huniv ((countable_iUnion h).mono fun x _ ↦ mem_iUnion.mpr ⟨(N x).2, le_refl (N x).2⟩)
  have hA {a b : ℕ} (hab : a ≤ b) : A a ⊆ A b := fun x (hx : (N x).2 ≤ a) ↦ hx.trans hab
  let B (k : ℕ) : Set (OnePoint I) := ((↑) '' A (n + k))ᶜ
  let C (x : I) (m : ℕ) : Set (OnePoint I) := (↑) '' (N x).1 m
  let ℬ (p : OnePoint I) : Set (Set (OnePoint I)) := p.elim (range B) fun x ↦ range (C x)
  have hℬc (p : OnePoint I) : (ℬ p).Countable := by
    induction p using OnePoint.rec with
    | infty => exact countable_range B
    | coe x => exact countable_range (C x)
  have hℬ : IsWeakBase ℬ := by
    refine ⟨fun p ↦ ?_, fun U ↦ ?_⟩
    · induction p using OnePoint.rec with
      | infty =>
        refine ⟨range_nonempty B, ?_, ?_⟩
        · rintro _ ⟨k, rfl⟩ ⟨x, -, hx⟩
          exact OnePoint.coe_ne_infty x hx
        · rintro _ ⟨k, rfl⟩ _ ⟨l, rfl⟩
          refine ⟨_, ⟨max k l, rfl⟩, subset_inter ?_ ?_⟩ <;>
            refine compl_subset_compl.mpr (image_mono (hA (Nat.add_le_add_left ?_ n)))
          exacts [le_max_left _ _, le_max_right _ _]
      | coe x =>
        refine ⟨range_nonempty (C x), ?_, ?_⟩
        · rintro _ ⟨m, rfl⟩
          exact ⟨x, (hN x).self m, rfl⟩
        · rintro _ ⟨k, rfl⟩ _ ⟨l, rfl⟩
          exact ⟨_, ⟨max k l, rfl⟩, subset_inter (image_mono ((hN x).anti (le_max_left _ _)))
            (image_mono ((hN x).anti (le_max_right _ _)))⟩
    · rw [OnePoint.isOpen_def, (sys hN).isOpen_iff]
      constructor
      · rintro ⟨h1, h2⟩ p hp
        induction p using OnePoint.rec with
        | infty =>
          obtain ⟨k, hk⟩ := exists_rank_le hN (h1 hp)
          refine ⟨_, ⟨k, rfl⟩, fun q hq ↦ ?_⟩
          induction q using OnePoint.rec with
          | infty => exact hp
          | coe x =>
            by_contra hx
            exact hq ⟨x, (hk x hx).trans (Nat.le_add_left k n), rfl⟩
        | coe x =>
          obtain ⟨m, hm⟩ := h2 x hp
          exact ⟨_, ⟨m, rfl⟩, image_subset_iff.mpr hm⟩
      · intro h
        have h2 : ∀ x ∈ ((↑) ⁻¹' U : Set I), ∃ m, (sys hN).g m x ⊆ (↑) ⁻¹' U := by
          intro x hx
          obtain ⟨_, ⟨m, rfl⟩, hm⟩ := h x hx
          exact ⟨m, image_subset_iff.mp hm⟩
        refine ⟨fun hU ↦ ?_, h2⟩
        obtain ⟨_, ⟨k, rfl⟩, hk⟩ := h _ hU
        refine isCompact_of_rank hN hS (n + k + 1) _
          ((sys hN).isOpen_iff.mpr h2).isClosed_compl fun x hx ↦ ?_
        by_contra hxk
        refine hx (hk ?_)
        rintro ⟨y, hy, hyx⟩
        exact hxk (Nat.lt_succ_of_le (OnePoint.coe_injective hyx ▸ hy))
  refine ⟨OnePoint I, inferInstance, ℬ, inferInstance, inferInstance, hℬ, hℬc, fun h ↦ ?_,
    fun h ↦ ?_⟩
  swap
  · -- a sequence of points of bounded rank would converge to the point at infinity
    have hmem : OnePoint.infty ∈ closure ((↑) '' A n : Set (OnePoint I)) := by
      by_contra h1
      obtain ⟨h2, -⟩ := OnePoint.isOpen_def.mp (isClosed_closure (s := ((↑) '' A n :
        Set (OnePoint I)))).isOpen_compl
      obtain ⟨t, ht⟩ := (h2 h1).elim_finite_subcover (fun x ↦ (N x).1 0)
        (fun x ↦ (sys hN).isOpen 0 x) fun x _ ↦ mem_iUnion.mpr ⟨x, (hN x).self 0⟩
      refine hn ((t.countable_toSet.biUnion (t := fun x _ ↦ insert x (Iio x))
        fun x _ ↦ (hI x).insert x).mono fun x hx ↦ ?_)
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp
        (ht (a := x) fun h3 ↦ h3 (subset_closure (mem_image_of_mem _ hx)))
      exact mem_iUnion₂.mpr ⟨y, hy, ((hN y).le hxy).eq_or_lt⟩
    obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.mp hmem
    choose v hvA hvu using hu
    have hcl : IsClosed (range v) := by
      have h3 : range v = (↑) ⁻¹' (insert OnePoint.infty (range u)) := by
        ext x
        simp only [mem_range, mem_preimage, mem_insert_iff, OnePoint.coe_ne_infty, false_or,
          ← hvu, OnePoint.coe_eq_coe]
      rw [h3]
      exact hlim.isCompact_insert_range.isClosed.preimage OnePoint.continuous_coe
    have hK := isCompact_of_rank hN hS (n + 1) _ hcl (by
      rintro _ ⟨k, rfl⟩
      exact Nat.lt_succ_of_le (hvA k))
    obtain ⟨x, -, hx⟩ := (hK.image OnePoint.continuous_coe).isClosed.mem_of_tendsto hlim
      (Eventually.of_forall fun k ↦ ⟨v k, mem_range_self k, hvu k⟩)
    exact OnePoint.coe_ne_infty x hx
  obtain ⟨ℱ, hℱ, hcov, -⟩ := h univ univ isCompact_univ isOpen_univ subset_rfl
  refine hn ((ℱ.countable_toSet.biUnion (t := fun D _ ↦ {x ∈ A n | (x : OnePoint I) ∈ D})
    fun D hD ↦ ?_).mono fun x hx ↦ ?_)
  · obtain ⟨p, hp⟩ := mem_iUnion.mp (hℱ hD)
    induction p using OnePoint.rec with
    | infty =>
      obtain ⟨k, rfl⟩ := hp
      refine countable_empty.mono ?_
      rintro x ⟨hx, hxB⟩
      exact hxB ⟨x, hA (Nat.le_add_right n k) hx, rfl⟩
    | coe y =>
      obtain ⟨m, rfl⟩ := hp
      refine ((hI y).insert y).mono ?_
      rintro x ⟨-, z, hz, hzx⟩
      rw [← OnePoint.coe_injective hzx]
      exact ((hN y).le ((hN y).sub m hz)).eq_or_lt
  · obtain ⟨D, hD, hxD⟩ := mem_iUnion₂.mp (hcov (mem_univ (x : OnePoint I)))
    exact mem_iUnion₂.mpr ⟨D, hD, hx, hxD⟩

/-- **TBE-OP-3814 under CH.** The weak base of a regular `T₁` weakly first countable space need
not be a `k`-network. -/
public theorem op3814_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ LiuTanakaWeakBaseIsKNetwork := fun h ↦ by
  obtain ⟨X, _, ℬ, _, _, h1, h2, h3, -⟩ := exists_space hCH
  exact h3 (h X inferInstance inferInstance ⟨ℬ, h1, h2⟩ ℬ h1)

/-- **TBE-OP-0594 under CH.** Some compact Hausdorff weakly first countable space is not first
countable. -/
public theorem op0594_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    PearlTopologyProceedings1.PearlC51WeaklyFirstCountableCompactNotC1Zfc := by
  obtain ⟨X, _, ℬ, h1, h2, h3, h4, -, h5⟩ := exists_space hCH
  exact ⟨X, inferInstance, h1, h2, weaklyFirstCountable h3 h4, h5⟩

end TopologyByExample.OpenProblems.Resolved.WeakBaseNetwork
