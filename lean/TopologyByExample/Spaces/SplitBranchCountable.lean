/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranchTransversal
public import TopologyByExample.Spaces.OmegaOne

/-!
# A detecting family of split branches under the continuum hypothesis

Handle all subsets of a countable set of points along the first uncountable
ordinal. If a proposed set is positive at the end of the construction then
it was already positive when considered. Interleave these stages with
transversals through the earlier cut-zero branches.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.SplitBranch

variable {X : Type} [Levels X]

/-- A detecting family with extra control over the cut-zero branches. -/
structure Complete (S : Set (Branch X)) : Prop where
  /-- Distinct branches have finite intersection. -/
  ad : AlmostDisjoint S
  /-- Every positive bounded set meets a branch in its infinite lower part. -/
  detects : Detects S
  /-- Every bounded set either meets such a branch or misses a cut-zero branch. -/
  alternative : ∀ K : Set X, (∃ a, ∀ x ∈ K, height x < a) →
    ∃ B ∈ S, (B.lower.Infinite ∧ B.lower ⊆ K ∧ B.upper ⊆ Kᶜ) ∨
      (B.cut = 0 ∧ B.support ⊆ Kᶜ)
  /-- Some branch meets all the cut-zero members of any given countable subfamily. -/
  meets : ∀ T ⊆ S, T.Countable → ∃ B ∈ S, ∀ C ∈ T, C.cut = 0 →
    (B.support ∩ C.support).Nonempty

private def Requirement (S : Set (Branch X)) (B : Branch X) :
    Set X ⊕ OmegaOne → Prop
  | .inl K => (∃ a, ∀ x ∈ K, height x < a) →
      (Positive S K → B.lower.Infinite ∧ B.lower ⊆ K ∧ B.upper ⊆ Kᶜ) ∧
      (¬Positive S K → B.cut = 0 ∧ B.support ⊆ Kᶜ)
  | .inr _ => AlmostDisjoint S → ∀ C ∈ S, C.cut = 0 → (B.support ∩ C.support).Nonempty

private theorem stage_exists {S : Set (Branch X)} (hS : S.Countable) (q : Set X ⊕ OmegaOne) :
    ∃ B : Branch X, (∀ C ∈ S, (B.support ∩ C.support).Finite) ∧ Requirement S B q := by
  have hp : Positive S univ := by
    intro b hb s _
    obtain ⟨x, hx, hx', _, ha⟩ := fresh le_rfl hb s ∅
    exact ⟨x, trivial, hx, hx', ha⟩
  rcases q with K | _
  · by_cases hb : ∃ a, ∀ x ∈ K, height x < a
    · by_cases h : Positive S K
      · obtain ⟨B, had, hB⟩ := add_branch hS hb h
        exact ⟨B, had, fun _ ↦ ⟨fun _ ↦ hB, fun hn ↦ (hn h).elim⟩⟩
      obtain ⟨B, had, hB⟩ := low_branch hS (positive_compl h)
      exact ⟨B, had, fun _ ↦ ⟨fun hc ↦ (h hc).elim, fun _ ↦ hB⟩⟩
    obtain ⟨B, had, -⟩ := low_branch hS hp
    exact ⟨B, had, fun h ↦ (hb h).elim⟩
  by_cases h : AlmostDisjoint S
  · obtain ⟨B, had, hB⟩ := transversal hS h
    exact ⟨B, had, fun _ ↦ hB⟩
  obtain ⟨B, had, -⟩ := low_branch hS hp
  exact ⟨B, had, fun hc ↦ (h hc).elim⟩

private def earlier (a : OmegaOne) (old : ∀ b, b < a → Branch X) : Set (Branch X) :=
  range fun b : Iio a ↦ old b b.property

private theorem stages (q : OmegaOne → Set X ⊕ OmegaOne) :
    ∃ s : OmegaOne → Branch X, ∀ a,
      (∀ C ∈ earlier a (fun b _ ↦ s b), ((s a).support ∩ C.support).Finite) ∧
      Requirement (earlier a fun b _ ↦ s b) (s a) (q a) := by
  have hc (a : OmegaOne) (old : ∀ b, b < a → Branch X) : (earlier a old).Countable := by
    let := (OmegaOne.countable_Iio a).to_subtype
    exact countable_range _
  let step (a : OmegaOne) (old : ∀ b, b < a → Branch X) := stage_exists (hc a old) (q a)
  let s : OmegaOne → Branch X := wellFounded_lt.fix fun a old ↦ (step a old).choose
  refine ⟨s, fun a ↦ ?_⟩
  have he : s a = (step a (fun b _ ↦ s b)).choose := by
    unfold s
    rw [WellFounded.fix_eq]
  rw [he]
  exact (step a (fun b _ ↦ s b)).choose_spec

