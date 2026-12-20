/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.MadRefinement
import TopologyByExample.Theorems.FirstCountableNormalCwhSingular
import TopologyByExample.Theorems.Consolidated.TbeOp0201

/-!
# Coloring traces of maximal almost disjoint families

Under CH every positive set meets uncountably many members of a maximal almost disjoint
family in infinite sets. Assign distinct such members to all pairs of a positive set and
a color. This gives simultaneous witnesses for the two-color and partition questions.
In contrast, separating all subfamilies by subsets of the integers would require more
than continuum many separators.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.MadTraceColors

open Solutions.TbeOp0201 BetaNatAndUltrafilters SpmAndArxivSurveys
open Opit2Ch18To37 PearlTopologyProceedings1

private theorem many {𝒜 : Set (Set ℕ)} (h𝒜 : IsMADFamily 𝒜) {X : Set ℕ}
    (hx : ¬ InIdeal 𝒜 X) : ℵ₀ < #{A ∈ 𝒜 | (X ∩ A).Infinite} := by
  by_contra! hs
  have hsub : {A ∈ 𝒜 | (X ∩ A).Infinite} ⊆ 𝒜 := fun _ h => h.1
  obtain ⟨Y, hy, hi, hd⟩ := exists_ad_subset_of_card_lt ((mad_pairwiseAD h𝒜).mono hsub)
    (hs.trans_lt (aleph_one_le_iff.mp aleph_one_le_almostDisjointNumber))
    (fun h => hx (h.mono_family hsub))
  obtain ⟨A, ha, hinf⟩ := mad_exists_infinite_inter h𝒜 hi
  exact hinf (hd A ⟨ha, hinf.mono (inter_subset_inter hy (Subset.refl _))⟩)

