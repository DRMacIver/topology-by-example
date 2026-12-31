/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.ContinuousMap.Basic
public import TopologyByExample.OpenProblems.Resolved.SequentialGroups.Diagonal

/-!
# Quotients separated by two-sided translates

A family of continuous functions on a topological group determines a closed normal
subgroup by equalities on all its two-sided translates. The translates of the
descended family separate points of the quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology Filter TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FrechetGroups

variable {G ι : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Factor continuous functions through a group quotient on which their
two-sided translates separate points. -/
public theorem exists_separating_quotient (f : ι → C(G, ℝ)) :
    ∃ N : Subgroup G, ∃ _ : N.Normal, IsClosed (N : Set G) ∧
      ∃ g : ι → C(G ⧸ N, ℝ), (∀ i (x : G), g i (QuotientGroup.mk x) = f i x) ∧
        ∀ x y : G ⧸ N, (∀ (i : ι) (a b : G ⧸ N),
          g i (a * x * b) = g i (a * y * b)) → x = y := by
  let N : Subgroup G := {
    carrier := {x | ∀ (i : ι) (a b : G), f i (a * x * b) = f i (a * b)}
    one_mem' := by simp
    mul_mem' := by
      intro x y hx hy i a b
      rw [← mul_assoc a x y, hy i (a * x) b, hx i a b]
    inv_mem' := by
      intro x hx i a b
      simpa using (hx i (a * x⁻¹) b).symm }
  have hn : N.Normal := by
    refine ⟨fun x hx z i a b ↦ ?_⟩
    simpa [mul_assoc] using hx i (a * z) (z⁻¹ * b)
  have hc : IsClosed (N : Set G) := by
    change IsClosed {x | ∀ (i : ι) (a b : G), f i (a * x * b) = f i (a * b)}
    simp only [Set.ofPred_forall]
    refine isClosed_iInter fun i ↦ isClosed_iInter fun a ↦
      isClosed_iInter fun b ↦ isClosed_eq ?_ continuous_const
    exact (f i).continuous.comp ((continuous_const.mul continuous_id).mul continuous_const)
  let q := QuotientGroup.mk' N
  have hq : IsQuotientMap q := QuotientGroup.isQuotientMap_mk N
  obtain ⟨s, hs⟩ := hq.surjective.hasRightInverse
  have eq (i : ι) (x : G) : f i (s (q x)) = f i x := by
    have hx : x⁻¹ * s (q x) ∈ N := QuotientGroup.eq.mp (hs (q x)).symm
    simpa using hx i x 1
  let g : ι → C(G ⧸ N, ℝ) := fun i ↦ ⟨f i ∘ s, hq.continuous_iff.2 (by
    rw [show (⇑(f i) ∘ s) ∘ q = f i from funext (eq i)]
    exact (f i).continuous)⟩
  have hg (i : ι) (x : G) : g i (q x) = f i x := eq i x
  refine ⟨N, hn, hc, g, hg, ?_⟩
  intro x y he
  obtain ⟨x, rfl⟩ := hq.surjective x
  obtain ⟨y, rfl⟩ := hq.surjective y
  refine QuotientGroup.eq.mpr ?_
  intro i a b
  have h := he i (q (a * x⁻¹)) (q b)
  rw [← map_mul, ← map_mul, ← map_mul, ← map_mul, hg, hg] at h
  simpa [mul_assoc] using h.symm

/-- In a separable countably compact sequential group, a small separating
family of two-sided translates suffices for the Fréchet–Urysohn property. -/
public theorem frechet_of_translates [SeparableSpace G] [SequentialSpace G]
    [CountablyCompactSpace G] (hb : ℵ₁ < CardinalCharacteristics.boundingNumber)
    (hi : #ι ≤ ℵ₁) (f : ι → C(G, ℝ))
    (hs : ∀ x y, (∀ (i : ι) (a b : G), f i (a * x * b) = f i (a * y * b)) → x = y) :
    FrechetUrysohnSpace G := by
  obtain ⟨D, hd, hD⟩ := exists_countable_dense G
  have : Countable D := hd.to_subtype
  have hcard : #(ι × D × D) ≤ ℵ₁ := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hi (mk_le_aleph0.trans aleph0_lt_aleph_one.le)).trans_eq
      (Cardinal.mul_eq_self aleph0_lt_aleph_one.le)
  refine frechet_of_separating (hcard.trans_lt hb)
    (fun (p : ι × D × D) x ↦ f p.1 (p.2.1.val * x * p.2.2.val)) (fun p ↦ ?_)
    (fun x y h ↦ hs x y fun i a b ↦ ?_)
  · exact (f p.1).continuous.comp ((continuous_const.mul continuous_id).mul continuous_const)
  · refine (hD.prod hD).induction
      (P := fun p ↦ f i (p.1 * x * p.2) = f i (p.1 * y * p.2))
      (fun p hp ↦ h (i, ⟨p.1, hp.1⟩, ⟨p.2, hp.2⟩)) ?_ (a, b)
    exact isClosed_eq
      ((f i).continuous.comp ((continuous_fst.mul continuous_const).mul continuous_snd))
      ((f i).continuous.comp ((continuous_fst.mul continuous_const).mul continuous_snd))

end TopologyByExample.OpenProblems.Resolved.FrechetGroups
