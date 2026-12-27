/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Order.Filter.CountablyGenerated
import Mathlib.Order.SuccPred.Nat

/-!
# Approaching a unit through an open right ideal

Suppose a space has a continuous multiplication and a two-sided unit
with a countable neighbourhood base. If arbitrarily small compact
connected sets through the unit meet an open right ideal, there is a
connected subset of that ideal whose only possible extra limit point
is the unit. Associativity is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.UnstablePoint

variable {M : Type*} [TopologicalSpace M]

/-- The union of a chain of compact connected sets shrinking to a point
is connected, accumulates at that point and becomes compact on adding it. -/
theorem connected_shrinking_chain (e : M) (B : ℕ → Set M)
    (hk : ∀ n, IsCompact (B n)) (hc : ∀ n, IsConnected (B n))
    (hi : ∀ n, (B n ∩ B (n + 1)).Nonempty)
    (ht : ∀ V ∈ 𝓝 e, ∀ᶠ n in atTop, B n ⊆ V) :
    IsConnected (⋃ n, B n) ∧ e ∈ closure (⋃ n, B n) ∧ IsCompact (insert e (⋃ n, B n)) := by
  classical
  refine ⟨IsConnected.iUnion_of_chain hc hi, mem_closure_iff.mpr ?_,
    isCompact_iff_finite_subcover.mpr ?_⟩
  · intro V hv he
    obtain ⟨n, hn⟩ := (ht V (hv.mem_nhds he)).exists
    obtain ⟨x, hx⟩ := (hc n).nonempty
    exact ⟨x, hn hx, mem_iUnion.mpr ⟨n, hx⟩⟩
  · intro ι U hu hs
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hs (mem_insert e _))
    obtain ⟨N, hN⟩ := eventually_atTop.1 (ht (U i) ((hu i).mem_nhds hi))
    have hf := (finite_Iio N).isCompact_biUnion fun n _ ↦ hk n
    obtain ⟨s, hsub⟩ := hf.elim_finite_subcover U hu
      ((iUnion₂_subset fun n _ ↦ (subset_iUnion B n).trans (subset_insert _ _)).trans hs)
    refine ⟨insert i s, ?_⟩
    rintro x (rfl | hx)
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    rcases lt_or_ge n N with h | h
    · obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hsub (mem_iUnion₂.mpr ⟨n, h, hn⟩))
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hx⟩
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hN n h hn⟩

variable (μ : M × M → M) (e : M) {A : Set M}

private theorem linked_choices (hm : Continuous μ) (hl : ∀ x, μ (e, x) = x)
    (ho : IsOpen A)
    (h : ∀ V ∈ 𝓝 e, ∃ K ⊆ V, IsCompact K ∧ IsConnected K ∧ e ∈ K ∧ (K ∩ A).Nonempty)
    (U : ℕ → Set M) (hu : ∀ n, U n ∈ 𝓝 e) :
    ∃ (K : ℕ → Set M) (f : ℕ → M),
      (∀ n, K n ⊆ U n ∧ IsCompact (K n) ∧ IsConnected (K n) ∧ e ∈ K n ∧
        f n ∈ K n ∩ A) ∧ ∀ n, ∀ x ∈ K (n + 1), μ (x, f n) ∈ A := by
  let S (n : ℕ) := {q : Set M × M // q.1 ⊆ U n ∧ IsCompact q.1 ∧
    IsConnected q.1 ∧ e ∈ q.1 ∧ q.2 ∈ q.1 ∩ A}
  have step (n : ℕ) (q : S n) : ∃ p : S (n + 1), ∀ x ∈ p.val.1, μ (x, q.val.2) ∈ A := by
    have hv : {x | μ (x, q.val.2) ∈ A} ∈ 𝓝 e :=
      (ho.preimage (hm.comp (continuous_id.prodMk continuous_const))).mem_nhds
        (show μ (e, q.val.2) ∈ A from (hl _).symm ▸ q.property.2.2.2.2.2)
    obtain ⟨K, hs, hk, hc, he, f, hf⟩ := h _ (inter_mem (hu (n + 1)) hv)
    exact ⟨⟨(K, f), hs.trans inter_subset_left, hk, hc, he, hf⟩, fun _ hx ↦ (hs hx).2⟩
  choose next hn using step
  obtain ⟨K, hs, hk, hc, he, f, hf⟩ := h _ (hu 0)
  let q : ∀ n, S n := Nat.rec ⟨(K, f), hs, hk, hc, he, hf⟩ next
  exact ⟨fun n ↦ (q n).val.1, fun n ↦ (q n).val.2, fun n ↦ (q n).property,
    fun n ↦ hn n (q n)⟩

