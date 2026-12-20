/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Theorems.Consolidated.TbeOp0201

/-!
# A MAD family with positive pseudointersections but without strong MADness

Split countably many members of a maximal almost disjoint family simultaneously.
Keep the infinite pieces of all members on either side. Both sides are positive
for the new family, but each member lives entirely on one side. The positive
pseudointersection property holds for every almost disjoint family.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.SplitMadCoideal

open Solutions.TbeOp0201 PorterWoodsMonkSetTheory

private def pieces (𝒜 : Set (Set ℕ)) (S : Set ℕ) : Set (Set ℕ) :=
  {B | B.Infinite ∧ ∃ A ∈ 𝒜, B = A ∩ S ∨ B = A ∩ Sᶜ}

variable {𝒜 : Set (Set ℕ)} {S : Set ℕ}

private theorem pairwise (h : IsMADFamily 𝒜) : PairwiseAD (pieces 𝒜 S) := by
  rintro B ⟨_, A, ha, he⟩ D ⟨_, C, hc, hf⟩ hne
  by_cases hAC : A = C
  · subst C
    rcases he with rfl | rfl <;> rcases hf with rfl | rfl
    · exact (hne rfl).elim
    · exact finite_empty.subset fun _ hx => (hx.2.2 hx.1.2).elim
    · exact finite_empty.subset fun _ hx => (hx.1.2 hx.2.2).elim
    · exact (hne rfl).elim
  have hb : B ⊆ A := by rcases he with rfl | rfl <;> exact inter_subset_left
  have hd : D ⊆ C := by rcases hf with rfl | rfl <;> exact inter_subset_left
  exact (mad_pairwiseAD h A ha C hc hAC).subset (inter_subset_inter hb hd)

private theorem maximal (h : IsMADFamily 𝒜) (hi : (pieces 𝒜 S).Infinite) :
    IsMADFamily (pieces 𝒜 S) := by
  refine ⟨hi, ⟨fun _ hb => hb.1, pairwise h⟩, fun 𝒞 hc hs => Subset.antisymm ?_ hs⟩
  intro B hb
  by_contra hn
  obtain ⟨A, ha, hi⟩ := mad_exists_infinite_inter h (hc.1 B hb)
  have hf (T : Set ℕ) (ht : T = S ∨ T = Sᶜ) : (B ∩ (A ∩ T)).Finite := by
    by_cases hT : (A ∩ T).Infinite
    · have hp : A ∩ T ∈ pieces 𝒜 S := ⟨hT, A, ha, ht.imp (congrArg _) (congrArg _)⟩
      exact hc.2 B hb _ (hs hp) (fun he => hn (he.symm ▸ hp))
    exact (not_infinite.mp hT).subset inter_subset_right
  apply hi
  refine ((hf S (.inl rfl)).union (hf Sᶜ (.inr rfl))).subset ?_
  intro n hn
  by_cases hS : n ∈ S
  · exact Or.inl ⟨hn.1, hn.2, hS⟩
  · exact Or.inr ⟨hn.1, hn.2, hS⟩

private theorem splitFamily :
    ∃ (ℬ : Set (Set ℕ)) (S : Set ℕ), IsMADFamily ℬ ∧
      ¬ InIdeal ℬ S ∧ ¬ InIdeal ℬ Sᶜ ∧ ∀ B ∈ ℬ, B ⊆ S ∨ B ⊆ Sᶜ := by
  obtain ⟨𝒜, h, _⟩ := exists_mad_family_card_continuum
  let u := h.1.natEmbedding 𝒜
  let A (n : ℕ) := (u n).val
  have ha (n : ℕ) : A n ∈ 𝒜 := (u n).property
  obtain ⟨s, hs⟩ := exists_omega_splitting
  obtain ⟨ξ, _, hξ⟩ := hs A fun n => h.2.1.1 _ (ha n)
  let S := s ξ
  let ℬ := pieces 𝒜 S
  have side (T : Set ℕ) (ht : T = S ∨ T = Sᶜ) :
      ℬ.Infinite ∧ ¬ InIdeal ℬ T := by
    have inf (n : ℕ) : (A n ∩ T).Infinite := by
      rcases ht with rfl | rfl
      · exact (hξ n).1
      · exact (hξ n).2
    let f (n : ℕ) := A n ∩ T
    have hf (n : ℕ) : f n ∈ ℬ :=
      ⟨inf n, A n, ha n, by unfold f; exact ht.imp (congrArg _) (congrArg _)⟩
    have inj : Function.Injective f := by
      intro n m he
      by_contra hne
      have hn : A n ≠ A m := fun heq => hne (u.injective (Subtype.ext heq))
      have hsub : f n ⊆ A m := he.symm ▸ (show f m ⊆ A m from inter_subset_left)
      exact inf n ((mad_pairwiseAD h _ (ha n) _ (ha m) hn).subset
        (subset_inter inter_subset_left hsub))
    refine ⟨(infinite_range_of_injective inj).mono (range_subset_iff.mpr hf),
      not_inIdeal_of_seq (pairwise h) inj hf fun n => ?_⟩
    exact (inf n).mono (subset_inter inter_subset_right (Subset.refl _))
  obtain ⟨hi, hp⟩ := side S (.inl rfl)
  refine ⟨ℬ, S, maximal h hi, hp, (side Sᶜ (.inr rfl)).2, ?_⟩
  rintro _ ⟨_, A, _, rfl | rfl⟩
  · exact Or.inl inter_subset_right
  · exact Or.inr inter_subset_right

/-- TBE-OP-1397. The decreasing-sequence condition does not imply the condition on
arbitrary sequences of positive sets. -/
theorem disproved : ¬ MADCoidealRamseyIffStronglyMAD := by
  intro h
  obtain ⟨ℬ, S, hm, hp, hq, hs⟩ := splitFamily
  let f (n : ℕ) := if n = 0 then S else Sᶜ
  have hf (n : ℕ) : ¬ InIdeal ℬ (f n) := by
    unfold f
    split
    · exact hp
    · exact hq
  obtain ⟨B, hb, hi⟩ := (h ℬ hm).mp (by
    intro g hg ha
    obtain ⟨Y, hy, hsub⟩ := exists_pos_pseudointersection (mad_pairwiseAD hm)
      (antitone_nat_of_succ_le ha) (fun n ⟨F, hF, hfin⟩ => hg n F hF hfin)
    exact ⟨Y, fun F hF hfin => hy ⟨F, hF, hfin⟩, hsub⟩)
    f (fun n F hF hfin => hf n ⟨F, hF, hfin⟩)
  rcases hs B hb with hl | hr
  · exact hi 1 (finite_empty.subset fun _ hx => (hx.2 (hl hx.1)).elim)
  · exact hi 0 (finite_empty.subset fun _ hx => (hr hx.1 hx.2).elim)

end TopologyByExample.OpenProblems.Resolved.SplitMadCoideal
