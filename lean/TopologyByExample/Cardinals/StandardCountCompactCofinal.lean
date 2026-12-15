/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCountCompactStages
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compact cofinality of countable metric spaces

A compact set is covered by some code. Otherwise the set of points
where no relative neighbourhood is so covered has an isolated point,
by scatteredness. A small compact neighbourhood of that point splits
into shrinking pieces that are each covered, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open Metric CardinalCharacteristics Filter

namespace CompactCodes

variable {X : Type} [MetricSpace X] [Countable X]

private theorem good_local {K T : Set X} (ht : IsCompact T) (hs : T ⊆ K)
    (h : ∀ x ∈ T, ∃ V ∈ 𝓝[K] x, Good V) : Good T := by
  choose V hv hg using h
  obtain ⟨s, hc⟩ := ht.elim_nhdsWithin_subcover' V
    (fun x hx ↦ nhdsWithin_mono x hs (hv x hx))
  exact (good_finite_union s (K := fun t : T ↦ V _ t.property)
    fun t ↦ hg _ t.property).mono hc

private theorem good_centre (x : X) {T : Set X} (hs : T ⊆ closedBall x (radius 0))
    (h : ∀ n, Good (T \ ball x (radius (n + 1)))) : Good T := by
  refine (good_assemble x h).mono ?_
  intro y hy
  by_contra hn
  have he : y ≠ x := fun h ↦ hn (Or.inl h)
  have hp (n : ℕ) : y ∈ closedBall x (radius n) := by
    induction n with
    | zero => exact hs hy
    | succ n ih =>
      have hb : y ∈ ball x (radius (n + 1)) := by
        by_contra hb
        exact hn (Or.inr (mem_iUnion.mpr ⟨n, ⟨hy, hb⟩, ih⟩))
      exact ball_subset_closedBall hb
  obtain ⟨n, hlt⟩ := exists_nat_one_div_lt (dist_pos.mpr he)
  exact hlt.not_ge (mem_closedBall.mp (hp n))

theorem good_compact {K : Set X} (hk : IsCompact K) : Good K := by
  let Bad := {x : K | ¬ ∃ V ∈ 𝓝[K] x.val, Good V}
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have hsc : ScatteredSpace K := CompactHausdorff.compact_t2_countable_scattered
  apply good_local hk (Subset.refl K)
  intro z hz
  by_contra hn
  obtain ⟨x, hx, U, hu, hiso⟩ := scatteredSpace_iff_exists_isolated.mp hsc Bad ⟨⟨z, hz⟩, hn⟩
  obtain ⟨V, hv, ho, hxv⟩ := _root_.mem_nhds_iff.mp hu
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  have hnh : W ∩ closedBall x.val (radius 0) ∈ 𝓝 x.val :=
    inter_mem (hw.mem_nhds hxv) (closedBall_mem_nhds _ (radius_pos 0))
  obtain ⟨S, hs, hclosed, hsub⟩ := exists_mem_nhds_isClosed_subset hnh
  refine hx ⟨K ∩ S, inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds hs),
    good_centre x.val (fun _ hy ↦ (hsub hy.2).2) ?_⟩
  intro n
  refine good_local (T := (K ∩ S) \ ball x.val (radius (n + 1)))
    ((hk.inter_right hclosed).inter_right isOpen_ball.isClosed_compl)
    (sdiff_subset.trans inter_subset_left) ?_
  rintro y ⟨⟨hy, hys⟩, hm⟩
  by_contra hbad
  have he : (⟨y, hy⟩ : K) = x := hiso ⟨hv (hsub hys).1, hbad⟩
  have hyx : y = x.val := congrArg Subtype.val he
  exact hm (mem_ball.mpr (by simpa [hyx] using radius_pos (n + 1)))

end CompactCodes

open CompactCodes

/-- The cofinality of compact subsets of a countable metric space, by inclusion,
is at most the dominating number. -/
theorem cof_compacts_le_dominating (X : Type) [MetricSpace X] [Countable X] :
    Order.cof {K : Set X // IsCompact K} ≤ dominatingNumber := by
  obtain ⟨F, hf, hd⟩ := pointwise_cofinal ℕ
  let e (p : OmegaOne × F) : {K : Set X // IsCompact K} :=
    ⟨(stage p.1).value p.2.val, (stage p.1).compact _⟩
  refine le_trans (b := #(range e)) (Order.cof_le ?_) (mk_range_le.trans ?_)
  · intro K
    obtain ⟨a, g, hg⟩ := good_compact K.property
    obtain ⟨f, hm, h⟩ := hd g
    exact ⟨_, mem_range_self (a, ⟨f, hm⟩), hg.trans ((stage a).monotone h)⟩
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  have hs := aleph_one_le_iff.mpr (aleph0_lt_boundingNumber.trans_le
    boundingNumber_le_dominatingNumber)
  rw [mk_prod, lift_id, lift_id, mk_omegaOne]
  exact (mul_le_mul' hs hf).trans_eq (mul_eq_self hk)

assert_standard_axioms cof_compacts_le_dominating

end TopologyByExample.Cardinals.Standard