/-- If an open right ideal can be reached from the unit in arbitrarily small
compact connected sets, then it has a connected subset accumulating at the
unit and becoming compact on adjoining it. -/
theorem connected_right_ideal [(𝓝 e).IsCountablyGenerated]
    (hm : Continuous μ) (hl : ∀ x, μ (e, x) = x) (hr : ∀ x, μ (x, e) = x)
    (ho : IsOpen A) (hi : ∀ x ∈ A, ∀ y, μ (x, y) ∈ A)
    (h : ∀ V ∈ 𝓝 e, ∃ K ⊆ V, IsCompact K ∧ IsConnected K ∧ e ∈ K ∧ (K ∩ A).Nonempty) :
    ∃ P ⊆ A, IsConnected P ∧ e ∈ closure P ∧ IsCompact (insert e P) := by
  obtain ⟨U, hum, hu⟩ := (𝓝 e).exists_antitone_seq
  obtain ⟨K, f, hs, hf⟩ := linked_choices μ e hm hl ho h U (fun n ↦ hu.mpr ⟨n, Subset.rfl⟩)
  let B (n : ℕ) :=
    (fun x ↦ μ (x, f n)) '' K (n + 1) ∪ (fun x ↦ μ (f (n + 1), x)) '' K n
  refine ⟨⋃ n, B n, iUnion_subset fun n ↦ union_subset ?_ ?_,
    connected_shrinking_chain e B ?_ ?_ ?_ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact hf n x hx
  · rintro _ ⟨x, -, rfl⟩
    exact hi _ (hs (n + 1)).2.2.2.2.2 x
  · intro n
    exact ((hs (n + 1)).2.1.image (hm.comp (continuous_id.prodMk continuous_const))).union
      ((hs n).2.1.image (hm.comp (continuous_const.prodMk continuous_id)))
  · intro n
    exact ((hs (n + 1)).2.2.1.image _ (hm.comp
      (continuous_id.prodMk continuous_const)).continuousOn).union
      ⟨_, mem_image_of_mem _ (hs (n + 1)).2.2.2.2.1,
        mem_image_of_mem _ (hs n).2.2.2.2.1⟩
      ((hs n).2.2.1.image _ (hm.comp (continuous_const.prodMk continuous_id)).continuousOn)
  · intro n
    exact ⟨f (n + 1), Or.inr ⟨e, (hs n).2.2.2.1, hr _⟩,
      Or.inl ⟨e, (hs (n + 2)).2.2.2.1, hl _⟩⟩
  · intro V hv
    obtain ⟨W, hw, T, ht, hsub⟩ := mem_nhds_prod_iff.mp
      (hm.continuousAt.preimage_mem_nhds (show V ∈ 𝓝 (μ (e, e)) by rwa [hl]))
    obtain ⟨N, hN⟩ := hu.mp (inter_mem hw ht)
    filter_upwards [eventually_ge_atTop N] with n hn
    have h₀ := (hs n).1.trans ((hum hn).trans hN)
    have h₁ := (hs (n + 1)).1.trans ((hum (hn.trans (Nat.le_succ n))).trans hN)
    rintro _ (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact hsub (a := (x, f n)) ⟨(h₁ hx).1, (h₀ (hs n).2.2.2.2.1).2⟩
    exact hsub (a := (f (n + 1), x)) ⟨(h₁ (hs _).2.2.2.2.1).1, (h₀ hx).2⟩

end TopologyByExample.UnstablePoint
