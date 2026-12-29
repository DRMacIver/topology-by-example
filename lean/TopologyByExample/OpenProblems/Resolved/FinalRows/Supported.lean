/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Extend
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Characters

/-!
# Prescribed coordinates in the ambient divisible group

Reserve the named labels for the desired orders. The complement of the
label set is large enough for all additional cyclic summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FinalRows

open MixedGroups Opit2Ch38To55

theorem extend_labels {I J K : Type} (label : J ↪ I) (hj : #J ≤ 𝔠)
    (hk : #K ≤ 2 ^ 𝔠) (hi : 2 ^ 𝔠 ≤ #I) :
    ∃ u : J ⊕ₗ K ↪ I, ∀ j, u (toLex (.inl j)) = label j := by
  have ht := (Cardinal.cantor _).trans_le hi
  have : Infinite I := aleph0_le_mk_iff.mp ((aleph0_le_continuum.trans ht.le))
  have hr : #(range label) < #I := mk_range_le.trans_lt (hj.trans_lt ht)
  obtain ⟨w⟩ : Nonempty (K ↪ ((range label)ᶜ : Set I)) :=
    (Cardinal.le_def _ _).mp ((hk.trans hi).trans_eq (mk_compl_of_infinite _ hr).symm)
  let u (i : J ⊕ₗ K) := Sum.elim label (fun k ↦ (w k).val) (ofLex i)
  have hu : Injective u := by
    rintro (j | k) (j' | k') he
    · exact congrArg (Sum.inl : J → J ⊕ K) (label.injective he)
    · exact ((w k').property ⟨j, he⟩).elim
    · exact ((w k).property ⟨j', he.symm⟩).elim
    · exact congrArg (Sum.inr : K → J ⊕ K) (w.injective (Subtype.ext he))
  exact ⟨⟨u, hu⟩, fun _ ↦ rfl⟩

theorem mk_labels : #(ℕ × OmegaOne) ≤ 𝔠 := by
  have h : #OmegaOne = aleph 1 := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  rw [mk_prod, lift_id, lift_id, mk_nat, h]
  exact (mul_le_mul' aleph0_le_continuum aleph_one_le_continuum).trans_eq
    (mul_eq_self aleph0_le_continuum)

theorem exists_supported {G A I : Type} [AddCommGroup G] [AddCommGroup A] [DivisibleBy A ℤ]
    (hg : #G ≤ 2 ^ 𝔠)
    (hps : SatisfiesPS (Multiplicative G)) (hcc : SatisfiesCC (Multiplicative G))
    (hi : 2 ^ 𝔠 ≤ #I) (a : ℕ → A) (ha : ∀ m, m ≠ 1 → addOrderOf (a m) = m)
    (label : ℕ × OmegaOne ↪ I) :
    ∃ e : G →+ (I →₀ A), Injective e ∧ Supported e a label := by
  classical
  let J := (Cardinal.ord #(ℕ × OmegaOne)).ToType
  let K := (Cardinal.ord #G).ToType
  have hj : #J = #(ℕ × OmegaOne) := by simp [J]
  have hk : #K = #G := by simp [K]
  obtain ⟨b⟩ := Cardinal.eq.mp hj
  obtain ⟨g⟩ := Cardinal.eq.mp hk
  have hsmall : #J ≤ 𝔠 := hj.le.trans mk_labels
  have hj' (j : J) : #(Iio j) < 𝔠 :=
    (mk_Iio_lt j (by simp [J])).trans_le hsmall
  obtain ⟨u, hu⟩ := extend_labels (K := K) (b.toEmbedding.trans label) hsmall
    (hk.le.trans hg) hi
  obtain ⟨f, hf, he, hm⟩ := essential_family hps hcc hj' (fun j ↦ (b j).1) g g.surjective
  let v (j : J ⊕ₗ K) := if addOrderOf (f j) = 1 then 0 else a (addOrderOf (f j))
  have hv (j) : addOrderOf (f j) = addOrderOf (v j) := by
    unfold v
    split
    · rename_i h1
      rw [h1, addOrderOf_zero]
    · rename_i hn
      exact (ha _ hn).symm
  obtain ⟨e, hi', h⟩ := embed hf he u v hv
  refine ⟨e, hi', ?_⟩
  intro m s hs α
  let j := b.symm (m, α)
  have hjj : b j = (m, α) := b.apply_symm_apply _
  have horder : addOrderOf (f (toLex (.inl j))) = m := by
    have hd := hm j
    rw [hjj] at hd
    exact hd s hs
  refine ⟨f (toLex (.inl j)), ?_⟩
  rw [h, hu]
  change Finsupp.single (label (b j)) (v _) = _
  simp only [hjj, v, horder, ite_eq_right hs.ne_one]

end TopologyByExample.OpenProblems.Resolved.FinalRows