private theorem colors (h : (𝔠 : Cardinal.{0}) = ℵ₁) {ι : Type} [Nonempty ι]
    (hi : #ι ≤ 𝔠) {𝒜 : Set (Set ℕ)} (h𝒜 : IsMADFamily 𝒜) :
    ∃ L : Set ℕ → ι, ∀ X, ¬ InIdeal 𝒜 X → ∀ i, ∃ A ∈ 𝒜, (X ∩ A).Infinite ∧ L A = i := by
  classical
  let P : Set (Set ℕ) := {X | ¬ InIdeal 𝒜 X}
  let T := P × ι
  let C (t : T) := {A ∈ 𝒜 | (t.1.val ∩ A).Infinite}
  have ht : #T ≤ ℵ₁ := by
    rw [← h, show T = (P × ι) from rfl, mk_prod, lift_id, lift_id]
    exact (mul_le_mul' ((mk_set_le P).trans_eq mk_set_nat) hi).trans_eq
      (Cardinal.mul_eq_self aleph0_le_continuum)
  obtain ⟨g, hg, hm⟩ := FirstCountableCwh.exists_injective_mem_of_levels
    (fun _ : T => ℵ₀) C (fun _ => le_rfl) (fun t => many h𝒜 t.1.property)
    (by intro t; simp) (by
      intro ν
      by_cases hν : ℵ₀ = ν
      · rw [← hν, succ_aleph0]
        exact (mk_subtype_le _).trans ht
      · simp [hν])
  let L := Function.extend g Prod.snd (fun _ => Classical.arbitrary ι)
  refine ⟨L, fun X hx i => ?_⟩
  let t : T := (⟨X, hx⟩, i)
  exact ⟨g t, (hm t).1, (hm t).2, hg.extend_apply _ _ t⟩

/-- TBE-OP-3015. Color every infinite trace with both colors under CH. -/
theorem twoColors (h : (𝔠 : Cardinal.{0}) = ℵ₁) : VanDouwenEveryOmegaMadFamilyTwoSliceable := by
  intro 𝒜 h𝒜
  obtain ⟨L, hl⟩ := colors h ((mk_le_aleph0 (α := Bool)).trans aleph0_le_continuum) h𝒜
  refine ⟨fun A => L A.val, fun X hx => ?_⟩
  have hp : ¬ InIdeal 𝒜 X := by
    rintro ⟨F, hf, hfin⟩
    apply hx
    refine (F.finite_toSet.preimage (f := fun a : 𝒜 => a.val) Subtype.val_injective.injOn).subset ?_
    intro A ha
    by_contra hn
    apply ha
    rw [inter_comm]
    exact finite_inter_of_ad (mad_pairwiseAD h𝒜) hf hfin A.property hn
  have both (i : Bool) : ∃ A : 𝒜, (A.val ∩ X).Infinite ∧ L A.val = i := by
    obtain ⟨A, ha, hi, he⟩ := hl X hp i
    exact ⟨⟨A, ha⟩, by rw [inter_comm]; exact hi, he⟩
  exact ⟨both false, both true⟩

/-- TBE-OP-0982. The refinement conclusion itself follows from CH. -/
theorem refinement (h : (𝔠 : Cardinal.{0}) = ℵ₁) : HrusakSimonCompletelySeparableImpliesRpc :=
  fun _ => MadRefinement.refinement_of_ch h

/-- TBE-OP-2593. Partition into as many colors as the bounding number under CH. -/
theorem partition (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ExistsBPartitionableMadFamily := by
  classical
  obtain ⟨𝒜, h𝒜, _⟩ := exists_mad_family_card_continuum
  obtain ⟨L, hl⟩ := colors h mk_set_nat.le h𝒜
  let P (i : Set ℕ) := {A ∈ 𝒜 | L A = i}
  refine ⟨𝒜, Set ℕ, P, h𝒜, mk_set_nat.trans (h.trans (boundingNumber_eq_aleph_one_of_ch h).symm),
    ?_, ?_, ?_⟩
  · exact Subset.antisymm (iUnion_subset fun _ _ ha => ha.1)
      (fun A ha => mem_iUnion.mpr ⟨L A, ha, rfl⟩)
  · exact fun _ _ hij => disjoint_left.mpr fun _ ha hb => hij (ha.2.symm.trans hb.2)
  intro i X hx
  by_cases hp : InIdeal 𝒜 X
  · obtain ⟨F, hf, hfin⟩ := hp
    let E := F.filter fun a => a ∉ P i
    have he : (↑E : Set (Set ℕ)) ⊆ 𝒜 \ P i := by
      intro a ha
      obtain ⟨h₁, h₂⟩ := Finset.mem_filter.mp ha
      exact ⟨hf h₁, h₂⟩
    refine ⟨_, sdiff_subset, hx E he, fun A ha => ?_⟩
    by_cases hA : A ∈ F
    · have haE : A ∈ E := Finset.mem_filter.mpr ⟨hA, ha.2⟩
      exact finite_empty.subset fun x hx =>
        False.elim (hx.1.2 (mem_iUnion₂.mpr ⟨A, haE, hx.2⟩))
    · exact (finite_inter_of_ad (mad_pairwiseAD h𝒜) hf hfin ha.1 hA).subset
        (inter_subset_inter sdiff_subset (Subset.refl _))
  obtain ⟨A, ha, hi, he⟩ := hl X hp i
  refine ⟨_, inter_subset_left, hi, fun B hb => ?_⟩
  have hne : A ≠ B := fun heq => hb.2 (heq ▸ show A ∈ P i from ⟨ha, he⟩)
  exact (mad_pairwiseAD h𝒜 A ha B hb.1 hne).subset
    (inter_subset_inter inter_subset_right (Subset.refl _))

/-- TBE-OP-3736. Separating all subfamilies would code a power set into the reals. -/
theorem noSeparators (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ PearlS16PsiSpaceAlephOneNonisolatedTwoEmbedded := by
  classical
  rintro ⟨𝒜, h𝒜, hsize, hsep⟩
  have he : #𝒜 = ℵ₁ := le_antisymm ((mk_set_le _).trans_eq (mk_set_nat.trans h)) hsize
  have hs (T : Set 𝒜) : ∃ A : Set ℕ, ∀ x : 𝒜, x ∈ T ↔ (x.val \ A).Finite := by
    obtain ⟨A, hl, hr, _⟩ := hsep 𝒜 (Subset.refl _) he (Subtype.val '' T)
      (by rintro _ ⟨a, _, rfl⟩; exact a.property)
    refine ⟨A, fun x => ⟨fun hx => hl _ ⟨x, hx, rfl⟩, fun hf => ?_⟩⟩
    by_contra hx
    have hd := hr x.val ⟨x.property, by simpa only [Subtype.val_injective.mem_set_image] using hx⟩
    exact h𝒜.2.1.1 x.val x.property ((hf.union hd).subset (by
      intro n hn
      by_cases hA : n ∈ A
      · exact Or.inr ⟨hn, hA⟩
      · exact Or.inl ⟨hn, hA⟩))
  choose f hf using hs
  have hi : Function.Injective f := by
    intro T S hts
    ext x
    rw [hf T, hf S, hts]
  have hb := mk_le_of_injective hi
  rw [mk_set, he, mk_set_nat, h] at hb
  exact (cantor _).not_ge hb

end TopologyByExample.OpenProblems.Resolved.MadTraceColors