omit [Levels X] in
private theorem unbounded_stages {q : OmegaOne → Set X ⊕ OmegaOne}
    (hq : Function.Surjective q) (b : OmegaOne) :
    ∃ a > b, ∃ i, q a = .inr i := by
  by_contra! h
  have hi : Function.Injective (Sum.inr : OmegaOne → Set X ⊕ OmegaOne) := Sum.inr_injective
  apply not_countable_univ (α := OmegaOne)
  apply (((OmegaOne.countable_Iic b).image q).preimage hi).mono
  intro i _
  obtain ⟨a, ha⟩ := hq (.inr i)
  exact ⟨a, le_of_not_gt fun h' ↦ h a h' i ha, ha⟩

private theorem complete_of_surjective {q : OmegaOne → Set X ⊕ OmegaOne}
    (hq : Function.Surjective q) : ∃ S : Set (Branch X), Complete S := by
  obtain ⟨s, hs⟩ := stages q
  have hsub (a : OmegaOne) : earlier a (fun b _ ↦ s b) ⊆ range s := by
    rintro _ ⟨b, rfl⟩
    exact ⟨b.val, rfl⟩
  have had : AlmostDisjoint (range s) := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
    rcases lt_trichotomy a b with hab | rfl | hba
    · rw [inter_comm]
      exact (hs b).1 _ ⟨⟨a, hab⟩, rfl⟩
    · exact (hne rfl).elim
    exact (hs a).1 _ ⟨⟨b, hba⟩, rfl⟩
  refine ⟨range s, had, ?_, ?_, ?_⟩
  · intro K hb hp
    obtain ⟨a, ha⟩ := hq (.inl K)
    have h := (hs a).2
    rw [ha, Requirement] at h
    exact ⟨s a, mem_range_self _, (h hb).1 fun r hr F hF ↦
      hp r hr F (hF.trans (hsub a))⟩
  · intro K hb
    obtain ⟨a, ha⟩ := hq (.inl K)
    have h := (hs a).2
    rw [ha, Requirement] at h
    exact ⟨s a, mem_range_self _, or_iff_not_imp_left.mpr
      fun hn ↦ (h hb).2 fun hp ↦ hn ((h hb).1 hp)⟩
  intro T hT hc
  choose! i hi using fun C (hC : C ∈ T) ↦ hT hC
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image i)
  obtain ⟨a, ha, j, hj⟩ := unbounded_stages hq b
  have h := (hs a).2
  rw [hj, Requirement] at h
  have he : AlmostDisjoint (earlier a fun b _ ↦ s b) := Set.Pairwise.mono (hsub a) had
  refine ⟨s a, mem_range_self _, fun C hC ↦ h he C ?_⟩
  exact ⟨⟨i C, (hb (mem_image_of_mem _ hC)).trans_lt ha⟩, hi C hC⟩

/-- Under CH a countable set with a dense range of positive heights admits
a detecting family with transversals for its cut-zero members. -/
theorem exists_complete (X : Type) [Levels X] [Countable X]
    (hCH : continuum.{0} = aleph 1) : ∃ S : Set (Branch X), Complete S := by
  have homega : #OmegaOne = 𝔠 := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = 𝔠
    rw [mk_toType, Ordinal.card_omega, hCH]
  have hc : #(Set X ⊕ OmegaOne) ≤ #OmegaOne := by
    rw [mk_sum, homega, mk_set, lift_id, lift_id]
    have h : (2 : Cardinal.{0}) ^ #X ≤ 𝔠 :=
      (power_le_power_left two_ne_zero mk_le_aleph0).trans_eq two_power_aleph0
    exact (add_le_add h le_rfl).trans_eq continuum_add_self
  obtain ⟨e⟩ := hc
  exact complete_of_surjective (Function.leftInverse_invFun e.injective).surjective

end TopologyByExample.SplitBranch
