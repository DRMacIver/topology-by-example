/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Dense
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Metrization
import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Transfers

/-!
# The separable case for groups of sequential order at most two

A quotient by a family of at most ℵ₁ continuous functions and all their
two-sided translates has a small separating family when ℵ₁ is less than 𝔟.
Use the open quotient map to retain the bound on sequential order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

namespace OrderTwo

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  [SeparableSpace G] [SequentialSpace G] (h : StrongDichotomy)
  (hb : ℵ₁ < CardinalCharacteristics.boundingNumber)

include h hb

private theorem metrizable_of_translates {ι : Type} (hs : HasFiniteSequentialOrderLe G 2)
    (hi : #ι ≤ ℵ₁) (f : ι → C(G, ℝ))
    (hsep : ∀ x y, (∀ (i : ι) (a b : G), f i (a * x * b) = f i (a * y * b)) → x = y) :
    MetrizableSpace G := by
  obtain ⟨D, hd, hD⟩ := exists_countable_dense G
  have : Countable D := hd.to_subtype
  have hcard : #(ι × D × D) ≤ ℵ₁ := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hi (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
      (Cardinal.mul_eq_self aleph0_lt_aleph_one.le)
  refine metrizable_of_coordinates h hs ⟨ι × D × D, hcard.trans_lt hb,
    fun p ↦ ⟨fun x ↦ f p.1 (p.2.1.val * x * p.2.2.val), ?_⟩, fun x y he ↦
      hsep x y fun i a b ↦ ?_⟩
  · exact (f p.1).continuous.comp ((continuous_const.mul continuous_id).mul continuous_const)
  · refine (hD.prod hD).induction
      (P := fun p ↦ f i (p.1 * x * p.2) = f i (p.1 * y * p.2))
      (fun p hp ↦ he (i, ⟨p.1, hp.1⟩, ⟨p.2, hp.2⟩)) ?_ (a, b)
    exact isClosed_eq
      ((f i).continuous.comp ((continuous_fst.mul continuous_const).mul continuous_snd))
      ((f i).continuous.comp ((continuous_fst.mul continuous_const).mul continuous_snd))

/-- Under the stronger ideal dichotomy and `ℵ₁ < 𝔟`, every separable Hausdorff
group of sequential order at most two is metrizable. -/
theorem metrizable_of_separable (hs : HasFiniteSequentialOrderLe G 2) :
    MetrizableSpace G := by
  by_contra hn
  have step (i : OmegaOne) (f : Iio i → C(G, ℝ)) :
      ∃ x y, x ≠ y ∧ ∀ (j : Iio i) (a b : G), f j (a * x * b) = f j (a * y * b) := by
    by_contra! he
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    refine hn (metrizable_of_translates h hb hs (mk_le_aleph0.trans aleph0_lt_aleph_one.le) f ?_)
    intro x y hxy
    by_contra hne
    obtain ⟨j, a, b, hj⟩ := he x y hne
    exact hj (hxy j a b)
  obtain ⟨f, x, y, hxy, he⟩ := exists_pair_sequence step
  obtain ⟨N, hN, hc, g, hg, hsep⟩ := exists_separating_quotient f
  let q : G → G ⧸ N := QuotientGroup.mk
  have hq : IsQuotientMap q := QuotientGroup.isQuotientMap_mk N
  have : SeparableSpace (G ⧸ N) := hq.separableSpace
  have : SequentialSpace (G ⧸ N) := hq.sequentialSpace
  have hs' := open_image hs hq.continuous QuotientGroup.isOpenMap_coe hq.surjective
  have : MetrizableSpace (G ⧸ N) :=
    metrizable_of_translates h hb hs' Cardinals.Standard.mk_omegaOne.le g hsep
  have : SecondCountableTopology (G ⧸ N) := by
    let _ := pseudoMetrizableSpaceUniformity (G ⧸ N)
    have := pseudoMetrizableSpaceUniformity_countably_generated (G ⧸ N)
    exact UniformSpace.secondCountable_of_separable (G ⧸ N)
  refine no_right_separated (fun i ↦ (q (x i), q (y i)))
    (fun i ↦ {p | g i p.1 ≠ g i p.2}) (fun i ↦ ?_) (fun i ↦ ?_) (fun i j hij ↦ ?_)
  · exact (isClosed_eq ((g i).continuous.comp continuous_fst)
      ((g i).continuous.comp continuous_snd)).isOpen_compl
  · simpa only [Set.mem_ofPred_eq, q, hg] using hxy i
  · simpa only [Set.mem_ofPred_eq, q, hg, not_not] using he i j hij

end OrderTwo

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
