/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialCompact
import Mathlib.Data.Finsupp.Indicator

/-!
# Escaping compact sets in each ordinary cylinder

Inside any given cylinder alter an increasing finite number of fresh
coordinates to one. A cluster point would need infinitely many nonzero
coordinates. The sequence fits in a closed countable set omitting the
starting point, furnishing a test for compact-open inversion.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Radial.Layout

variable {I : Type} [Infinite I] {X : Set (V I)} (L : Layout I)

public theorem escape (full : ∀ x : V I, x ≠ 0 → x ∈ X) (x : X) (s : Finset I) :
    ∃ A : Set X, @IsClosed X (L.topology X) A ∧ x ∉ A ∧
      ∀ K : Set X, @IsCompact X (L.topology X) K →
        ∃ y ∈ A, y ∉ K ∧ matchesOn s x.val y.val := by
  classical
  let _ := L.topology X
  let D : Set I := (↑(s ∪ x.val.support) : Set I)ᶜ
  have hi : D.Infinite := (s ∪ x.val.support).finite_toSet.infinite_compl
  let b : ℕ ↪ I := (hi.natEmbedding D).trans ⟨Subtype.val, Subtype.val_injective⟩
  have fresh (n : ℕ) : b n ∉ s ∧ x.val (b n) = 0 := by
    have e : b n ∈ D := (hi.natEmbedding D n).property
    exact ⟨fun h ↦ e (Finset.mem_union_left _ h), not_ne_iff.mp fun h ↦ e
      (Finset.mem_union_right _ (Finsupp.mem_support_iff.mpr h))⟩
  let T (n : ℕ) := (Finset.range (n + 1)).image b
  let u (n : ℕ) := x.val + Finsupp.indicator (T n) (fun _ _ ↦ (1 : ZMod 2))
  have he (k n : ℕ) (h : k ≤ n) : u n (b k) = 1 := by
    have hm : b k ∈ T n := Finset.mem_image_of_mem b (Finset.mem_range.mpr (Nat.lt_succ_of_le h))
    unfold u
    rw [Finsupp.add_apply, Finsupp.indicator_of_mem hm,
      (fresh k).2, zero_add]
  have hu (n : ℕ) : u n ∈ X := by
    apply full
    intro h
    have := he 0 n (Nat.zero_le _)
    rw [h, Finsupp.zero_apply] at this
    exact zero_ne_one this
  let v (n : ℕ) : X := ⟨u n, hu n⟩
  obtain ⟨C, hc, hs⟩ := supported (countable_range v)
  let G := {z : X | z.val (b 0) = 1}
  have hg : Ordinary G :=
    fun y hy ↦ ⟨{b 0}, fun z hz e ↦ hy ((e _ (by simp)).trans hz)⟩
  refine ⟨slab X C ∩ G, L.closed_iff.mpr (.inr ⟨(slab_ordinary C).inter hg,
    L.small_countable ((slab_countable hc).mono inter_subset_left)⟩), ?_, fun K hk ↦ ?_⟩
  · exact fun h ↦ zero_ne_one (((fresh 0).2).symm.trans h.2)
  have hv : ¬ ∃ᶠ n in atTop, v n ∈ K := by
    intro hh
    obtain ⟨y, _, hy⟩ := hk.exists_mapClusterPt_of_frequently hh
    have ht : range b ⊆ (y.val.support : Set I) := by
      rintro _ ⟨k, rfl⟩
      have ho : y.val (b k) = 1 := L.cluster_coord hy
        ((eventually_ge_atTop k).mono fun n hn ↦ he k n hn)
      exact Finsupp.mem_support_iff.mpr (ho.trans_ne one_ne_zero)
    exact (infinite_range_of_injective b.injective) (y.val.support.finite_toSet.subset ht)
  obtain ⟨n, hn⟩ := (not_frequently.mp hv).exists
  refine ⟨v n, ⟨hs (mem_range_self _), he 0 n (Nat.zero_le _)⟩, hn, fun j hj ↦ ?_⟩
  have ht : j ∉ T n := by
    intro ht
    obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp ht
    exact (fresh k).1 hj
  change x.val j = u n j
  unfold u
  rw [Finsupp.add_apply, Finsupp.indicator_of_notMem ht, add_zero]

end TopologyByExample.OpenProblems.Resolved.Radial.Layout
